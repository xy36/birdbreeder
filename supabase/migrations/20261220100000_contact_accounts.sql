-- Issue #134: link a contact to an app account, so a transfer reaches that
-- account directly, without a link or QR code.
--
-- Every account has a personal contact code. Entering it on a contact links
-- that contact; accepting a transfer links the buyer contact automatically.
-- Account ids never leave the server: the app names the contact, the server
-- looks up the account behind it. There is no lookup by email address.

alter table public.profiles
  add column contact_code text unique,
  add column breeder_number text;

alter table public.transfers
  add column to_user uuid references auth.users on delete set null,
  add column to_contact text;

create index transfers_to_user on public.transfers (to_user)
  where to_user is not null;

-- Which account stands behind a contact of a Bestand.
create table public.contact_accounts (
  workspace_id uuid not null references public.workspaces on delete cascade,
  contact_id text not null,
  account_id uuid not null references auth.users on delete cascade,
  linked_at timestamptz not null default now(),
  primary key (workspace_id, contact_id)
);

alter table public.contact_accounts enable row level security;
revoke all on public.contact_accounts from anon, authenticated;

-- The signed-in user's contact code, created on first use. [display_name]
-- and [breeder_number] are what a breeder sees after entering the code.
create function public.my_contact_code(
  display_name text,
  breeder_number text
)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  me uuid := auth.uid();
  result text;
begin
  if me is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  insert into public.profiles (user_id) values (me) on conflict do nothing;
  update public.profiles p
  set display_name = nullif(trim(my_contact_code.display_name), ''),
      breeder_number = nullif(trim(my_contact_code.breeder_number), ''),
      contact_code = coalesce(p.contact_code, public.new_transfer_code())
  where p.user_id = me
  returning p.contact_code into result;
  return result;
end;
$$;

-- The account behind [code], or an error naming why there is none.
create function public.contact_code_owner(code text)
returns public.profiles
language plpgsql
security definer
set search_path = ''
as $$
declare
  me uuid := auth.uid();
  owner public.profiles;
begin
  if me is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  if not public.check_rate_limit('contact_code:' || me, 30, '1 hour') then
    raise exception 'too many attempts' using errcode = 'P0001',
      hint = 'rate_limited';
  end if;
  select * into owner from public.profiles p
  where p.contact_code = upper(replace(contact_code_owner.code, '-', ''));
  if owner.user_id is null then
    raise exception 'unknown code' using errcode = 'P0002', hint = 'unknown';
  end if;
  if owner.user_id = me then
    raise exception 'own code' using errcode = 'P0001', hint = 'own';
  end if;
  return owner;
end;
$$;

-- Links contact [contact_id] of the signed-in user's Bestand to the account
-- with contact code [code]. Returns the name and breeder number that account
-- shares, so the app can fill in what the contact still lacks.
create function public.link_contact(contact_id text, code text)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  owner public.profiles := public.contact_code_owner(code);
begin
  insert into public.contact_accounts (workspace_id, contact_id, account_id)
  values (public.my_workspace_id(), link_contact.contact_id, owner.user_id)
  on conflict on constraint contact_accounts_pkey do update
  set account_id = excluded.account_id, linked_at = now();
  return jsonb_build_object('contact_id', link_contact.contact_id,
    'name', owner.display_name, 'breeder_number', owner.breeder_number);
end;
$$;

-- Links contact [contact_id] to the account that accepted the signed-in
-- seller's transfer [transfer_id]. Does nothing for a transfer that was not
-- accepted in the app.
create function public.link_contact_from_transfer(
  contact_id text,
  transfer_id uuid
)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  buyer uuid;
begin
  select t.accepted_by into buyer from public.transfers t
  where t.id = link_contact_from_transfer.transfer_id
    and t.created_by = auth.uid() and t.status = 'accepted';
  if buyer is null then
    return;
  end if;
  insert into public.contact_accounts (workspace_id, contact_id, account_id)
  values (public.my_workspace_id(), link_contact_from_transfer.contact_id,
    buyer)
  on conflict on constraint contact_accounts_pkey do update
  set account_id = excluded.account_id, linked_at = now();
end;
$$;

create function public.unlink_contact(contact_id text)
returns void
language sql
security definer
set search_path = ''
as $$
  delete from public.contact_accounts c
  where c.workspace_id = public.my_workspace_id()
    and c.contact_id = unlink_contact.contact_id;
$$;

-- The linked contacts of the signed-in user's Bestand; none without one.
create function public.list_contact_links()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_agg(jsonb_build_object('contact_id', c.contact_id,
    'linked_at', c.linked_at) order by c.linked_at), '[]')
  from public.contact_accounts c
  where public.is_member(c.workspace_id);
$$;

create or replace function public.transfer_json(t public.transfers)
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
    'to_contact', t.to_contact,
    'package_path', t.id || '/package.bbpass.zip',
    'preview_path', t.id || '/preview.jpg');
$$;

-- Replaces the five-argument version. [to_contact] names a linked contact
-- whose account receives the transfer directly; older apps leave it out.
drop function public.create_transfer(text, jsonb, numeric, text, jsonb);

create function public.create_transfer(
  bird_id text,
  options jsonb,
  price numeric,
  currency text,
  preview jsonb,
  to_contact text default null
)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  ws uuid := public.my_workspace_id();
  recipient uuid;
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
  if create_transfer.to_contact is not null then
    select c.account_id into recipient from public.contact_accounts c
    where c.workspace_id = ws and c.contact_id = create_transfer.to_contact;
    if recipient is null then
      raise exception 'contact not linked' using errcode = 'P0001',
        hint = 'not_linked';
    end if;
  end if;
  insert into public.transfers (code, from_workspace, created_by, bird_id,
    options, price, currency, preview, expires_at, to_user, to_contact)
  values (public.new_transfer_code(), ws, auth.uid(),
    create_transfer.bird_id, coalesce(options, '{}'), price, currency,
    coalesce(preview, '{}'), now() + interval '7 days', recipient,
    case when recipient is null then null else create_transfer.to_contact end)
  returning * into created;
  return public.transfer_json(created);
end;
$$;

-- A direct transfer can only be accepted by the account it was sent to.
create or replace function public.accept_transfer(code text,
  buyer_profile jsonb)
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
  if found_transfer.to_user is not null and found_transfer.to_user <> me then
    raise exception 'unknown code' using errcode = 'P0002',
      hint = 'unknown';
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

-- Open transfers sent directly to the signed-in user, newest first, with the
-- name the seller shares.
create function public.list_incoming_transfers()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_agg(public.transfer_json(t)
    || jsonb_build_object('from_name', p.display_name,
      'from_breeder_number', p.breeder_number)
    order by t.created_at desc), '[]')
  from public.transfers t
  left join public.profiles p on p.user_id = t.created_by
  where t.to_user = auth.uid() and t.status = 'open'
    and t.expires_at > now();
$$;

revoke execute on function public.my_contact_code(text, text),
  public.contact_code_owner(text), public.link_contact(text, text),
  public.link_contact_from_transfer(text, uuid), public.unlink_contact(text),
  public.list_contact_links(),
  public.create_transfer(text, jsonb, numeric, text, jsonb, text),
  public.list_incoming_transfers()
  from public, anon;
revoke execute on function public.contact_code_owner(text)
  from authenticated;
grant execute on function public.my_contact_code(text, text),
  public.link_contact(text, text),
  public.link_contact_from_transfer(text, uuid), public.unlink_contact(text),
  public.list_contact_links(),
  public.create_transfer(text, jsonb, numeric, text, jsonb, text),
  public.list_incoming_transfers()
  to authenticated;
