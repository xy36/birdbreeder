-- Devices that missed purged deletions load their Bestand anew (package 4.7
-- follow-up).
--
-- `purge_old_deletions` removes records that were deleted more than 90 days
-- ago. A device that last pulled before such a deletion would never learn
-- of it. Each Bestand therefore remembers the highest change number it
-- purged, and `sync_pull` answers HTTP 409 "resync required" to a device whose
-- pull started below it. A device that starts from 0 needs nothing it missed;
-- `since` carries that start across the pages of one pull.

alter table public.workspaces
  add column purged_seq bigint not null default 0;

create or replace function public.purge_old_deletions()
returns int
language plpgsql
security definer
set search_path = ''
as $$
declare
  tbl text;
  removed int;
  total int := 0;
begin
  for tbl in select unnest(public.synced_tables()) loop
    execute format(
      'with gone as ('
      '  delete from public.%I where deleted < now() - interval ''90 days'''
      '  returning workspace_id, server_seq), '
      'top as ('
      '  select workspace_id, max(server_seq) as seq from gone'
      '  group by workspace_id), '
      'marked as ('
      '  update public.workspaces w set purged_seq = greatest(w.purged_seq,'
      '    top.seq) from top where w.id = top.workspace_id returning 1) '
      'select count(*)::int from gone', tbl)
      into removed;
    total := total + removed;
  end loop;
  return total;
end;
$$;

-- A new optional parameter changes the signature, so the old function goes
-- (B-62: callers that leave `since` out keep working).
drop function public.sync_pull(uuid, bigint, int);

create function public.sync_pull(
  ws uuid,
  cursor bigint,
  max_rows int default 500,
  since bigint default null
)
returns jsonb
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  parts text;
  rows jsonb;
begin
  if not public.is_member(ws) then
    raise exception 'not a member of %', ws using errcode = '42501';
  end if;
  -- Deletions up to purged_seq are gone; a device that has not seen them
  -- would keep those records forever, so it must load the Bestand anew.
  -- [since] is where this pull started: later pages of a fresh pull are fine.
  if coalesce(since, cursor) > 0
     and coalesce(since, cursor) < (select w.purged_seq
                                    from public.workspaces w
                                    where w.id = ws) then
    raise sqlstate 'PT409' using message = 'resync required';
  end if;
  select string_agg(format(
    'select jsonb_build_object(''table'', %L, ''id'', t.id, '
    '''seq'', t.server_seq, ''ts'', t.field_ts, ''fields'', to_jsonb(t) '
    '- ''workspace_id'' - ''id'' - ''field_ts'' - ''server_seq'') as c, '
    't.server_seq as seq from public.%I t '
    'where t.workspace_id = $1 and t.server_seq > $2', name, name),
    ' union all ')
  into parts
  from unnest(public.synced_tables()) name;
  execute format(
    'select coalesce(jsonb_agg(u.c order by u.seq), ''[]'') from ('
    'select c, seq from (%s) a order by seq limit $3) u', parts)
    into rows
    using ws, cursor, greatest(1, least(max_rows, 1000));
  return jsonb_build_object(
    'changes', rows,
    'cursor', coalesce((select max((r->>'seq')::bigint)
                        from jsonb_array_elements(rows) r), cursor));
end;
$$;

revoke execute on function public.purge_old_deletions()
  from public, anon, authenticated;
revoke execute on function public.sync_pull(uuid, bigint, int, bigint)
  from public, anon;
grant execute on function public.sync_pull(uuid, bigint, int, bigint)
  to authenticated;
