-- Package 4.7: the scheduled jobs, run with timestamps moved into the past.
begin;
create extension if not exists pgtap with schema extensions;
select plan(26);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test.local');
insert into public.workspaces (id, owner_id) values
  ('44444444-4444-4444-4444-444444444444',
   '00000000-0000-0000-0000-00000000000a');
insert into public.workspace_members (workspace_id, user_id) values
  ('44444444-4444-4444-4444-444444444444',
   '00000000-0000-0000-0000-00000000000a');

create function pg_temp.ws() returns public.workspaces language sql as $$
  select * from public.workspaces
  where id = '44444444-4444-4444-4444-444444444444';
$$;

-- Plan end ------------------------------------------------------------------

update public.workspaces
set plan = 'sync_s', plan_expires_at = now() + interval '1 day'
where id = '44444444-4444-4444-4444-444444444444';
select is(public.end_expired_plans(), 0, 'a running plan stays');

update public.workspaces set plan_expires_at = now() - interval '1 hour'
where id = '44444444-4444-4444-4444-444444444444';
select is(public.end_expired_plans(), 1, 'an expired plan ends');
select is((pg_temp.ws()).plan, 'free', 'and falls back to free');
select is((pg_temp.ws()).deletion_due_at, null,
  'the Bestand stays: the free plan goes on (B-97)');
select is(public.end_expired_plans(), 0, 'running the job twice changes nothing');

update public.workspaces set deletion_due_at = now() + interval '1 year'
where id = '44444444-4444-4444-4444-444444444444';
update public.workspaces set plan = 'sync_m'
where id = '44444444-4444-4444-4444-444444444444';
select is((pg_temp.ws()).deletion_due_at, null,
  'buying a plan again cancels the deletion');

-- Reminders -----------------------------------------------------------------

update public.workspaces
set plan = 'free', deletion_due_at = now() + interval '40 days'
where id = '44444444-4444-4444-4444-444444444444';
select is(public.queue_deletion_reminders(), 0, 'no mail 40 days ahead');

update public.workspaces set deletion_due_at = now() + interval '20 days'
where id = '44444444-4444-4444-4444-444444444444';
select is(public.queue_deletion_reminders(), 1, '30 days ahead: one mail');
select is(public.queue_deletion_reminders(), 0, 'and only once');

update public.workspaces set deletion_due_at = now() + interval '5 days'
where id = '44444444-4444-4444-4444-444444444444';
select is(public.queue_deletion_reminders(), 1, '7 days ahead: one more');
select is(
  (select array_agg(kind order by kind) from public.mail_outbox),
  array['deletion_30d', 'deletion_7d'], 'both reminders are queued');

-- Deleting a due Bestand ----------------------------------------------------

insert into public.birds (workspace_id, id) values
  ('44444444-4444-4444-4444-444444444444', 'b1');
insert into storage.objects (bucket_id, name) values
  ('bird-images',
   '44444444-4444-4444-4444-444444444444/'
   || repeat('a', 64) || '.jpg');
select is(public.delete_due_workspaces(), 0, 'a Bestand not yet due stays');

update public.workspaces set deletion_due_at = now() - interval '1 minute'
where id = '44444444-4444-4444-4444-444444444444';
select is(public.delete_due_workspaces(), 1, 'a due Bestand is deleted');
select is((select count(*)::int from public.birds where id = 'b1'), 0,
  'with its records');
select is(
  (select count(*)::int from public.storage_cleanup
   where bucket = 'bird-images'
     and path like '44444444-4444-4444-4444-444444444444/%'),
  1, 'its photos are queued for the storage cleanup');

-- Old trash and rate limits ---------------------------------------------------

insert into public.workspaces (id, owner_id) values
  ('55555555-5555-5555-5555-555555555555',
   '00000000-0000-0000-0000-00000000000a');
insert into public.birds (workspace_id, id, deleted) values
  ('55555555-5555-5555-5555-555555555555', 'old', now() - interval '91 days'),
  ('55555555-5555-5555-5555-555555555555', 'recent', now() - interval '5 days'),
  ('55555555-5555-5555-5555-555555555555', 'live', null);
select is(public.purge_old_deletions(), 1,
  'only records 90 days in the trash go');
select is(
  (select array_agg(id order by id) from public.birds
   where workspace_id = '55555555-5555-5555-5555-555555555555'),
  array['live', 'recent'], 'recent deletions stay for offline devices');

insert into public.rate_limits (key, window_start, count) values
  ('old', now() - interval '2 days', 3), ('new', now(), 1);
select is(public.clear_rate_limits(), 1, 'old rate-limit windows go');

-- Files of accepted transfers ----------------------------------------------

insert into public.transfers (id, code, from_workspace, created_by, bird_id,
  status, accepted_by, accepted_via, accepted_at, expires_at)
select id, code, '55555555-5555-5555-5555-555555555555',
  '00000000-0000-0000-0000-00000000000a', 'live', 'accepted',
  '00000000-0000-0000-0000-00000000000a', 'app', accepted_at, now()
from (values
  ('66666666-6666-6666-6666-666666666666'::uuid, 'OLDTRANSFR',
   now() - interval '31 days'),
  ('77777777-7777-7777-7777-777777777777'::uuid, 'NEWTRANSFR',
   now() - interval '29 days')) as v (id, code, accepted_at);
insert into storage.objects (bucket_id, name) values
  ('transfers', '66666666-6666-6666-6666-666666666666/package.bbpass.zip'),
  ('transfers', '77777777-7777-7777-7777-777777777777/package.bbpass.zip');
select is(public.queue_accepted_transfer_files(), 1,
  'files go 30 days after the transfer was accepted');
select is(
  (select array_agg(path) from public.storage_cleanup
   where bucket = 'transfers'),
  array['66666666-6666-6666-6666-666666666666/package.bbpass.zip'],
  'only those of the old transfer');
select is(
  (select count(*)::int from public.transfers
   where id = '66666666-6666-6666-6666-666666666666'),
  1, 'the entry stays for the seller');
select set_config('request.jwt.claims',
  '{"sub": "00000000-0000-0000-0000-00000000000a"}', true);
select is(
  (select jsonb_agg(t ->> 'code')
   from jsonb_array_elements(public.list_received_transfers()) t),
  '["NEWTRANSFR"]', 'the buyer sees what can still be imported');

select is(public.call_storage_cleanup(), false,
  'without vault secrets the cleanup call does nothing');

select vault.create_secret('http://region.test.local', 'project_url');
select vault.create_secret('test', 'service_role_key');
select is(public.call_storage_cleanup(), true,
  'with vault secrets the cleanup is called');
select is(
  (select headers ->> 'x-region' from net.http_request_queue
   where url = 'http://region.test.local/functions/v1/storage-cleanup'),
  'eu-central-1', 'the cleanup runs in Frankfurt');

select is(
  (select count(*)::int from cron.job where jobname in (
    'end-expired-plans', 'queue-deletion-reminders', 'delete-due-workspaces',
    'purge-old-deletions', 'clear-rate-limits', 'call-storage-cleanup',
    'queue-orphaned-bird-images', 'expire-transfers',
    'queue-accepted-transfer-files')),
  9, 'every job is scheduled');

select * from finish();
rollback;
