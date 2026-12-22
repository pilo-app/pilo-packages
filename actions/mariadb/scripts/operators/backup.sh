#!/bin/sh
# Writes a compressed dump of the database to BACKUP_DIR (default ./backups) and prints its path.
set -eu
dir="${BACKUP_DIR:-./backups}"
mkdir -p "$dir"
file="$dir/${MARIADB_DATABASE:-app}-$(date -u +%Y%m%dT%H%M%SZ).sql.gz"
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T mariadb sh -c \
  'exec mariadb-dump -uroot -p"$MARIADB_ROOT_PASSWORD" --single-transaction --routines "$MARIADB_DATABASE"' | gzip > "$file"
echo "$file"
