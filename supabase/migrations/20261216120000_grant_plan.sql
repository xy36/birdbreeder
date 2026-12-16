-- Granting a plan by hand (B-59): the owner unlocks selected accounts in the
-- SQL editor of the Supabase dashboard, for testers, friends or support,
-- without a store purchase. Only the dashboard (postgres) and the service
-- role may call it.
--
--   select public.grant_plan('name@example.org', 'internal');
--   select public.grant_plan('name@example.org', 'sync_m', now() + interval '3 months');
--   select public.grant_plan('name@example.org', 'free');
--
-- `internal` has no limits and never expires. A later store purchase or
-- expiry replaces a granted plan, as it would a bought one.
create function public.grant_plan(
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
      deletion_due_at = case when new_plan = 'free'
        then coalesce(w.deletion_due_at, now() + interval '12 months')
        else null end
  where w.owner_id = target;

  return format('%s now has %s%s', target_email, new_plan,
    coalesce(' until ' || until::text, ''));
end;
$$;

revoke execute on function public.grant_plan(text, text, timestamptz)
  from public, anon, authenticated;
grant execute on function public.grant_plan(text, text, timestamptz)
  to service_role;

-- How many active birds the signed-in account may sync: the limit of its
-- current plan, also before any device has linked a Bestand. Null means no
-- limit.
create function public.my_bird_limit()
returns int
language sql
stable
security definer
set search_path = ''
as $$
  select l.max_active_birds
  from public.plan_limits l
  where l.plan = coalesce(
    (select p.plan from public.user_plans p
     where p.user_id = auth.uid()
       and (p.expires_at is null or p.expires_at > now())),
    'free');
$$;

revoke execute on function public.my_bird_limit()
  from public, anon;
grant execute on function public.my_bird_limit() to authenticated;
