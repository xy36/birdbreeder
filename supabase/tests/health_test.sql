-- Package 4.8: the health report behind the alarms.
begin;
create extension if not exists pgtap with schema extensions;
select plan(11);

create function pg_temp.check_of(report jsonb, check_name text)
returns jsonb language sql as $$
  select c from jsonb_array_elements(report -> 'checks') c
  where c ->> 'name' = check_name;
$$;

-- A clean slate: no failed jobs, nothing queued.
delete from cron.job_run_details;
delete from public.storage_cleanup;
delete from public.mail_outbox;

select is((public.health_report() ->> 'ok')::boolean, true,
  'a server with nothing pending is healthy');
select is(jsonb_array_length(public.health_report() -> 'checks'), 5,
  'the report lists every check');

insert into cron.job_run_details (jobid, runid, status, start_time)
values (1, 999001, 'failed', now() - interval '1 hour');
select is((pg_temp.check_of(public.health_report(), 'failed_jobs')
    ->> 'value')::int, 1, 'a recently failed job is counted');
select is((public.health_report() ->> 'ok')::boolean, false,
  'a failed job raises the alarm');
select is((public.health_report(interval '30 minutes') ->> 'ok')::boolean,
  true, 'failures before the look-back window are ignored');
delete from cron.job_run_details;

insert into public.storage_cleanup (bucket, path, queued_at) values
  ('bird-images', 'fresh.jpg', now()),
  ('bird-images', 'stuck.jpg', now() - interval '2 days');
select is((pg_temp.check_of(public.health_report(), 'storage_cleanup_backlog')
    ->> 'value')::int, 1, 'only files stuck for over a day count');
delete from public.storage_cleanup;

insert into auth.users (id, email)
values ('00000000-0000-0000-0000-0000000000c1', 'h@test.local');
insert into public.mail_outbox (user_id, kind, ref, created_at)
values ('00000000-0000-0000-0000-0000000000c1', 'deletion_reminder', 'x',
  now() - interval '2 days');
select is((pg_temp.check_of(public.health_report(), 'mail_backlog')
    ->> 'ok')::boolean, false, 'an unsent mail older than a day is an alarm');
delete from public.mail_outbox;

update public.app_config
set value = jsonb_set(value, '{database_bytes}', '1')
where key = 'health_limits';
select is((pg_temp.check_of(public.health_report(), 'database_bytes')
    ->> 'ok')::boolean, false, 'a database near its limit is an alarm');

select is((public.health_size_check('x', 79, 100, 0.8) ->> 'ok')::boolean,
  true, 'below the warning share is ok');
select is((public.health_size_check('x', 5, null, 0.8) ->> 'ok')::boolean,
  true, 'without a configured limit the size is only reported');

set local role authenticated;
select throws_ok($$ select public.health_report() $$, '42501', null,
  'signed-in users cannot read the report');
reset role;

select * from finish();
rollback;
