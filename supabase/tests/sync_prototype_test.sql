-- Server side of the sync prototype (package 0.2, B-15a).
begin;
create extension if not exists pgtap with schema extensions;
select plan(18);

-- Two users and a helper to act as one of them.
insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test.local'),
  ('00000000-0000-0000-0000-00000000000b', 'b@test.local');

create function pg_temp.act_as(who text) returns void language sql as $$
  select set_config('request.jwt.claims',
    json_build_object('sub', case who
      when 'a' then '00000000-0000-0000-0000-00000000000a'
      else '00000000-0000-0000-0000-00000000000b' end,
      'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

create function pg_temp.change(id text, fields jsonb, ts jsonb)
returns jsonb language sql as $$
  select jsonb_build_object('table', 'birds',
    'workspace_id', '11111111-1111-1111-1111-111111111111',
    'id', id, 'fields', fields, 'ts', ts);
$$;

-- Linking ------------------------------------------------------------------

select pg_temp.act_as('a');
select lives_ok(
  $$ select public.link_workspace('11111111-1111-1111-1111-111111111111') $$,
  'a user links their local Bestand');
select lives_ok(
  $$ select public.link_workspace('11111111-1111-1111-1111-111111111111') $$,
  'linking again changes nothing');

reset role;
select pg_temp.act_as('b');
select throws_ok(
  $$ select public.link_workspace('11111111-1111-1111-1111-111111111111') $$,
  '42501', 'workspace belongs to another user',
  'nobody can take over another user''s Bestand');
select throws_ok(
  $$ select public.sync_push(jsonb_build_array(pg_temp.change('b1',
       '{"ringnumber": "X"}', '{"ringnumber": "000000000000002:00000:dev"}'))) $$,
  '42501', null, 'a stranger cannot push into the Bestand');
select throws_ok(
  $$ select public.sync_pull('11111111-1111-1111-1111-111111111111', 0) $$,
  '42501', null, 'a stranger cannot pull from the Bestand');

-- Per-field timestamps -------------------------------------------------------

reset role;
select pg_temp.act_as('a');
select is(
  public.sync_push(jsonb_build_array(pg_temp.change('b1',
    '{"ringnumber": "DE-1", "sex": "male"}',
    '{"ringnumber": "000000000000005:00000:tab", "sex": "000000000000005:00000:tab"}'))),
  '{"taken": 2, "stale": 0}'::jsonb, 'a new bird is taken whole');

select is(
  public.sync_push(jsonb_build_array(pg_temp.change('b1',
    '{"ringnumber": "DE-OLD", "notes": "gesund"}',
    '{"ringnumber": "000000000000003:00000:phone", "notes": "000000000000004:00000:phone"}'))),
  '{"taken": 1, "stale": 1}'::jsonb,
  'an older field is left out, a field nobody set yet is taken');

select results_eq(
  $$ select ringnumber, sex, notes from public.birds where id = 'b1' $$,
  $$ values ('DE-1'::text, 'male'::text, 'gesund'::text) $$,
  'each field keeps its newest value');

select is(
  (select field_ts->>'ringnumber' from public.birds where id = 'b1'),
  '000000000000005:00000:tab', 'the stored timestamp stays the newer one');

select is(
  public.sync_push(jsonb_build_array(pg_temp.change('b1',
    '{"sex": "female"}', '{"sex": "000000000000005:00000:web"}'))),
  '{"taken": 1, "stale": 0}'::jsonb,
  'the same time from another device is told apart by the device id');

select throws_ok(
  $$ select public.sync_push(jsonb_build_array(pg_temp.change('b1',
       '{"server_seq": 1}', '{"server_seq": "000000000000009:00000:x"}'))) $$,
  '22023', null, 'bookkeeping columns cannot be written');

select throws_ok(
  $$ select public.sync_push(jsonb_build_array(pg_temp.change('b1',
       '{"notes": "x"}', '{}'))) $$,
  '22023', null, 'a field needs a timestamp');

-- Pull ----------------------------------------------------------------------

select is(
  jsonb_array_length(public.sync_pull(
    '11111111-1111-1111-1111-111111111111', 0)->'changes'),
  1, 'a pull from the start returns the bird once');

select is(
  public.sync_pull('11111111-1111-1111-1111-111111111111', 0)
    #>> '{changes,0,fields,ringnumber}',
  'DE-1', 'the pull carries the current fields');

create temp table seen as
  select (public.sync_pull('11111111-1111-1111-1111-111111111111', 0)
    ->>'cursor')::bigint as cursor;
grant select on seen to authenticated;

select is(
  jsonb_array_length(public.sync_pull('11111111-1111-1111-1111-111111111111',
    (select cursor from seen))->'changes'),
  0, 'nothing new after the cursor');

select public.sync_push(jsonb_build_array(pg_temp.change('b1',
  '{"deleted": "2026-12-13T10:00:00.000Z"}',
  '{"deleted": "000000000000006:00000:phone"}')));

select is(
  public.sync_pull('11111111-1111-1111-1111-111111111111',
    (select cursor from seen)) #>> '{changes,0,fields,deleted}',
  '2026-12-13T10:00:00+00:00', 'a deletion comes after the cursor');

-- Direct access -------------------------------------------------------------

reset role;
select pg_temp.act_as('b');
select is((select count(*) from public.birds), 0::bigint,
  'a stranger reads no birds');

reset role;
set local role anon;
select throws_ok($$ select count(*) from public.birds $$, '42501', null,
  'without signing in the tables are closed');

select * from finish();
rollback;
