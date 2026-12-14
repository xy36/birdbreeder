-- Package 4.3: the photos of a synced Bestand in Storage.
--
-- Files are content-addressed: `<workspace_id>/<sha256>.jpg` for the
-- original and `<workspace_id>/thumbs/<sha256>.jpg` for the preview (B-22).
-- A file is written once and never changed, so devices that upload the same
-- photo twice end up with one file. Files nobody references any more are
-- queued in `storage_cleanup` and removed by the Edge Function
-- `storage-cleanup`.

insert into storage.buckets (id, name, public, file_size_limit,
  allowed_mime_types)
values ('bird-images', 'bird-images', false, 2 * 1024 * 1024,
  array['image/jpeg'])
on conflict (id) do nothing;

-- The Bestand a photo path belongs to, or null for a path of another shape.
create function public.bird_image_workspace(path text)
returns uuid
language sql
immutable
set search_path = ''
as $$
  select case
    when path ~ '^[0-9a-f-]{36}/(thumbs/)?[0-9a-f]{64}\.jpg$'
      then split_part(path, '/', 1)::uuid
  end;
$$;

-- The photo hash of a path.
create function public.bird_image_hash(path text)
returns text
language sql
immutable
set search_path = ''
as $$
  select substring(path from '([0-9a-f]{64})\.jpg$');
$$;

create function public.can_use_bird_image(path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(public.is_member(public.bird_image_workspace(path)), false);
$$;

revoke execute on function public.can_use_bird_image(text)
  from public, anon;
grant execute on function public.can_use_bird_image(text) to authenticated;

create policy "members upload bird images" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'bird-images'
    and public.can_use_bird_image(name));
create policy "members read bird images" on storage.objects
  for select to authenticated
  using (bucket_id = 'bird-images' and public.can_use_bird_image(name));

-- Orphaned photos -------------------------------------------------------------

-- Queues photo files that no row references any more. A trashed photo keeps
-- its file for the 30 days of the trash (B-16b), and a fresh file gets a day,
-- in case its row is still on its way.
create function public.queue_orphaned_bird_images()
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
  where o.bucket_id = 'bird-images'
    and o.created_at < now() - interval '1 day'
    and not exists (
      select 1 from public.bird_images i
      where i.workspace_id = public.bird_image_workspace(o.name)
        and i.hash = public.bird_image_hash(o.name)
        and (i.deleted is null or i.deleted > now() - interval '30 days'))
  on conflict do nothing;
  get diagnostics queued = row_count;
  return queued;
end;
$$;

select cron.schedule('queue-orphaned-bird-images', '23 3 * * 0',
  'select public.queue_orphaned_bird_images()');

-- Hands the next queued paths to `storage-cleanup`, oldest first.
create function public.next_storage_cleanup(max_rows int)
returns table (bucket text, path text)
language sql
stable
security definer
set search_path = ''
as $$
  select c.bucket, c.path from public.storage_cleanup c
  order by c.queued_at, c.bucket, c.path
  limit greatest(least(max_rows, 1000), 1);
$$;

-- Drops removed paths from the queue.
create function public.storage_cleanup_done(bucket text, paths text[])
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.storage_cleanup c
  where c.bucket = storage_cleanup_done.bucket
    and c.path = any (storage_cleanup_done.paths);
$$;

revoke execute on function public.queue_orphaned_bird_images(),
  public.next_storage_cleanup(int), public.storage_cleanup_done(text, text[])
  from public, anon, authenticated;
grant execute on function public.next_storage_cleanup(int),
  public.storage_cleanup_done(text, text[]) to service_role;

-- Account deletion removes the photos too --------------------------------------

create or replace function public.account_files(user_id uuid)
returns table (bucket text, path text)
language plpgsql
security definer
set search_path = ''
as $$
begin
  return query
  with files as (
    select o.bucket_id::text as bucket, o.name::text as path
    from storage.objects o
    join public.transfers t on t.id::text = split_part(o.name, '/', 1)
    join public.workspaces w on w.id = t.from_workspace
    where o.bucket_id = 'transfers' and w.owner_id = account_files.user_id
    union all
    select o.bucket_id::text, o.name::text
    from storage.objects o
    join public.workspaces w
      on w.id = public.bird_image_workspace(o.name)
    where o.bucket_id = 'bird-images' and w.owner_id = account_files.user_id
  ), queued as (
    insert into public.storage_cleanup (bucket, path)
    select f.bucket, f.path from files f
    on conflict do nothing
  )
  select f.bucket, f.path from files f;
end;
$$;
