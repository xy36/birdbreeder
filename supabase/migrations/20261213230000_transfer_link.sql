-- Package 3.5: transfers by link from the app, also without sync.

-- The server Bestand of the signed-in user. A transfer needs one, but an
-- account without sync has none yet: then the local Bestand [ws] is linked,
-- exactly as the first sync would link it (B-26). An account that already
-- has a Bestand keeps it and [ws] is ignored, so a second device never adds a
-- second Bestand behind the user's back.
create function public.ensure_my_workspace(ws uuid)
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
  select m.workspace_id into existing
  from public.workspace_members m
  join public.workspaces w on w.id = m.workspace_id
  where m.user_id = me
  order by w.created_at
  limit 1;
  if existing is not null then
    return existing;
  end if;
  perform public.link_workspace(ws);
  return ws;
end;
$$;

-- Transfers the signed-in user accepted in the app, newest first, so the
-- buyer can import a package again after an interrupted import.
create function public.list_received_transfers()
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
    and t.accepted_via = 'app';
$$;

revoke execute on function public.ensure_my_workspace(uuid),
  public.list_received_transfers() from public, anon;
grant execute on function public.ensure_my_workspace(uuid),
  public.list_received_transfers() to authenticated;
