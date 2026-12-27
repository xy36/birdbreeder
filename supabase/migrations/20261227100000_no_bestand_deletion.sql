-- A Bestand stays when a subscription ends (B-97), so the nightly jobs that
-- announced and ran its deletion go: a stray deletion_due_at must never cost
-- anyone their data.

select cron.unschedule('queue-deletion-reminders');
select cron.unschedule('delete-due-workspaces');

drop function public.queue_deletion_reminders();
drop function public.delete_due_workspaces();
