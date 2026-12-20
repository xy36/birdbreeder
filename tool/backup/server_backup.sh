#!/usr/bin/env bash
# Writes an encrypted backup of a Supabase project: the data of every table
# (accounts included) and every Storage file (B-57, B-66).
#
#   tool/backup/server_backup.sh <output.tar.gz.age>
#
# Environment:
#   SUPABASE_URL               project URL, for the Storage files
#   SUPABASE_SERVICE_ROLE_KEY  reads every Storage file
#   DUMP_TARGET                "--remote" for the linked project (needs
#                              SUPABASE_DB_PASSWORD), empty for the local one
#   SUPABASE_BIN               Supabase CLI, default "supabase"
#   RECIPIENTS                 age public keys, default recipients.txt here
#
# The schema is not part of the backup: it is in supabase/migrations, so a
# restore first brings the target to the same migration (see README).
set -euo pipefail

out=${1:?usage: server_backup.sh <output.tar.gz.age>}
here=$(cd "$(dirname "$0")" && pwd)
recipients=${RECIPIENTS:-$here/recipients.txt}
supabase=${SUPABASE_BIN:-supabase}
if ! grep -q '^age1' "$recipients" 2>/dev/null; then
  echo "No age public key in $recipients" >&2
  exit 2
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
backup="$work/backup"
mkdir -p "$backup/storage"

# Login records and rate limits are noise; Storage rows come back with the
# files, and the buckets with the migrations.
target=()
if [ "${DUMP_TARGET:-}" = "--remote" ]; then
  target=(--remote --password "$SUPABASE_DB_PASSWORD")
fi
"$supabase" db dump --data-only --use-copy "${target[@]}" \
  -x auth.audit_log_entries,public.rate_limits -f "$work/dump.sql"
# The CLI quotes exclude patterns, so `storage.*` would match nothing; the
# Storage blocks are cut out here instead.
awk '/^COPY "storage"\./ { skip = 1 } !skip { print } skip && /^\\\.$/ { skip = 0 }' \
  "$work/dump.sql" > "$backup/data.sql"
find "$here/../../supabase/migrations" -name '*.sql' -printf '%f\n' | sort \
  | tail -1 > "$backup/last_migration.txt"
node "$here/storage.mjs" export "$backup/storage"
date -u +%Y-%m-%dT%H:%M:%SZ > "$backup/created_at.txt"

tar -C "$work" -czf - backup | age -R "$recipients" > "$out"
echo "Backup written to $out ($(du -h "$out" | cut -f1))."
