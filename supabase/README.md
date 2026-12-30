# Supabase

Server side of Birdbreeder's optional account and sync (plan:
`docs/plans/multi-device-sync/`, chapter 04):

- `migrations/`: Bestände, all synced tables with `sync_push`/`sync_pull`,
  profiles, plans and usage (package 3.1), transfers with their storage
  bucket (package 3.4), account deletion (package 3.3), transfers by link
  without sync (`ensure_my_workspace`, `list_received_transfers`, package 3.5),
  the photo bucket `bird-images` with the weekly search for orphaned photos
  (package 4.3).
- `tests/`: pgTAP tests of the database.
- `functions/`: Edge Functions in TypeScript (Deno).
  - `transfer-public` serves the public page `/t/<code>` and is deployed with
    `--no-verify-jwt`.
  - `account-delete` deletes the caller's account with its files and data. It
    keeps the default JWT check: only a signed-in user calls it, for
    themselves.
  - `storage-cleanup` removes the files queued in `storage_cleanup`. It is
    deployed with `--no-verify-jwt` and itself accepts only the service role
    key. The hourly job `call-storage-cleanup` calls it through `pg_net` once
    the project's vault holds the secrets `project_url` and
    `service_role_key`; without them the job does nothing.

  - `revenuecat-webhook` receives RevenueCat's events (package 4.5). It is
    deployed with `--no-verify-jwt` and checks the secret
    `REVENUECAT_WEBHOOK_SECRET`, the value set as "Authorization header" in
    RevenueCat. `apply_subscription_event` records each event once
    (`subscription_events`), ignores events older than the last applied
    one and sets the plan in `user_plans` and on every Bestand the buyer
    owns; a Bestand linked later starts with it. Entitlements are named like
    the plans (`sync_s`, `sync_m`, `sync_l`), and the app logs in to
    RevenueCat with the Supabase user id. Sandbox purchases change plans
    only where `REVENUECAT_APPLY_SANDBOX` is `true` (dev). RevenueCat can
    send no region header, so enter the URL with the region:
    `…/functions/v1/revenuecat-webhook?forceFunctionRegion=eu-central-1`.

Scheduled jobs (`pg_cron`, package 4.7) are plain SQL functions, so the
pgTAP tests run them with timestamps moved into the past: plans that ran
out fall back to free, trash older than 90 days is removed and old rate-limit
windows are cleared. No job deletes a Bestand after a plan ends (B-97).

## Minimum app version

Before every request PostgREST runs `check_client_version` (package 4.8).
The app sends its version and platform as `x-birdbreeder-version` and
`x-birdbreeder-platform`; apps below the minimum get HTTP 426 and stop
syncing until they are updated, keeping their changes. Requests without the
headers (Edge Functions, older builds) pass. To raise the minimum, for
example after a breaking change to an RPC (B-62):

```sql
insert into public.app_config (key, value)
values ('min_version', '{"android": "1.20.0", "ios": "1.20.0", "web": "1.20.0"}')
on conflict (key) do update set value = excluded.value;
```

## Health and alarms

The public Edge Function `health` returns `health_report()`: failed cron
jobs, stuck cleanup and mail queues, and database and file storage size
against `app_config.health_limits` (default: the Free plan). It answers 200
while every check is ok and 503 otherwise, with counts only. The workflow
*Health check* calls it every six hours for each project and fails, which
mails the owner, when a check is not ok. What to do for each check is in
[docs/runbook.md](../docs/runbook.md).

## Deploying

`.github/workflows/deploy-server.yml` applies the migrations (`supabase db
push`) and deploys every edge function, `transfer-public` and
`storage-cleanup` with `--no-verify-jwt` (package 3.11):

| Target | When | Configuration on GitHub |
| --- | --- | --- |
| `dev` | push to `main` touching `supabase/`, or by hand | variable `SUPABASE_URL`, secrets `SUPABASE_ACCESS_TOKEN`, `SUPABASE_DB_PASSWORD` |
| `prod` | a release from Release Please (`release.yml`), or by hand | variable `SUPABASE_URL_PROD`, secrets `SUPABASE_ACCESS_TOKEN`, `SUPABASE_DB_PASSWORD_PROD` |

The project ref is read from the URL (`https://<ref>.supabase.co`). A target
that is not configured is skipped with a notice. On a release, `release.yml`
deploys the server first and then the web app to the Cloudflare Pages
project `birdbreeder-app-prod` (variables `SUPABASE_URL_PROD`,
`SUPABASE_PUBLISHABLE_KEY_PROD`). Codemagic builds the store apps from the
same tag through its own webhook.

