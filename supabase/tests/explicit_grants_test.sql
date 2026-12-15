begin;
select plan(4);

-- The app reads plan_limits directly (B-06). Hosted projects grant nothing
-- by default, so the migration grants it explicitly.
select ok(
  has_table_privilege('authenticated', 'public.plan_limits', 'select'),
  'signed-in users read plan limits'
);
select ok(
  has_table_privilege('authenticated', 'public.app_config', 'select'),
  'signed-in users read app config'
);
select ok(
  not has_table_privilege('authenticated', 'public.plan_limits', 'update'),
  'signed-in users cannot change plan limits'
);
select ok(
  not has_table_privilege('anon', 'public.plan_limits', 'select'),
  'anonymous callers cannot read plan limits'
);

select * from finish();
rollback;
