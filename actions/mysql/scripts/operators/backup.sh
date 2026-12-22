#!/bin/sh
# Writes a compressed dump of the database to BACKUP_DIR (default ./backups) and prints its path.
set -eu
dir="${BACKUP_DIR:-./backups}"
mkdir -p "$dir"
file="$dir/${MYSQL_DATABASE:-app}-$(date -u +%Y%m%dT%H%M%SZ).sql.gz"
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T mysql sh -c \
  'exec mysqldump -uroot -p"$MYSQL_ROOT_PASSWORD" --single-transaction --routines --no-tablespaces --set-gtid-purged=OFF "$MYSQL_DATABASE"' | gzip > "$file"
echo "$file"
