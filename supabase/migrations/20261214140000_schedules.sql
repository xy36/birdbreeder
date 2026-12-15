-- Package 4.7: the daily and hourly jobs (B-05, B-16b, B-65). Each job is a
-- plain SQL function, so pgTAP can run it with timestamps moved into the
-- past; pg_cron only calls them.

create extension if not exists pg_net with schema extensions;

-- Mails the server owes users. `send-mail` (with the mail provider, later)
-- sends what has no `sent_at` yet; the unique key keeps a job that runs
-- twice from queueing a mail twice.
create table public.mail_outbox (
  id bigint generated always as identity primary key,
  user_id uuid not null references auth.users on delete cascade,
  kind text not null,
  ref text not null,
  payload jsonb not null default '{}',
  created_at timestamptz not null default now(),
  sent_at timestamptz,
  unique (user_id, kind, ref)
);
alter table public.mail_outbox enable row level security;
revoke all on public.mail_outbox from anon, authenticated;

-- A plan that ran out falls back to free; the server Bestand is kept for 12
-- months and then deleted (B-05). Returns how many plans ended.
create function public.end_expired_plans()
returns int
language sql
security definer
set search_path = ''
as $$
  with ended as (
    update public.workspaces w
    set plan = 'free',
        deletion_due_at = coalesce(w.deletion_due_at,
          now() + interval '12 months')
    where w.plan not in ('free', 'internal')
      and w.plan_expires_at < now()
    returning 1)
  select count(*)::int from ended;
$$;

-- A new paid plan keeps the Bestand: buying again cancels the deletion.
create or replace function public.plan_changed()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.plan not in ('free') and new.deletion_due_at is not null then
    update public.workspaces set deletion_due_at = null where id = new.id;
  end if;
  perform public.refresh_over_limit(new.id);
  return null;
end;
$$;

-- Queues the reminders 30 and 7 days before a Bestand is deleted; returns
-- how many were queued.
create function public.queue_deletion_reminders()
returns int
language sql
security definer
set search_path = ''
as $$
  with due as (
    select w.id, w.owner_id, w.deletion_due_at, r.kind
    from public.workspaces w
    cross join (values ('deletion_30d', 30), ('deletion_7d', 7)) r(kind, days)
    where w.deletion_due_at is not null
      and w.deletion_due_at > now()
      and w.deletion_due_at <= now() + make_interval(days => r.days)
      -- The 30-day mail is pointless once the 7-day one is due.
      and not (r.kind = 'deletion_30d'
        and w.deletion_due_at <= now() + interval '7 days')
  ), queued as (
    insert into public.mail_outbox (user_id, kind, ref, payload)
    select d.owner_id, d.kind, d.id::text || '@' || d.deletion_due_at::date,
      jsonb_build_object('workspace_id', d.id,
        'deletion_due_at', d.deletion_due_at)
    from due d
    on conflict do nothing
    returning 1)
  select count(*)::int from queued;
$$;

-- Deletes Bestände whose 12 months are over: their photos go to the storage
-- cleanup, the rows go with the workspace. Returns how many were deleted.
create function public.delete_due_workspaces()
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  deleted int;
begin
  insert into public.storage_cleanup (bucket, path)
  select o.bucket_id, o.name
  from storage.objects o
  join public.workspaces w
    on w.id = public.bird_image_workspace(o.name)
  where o.bucket_id = 'bird-images' and w.deletion_due_at < now()
  union all
  select o.bucket_id, o.name
  from storage.objects o
  join public.transfers t on t.id::text = split_part(o.name, '/', 1)
  join public.workspaces w on w.id = t.from_workspace
  where o.bucket_id = 'transfers' and w.deletion_due_at < now()
  on conflict do nothing;

  with gone as (
    delete from public.workspaces w where w.deletion_due_at < now()
    returning 1)
  select count(*)::int into deleted from gone;
  return deleted;
end;
$$;

-- Removes records that have been in the trash for 90 days: devices learn of
-- a deletion through its mark, so it stays that long (B-16b). Returns how
-- many rows went.
create function public.purge_old_deletions()
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  tbl text;
  removed int;
  total int := 0;
begin
  for tbl in select unnest(public.synced_tables()) loop
    execute format(
      'delete from public.%I where deleted < now() - interval ''90 days''',
      tbl);
    get diagnostics removed = row_count;
    total := total + removed;
  end loop;
  return total;
end;
$$;

-- Forgets rate-limit windows older than a day.
create function public.clear_rate_limits()
returns int
language sql
security definer
set search_path = ''
as $$
  with cleared as (
    delete from public.rate_limits
    where window_start < now() - interval '1 day'
    returning 1)
  select count(*)::int from cleared;
$$;

-- Calls `storage-cleanup` when something is queued. Needs the vault
-- secrets `project_url` and `service_role_key`; without them (local
-- development) it does nothing.
create function public.call_storage_cleanup()
returns boolean
language plpgsql
security definer
set search_path = ''
as $$
declare
  base text;
  secret text;
begin
  if not exists (select 1 from public.storage_cleanup) then
    return false;
  end if;
  select decrypted_secret into base from vault.decrypted_secrets
  where name = 'project_url';
  select decrypted_secret into secret from vault.decrypted_secrets
  where name = 'service_role_key';
  if base is null or secret is null then
    return false;
  end if;
  perform net.http_post(
    url := base || '/functions/v1/storage-cleanup',
    headers := jsonb_build_object('Authorization', 'Bearer ' || secret),
    timeout_milliseconds := 60000);
  return true;
end;
$$;

revoke execute on function public.end_expired_plans(),
  public.queue_deletion_reminders(), public.delete_due_workspaces(),
  public.purge_old_deletions(), public.clear_rate_limits(),
  public.call_storage_cleanup()
  from public, anon, authenticated;

select cron.schedule('end-expired-plans', '17 2 * * *',
  'select public.end_expired_plans()');
select cron.schedule('queue-deletion-reminders', '27 2 * * *',
  'select public.queue_deletion_reminders()');
select cron.schedule('delete-due-workspaces', '37 3 * * *',
  'select public.delete_due_workspaces()');
select cron.schedule('purge-old-deletions', '47 3 * * *',
  'select public.purge_old_deletions()');
select cron.schedule('clear-rate-limits', '57 3 * * *',
  'select public.clear_rate_limits()');
select cron.schedule('call-storage-cleanup', '13 * * * *',
  'select public.call_storage_cleanup()');
