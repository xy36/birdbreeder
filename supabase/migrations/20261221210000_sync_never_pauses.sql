-- Every account syncs (B-96, B-97): the bird limit only keeps the app from
-- adding new active birds, so the server neither pauses a Bestand over its
-- limit nor deletes one because a subscription ended.

select cron.unschedule('pause-over-limit');

update public.workspaces set deletion_due_at = null
where deletion_due_at is not null;

-- Takes the changes of a device; the newest value of each field wins.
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

  return jsonb_build_object('taken', taken, 'stale', stale);
end;
$$;

-- What the app shows about Bestand [w] for the signed-in user.
create or replace function public.workspace_json(w public.workspaces)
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

-- A new paid plan cancels a pending deletion.
create or replace function public.plan_changed()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  if new.plan not in ('free') and new.deletion_due_at is not null then
    update public.workspaces set deletion_due_at = null where id = new.id;
  end if;
  return null;
end;
$$;

-- An ended plan falls back to free; the Bestand stays and keeps syncing.
-- Returns how many plans ended.
create or replace function public.end_expired_plans()
returns int
language sql
security definer
set search_path = ''
as $$
  update public.user_plans p
  set plan = 'free', expires_at = null
  where p.plan <> 'free' and p.expires_at < now();

  with ended as (
    update public.workspaces w
    set plan = 'free'
    where w.plan not in ('free', 'internal')
      and w.plan_expires_at < now()
    returning 1)
  select count(*)::int from ended;
$$;

create or replace function public.grant_plan(
  email text,
  new_plan text,
  until timestamptz default null
)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  target uuid;
  target_email text;
begin
  select u.id, u.email into target, target_email
  from auth.users u
  where lower(u.email) = lower(trim(grant_plan.email));
  if target is null then
    raise exception 'no account with the email %', grant_plan.email;
  end if;
  if not exists (
    select 1 from public.plan_limits l where l.plan = new_plan
  ) then
    raise exception 'unknown plan %', new_plan;
  end if;

  insert into public.user_plans (user_id, plan, expires_at, event_at)
  values (target, new_plan, until, now())
  on conflict (user_id) do update
    set plan = excluded.plan,
        expires_at = excluded.expires_at,
        event_at = excluded.event_at;

  update public.workspaces w
  set plan = new_plan,
      plan_expires_at = until,
      deletion_due_at = null
  where w.owner_id = target;

  return format('%s now has %s%s', target_email, new_plan,
    coalesce(' until ' || until::text, ''));
end;
$$;

create or replace function public.apply_subscription_event(
  event jsonb,
  apply_plan boolean default true)
returns text
language plpgsql
security definer
set search_path = ''
as $$
declare
  buyer uuid := public.subscription_event_user(event);
  kind text := event ->> 'type';
  at timestamptz := to_timestamp(
    coalesce((event ->> 'event_timestamp_ms')::bigint,
      (extract(epoch from now()) * 1000)::bigint) / 1000.0);
  new_plan text;
  new_expires timestamptz;
begin
  if coalesce(event ->> 'id', '') = '' then
    raise exception 'event without id' using errcode = '22023';
  end if;

  insert into public.subscription_events (event_id, user_id, event_type,
    payload)
  values (event ->> 'id', buyer, kind, event)
  on conflict (event_id) do nothing;
  if not found then
    return 'duplicate';
  end if;

  if buyer is null then
    return 'unknown_user';
  end if;

  -- PRODUCT_CHANGE may name the old product; the RENEWAL that follows names
  -- the new one. TRANSFER and the rest carry no plan of their own.
  if not apply_plan or kind not in ('INITIAL_PURCHASE', 'RENEWAL',
      'UNCANCELLATION', 'NON_RENEWING_PURCHASE', 'SUBSCRIPTION_EXTENDED',
      'TEMPORARY_ENTITLEMENT_GRANT', 'CANCELLATION', 'BILLING_ISSUE',
      'EXPIRATION') then
    return 'logged';
  end if;

  if kind = 'EXPIRATION' then
    new_plan := 'free';
  else
    new_plan := public.subscription_event_plan(event);
    if new_plan is null then
      return 'logged';
    end if;
    new_expires := to_timestamp(
      (event ->> 'expiration_at_ms')::bigint / 1000.0);
  end if;

  insert into public.user_plans as p (user_id, plan, expires_at, event_at)
  values (buyer, new_plan, new_expires, at)
  on conflict (user_id) do update
    set plan = excluded.plan,
        expires_at = excluded.expires_at,
        event_at = excluded.event_at
    where p.event_at <= excluded.event_at;
  if not found then
    return 'stale';
  end if;

  update public.workspaces w
  set plan = new_plan,
      plan_expires_at = new_expires,
      deletion_due_at = null
  where w.owner_id = buyer
    and w.plan <> 'internal'
    and (w.plan, w.plan_expires_at) is distinct from (new_plan, new_expires);
  return 'applied';
end;
$$;

drop trigger enforce_bird_quota_insert on public.birds;
drop trigger enforce_bird_quota_update on public.birds;
drop function public.enforce_bird_quota();
drop function public.pause_over_limit();
drop function public.refresh_over_limit(uuid);
alter table public.workspaces
  drop column sync_paused,
  drop column over_limit_since;
