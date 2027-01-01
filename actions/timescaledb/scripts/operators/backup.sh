#!/bin/sh
# Writes a dump of the database to BACKUP_DIR (default ./backups) and prints its path.
set -eu
dir="${BACKUP_DIR:-./backups}"
mkdir -p "$dir"
file="$dir/${POSTGRES_DB:-app}-$(date -u +%Y%m%dT%H%M%SZ).dump"
trap 'rm -f "$file.part"' EXIT
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T timescaledb \
  pg_dump -U "${POSTGRES_USER:-postgres}" -d "${POSTGRES_DB:-app}" -Fc > "$file.part"
mv "$file.part" "$file"
echo "$file"
