-- Transfers of a bird to another breeder (package 3.4, chapter 02 and 04).
--
-- The seller's app computes the preview and uploads the package to the
-- storage bucket `transfers`; the server never opens it (B-39a). The buyer
-- accepts with the code and imports the package locally.

create extension if not exists pg_cron;

create table public.transfers (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  from_workspace uuid not null references public.workspaces on delete cascade,
  created_by uuid not null references auth.users on delete cascade,
  bird_id text not null,
  options jsonb not null default '{}',
  price numeric,
  currency text,
  preview jsonb not null default '{}',
  status text not null default 'open'
    check (status in ('open', 'accepted', 'revoked', 'expired')),
  accepted_by uuid references auth.users on delete set null,
  accepted_via text check (accepted_via in ('app', 'file')),
  buyer_profile jsonb,
  expires_at timestamptz not null,
  created_at timestamptz not null default now(),
  accepted_at timestamptz,
  seller_ack_at timestamptz
);

create index transfers_open on public.transfers (from_workspace)
  where status = 'open';
create index transfers_creator on public.transfers (created_by, created_at);

-- A code of ten characters from an alphabet without look-alikes
-- (no 0/O, 1/I/L, U).
create function public.new_transfer_code()
returns text
language sql
volatile
set search_path = ''
as $$
  select string_agg(
    substr('ABCDEFGHJKMNPQRSTVWXYZ23456789',
      1 + get_byte(b, i) % 30, 1), '')
  from extensions.gen_random_bytes(10) b, generate_series(0, 9) i;
$$;

-- The Bestand of the signed-in user, or an error before the first link.
create function public.my_workspace_id()
returns uuid
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  ws uuid;
begin
  if auth.uid() is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  select m.workspace_id into ws
  from public.workspace_members m
  join public.workspaces w on w.id = m.workspace_id
  where m.user_id = auth.uid()
  order by w.created_at
  limit 1;
  if ws is null then
    raise exception 'no Bestand linked' using errcode = 'P0002';
  end if;
  return ws;
end;
$$;

-- Columns a transfer shows to its seller and buyer.
create function public.transfer_json(t public.transfers)
returns jsonb
language sql
stable
set search_path = ''
as $$
  select jsonb_build_object(
    'id', t.id, 'code', t.code, 'bird_id', t.bird_id,
    'options', t.options, 'price', t.price, 'currency', t.currency,
    'preview', t.preview, 'status', t.status,
    'accepted_via', t.accepted_via, 'buyer_profile', t.buyer_profile,
    'expires_at', t.expires_at, 'created_at', t.created_at,
    'accepted_at', t.accepted_at, 'seller_ack_at', t.seller_ack_at,
    'package_path', t.id || '/package.bbpass.zip',
    'preview_path', t.id || '/preview.jpg');
$$;

