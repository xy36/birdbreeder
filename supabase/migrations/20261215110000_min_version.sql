-- Minimum app version (package 4.8, B-62, B-82).
--
-- The app sends `x-birdbreeder-version` (e.g. `1.20.0`) and
-- `x-birdbreeder-platform` (`android`, `ios`, `web`, …) with every request.
-- `app_config.min_version` holds one minimum per platform, for example
-- `{"android": "1.20.0", "ios": "1.20.0", "web": "1.21.0"}`. Before each
-- request PostgREST runs `check_client_version`, which answers HTTP 426 when
-- the app is older. Requests without the headers pass: Edge Functions and
-- builds from before this check send none.

-- Whether [version] is lower than [minimum]; both look like `1.20.0`, a
-- build suffix (`+21`) is ignored. A version that does not parse is never
-- lower, so a typo cannot lock everyone out.
create function public.version_below(version text, minimum text)
returns boolean
language plpgsql
immutable
set search_path = ''
as $$
declare
  have int[];
  need int[];
begin
  if version !~ '^\d+(\.\d+)*(\+.*)?$' or minimum !~ '^\d+(\.\d+)*(\+.*)?$' then
    return false;
  end if;
  have := string_to_array(split_part(version, '+', 1), '.')::int[];
  need := string_to_array(split_part(minimum, '+', 1), '.')::int[];
  return have < need;
end;
$$;

create function public.check_client_version()
returns void
language plpgsql
stable
security definer
set search_path = ''
as $$
declare
  headers jsonb := coalesce(
    nullif(current_setting('request.headers', true), '')::jsonb, '{}');
  version text := headers ->> 'x-birdbreeder-version';
  platform text := headers ->> 'x-birdbreeder-platform';
  minimum text;
begin
  if version is null or platform is null then
    return;
  end if;
  select c.value ->> platform into minimum
  from public.app_config c
  where c.key = 'min_version';
  if minimum is not null and public.version_below(version, minimum) then
    raise sqlstate 'PT426' using
      message = 'app version too old',
      detail = minimum;
  end if;
end;
$$;

grant execute on function public.check_client_version()
  to anon, authenticated, service_role;
revoke execute on function public.version_below(text, text)
  from public, anon, authenticated;

alter role authenticator set pgrst.db_pre_request = 'public.check_client_version';
notify pgrst, 'reload config';
