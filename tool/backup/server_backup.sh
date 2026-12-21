#!/usr/bin/env bash
# Writes an encrypted backup of a Supabase project: the data of every table
# (accounts included) and every Storage file (B-57, B-66).
#
#   tool/backup/server_backup.sh <target>
#
# Stored in S3, below <target>/ (for example "dev"):
#   <target>-<time>.tar.gz.age     the database, one per run
#   manifests/<target>-<time>.jsonl the Storage files that belong to it
#   files/...                      every Storage file, encrypted, once
# The newest KEEP backups stay, and the files they list.
#
# Environment:
#   SUPABASE_URL               project URL, for the Storage files
#   SUPABASE_SERVICE_ROLE_KEY  reads every Storage file
#   DUMP_TARGET                "--remote" for the linked project (needs
#                              SUPABASE_DB_PASSWORD), empty for the local one
#   SUPABASE_BIN               Supabase CLI, default "supabase"
#   RECIPIENTS                 age public keys, default recipients.txt here
#   KEEP                       backups to keep, default 30
#   BACKUP_BUCKET, BACKUP_S3_ENDPOINT, AWS_ACCESS_KEY_ID,
#   AWS_SECRET_ACCESS_KEY, AWS_DEFAULT_REGION   the S3 storage
#
# The schema is not part of the backup: it is in supabase/migrations, so a
# restore first brings the target to the same migration (see README).
set -euo pipefail

target=${1:?usage: server_backup.sh <target>}
: "${BACKUP_BUCKET:?set BACKUP_BUCKET}"
: "${BACKUP_S3_ENDPOINT:?set BACKUP_S3_ENDPOINT}"
here=$(cd "$(dirname "$0")" && pwd)
export RECIPIENTS=${RECIPIENTS:-$here/recipients.txt}
keep=${KEEP:-30}
supabase=${SUPABASE_BIN:-supabase}
if ! grep -q '^age1' "$RECIPIENTS" 2>/dev/null; then
  echo "No age public key in $RECIPIENTS" >&2
  exit 2
fi

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
backup="$work/backup"
mkdir -p "$backup"

# Login records and rate limits are noise; Storage rows come back with the
# files, and the buckets with the migrations.
remote=()
if [ "${DUMP_TARGET:-}" = "--remote" ]; then
  remote=(--remote --password "$SUPABASE_DB_PASSWORD")
fi
"$supabase" db dump --data-only --use-copy "${remote[@]}" \
  -x auth.audit_log_entries,public.rate_limits -f "$work/dump.sql"
# The CLI quotes exclude patterns, so `storage.*` would match nothing; the
# Storage blocks are cut out here instead.
awk '/^COPY "storage"\./ { skip = 1 } !skip { print } skip && /^\\\.$/ { skip = 0 }' \
  "$work/dump.sql" > "$backup/data.sql"
find "$here/../../supabase/migrations" -name '*.sql' -printf '%f\n' | sort \
  | tail -1 > "$backup/last_migration.txt"
date -u +%Y-%m-%dT%H:%M:%SZ > "$backup/created_at.txt"
node "$here/storage.mjs" backup "$target" "$backup/files.jsonl"

s3() { aws s3 "$@" --endpoint-url "$BACKUP_S3_ENDPOINT" --only-show-errors; }
root="s3://$BACKUP_BUCKET/$target"
name="$target-$(date -u +%Y-%m-%dT%H%M%SZ)"
tar -C "$work" -czf - backup | age -R "$RECIPIENTS" > "$work/archive"
# The manifest goes first and leaves last, so no backup is without one.
s3 cp "$backup/files.jsonl" "$root/manifests/$name.jsonl"
s3 cp "$work/archive" "$root/$name.tar.gz.age"

# Names hold the time, so sorting them sorts by age.
old=$(aws s3 ls "$root/" --endpoint-url "$BACKUP_S3_ENDPOINT" \
  | awk '$4 ~ /\.tar\.gz\.age$/ { print $4 }' | sort | head -n "-$keep")
for file in $old; do
  s3 rm "$root/$file"
  s3 rm "$root/manifests/${file%.tar.gz.age}.jsonl"
done
node "$here/storage.mjs" prune "$target"
echo "Backup $name stored ($(du -h "$work/archive" | cut -f1) without files)."
