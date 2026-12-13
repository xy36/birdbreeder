-- Package 3.3: delete an account with all of its server data.
--
-- The Edge Function `account-delete` calls `account_files` with the service
-- role, removes the returned storage objects and then deletes the auth user.
-- Deleting the user cascades to the profile, the devices, the workspaces and
-- every business row; transfers to other users lose only `accepted_by`.

-- Storage objects that belong to [user_id]'s workspaces. They are also
-- queued in `storage_cleanup`, so a failed removal is retried later instead
-- of leaving orphaned files once the user row is gone.
create function public.account_files(user_id uuid)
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
  ), queued as (
    insert into public.storage_cleanup (bucket, path)
    select f.bucket, f.path from files f
    on conflict do nothing
  )
  select f.bucket, f.path from files f;
end;
$$;

revoke execute on function public.account_files(uuid)
  from public, anon, authenticated;
grant execute on function public.account_files(uuid) to service_role;