-- Opens a transfer of [bird_id] for seven days. The app then uploads the
-- package and the preview photo to the returned paths.
create function public.create_transfer(
  bird_id text,
  options jsonb,
  price numeric,
  currency text,
  preview jsonb
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  ws uuid := public.my_workspace_id();
  created public.transfers;
begin
  if not public.check_rate_limit('create_transfer:' || auth.uid(), 20,
      '1 hour') then
    raise exception 'too many transfers' using errcode = 'P0001',
      hint = 'rate_limited';
  end if;
  if (select count(*) from public.transfers t
      where t.from_workspace = ws and t.status = 'open') >= 50 then
    raise exception 'too many open transfers' using errcode = 'P0001',
      hint = 'too_many_open';
  end if;
  insert into public.transfers (code, from_workspace, created_by, bird_id,
    options, price, currency, preview, expires_at)
  values (public.new_transfer_code(), ws, auth.uid(),
    create_transfer.bird_id, coalesce(options, '{}'), price, currency,
    coalesce(preview, '{}'), now() + interval '7 days')
  returning * into created;
  return public.transfer_json(created);
end;
$$;

-- Queues the stored files of transfer [id] for deletion.
create function public.queue_transfer_files(id uuid)
returns void
language sql
security definer
set search_path = ''
as $$
  insert into public.storage_cleanup (bucket, path)
  values ('transfers', id || '/package.bbpass.zip'),
         ('transfers', id || '/preview.jpg')
  on conflict do nothing;
$$;

-- Withdraws an open transfer of the signed-in seller.
create function public.revoke_transfer(id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.transfers t set status = 'revoked'
  where t.id = revoke_transfer.id and t.created_by = auth.uid()
    and t.status = 'open';
  if not found then
    raise exception 'no open transfer of yours' using errcode = 'P0002';
  end if;
  perform public.queue_transfer_files(revoke_transfer.id);
end;
$$;

-- Accepts the transfer with [code] for the signed-in buyer. [buyer_profile]
-- is name and breeder number when the buyer agreed to share them (B-38c).
-- Accepting again returns the same transfer, so a retry after a lost
-- answer is harmless.
create function public.accept_transfer(code text, buyer_profile jsonb)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  me uuid := auth.uid();
  found_transfer public.transfers;
begin
  if me is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  if not public.check_rate_limit('accept_transfer:' || me, 30, '1 hour') then
    raise exception 'too many attempts' using errcode = 'P0001',
      hint = 'rate_limited';
  end if;
  select * into found_transfer from public.transfers t
  where t.code = upper(replace(accept_transfer.code, '-', ''))
  for update;
  if found_transfer.id is null then
    raise exception 'unknown code' using errcode = 'P0002',
      hint = 'unknown';
  end if;
  if found_transfer.status = 'accepted'
     and found_transfer.accepted_by = me then
    return public.transfer_json(found_transfer);
  end if;
  if public.is_member(found_transfer.from_workspace) then
    raise exception 'own transfer' using errcode = 'P0001', hint = 'own';
  end if;
  if found_transfer.status <> 'open' or found_transfer.expires_at <= now()
  then
    raise exception 'transfer is %', found_transfer.status
      using errcode = 'P0001', hint = 'not_open';
  end if;
  update public.transfers t
  set status = 'accepted', accepted_by = me, accepted_via = 'app',
      accepted_at = now(), buyer_profile = accept_transfer.buyer_profile
  where t.id = found_transfer.id
  returning * into found_transfer;
  return public.transfer_json(found_transfer);
end;
$$;

-- The signed-in seller's open and accepted transfers, newest first.
create function public.list_my_transfers()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_agg(public.transfer_json(t)
    order by t.created_at desc), '[]')
  from public.transfers t
  where t.created_by = auth.uid() and t.status in ('open', 'accepted');
$$;

-- Notes that the seller's app marked the bird as sold (B-38a).
create function public.ack_transfer(id uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  update public.transfers t
  set seller_ack_at = coalesce(t.seller_ack_at, now())
  where t.id = ack_transfer.id and t.created_by = auth.uid()
    and t.status = 'accepted';
  if not found then
    raise exception 'no accepted transfer of yours' using errcode = 'P0002';
  end if;
end;
$$;

-- What the public page `/t/<code>` may show, for the Edge Function
-- `transfer-public` (service role only). With [download] the transfer counts
-- as accepted by file (B-35). Null for unknown, closed or expired codes.
create function public.public_transfer(code text, download boolean)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  found_transfer public.transfers;
begin
  select * into found_transfer from public.transfers t
  where t.code = upper(replace(public_transfer.code, '-', ''))
    and t.status = 'open' and t.expires_at > now()
  for update;
  if found_transfer.id is null then
    return null;
  end if;
  if download then
    update public.transfers t
    set status = 'accepted', accepted_via = 'file', accepted_at = now()
    where t.id = found_transfer.id;
  end if;
  return jsonb_build_object(
    'preview', found_transfer.preview,
    'price', found_transfer.price,
    'currency', found_transfer.currency,
    'expires_at', found_transfer.expires_at,
    'package_path', found_transfer.id || '/package.bbpass.zip',
    'preview_path', found_transfer.id || '/preview.jpg');
end;
$$;

-- Closes open transfers past their date and queues their files (hourly).
create function public.expire_transfers()
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  expired uuid;
  total int := 0;
begin
  for expired in
    update public.transfers t set status = 'expired'
    where t.status = 'open' and t.expires_at <= now()
    returning t.id
  loop
    perform public.queue_transfer_files(expired);
    total := total + 1;
  end loop;
  return total;
end;
$$;

select cron.schedule('expire-transfers', '7 * * * *',
  'select public.expire_transfers()');

-- Access --------------------------------------------------------------------

alter table public.transfers enable row level security;
create policy "sellers and buyers read their transfers" on public.transfers
  for select to authenticated
  using (created_by = auth.uid() or accepted_by = auth.uid());
revoke insert, update, delete on public.transfers from anon, authenticated;
revoke all on public.transfers from anon;

revoke execute on function public.new_transfer_code(),
  public.my_workspace_id(), public.transfer_json(public.transfers),
  public.create_transfer(text, jsonb, numeric, text, jsonb),
  public.queue_transfer_files(uuid), public.revoke_transfer(uuid),
  public.accept_transfer(text, jsonb), public.list_my_transfers(),
  public.ack_transfer(uuid), public.public_transfer(text, boolean),
  public.expire_transfers()
  from public, anon, authenticated;
grant execute on function
  public.create_transfer(text, jsonb, numeric, text, jsonb),
  public.revoke_transfer(uuid), public.accept_transfer(text, jsonb),
  public.list_my_transfers(), public.ack_transfer(uuid)
  to authenticated;
grant execute on function public.public_transfer(text, boolean)
  to service_role;

-- Storage: package and preview photo per transfer ---------------------------

insert into storage.buckets (id, name, public, file_size_limit,
  allowed_mime_types)
values ('transfers', 'transfers', false, 50 * 1024 * 1024,
  array['application/zip', 'image/jpeg'])
on conflict (id) do nothing;

-- Whether the signed-in user may write [path] of a transfer: the seller,
-- while it is open, and only the two known file names.
create function public.can_write_transfer_file(path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.transfers t
    where t.id::text = split_part(path, '/', 1)
      and path in (t.id || '/package.bbpass.zip', t.id || '/preview.jpg')
      and t.created_by = auth.uid() and t.status = 'open');
$$;

-- Whether the signed-in user may read [path]: the seller, and the buyer
-- once accepted.
create function public.can_read_transfer_file(path text)
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select exists (
    select 1 from public.transfers t
    where t.id::text = split_part(path, '/', 1)
      and (t.created_by = auth.uid()
        or (t.accepted_by = auth.uid() and t.status = 'accepted')));
$$;

revoke execute on function public.can_write_transfer_file(text),
  public.can_read_transfer_file(text) from public, anon;
grant execute on function public.can_write_transfer_file(text),
  public.can_read_transfer_file(text) to authenticated;

create policy "sellers upload transfer files" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'transfers'
    and public.can_write_transfer_file(name));
create policy "sellers replace transfer files" on storage.objects
  for update to authenticated
  using (bucket_id = 'transfers' and public.can_write_transfer_file(name))
  with check (bucket_id = 'transfers'
    and public.can_write_transfer_file(name));
create policy "sellers and buyers read transfer files" on storage.objects
  for select to authenticated
  using (bucket_id = 'transfers' and public.can_read_transfer_file(name));

-- The Edge Function `transfer-public` counts callers with the service role.
grant execute on function public.check_rate_limit(text, int, interval)
  to service_role;
