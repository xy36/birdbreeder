#!/usr/bin/env bash
# Puts a backup made by server_backup.sh back into a Supabase project.
#
#   tool/backup/server_restore.sh <backup.tar.gz.age> <age identity file>
#
# Environment:
#   DATABASE_URL               Postgres connection of the target, as the
#                              postgres user
#   SUPABASE_URL               project URL, for the Storage files
#   SUPABASE_SERVICE_ROLE_KEY  writes the Storage files
#   BACKUP_BUCKET, BACKUP_S3_ENDPOINT, AWS_ACCESS_KEY_ID,
#   AWS_SECRET_ACCESS_KEY, AWS_DEFAULT_REGION   where the files are stored
#
# The target must already have the schema: run the migrations up to the one
# named in last_migration.txt first. Every table in the backup is emptied
# and filled with the backup's rows in one transaction, so a failure leaves
# the target as it was. Storage files are uploaded afterwards, replacing
# files of the same name; they come from the S3 storage, not the archive.
set -euo pipefail

file=${1:?usage: server_restore.sh <backup.tar.gz.age> <identity>}
identity=${2:?usage: server_restore.sh <backup.tar.gz.age> <identity>}
: "${DATABASE_URL:?set DATABASE_URL}"
: "${BACKUP_BUCKET:?set BACKUP_BUCKET}"
: "${BACKUP_S3_ENDPOINT:?set BACKUP_S3_ENDPOINT}"
here=$(cd "$(dirname "$0")" && pwd)

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
age -d -i "$identity" "$file" | tar -C "$work" -xzf -
backup="$work/backup"
echo "Backup from $(cat "$backup/created_at.txt")," \
  "schema up to $(cat "$backup/last_migration.txt")."

tables=$(grep -oE '^COPY "[a-z_]+"\."[a-z_]+"' "$backup/data.sql" \
  | cut -d' ' -f2)
# DELETE, not TRUNCATE: TRUNCATE ... CASCADE would reach into Supabase's own
# tables. With replication_role replica no foreign key fires, so the order
# does not matter.
clear=$(for table in $tables; do printf 'DELETE FROM %s;\n' "$table"; done)
psql "$DATABASE_URL" -v ON_ERROR_STOP=1 --single-transaction -q \
  -c "SET session_replication_role = replica" \
  -c "$clear" \
  -f "$backup/data.sql"
echo "Database restored ($(echo "$tables" | wc -l) tables)."

node "$here/storage.mjs" restore "$backup/files.jsonl" "$identity"