Function secrets are set once per project, for example:

```bash
supabase secrets set --project-ref <ref> REVENUECAT_WEBHOOK_SECRET=<value> REVENUECAT_APPLY_SANDBOX=true
```

Leave out `REVENUECAT_APPLY_SANDBOX` on prod.

Once per project, store the two vault secrets the hourly storage cleanup
needs, in the SQL editor of the Supabase dashboard (the service role key is
under *Project Settings → API Keys → Legacy API Keys* and starts with `eyJ`;
it never goes into the repository). `docs/runbook.md` shows how to check it.

```sql
select vault.create_secret('https://<ref>.supabase.co', 'project_url');
select vault.create_secret('<service role key>', 'service_role_key');
```

## Sign in with Google

The app offers Google on the web and on Android once the project has it
switched on (B-106). Once per project:

1. Google Cloud Console → *Google Auth Platform*: set up the consent screen
   (external) and publish it.
2. *Clients → Create client → Web application*, with the redirect address
   `https://<ref>.supabase.co/auth/v1/callback`. Android needs no client of
   its own.
3. Supabase → *Authentication → Sign In / Providers → Google*: switch it on
   and enter the client id and secret. The secret goes nowhere else.
4. Supabase → *Authentication → URL Configuration → Redirect URLs*: add
   `https://<web app>/**` and `birdbreeder://login`. Any other address falls
   back to the site URL.

To try it on an Android phone, run the workflow *Android test app*: it builds
"Birdbreeder Test" for the dev server, which installs next to the real app.
Every build is signed with a new key, so uninstall the last one first.

## Account mails

`supabase/templates/auth_mails.json` holds the texts of the mails Supabase
Auth sends (confirming an address, code for a new password) in all six
languages. Supabase keeps one template per mail, so
`tool/mail/auth_mails.mjs` builds one that picks the language the app stored
when registering, with German as the fallback.

The workflow *Set account mails* puts them on a project, only by hand.
"Forgot password" depends on it: the app asks for the code from the mail, and
Supabase's default mail contains only a link. Without an own SMTP server
Supabase delivers mails only to members of the project's organization, and
only a few per hour.

To look at the mails: `node tool/mail/auth_mails.mjs render <folder>`.

`dev` sends through Brevo (free plan, 300 mails a day) from
`noreply@birdbreeder.de`. On Supabase's free plan the workflow is refused
without such an own SMTP server.

- The SMTP key is stored only in Supabase, under *Authentication > Emails >
  SMTP Settings*.
- Brevo's keys expire on their date and **after 90 days without a mail**. If
  no mails arrive any more, check this first: create a new key at Brevo
  (*Settings > SMTP & API*) and enter it as the password in Supabase.
- The domain is confirmed by four DNS records at Cloudflare: `brevo-code`
  (TXT on `@`), `brevo1._domainkey` and `brevo2._domainkey` (CNAME, not
  proxied) and `_dmarc` (TXT).

## Backups

