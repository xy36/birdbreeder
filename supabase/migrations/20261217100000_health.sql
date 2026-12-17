-- Package 4.8: health checks behind the alarms (chapter 07, "Alarme").
--
-- health_report() collects the server's state as counts only, so the public
-- `health` function can show it without revealing any user data. A check is
-- not ok when something needs the owner: a scheduled job failed, a queue no
-- longer drains, or the database or file storage nears the plan's size.

-- The sizes the plan allows. Defaults are Supabase's Free plan; update the
-- row when a project changes plan (see docs/runbook.md).
insert into public.app_config (key, value)
values ('health_limits', jsonb_build_object(
  'database_bytes', 500 * 1024 * 1024,
  'storage_bytes', 1024 * 1024 * 1024,
  'warn_ratio', 0.8
))
on conflict (key) do nothing;

create function public.health_report(
  lookback interval default interval '6 hours 5 minutes'
)
returns jsonb
language plpgsql
volatile
security definer
set search_path = ''
as $$
declare
  limits jsonb := coalesce(
    (select value from public.app_config where key = 'health_limits'),
    '{}'::jsonb
  );
  ratio numeric := coalesce((limits ->> 'warn_ratio')::numeric, 0.8);
  failed_jobs bigint;
  cleanup_backlog bigint;
  mail_backlog bigint;
  database_bytes bigint;
  storage_bytes bigint;
  checks jsonb;
begin
  select count(*) into failed_jobs
  from cron.job_run_details
  where status = 'failed' and start_time > now() - lookback;

  select count(*) into cleanup_backlog
  from public.storage_cleanup
  where queued_at < now() - interval '1 day';

  select count(*) into mail_backlog
  from public.mail_outbox
  where sent_at is null and created_at < now() - interval '1 day';

  database_bytes := pg_database_size(current_database());

  select coalesce(sum((metadata ->> 'size')::bigint), 0) into storage_bytes
  from storage.objects;

  checks := jsonb_build_array(
    jsonb_build_object('name', 'failed_jobs', 'value', failed_jobs,
      'limit', 0, 'ok', failed_jobs = 0),
    jsonb_build_object('name', 'storage_cleanup_backlog',
      'value', cleanup_backlog, 'limit', 0, 'ok', cleanup_backlog = 0),
    jsonb_build_object('name', 'mail_backlog', 'value', mail_backlog,
      'limit', 0, 'ok', mail_backlog = 0),
    public.health_size_check('database_bytes', database_bytes,
      (limits ->> 'database_bytes')::bigint, ratio),
    public.health_size_check('storage_bytes', storage_bytes,
      (limits ->> 'storage_bytes')::bigint, ratio)
  );

  return jsonb_build_object(
    'ok', not exists (
      select 1 from jsonb_array_elements(checks) c
      where not (c ->> 'ok')::boolean
    ),
    'checks', checks
  );
end;
$$;

-- One size check: ok while [used] stays below [ratio] of [allowed]. Without
-- a configured limit the check reports the size and stays ok.
create function public.health_size_check(
  name text, used bigint, allowed bigint, ratio numeric
)
returns jsonb
language sql
immutable
set search_path = ''
as $$
  select jsonb_build_object(
    'name', name,
    'value', used,
    'limit', allowed,
    'ok', allowed is null or used < allowed * ratio
  );
$$;

revoke execute on function public.health_report(interval),
  public.health_size_check(text, bigint, bigint, numeric)
  from public, anon, authenticated;
grant execute on function public.health_report(interval) to service_role;
