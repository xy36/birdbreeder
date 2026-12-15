-- A device that missed purged deletions must load its Bestand anew.
begin;
create extension if not exists pgtap with schema extensions;
select plan(7);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test.local');

create function pg_temp.act_as_a() returns void language sql as $$
  select set_config('request.jwt.claims',
    json_build_object('sub', '00000000-0000-0000-0000-00000000000a',
      'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

create function pg_temp.bird(id text, stamp text) returns jsonb
language sql as $$
  select jsonb_build_object('table', 'birds',
    'workspace_id', '66666666-6666-6666-6666-666666666666',
    'id', id, 'fields', '{"ringnumber": "r"}'::jsonb,
    'ts', jsonb_build_object('ringnumber', stamp));
$$;

select pg_temp.act_as_a();
select public.link_workspace('66666666-6666-6666-6666-666666666666');
select public.sync_push(jsonb_build_array(
  pg_temp.bird('old', '000000000000001:00000:a'),
  pg_temp.bird('kept', '000000000000001:00000:a')));
create temp table seen on commit drop as
  select (public.sync_pull('66666666-6666-6666-6666-666666666666', 0)
    ->> 'cursor')::bigint as cursor;
grant select on seen to authenticated;
-- Another device deletes the bird after this one last pulled.
select public.sync_push(jsonb_build_array(jsonb_build_object('table', 'birds',
  'workspace_id', '66666666-6666-6666-6666-666666666666', 'id', 'old',
  'fields', jsonb_build_object('deleted', now()),
  'ts', '{"deleted": "000000000000002:00000:b"}'::jsonb)));

reset role;
update public.birds set deleted = now() - interval '100 days'
where id = 'old';
select is(public.purge_old_deletions(), 1, 'the old deletion is purged');
select ok((select purged_seq > 0 from public.workspaces
    where id = '66666666-6666-6666-6666-666666666666'),
  'the Bestand remembers how far it purged');

select pg_temp.act_as_a();
select throws_ok(
  $$ select public.sync_pull('66666666-6666-6666-6666-666666666666',
       (select cursor from seen)) $$,
  'PT409', 'resync required',
  'a device behind the purge must load the Bestand anew');
select lives_ok(
  $$ select public.sync_pull('66666666-6666-6666-6666-666666666666', 0) $$,
  'a device starting from scratch may pull');
select lives_ok(
  $$ select public.sync_pull('66666666-6666-6666-6666-666666666666',
       (select purged_seq from public.workspaces
        where id = '66666666-6666-6666-6666-666666666666')) $$,
  'a device past the purge pulls as before');
select lives_ok(
  $$ select public.sync_pull('66666666-6666-6666-6666-666666666666',
       (select cursor from seen), since => 0) $$,
  'later pages of a pull that started from scratch are fine');
select is(
  jsonb_array_length(public.sync_pull(
    '66666666-6666-6666-6666-666666666666', 0) -> 'changes'),
  1, 'a fresh pull holds only the kept bird');

select * from finish();
rollback;
