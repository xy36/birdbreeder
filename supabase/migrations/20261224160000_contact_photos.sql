-- A photo per contact.
--
-- The file lives in the bucket `bird-images` next to the bird photos, under
-- the same paths and access rules; the contact only carries its hash.
-- `sync_columns` reads the table, so the new column syncs by itself.

alter table public.contacts add column photo_hash text;

-- The weekly clean-up must not take a contact's photo for an orphan.
create or replace function public.queue_orphaned_bird_images()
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
    and not exists (
      select 1 from public.contacts c
      where c.workspace_id = public.bird_image_workspace(o.name)
        and c.photo_hash = public.bird_image_hash(o.name)
        and (c.deleted is null or c.deleted > now() - interval '30 days'))
  on conflict do nothing;
  get diagnostics queued = row_count;
  return queued;
end;
$$;
