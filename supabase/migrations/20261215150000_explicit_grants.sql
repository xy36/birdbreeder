-- Hosted Supabase projects no longer grant new tables in `public` to the
-- API roles by default; the local stack still does. Grant what the app reads
-- directly, so both behave alike. Row level security still applies.
grant select on public.plan_limits, public.app_config to authenticated;
