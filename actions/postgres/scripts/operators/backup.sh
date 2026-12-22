#!/bin/sh
# Writes a compressed dump of the database to BACKUP_DIR (default ./backups) and prints its path.
set -eu
dir="${BACKUP_DIR:-./backups}"
mkdir -p "$dir"
file="$dir/${POSTGRES_DB:-app}-$(date -u +%Y%m%dT%H%M%SZ).sql.gz"
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T postgres \
  pg_dump -U "${POSTGRES_USER:-postgres}" -d "${POSTGRES_DB:-app}" --no-owner | gzip > "$file"
echo "$file"
