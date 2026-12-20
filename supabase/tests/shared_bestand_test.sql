-- Shared Bestände (issue #133): invitations, members, roles and the own
-- Bestand staying the own one.
begin;
create extension if not exists pgtap with schema extensions;
select plan(20);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-0000000000e1', 'owner@test.local'),
  ('00000000-0000-0000-0000-0000000000e2', 'member@test.local'),
  ('00000000-0000-0000-0000-0000000000e3', 'other@test.local');

create function pg_temp.act_as(who text) returns void language sql as $$
  select set_config('request.jwt.claims', json_build_object('sub',
    '00000000-0000-0000-0000-0000000000e' || who,
    'role', 'authenticated')::text, true);
  set local role authenticated;
$$;

create temporary table invites (n int, code text);
grant all on invites to authenticated;

select pg_temp.act_as('1');
select public.ensure_my_workspace('41111111-1111-1111-1111-111111111111');
select public.my_contact_code('Olga', 'O-1');
insert into invites select 1, public.create_workspace_invite(
  '41111111-1111-1111-1111-111111111111')->>'code';
insert into invites select 2, public.create_workspace_invite(
  '41111111-1111-1111-1111-111111111111')->>'code';
select is(length((select code from invites where n = 2)), 10,
  'an invitation code has ten characters');
select throws_ok(format($$ select public.accept_workspace_invite(%L) $$,
  (select code from invites where n = 2)), 'P0001', null,
  'the owner cannot join the own Bestand');
reset role;

select pg_temp.act_as('2');
select public.ensure_my_workspace('42222222-2222-2222-2222-222222222222');
select throws_ok(format($$ select public.accept_workspace_invite(%L) $$,
  (select code from invites where n = 1)), 'P0002', null,
  'a new code replaces the older one');
select throws_ok($$ select public.create_workspace_invite(
  '41111111-1111-1111-1111-111111111111') $$, '42501', null,
  'someone else cannot invite');
select is(public.accept_workspace_invite(
    lower((select code from invites where n = 2))) ->> 'role', 'member',
  'joining makes the account a member, any case accepted');
select is(public.accept_workspace_invite(
    (select code from invites where n = 2)) ->> 'owner_name', 'Olga',
  'joining again is harmless and shows the owner');
select is(public.get_my_workspace() ->> 'id',
  '42222222-2222-2222-2222-222222222222',
  'the own Bestand stays the own one');
select is(jsonb_array_length(public.list_my_workspaces()), 2,
  'both Bestände are listed');
select is(public.list_my_workspaces() -> 0 ->> 'role', 'owner',
  'the own one first');
select is(public.get_workspace('41111111-1111-1111-1111-111111111111')
  ->> 'member_count', '2', 'the shared one has two members');
select ok(public.is_member('41111111-1111-1111-1111-111111111111'),
  'the member may sync the shared Bestand');
select throws_ok($$ select public.remove_workspace_member(
  '41111111-1111-1111-1111-111111111111',
  '00000000-0000-0000-0000-0000000000e1') $$, '42501', null,
  'a member cannot remove anyone');
reset role;

select pg_temp.act_as('3');
select throws_ok(format($$ select public.accept_workspace_invite(%L) $$,
  (select code from invites where n = 2)), 'P0001', null,
  'a used invitation is closed');
select is(public.get_workspace('41111111-1111-1111-1111-111111111111'), null,
  'outsiders see nothing');
select throws_ok($$ select public.list_workspace_members(
  '41111111-1111-1111-1111-111111111111') $$, '42501', null,
  'outsiders cannot list the members');
reset role;

select pg_temp.act_as('1');
select is(public.list_workspace_members(
    '41111111-1111-1111-1111-111111111111') -> 1 ->> 'role', 'member',
  'the owner sees the member');
select throws_ok($$ select public.leave_workspace(
  '41111111-1111-1111-1111-111111111111') $$, 'P0001', null,
  'the owner cannot leave');
select public.remove_workspace_member('41111111-1111-1111-1111-111111111111',
  '00000000-0000-0000-0000-0000000000e1');
select is(jsonb_array_length(public.list_workspace_members(
  '41111111-1111-1111-1111-111111111111')), 2,
  'removing the owner does nothing');
select public.remove_workspace_member('41111111-1111-1111-1111-111111111111',
  '00000000-0000-0000-0000-0000000000e2');
select is(jsonb_array_length(public.list_workspace_members(
  '41111111-1111-1111-1111-111111111111')), 1,
  'the owner removes a member');
reset role;

select pg_temp.act_as('3');
select public.ensure_my_workspace('43333333-3333-3333-3333-333333333333');
reset role;
insert into public.workspace_members (workspace_id, user_id, role) values
  ('41111111-1111-1111-1111-111111111111',
   '00000000-0000-0000-0000-0000000000e3', 'member');
select pg_temp.act_as('3');
select public.leave_workspace('41111111-1111-1111-1111-111111111111');
select is(jsonb_array_length(public.list_my_workspaces()), 1,
  'a member can leave');
reset role;

select * from finish();
rollback;
