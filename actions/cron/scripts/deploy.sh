#!/bin/sh
# Renders the crontab, starts the cron container and reports how many jobs it holds.
set -eu
[ -n "${CRON_TABLE:-}" ] || { echo "CRON_TABLE is empty" >&2; exit 1; }
mkdir -p work
printf '%s\n' "$CRON_TABLE" > crontab
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans --force-recreate
{
  printf 'jobs=%s\n' "$(grep -c -v -e '^[[:space:]]*#' -e '^[[:space:]]*$' crontab)"
} > "$PILO_OUTPUT"
