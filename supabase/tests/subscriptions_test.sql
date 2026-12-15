-- Package 4.5: RevenueCat events set the buyer's plan, once and in order.
begin;
create extension if not exists pgtap with schema extensions;
select plan(20);

insert into auth.users (id, email) values
  ('00000000-0000-0000-0000-00000000000a', 'a@test.local'),
  ('00000000-0000-0000-0000-00000000000b', 'b@test.local');
insert into public.workspaces (id, owner_id) values
  ('44444444-4444-4444-4444-444444444444',
   '00000000-0000-0000-0000-00000000000a');

-- An event as RevenueCat sends it, [days] until expiry, sent [ago] ago.
create function pg_temp.event(id text, kind text, entitlement text,
  days int default 30, ago interval default '0 minutes',
  app_user text default '00000000-0000-0000-0000-00000000000a')
returns jsonb language sql as $$
  select jsonb_build_object(
    'id', id, 'type', kind, 'app_user_id', app_user,
    'original_app_user_id', app_user, 'aliases', '[]'::jsonb,
    'entitlement_ids', case when entitlement is null then '[]'::jsonb
      else jsonb_build_array(entitlement) end,
    'environment', 'SANDBOX', 'store', 'APP_STORE',
    'event_timestamp_ms',
      (extract(epoch from now() - ago) * 1000)::bigint,
    'expiration_at_ms',
      (extract(epoch from now() + make_interval(days => days)) * 1000)::bigint);
$$;

create function pg_temp.plan_of_a() returns text language sql as $$
  select plan from public.workspaces
  where id = '44444444-4444-4444-4444-444444444444';
$$;

select is(public.apply_subscription_event(
    pg_temp.event('e1', 'INITIAL_PURCHASE', 'sync_m')),
  'applied', 'a purchase is applied');
select is(pg_temp.plan_of_a(), 'sync_m', 'the Bestand gets the bought plan');
select ok((select plan_expires_at > now() + interval '29 days'
    from public.workspaces
    where id = '44444444-4444-4444-4444-444444444444'),
  'the Bestand ends with the subscription period');

select is(public.apply_subscription_event(
    pg_temp.event('e1', 'INITIAL_PURCHASE', 'sync_m')),
  'duplicate', 'a resent event is recognised');
select is((select count(*)::int from public.subscription_events), 1,
  'a resent event is recorded once');

select is(public.apply_subscription_event(
    pg_temp.event('e0', 'EXPIRATION', null, 0, '1 hour')),
  'stale', 'an event older than the applied one is ignored');
select is(pg_temp.plan_of_a(), 'sync_m', 'a late expiry keeps the newer plan');

select is(public.apply_subscription_event(
    pg_temp.event('e2', 'PRODUCT_CHANGE', 'sync_s')),
  'logged', 'a product change waits for the renewal that follows');
select is(public.apply_subscription_event(
    pg_temp.event('e3', 'RENEWAL', 'sync_l', 365)),
  'applied', 'a renewal into a higher tier is applied');
select is(pg_temp.plan_of_a(), 'sync_l', 'the renewal sets the new plan');

select is(public.apply_subscription_event(
    jsonb_set(pg_temp.event('e4', 'RENEWAL', 'sync_s'), '{entitlement_ids}',
      '["sync_s", "sync_m", "other"]')),
  'applied', 'several entitlements are accepted');
select is(pg_temp.plan_of_a(), 'sync_m', 'the highest entitlement wins');

select is(public.apply_subscription_event(
    pg_temp.event('e5', 'EXPIRATION', null)),
  'applied', 'an expiry is applied');
select is(pg_temp.plan_of_a(), 'free', 'an expired subscription falls to free');
select ok((select deletion_due_at > now() + interval '11 months'
    from public.workspaces
    where id = '44444444-4444-4444-4444-444444444444'),
  'the Bestand is kept 12 months after the subscription ends (B-05)');

select is(public.apply_subscription_event(
    pg_temp.event('e6', 'INITIAL_PURCHASE', 'sync_s', 30, '0 minutes',
      '$RCAnonymousID:abc')),
  'unknown_user', 'an anonymous buyer is recorded but changes nothing');

select is(public.apply_subscription_event(
    pg_temp.event('e7', 'INITIAL_PURCHASE', 'sync_s', 30, '0 minutes',
      '00000000-0000-0000-0000-00000000000b'), false),
  'logged', 'a sandbox purchase on prod is only recorded');
select is(public.apply_subscription_event(
    pg_temp.event('e8', 'INITIAL_PURCHASE', 'sync_s', 30, '0 minutes',
      '00000000-0000-0000-0000-00000000000b')),
  'applied', 'a purchase before any Bestand is kept for the user');
insert into public.workspaces (id, owner_id) values
  ('55555555-5555-5555-5555-555555555555',
   '00000000-0000-0000-0000-00000000000b');
select is((select plan from public.workspaces
    where id = '55555555-5555-5555-5555-555555555555'),
  'sync_s', 'a Bestand linked after the purchase starts with the plan');

set local role authenticated;
select throws_ok(
  $$ select public.apply_subscription_event('{"id": "x"}'::jsonb) $$,
  '42501', null, 'signed-in users cannot apply events');

select * from finish();
rollback;