`.github/workflows/server-backup.yml` writes a backup of `dev` every night at
02:17 UTC. A backup of `prod` runs by hand. Each backup holds the data of
every table, accounts included, and every Storage file. It is encrypted with
[age](https://age-encryption.org) and stored in an S3-compatible bucket in
the EU, Hetzner Object Storage today; the newest 30 per project are kept
(B-57, B-66). Any other S3 service works by changing the settings below.
Nothing is ever stored as an Actions artifact, because the repository is
public.

The database is stored whole each time. Storage files are stored once, each
encrypted on its own, and only new ones are downloaded: fetching every photo
every night would use up the project's traffic. A file deleted on the server
stays until the last backup that lists it is gone (B-95). File paths are
readable in the bucket; they hold ids and hashes, no names.

Setup:

1. Create a key pair with `age-keygen -o birdbreeder-backup.key`. Keep the
   file offline, for example in a password manager. Without it, no backup
   can be read. Recent age versions create a post-quantum key
   (`age1pq1…`); reading or writing such a backup needs age 1.3 or newer,
   which the workflow installs.
2. Put the printed public key (`age1…`) into `tool/backup/recipients.txt`.
3. In the Hetzner Cloud Console, create an Object Storage bucket (private)
   and S3 credentials for the project.
4. In the repository settings, set:
   - the variables `BACKUP_S3_ENDPOINT` (for example
     `https://fsn1.your-objectstorage.com`), `BACKUP_S3_REGION` (`fsn1`) and
     `BACKUP_BUCKET`;
   - the secrets `BACKUP_S3_ACCESS_KEY_ID`, `BACKUP_S3_SECRET_ACCESS_KEY`
     and `SUPABASE_SERVICE_ROLE_KEY` (`_PROD` for prod).
   `SUPABASE_URL`, `SUPABASE_ACCESS_TOKEN` and `SUPABASE_DB_PASSWORD` are
   the ones the deploy already uses.

Until all of this is set, the workflow is skipped with a notice.

Changing the key: files already in the bucket stay encrypted for the old key
and are not uploaded again. If the old private key is lost, empty the
project's folder in the bucket before the next backup.

The quarterly test runs by hand in `.github/workflows/restore-test.yml`: it
backs `dev` up with a throwaway key, restores that and compares every table
and file (`tool/backup/restore_test.sh`). Nobody may use `dev` meanwhile.

Restore a real backup:

1. Download a backup from the bucket.
2. Bring the target to the migration named in the backup's
   `last_migration.txt`; `dev` and `prod` already are after a deploy.
3. Run, with the target's connection string and keys, the `BACKUP_*` values
   from the setup, the AWS CLI and age installed:

   ```bash
   DATABASE_URL=postgresql://postgres:<password>@<host>:5432/postgres \
   SUPABASE_URL=https://<ref>.supabase.co SUPABASE_SERVICE_ROLE_KEY=<key> \
   BACKUP_BUCKET=<bucket> BACKUP_S3_ENDPOINT=<endpoint> \
   AWS_DEFAULT_REGION=<region> AWS_ACCESS_KEY_ID=<key> \
   AWS_SECRET_ACCESS_KEY=<secret> \
   tool/backup/server_restore.sh <backup>.tar.gz.age birdbreeder-backup.key
   ```

   Every table in the backup is replaced in one transaction, then the
   Storage files are uploaded.
4. In a new project, store the vault secrets for `storage-cleanup` (see
   Deploying): Vault is not part of the backup.

Locally the same scripts work against `supabase start`: leave
`DUMP_TARGET` empty for the backup and use the local `DB_URL` from
`supabase status -o env` for the restore.

## Granting a plan by hand

Testers, friends or support cases get a plan without a store purchase in the
SQL editor of the Supabase dashboard (B-59). `internal` has no limits and
never expires; a later store purchase or expiry replaces a granted plan.

```sql
select public.grant_plan('name@example.org', 'internal');
select public.grant_plan('name@example.org', 'sync_m', now() + interval '3 months');
select public.grant_plan('name@example.org', 'free');
```

## Local development

The Supabase CLI, Docker and, for the Edge Functions, Deno are needed. The
database, auth, storage and the API are started:

```bash
supabase start -x realtime,studio,imgproxy,vector,logflare,supavisor,edge-runtime,mailpit,postgres-meta
```

```bash
supabase db reset
```

```bash
supabase db lint --level warning --fail-on warning
```

```bash
supabase test db
```

```bash
deno test --allow-net --allow-env supabase/functions
```

`db reset` applies `migrations/` to a fresh database; `test db` runs the
pgTAP tests in `tests/`. The Deno tests of the Edge Functions run against the
local stack when `SUPABASE_URL`, `SUPABASE_ANON_KEY` and
`SUPABASE_SERVICE_ROLE_KEY` are set (`supabase status -o env` prints them);
without them only the unit tests run. CI runs all of it on every pull
request.

## Running the app against the local server

Builds without a server stay local-only. To try the online account, start the
stack with the Edge Functions (leave `edge-runtime` out of the `-x` list, so
deleting an account works too) and pass the URL and the public key that
`supabase status -o env` prints as `API_URL` and `PUBLISHABLE_KEY`:

```bash
flutter run -d chrome -t lib/main_development.dart --dart-define=SUPABASE_URL=http://127.0.0.1:54321 --dart-define=SUPABASE_PUBLISHABLE_KEY=<PUBLISHABLE_KEY>
```

Locally, email confirmations are off, so a new account is signed in at once.
Transfer links need the website (package 3.6); until then pass no
`BIRDBREEDER_WEB_URL` and the app shares the code only.

## Rules for migrations

- Migrations only add. A mistake is fixed with a new migration, never by
  editing one that has been applied to `dev` or `prod`.
- Every table has row level security. Business tables are written only
  through the RPCs.
- Business columns mirror the Drift tables, with the types from chapter 03.
  They are nullable on the server because a push carries only the fields that
  changed.
- Keys never live in this folder. The local keys that `supabase start` prints
  are the public demo keys of the local stack.
