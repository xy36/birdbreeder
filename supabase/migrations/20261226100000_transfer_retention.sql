-- Forgets the files of accepted transfers 30 days after the buyer took them.
-- The entry itself stays: the seller's app needs it to mark the bird as sold.

-- Queues the files of long accepted transfers for the storage cleanup and
-- returns how many. Only files that still exist, so a second run adds none.
create function public.queue_accepted_transfer_files()
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  queued int;
begin
  insert into public.storage_cleanup (bucket, path)
  select o.bucket_id, o.name
  from storage.objects o
  join public.transfers t on t.id::text = split_part(o.name, '/', 1)
  where o.bucket_id = 'transfers' and t.status = 'accepted'
    and t.accepted_at < now() - interval '30 days'
  on conflict do nothing;
  get diagnostics queued = row_count;
  return queued;
end;
$$;

revoke execute on function public.queue_accepted_transfer_files()
  from public, anon, authenticated;

select cron.schedule('queue-accepted-transfer-files', '7 4 * * *',
  'select public.queue_accepted_transfer_files()');

-- Received transfers whose package can still be imported again.
create or replace function public.list_received_transfers()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_agg(public.transfer_json(t)
    order by t.accepted_at desc), '[]')
  from public.transfers t
  where t.accepted_by = auth.uid() and t.status = 'accepted'
    and t.accepted_via = 'app'
    and t.accepted_at >= now() - interval '30 days';
$$;
