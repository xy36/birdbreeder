-- Package 4.4: the grace period over the bird limit ends in a pause of the
-- sync, which lifts itself once the Bestand is within its plan again (B-08).

-- Starts or ends the grace period; back within the limit also lifts a pause.
create or replace function public.refresh_over_limit(ws uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare
  allowed int;
  active bigint;
  over boolean;
begin
  select l.max_active_birds into allowed
  from public.workspaces w join public.plan_limits l on l.plan = w.plan
  where w.id = ws;
  active := (public.workspace_usage(ws)->>'active_birds')::bigint;
  over := allowed is not null and active > allowed;
  update public.workspaces w
  set over_limit_since = case
        when over then coalesce(w.over_limit_since, now()) end,
      sync_paused = w.sync_paused and over
  where w.id = ws;
end;
$$;

-- A new plan (subscription bought or ended) re-checks the limit at once.
create function public.plan_changed()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  perform public.refresh_over_limit(new.id);
  return null;
end;
$$;

create trigger plan_changed
  after update of plan on public.workspaces
  for each row when (old.plan is distinct from new.plan)
  execute function public.plan_changed();

-- Pauses the sync of every Bestand whose grace period of 14 days is over;
-- returns how many were paused. Run daily by pg_cron.
create function public.pause_over_limit()
returns int
language sql
security definer
set search_path = ''
as $$
  with paused as (
    update public.workspaces w
    set sync_paused = true
    where not w.sync_paused
      and w.over_limit_since < now() - interval '14 days'
    returning 1)
  select count(*)::int from paused;
$$;

revoke execute on function public.pause_over_limit(), public.plan_changed()
  from public, anon, authenticated;

select cron.schedule('pause-over-limit', '41 2 * * *',
  'select public.pause_over_limit()');

-- The signed-in user's Bestand, now with the end of the grace period.
create or replace function public.get_my_workspace()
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
    'usage', public.workspace_usage(w.id))
  from public.workspace_members m
  join public.workspaces w on w.id = m.workspace_id
  left join public.plan_limits l on l.plan = w.plan
  where m.user_id = auth.uid()
  order by w.created_at
  limit 1;
$$;

-- A paused push is checked after its changes (see above).
create or replace function public.sync_push(changes jsonb)
returns jsonb
language plpgsql
security definer
set search_path = ''
as $$
declare
  change jsonb;
  tbl text;
  ws uuid;
  row_id text;
  allowed text[];
  stored jsonb;
  incoming_ts jsonb;
  accepted jsonb;
  accepted_ts jsonb;
  col text;
  locked uuid[] := array[]::uuid[];
  taken int := 0;
  stale int := 0;
begin
  if auth.uid() is null then
    raise exception 'not signed in' using errcode = '42501';
  end if;

  for change in select * from jsonb_array_elements(changes) loop
    tbl := change->>'table';
    allowed := public.sync_columns(tbl);
    if cardinality(allowed) = 0 then
      raise exception 'table % is not synced', tbl using errcode = '22023';
    end if;
    ws := (change->>'workspace_id')::uuid;
    row_id := change->>'id';
    if row_id is null then
      raise exception 'change without id' using errcode = '22023';
    end if;

    if not ws = any (locked) then
      if not public.is_member(ws) then
        raise exception 'not a member of %', ws using errcode = '42501';
      end if;
      -- One push per Bestand at a time keeps server_seq in commit order.
      perform pg_advisory_xact_lock(hashtextextended(ws::text, 0));
      locked := locked || ws;
    end if;

    execute format(
      'insert into public.%I (workspace_id, id) values ($1, $2) '
      'on conflict do nothing', tbl)
      using ws, row_id;
    execute format(
      'select field_ts from public.%I where workspace_id = $1 and id = $2 '
      'for update', tbl)
      into stored using ws, row_id;

    incoming_ts := coalesce(change->'ts', '{}');
    accepted := '{}';
    accepted_ts := '{}';
    for col in select jsonb_object_keys(coalesce(change->'fields', '{}')) loop
      if not col = any (allowed) then
        raise exception 'column % is not synced', col using errcode = '22023';
      end if;
      if incoming_ts->>col is null then
        raise exception 'field % without timestamp', col using errcode = '22023';
      end if;
      if stored->>col is null or incoming_ts->>col > stored->>col then
        accepted := accepted || jsonb_build_object(col, change->'fields'->col);
        accepted_ts := accepted_ts
          || jsonb_build_object(col, incoming_ts->col);
        taken := taken + 1;
      else
        stale := stale + 1;
      end if;
    end loop;

    if accepted <> '{}' then
      execute format(
        'update public.%I t set %s, field_ts = t.field_ts || $3, '
        'server_seq = nextval(''public.sync_seq'') '
        'from jsonb_populate_record(null::public.%I, $4) r '
        'where t.workspace_id = $1 and t.id = $2',
        tbl,
        (select string_agg(format('%I = r.%I', k, k), ', ')
           from jsonb_object_keys(accepted) k),
        tbl)
        using ws, row_id, accepted_ts, accepted;
    end if;
  end loop;

  -- A paused Bestand takes a push only if it ends over the limit: the
  -- changes are applied first, so selling or removing birds lifts the
  -- pause; anything else is rolled back (B-08).
  foreach ws in array locked loop
    perform public.refresh_over_limit(ws);
    if (select w.sync_paused from public.workspaces w where w.id = ws) then
      raise exception 'sync paused for %', ws using errcode = 'P0001';
    end if;
  end loop;

  return jsonb_build_object('taken', taken, 'stale', stale);
end;
$$;
