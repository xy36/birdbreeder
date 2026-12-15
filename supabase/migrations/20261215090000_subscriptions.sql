-- Subscriptions from RevenueCat (package 4.5, B-09).
--
-- The Edge Function `revenuecat-webhook` checks the webhook secret and hands
-- each event to `apply_subscription_event`. RevenueCat entitlements are named
-- like the plans (`sync_s`, `sync_m`, `sync_l`); the app logs in to
-- RevenueCat with the Supabase user id.
--
-- A purchase belongs to the user, not to a Bestand: someone may buy before
-- their first device is linked. `user_plans` keeps the user's current plan,
-- and every Bestand the user owns, now or later, follows it.

create table public.user_plans (
  user_id uuid primary key references auth.users on delete cascade,
  plan text not null default 'free' references public.plan_limits (plan),
  expires_at timestamptz,
  -- Time of the newest applied event: RevenueCat does not promise order.
  event_at timestamptz not null
);

alter table public.user_plans enable row level security;

-- A new Bestand starts with its owner's plan, unless that already ran out.
create function public.workspace_takes_owner_plan()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare
  current_plan public.user_plans;
begin
  select * into current_plan
  from public.user_plans p
  where p.user_id = new.owner_id
    and (p.expires_at is null or p.expires_at > now());
  if found and new.plan = 'free' then
    new.plan := current_plan.plan;
    new.plan_expires_at := current_plan.expires_at;
  end if;
  return new;
end;
$$;

create trigger workspace_takes_owner_plan
  before insert on public.workspaces
  for each row execute function public.workspace_takes_owner_plan();

-- The user an event is about: the first Supabase user among the event's ids.
-- Anonymous RevenueCat ids (`$RCAnonymousID:…`) are not uuids and are skipped.
create function public.subscription_event_user(event jsonb)
returns uuid
language sql
stable
security definer
set search_path = ''
as $$
  select u.id
  from (
    select value, ord
    from jsonb_array_elements_text(
      jsonb_build_array(event ->> 'app_user_id',
        event ->> 'original_app_user_id')
      || coalesce(event -> 'aliases', '[]'::jsonb)) with ordinality
        as ids (value, ord)
  ) ids
  join auth.users u
    on ids.value ~* '^[0-9a-f]{8}-([0-9a-f]{4}-){3}[0-9a-f]{12}$'
   and u.id = ids.value::uuid
  order by ids.ord
  limit 1;
$$;

-- The highest plan among the event's entitlements, or null without one.
create function public.subscription_event_plan(event jsonb)
returns text
language sql
immutable
set search_path = ''
as $$
  select ids.value
  from jsonb_array_elements_text(
    coalesce(event -> 'entitlement_ids', '[]'::jsonb)
    || case when event ? 'entitlement_id'
         and jsonb_typeof(event -> 'entitlement_id') = 'string'
       then jsonb_build_array(event -> 'entitlement_id')
       else '[]'::jsonb end) as ids (value)
  where ids.value in ('sync_s', 'sync_m', 'sync_l')
  order by case ids.value when 'sync_l' then 3 when 'sync_m' then 2 else 1 end
    desc
  limit 1;
$$;

-- Records one webhook event and applies it to the user's plan.
--
-- Returns what happened: `duplicate` (the event id was seen before),
-- `unknown_user`, `logged` (kept for the record only: test events, sandbox
-- events when [apply_plan] is false, and types that carry no reliable plan),
-- `stale` (older than the last applied event) or `applied`.
create function public.apply_subscription_event(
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
      deletion_due_at = case when new_plan = 'free'
        then coalesce(w.deletion_due_at, now() + interval '12 months')
        else null end
  where w.owner_id = buyer
    and w.plan <> 'internal'
    and (w.plan, w.plan_expires_at) is distinct from (new_plan, new_expires);
  return 'applied';
end;
$$;

-- When the nightly job ends a plan, the user's own record ends with it, so a
-- Bestand linked later does not pick the old plan up again.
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
    set plan = 'free',
        deletion_due_at = coalesce(w.deletion_due_at,
          now() + interval '12 months')
    where w.plan not in ('free', 'internal')
      and w.plan_expires_at < now()
    returning 1)
  select count(*)::int from ended;
$$;

revoke execute on function public.workspace_takes_owner_plan(),
  public.subscription_event_user(jsonb),
  public.subscription_event_plan(jsonb),
  public.apply_subscription_event(jsonb, boolean),
  public.end_expired_plans()
  from public, anon, authenticated;
grant execute on function public.apply_subscription_event(jsonb, boolean)
  to service_role;
