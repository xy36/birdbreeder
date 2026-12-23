-- Runs `storage-cleanup` in Frankfurt like the database (B-14). Without the
-- header Supabase picks a region near the caller.
create or replace function public.call_storage_cleanup()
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
    headers := jsonb_build_object(
      'Authorization', 'Bearer ' || secret,
      'x-region', 'eu-central-1'),
    timeout_milliseconds := 60000);
  return true;
end;
$$;
