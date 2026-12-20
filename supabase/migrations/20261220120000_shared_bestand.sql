-- Issue #133: shared Bestände with members (B-89 to B-92).
--
-- Roles: the owner may do everything, members read and edit all records.
-- Joining works with a one-time invitation code the owner creates. An
-- account may belong to several Bestände; "its own" Bestand is the oldest it
-- owns, so joining someone else's never changes where its own data goes.
-- A shared Bestand runs on its owner's plan (workspaces.plan already follows
-- the owner).

alter table public.workspace_members
  add constraint workspace_members_role check (role in ('owner', 'member')),
  add column joined_at timestamptz not null default now();

-- The own Bestand: the oldest one the signed-in user owns.
create or replace function public.my_workspace_id()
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
  select w.id into ws
  from public.workspaces w
  where w.owner_id = auth.uid()
  order by w.created_at
  limit 1;
  if ws is null then
    raise exception 'no Bestand linked' using errcode = 'P0002';
  end if;
  return ws;
end;
$$;

create or replace function public.ensure_my_workspace(ws uuid)
returns uuid
language plpgsql
security definer
set search_path = ''
as $$
declare
  me uuid := auth.uid();
  existing uuid;
begin
  if me is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  select w.id into existing
  from public.workspaces w
  where w.owner_id = me
  order by w.created_at
  limit 1;
  if existing is not null then
    return existing;
  end if;
  perform public.link_workspace(ws);
  return ws;
end;
$$;

-- What the app shows about Bestand [w] for the signed-in user.
create function public.workspace_json(w public.workspaces)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select jsonb_build_object(
    'id', w.id,
    'plan', w.plan,
    'plan_expires_at', w.plan_expires_at,
    'sync_paused', w.sync_paused,
    'over_limit_since', w.over_limit_since,
    'grace_ends_at', w.over_limit_since + interval '14 days',
    'limits', jsonb_build_object(
      'max_active_birds', l.max_active_birds,
      'max_images_per_bird', l.max_images_per_bird),
    'usage', public.workspace_usage(w.id),
    'role', (select m.role from public.workspace_members m
      where m.workspace_id = w.id and m.user_id = auth.uid()),
    'owner_name', (select p.display_name from public.profiles p
      where p.user_id = w.owner_id),
    'member_count', (select count(*) from public.workspace_members m
      where m.workspace_id = w.id))
  from (select 1) one
  left join public.plan_limits l on l.plan = w.plan;
$$;

-- The signed-in user's own Bestand.
create or replace function public.get_my_workspace()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select public.workspace_json(w)
  from public.workspaces w
  where w.owner_id = auth.uid()
  order by w.created_at
  limit 1;
$$;

-- Bestand [ws], if the signed-in user belongs to it.
create function public.get_workspace(ws uuid)
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select public.workspace_json(w)
  from public.workspaces w
  where w.id = ws and public.is_member(w.id);
$$;

-- Every Bestand the signed-in user belongs to, the own ones first.
create function public.list_my_workspaces()
returns jsonb
language sql
stable
security definer
set search_path = ''
as $$
  select coalesce(jsonb_agg(public.workspace_json(w)
    order by (m.role = 'owner') desc, w.created_at), '[]')
  from public.workspace_members m
  join public.workspaces w on w.id = m.workspace_id
  where m.user_id = auth.uid();
$$;

-- Invitations ------------------------------------------------------------

create table public.workspace_invites (
  code text primary key,
  workspace_id uuid not null references public.workspaces on delete cascade,
  created_by uuid not null references auth.users on delete cascade,
  created_at timestamptz not null default now(),
  expires_at timestamptz not null,
  used_by uuid references auth.users on delete set null,
  used_at timestamptz
);

alter table public.workspace_invites enable row level security;
revoke all on public.workspace_invites from anon, authenticated;

-- Fails unless the signed-in user owns Bestand [ws].
create function public.require_owner(ws uuid)
returns void
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  if not exists (select 1 from public.workspaces w
      where w.id = ws and w.owner_id = auth.uid()) then
    raise exception 'only the owner may do this' using errcode = '42501',
      hint = 'not_owner';
  end if;
end;
$$;

