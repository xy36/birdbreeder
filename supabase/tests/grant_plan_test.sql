-- B-59: the owner grants plans by hand; the app reads the account's limit.
begin;
create extension if not exists pgtap with schema extensions;
select plan(11);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'Tester@Test.local'),
  ('00000000-0000-0000-0000-00000000000b', 'b@test.local');
insert into public.workspaces (id, owner_id) values
  ('44444444-4444-4444-4444-444444444444',
   '00000000-0000-0000-0000-00000000000a');

create function pg_temp.limit_as(who uuid) returns int language plpgsql as $$
declare result int;
begin
  perform set_config('request.jwt.claims',
    json_build_object('sub', who, 'role', 'authenticated')::text, true);
  set local role authenticated;
  result := public.my_bird_limit();
  reset role;
  return result;
end;
$$;

select is(pg_temp.limit_as('00000000-0000-0000-0000-00000000000a'), 10,
  'an account without a plan has the free limit');

select is(public.grant_plan(' tester@test.local ', 'internal'),
  'Tester@Test.local now has internal',
  'a plan is granted by email, ignoring case and spaces');
select is((select plan from public.workspaces
    where id = '44444444-4444-4444-4444-444444444444'),
  'internal', 'the account''s Bestand gets the plan at once');
select is(pg_temp.limit_as('00000000-0000-0000-0000-00000000000a'), null,
  'the internal plan has no bird limit');

select lives_ok($$ select public.grant_plan('b@test.local', 'sync_s',
    now() + interval '30 days') $$, 'a plan can be granted until a date');
select is(pg_temp.limit_as('00000000-0000-0000-0000-00000000000b'), 50,
  'an account without a Bestand already has its plan''s limit');
insert into public.workspaces (id, owner_id) values
  ('55555555-5555-5555-5555-555555555555',
   '00000000-0000-0000-0000-00000000000b');
select is((select plan from public.workspaces
    where id = '55555555-5555-5555-5555-555555555555'),
  'sync_s', 'a Bestand linked later takes the granted plan');

select lives_ok($$ select public.grant_plan('tester@test.local', 'free') $$,
  'a granted plan can be taken back');
select ok((select deletion_due_at is not null from public.workspaces
    where id = '44444444-4444-4444-4444-444444444444'),
  'taking it back starts the 12-month retention');

select throws_ok($$ select public.grant_plan('nobody@test.local', 'sync_s') $$,
  'P0001', 'no account with the email nobody@test.local',
  'an unknown email is refused');
select ok(not has_function_privilege('authenticated',
    'public.grant_plan(text, text, timestamptz)', 'execute'),
  'signed-in users cannot grant themselves a plan');

select * from finish();
rollback;
