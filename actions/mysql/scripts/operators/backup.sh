#!/bin/sh
# Writes a compressed dump of the database to BACKUP_DIR (default ./backups) and prints its path.
set -eu
dir="${BACKUP_DIR:-./backups}"
mkdir -p "$dir"
file="$dir/${MYSQL_DATABASE:-app}-$(date -u +%Y%m%dT%H%M%SZ).sql.gz"
# The pipe would hide a failed dump behind gzip, so the failure is noted, and only a whole dump gets its name.
trap 'rm -f "$file.part" "$file.failed"' EXIT
{ docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T mysql sh -c \
  'exec mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction --routines --no-tablespaces --set-gtid-purged=OFF "$MYSQL_DATABASE"' || : > "$file.failed"; } | gzip > "$file.part"
[ ! -e "$file.failed" ] || { echo "the dump failed" >&2; exit 1; }
mv "$file.part" "$file"
echo "$file"
