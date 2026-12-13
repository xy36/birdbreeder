-- Deleting an account: which files `account_files` finds and what the
-- cascade from auth.users removes.
begin;
select plan(9);

insert into auth.users (id, email)
values ('00000000-0000-0000-0000-0000000000d1', 'leaving@example.com'),
       ('00000000-0000-0000-0000-0000000000d2', 'staying@example.com');

insert into public.workspaces (id, owner_id)
values ('00000000-0000-0000-0000-00000000aa01',
        '00000000-0000-0000-0000-0000000000d1'),
       ('00000000-0000-0000-0000-00000000aa02',
        '00000000-0000-0000-0000-0000000000d2');

insert into public.transfers (id, from_workspace, created_by, code, bird_id,
  expires_at, status, accepted_by)
values ('00000000-0000-0000-0000-00000000cc01',
        '00000000-0000-0000-0000-00000000aa01',
        '00000000-0000-0000-0000-0000000000d1', 'LEAVE00001', 'b1',
        now() + interval '7 days', 'accepted',
        '00000000-0000-0000-0000-0000000000d2'),
       ('00000000-0000-0000-0000-00000000cc02',
        '00000000-0000-0000-0000-00000000aa02',
        '00000000-0000-0000-0000-0000000000d2', 'STAY000001', 'b2',
        now() + interval '7 days', 'open', null);

insert into storage.objects (bucket_id, name)
values ('transfers', '00000000-0000-0000-0000-00000000cc01/package.bbpass.zip'),
       ('transfers', '00000000-0000-0000-0000-00000000cc01/preview.jpg'),
       ('transfers', '00000000-0000-0000-0000-00000000cc02/package.bbpass.zip');

select is(
  (select count(*)::int
   from public.account_files('00000000-0000-0000-0000-0000000000d1')),
  2, 'finds the files of the leaving user''s transfers');
select is(
  (select count(*)::int from public.storage_cleanup
   where path like '00000000-0000-0000-0000-00000000cc01/%'),
  2, 'queues them for cleanup');
select is(
  (select count(*)::int from public.storage_cleanup
   where path like '00000000-0000-0000-0000-00000000cc02/%'),
  0, 'leaves other users'' files alone');
select lives_ok(
  $$select * from public.account_files('00000000-0000-0000-0000-0000000000d1')$$,
  'a second call does not fail on the queued rows');

delete from auth.users where id = '00000000-0000-0000-0000-0000000000d1';

select is(
  (select count(*)::int from public.workspaces
   where id = '00000000-0000-0000-0000-00000000aa01'),
  0, 'the workspace goes with the user');
select is(
  (select count(*)::int from public.profiles
   where user_id = '00000000-0000-0000-0000-0000000000d1'),
  0, 'the profile goes with the user');
select is(
  (select count(*)::int from public.transfers
   where id = '00000000-0000-0000-0000-00000000cc01'),
  0, 'the leaving user''s transfers go too');
select is(
  (select count(*)::int from public.workspaces
   where id = '00000000-0000-0000-0000-00000000aa02'),
  1, 'the other user keeps their workspace');

set local role authenticated;
select throws_ok(
  $$select * from public.account_files('00000000-0000-0000-0000-0000000000d2')$$,
  '42501', null, 'signed-in users cannot call account_files');
reset role;

select * from finish();
rollback;
