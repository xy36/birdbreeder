-- Full server schema (package 3.1): every synced table, profiles, plans,
-- usage, the grace period over the bird limit, rate limits and access.
begin;
create extension if not exists pgtap with schema extensions;
select plan(22);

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

create function pg_temp.change(tbl text, id text, fields jsonb)
returns jsonb language sql as $$
  select jsonb_build_object('table', tbl,
    'workspace_id', '22222222-2222-2222-2222-222222222222',
    'id', id, 'fields', fields,
    'ts', (select coalesce(jsonb_object_agg(k, '000000000000001:00000:a'),
                           '{}')
           from jsonb_object_keys(fields) k));
$$;

-- Accounts -----------------------------------------------------------------

select is(
  (select locale from public.profiles
   where user_id = '00000000-0000-0000-0000-00000000000a'),
  'de', 'a new account gets a profile');

select set_eq(
  $$ select unnest(public.synced_tables()) $$,
  $$ select table_name::text from information_schema.tables
     where table_schema = 'public'
       and table_name = any (public.synced_tables()) $$,
  'every synced table exists');

-- Sync over all tables -------------------------------------------------------

select pg_temp.act_as('a');
select public.link_workspace('22222222-2222-2222-2222-222222222222');

select lives_ok($$ select public.sync_push(jsonb_build_array(
  pg_temp.change('contacts', 'me', '{"is_app_user": true, "last_name": "Muster"}'),
  pg_temp.change('breeding_pairs', 'p1',
    '{"father": "b1", "mother": "b2", "status": "active",
      "start": "2026-03-01T00:00:00Z", "end": "2026-06-01T00:00:00Z"}'),
  pg_temp.change('health_records', 'h1',
    '{"bird": "b1", "kind": "vaccination", "date": "2026-04-01T00:00:00Z",
      "weight_grams": 42.5}')
)) $$, 'a push reaches tables beyond birds, reserved names included');

select is(
  (select array_agg(c->>'table' order by (c->>'seq')::bigint)
   from jsonb_array_elements((public.sync_pull(
     '22222222-2222-2222-2222-222222222222', 0))->'changes') c),
  array['contacts', 'breeding_pairs', 'health_records'],
  'a pull returns changes of all tables in commit order');

select is(
  (select c->'fields'->>'end'
   from jsonb_array_elements((public.sync_pull(
     '22222222-2222-2222-2222-222222222222', 0))->'changes') c
   where c->>'table' = 'breeding_pairs'),
  '2026-06-01T00:00:00+00:00', 'a column named end travels');

select is(
  (select max((c->>'seq')::bigint) from jsonb_array_elements((public.sync_pull(
     '22222222-2222-2222-2222-222222222222', 0, 2))->'changes') c),
  (select (public.sync_pull('22222222-2222-2222-2222-222222222222', 0, 2)
    ->>'cursor')::bigint),
  'the cursor is the last sequence of the page');

-- Plans and usage -------------------------------------------------------------

select is(
  public.get_my_workspace()->>'plan', 'free',
  'a new Bestand is on the free plan');
select is(
  public.get_my_workspace()->'limits',
  '{"max_active_birds": 10, "max_images_per_bird": 1}'::jsonb,
  'the free plan allows 10 birds with one photo each');

select public.sync_push((
  select jsonb_agg(pg_temp.change('birds', 'own' || n,
    jsonb_build_object('owner', 'me', 'is_external', false,
      'sale_status', 'notForSale')))
  from generate_series(1, 10) n));
select public.sync_push(jsonb_build_array(
  pg_temp.change('birds', 'sold', '{"owner": "me", "sale_status": "sold"}'),
  pg_temp.change('birds', 'dead',
    '{"owner": "me", "died_at": "2026-01-01T00:00:00Z"}'),
  pg_temp.change('birds', 'ancestor', '{"owner": "me", "is_external": true}'),
  pg_temp.change('birds', 'trashed',
    '{"owner": "me", "deleted": "2026-01-01T00:00:00Z"}'),
  pg_temp.change('birds', 'foreign', '{"owner": "someone-else"}')));

select is(
  (public.get_my_workspace()->'usage'->>'active_birds')::int, 10,
  'sold, dead, external, trashed and foreign birds do not count');
select is(
  public.get_my_workspace()->>'over_limit_since', null,
  'ten active birds stay within the free plan');

select public.sync_push(jsonb_build_array(
  pg_temp.change('birds', 'own11', '{"owner": "me"}')));
select isnt(
  public.get_my_workspace()->>'over_limit_since', null,
  'the eleventh bird starts the grace period');

select public.sync_push(jsonb_build_array(jsonb_build_object(
  'table', 'birds', 'workspace_id', '22222222-2222-2222-2222-222222222222',
  'id', 'own11', 'fields', '{"sale_status": "sold"}'::jsonb,
  'ts', '{"sale_status": "000000000000002:00000:a"}'::jsonb)));
select is(
  public.get_my_workspace()->>'over_limit_since', null,
  'selling a bird ends the grace period');

select public.sync_push(jsonb_build_array(
  pg_temp.change('bird_images', 'i1', '{"bird": "own1", "hash": "x"}'),
  pg_temp.change('bird_images', 'i2', '{"bird": "own1", "hash": "y"}'),
  pg_temp.change('bird_images', 'i3',
    '{"bird": "own1", "hash": "z", "deleted": "2026-01-01T00:00:00Z"}')));
select is(
  (public.get_my_workspace()->'usage'->>'max_images_on_a_bird')::int, 2,
  'usage counts the live photos of the fullest bird');

-- Access -----------------------------------------------------------------------

select throws_ok(
  $$ select * from public.subscription_events $$, '42501', null,
  'users cannot read subscription events');
select throws_ok(
  $$ update public.plan_limits set max_active_birds = null $$, '42501', null,
  'users cannot change plan limits');
select throws_ok(
  $$ select public.sync_schema() $$, '42501', null,
  'users cannot read the schema description');
select throws_ok(
  $$ select public.check_rate_limit('x', 1, '1 minute') $$, '42501', null,
  'users cannot call the rate limit directly');
select lives_ok(
  $$ update public.profiles set display_name = 'Erika'
     where user_id = auth.uid() $$,
  'users update their own profile');

reset role;
select pg_temp.act_as('b');
select is_empty(
  $$ select 1 from public.contacts $$,
  'another user sees none of the contacts');
select is(public.get_my_workspace(), null,
  'a user without a linked Bestand has none');

reset role;
select is(
  array[public.check_rate_limit('t', 2, '1 hour'),
        public.check_rate_limit('t', 2, '1 hour'),
        public.check_rate_limit('t', 2, '1 hour')],
  array[true, true, false], 'the third call in a window is over the limit');

set local role anon;
select throws_ok(
  $$ select * from public.birds $$, '42501', null,
  'anonymous callers read no business table');

select * from finish();
rollback;
