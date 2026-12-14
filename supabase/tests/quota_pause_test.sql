-- Package 4.4: grace period, pause after 14 days, and lifting the pause by
-- selling birds or a bigger plan (B-08).
begin;
create extension if not exists pgtap with schema extensions;
select plan(12);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test.local');

create function pg_temp.act_as_a() returns void language sql as $$
  select set_config('request.jwt.claims',
    json_build_object('sub', '00000000-0000-0000-0000-00000000000a',
      'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

create function pg_temp.change(id text, fields jsonb, stamp text)
returns jsonb language sql as $$
  select jsonb_build_object('table', 'birds',
    'workspace_id', '33333333-3333-3333-3333-333333333333',
    'id', id, 'fields', fields,
    'ts', (select jsonb_object_agg(k, stamp) from jsonb_object_keys(fields) k));
$$;

select pg_temp.act_as_a();
select public.link_workspace('33333333-3333-3333-3333-333333333333');
select public.sync_push(jsonb_build_array(jsonb_build_object(
  'table', 'contacts',
  'workspace_id', '33333333-3333-3333-3333-333333333333',
  'id', 'me', 'fields', '{"is_app_user": true}'::jsonb,
  'ts', '{"is_app_user": "000000000000001:00000:a"}'::jsonb)));
select public.sync_push((
  select jsonb_agg(pg_temp.change('b' || n, '{"owner": "me"}',
    '000000000000001:00000:a'))
  from generate_series(1, 11) n));

select isnt(public.get_my_workspace()->>'grace_ends_at', null,
  'eleven birds on the free plan start a grace period with an end');
select is(
  (public.get_my_workspace()->>'grace_ends_at')::timestamptz
    - (public.get_my_workspace()->>'over_limit_since')::timestamptz,
  interval '14 days', 'the grace period lasts 14 days');

reset role;
select is(public.pause_over_limit(), 0,
  'the daily job leaves a running grace period alone');
update public.workspaces set over_limit_since = now() - interval '15 days'
where id = '33333333-3333-3333-3333-333333333333';
select is(public.pause_over_limit(), 1,
  'the daily job pauses once the grace period is over');

select pg_temp.act_as_a();
select is((public.get_my_workspace()->>'sync_paused')::boolean, true,
  'the account sees the pause');
select throws_ok(
  $$ select public.sync_push(jsonb_build_array(pg_temp.change('b1',
       '{"ringnumber": "new"}', '000000000000002:00000:a'))) $$,
  'P0001', null, 'a paused Bestand refuses a change that stays over the limit');
select is(
  (select ringnumber from public.birds where id = 'b1'), null,
  'the refused change is rolled back');
select is(
  (public.sync_pull('33333333-3333-3333-3333-333333333333', 0)
    ->'changes'->0->>'table'), 'contacts',
  'pulling still works while paused');

select lives_ok(
  $$ select public.sync_push(jsonb_build_array(pg_temp.change('b11',
       '{"sale_status": "sold"}', '000000000000002:00000:a'))) $$,
  'selling a bird is taken while paused');
select is((public.get_my_workspace()->>'sync_paused')::boolean, false,
  'back within the limit lifts the pause');

-- Over the limit again, paused, then a bigger plan lifts it.
select public.sync_push(jsonb_build_array(pg_temp.change('b12',
  '{"owner": "me"}', '000000000000003:00000:a')));
reset role;
update public.workspaces
set over_limit_since = now() - interval '15 days', sync_paused = true
where id = '33333333-3333-3333-3333-333333333333';
update public.workspaces set plan = 'sync_s'
where id = '33333333-3333-3333-3333-333333333333';
select is(
  (select sync_paused from public.workspaces
   where id = '33333333-3333-3333-3333-333333333333'), false,
  'a bigger plan lifts the pause');
select is(
  (select over_limit_since from public.workspaces
   where id = '33333333-3333-3333-3333-333333333333'), null,
  'a bigger plan ends the grace period');

select * from finish();
rollback;