-- A new code for joining Bestand [ws], valid for seven days. Replaces any
-- open code of that Bestand, so at most one is ever valid.
create function public.create_workspace_invite(ws uuid)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  created public.workspace_invites;
begin
  perform public.require_owner(ws);
  if not public.check_rate_limit('workspace_invite:' || auth.uid(), 20,
      '1 hour') then
    raise exception 'too many invitations' using errcode = 'P0001',
      hint = 'rate_limited';
  end if;
  delete from public.workspace_invites i
  where i.workspace_id = ws and i.used_at is null;
  insert into public.workspace_invites (code, workspace_id, created_by,
    expires_at)
  values (public.new_transfer_code(), ws, auth.uid(),
    now() + interval '7 days')
  returning * into created;
  return jsonb_build_object('code', created.code,
    'expires_at', created.expires_at);
end;
$$;

-- Withdraws the open code of Bestand [ws].
create function public.revoke_workspace_invite(ws uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.require_owner(ws);
  delete from public.workspace_invites i
  where i.workspace_id = ws and i.used_at is null;
end;
$$;

-- Joins the Bestand behind invitation [code] as a member.
create function public.accept_workspace_invite(code text)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  me uuid := auth.uid();
  invite public.workspace_invites;
  joined public.workspaces;
begin
  if me is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  if not public.check_rate_limit('accept_invite:' || me, 30, '1 hour') then
    raise exception 'too many attempts' using errcode = 'P0001',
      hint = 'rate_limited';
  end if;
  select * into invite from public.workspace_invites i
  where i.code = upper(replace(accept_workspace_invite.code, '-', ''))
  for update;
  if invite.code is null then
    raise exception 'unknown code' using errcode = 'P0002', hint = 'unknown';
  end if;
  select * into joined from public.workspaces w
  where w.id = invite.workspace_id;
  if public.is_member(joined.id) then
    if joined.owner_id = me then
      raise exception 'own Bestand' using errcode = 'P0001', hint = 'own';
    end if;
    return public.workspace_json(joined);
  end if;
  if invite.used_at is not null or invite.expires_at <= now() then
    raise exception 'invitation is used or expired' using errcode = 'P0001',
      hint = 'not_open';
  end if;
  update public.workspace_invites i
  set used_by = me, used_at = now()
  where i.code = invite.code;
  insert into public.workspace_members (workspace_id, user_id, role)
  values (joined.id, me, 'member');
  return public.workspace_json(joined);
end;
$$;

-- Members -----------------------------------------------------------------

-- The members of Bestand [ws] with the names their accounts share.
create function public.list_workspace_members(ws uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if not public.is_member(ws) then
    raise exception 'not a member' using errcode = '42501';
  end if;
  return (
    select coalesce(jsonb_agg(jsonb_build_object(
      'user_id', m.user_id,
      'role', m.role,
      'name', p.display_name,
      'breeder_number', p.breeder_number,
      'joined_at', m.joined_at,
      'is_me', m.user_id = auth.uid())
      order by (m.role = 'owner') desc, m.joined_at), '[]')
    from public.workspace_members m
    left join public.profiles p on p.user_id = m.user_id
    where m.workspace_id = ws);
end;
$$;

-- Removes member [member] from Bestand [ws]; the owner stays.
create function public.remove_workspace_member(ws uuid, member uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.require_owner(ws);
  delete from public.workspace_members m
  where m.workspace_id = ws and m.user_id = member and m.role = 'member';
end;
$$;

-- The signed-in member leaves Bestand [ws]. An owner cannot leave their own.
create function public.leave_workspace(ws uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;
  if exists (select 1 from public.workspaces w
      where w.id = ws and w.owner_id = auth.uid()) then
    raise exception 'the owner cannot leave' using errcode = 'P0001',
      hint = 'own';
  end if;
  delete from public.workspace_members m
  where m.workspace_id = ws and m.user_id = auth.uid();
end;
$$;

revoke execute on function public.workspace_json(public.workspaces),
  public.require_owner(uuid) from public, anon, authenticated;
revoke execute on function public.get_workspace(uuid),
  public.list_my_workspaces(), public.create_workspace_invite(uuid),
  public.revoke_workspace_invite(uuid), public.accept_workspace_invite(text),
  public.list_workspace_members(uuid),
  public.remove_workspace_member(uuid, uuid), public.leave_workspace(uuid)
  from public, anon;
grant execute on function public.get_workspace(uuid),
  public.list_my_workspaces(), public.create_workspace_invite(uuid),
  public.revoke_workspace_invite(uuid), public.accept_workspace_invite(text),
  public.list_workspace_members(uuid),
  public.remove_workspace_member(uuid, uuid), public.leave_workspace(uuid)
  to authenticated;
