#!/bin/sh
# Migrates if asked, then starts the application with the queue worker and scheduler if asked.
set -eu
: "${LARAVEL_GO_IMAGE:?LARAVEL_GO_IMAGE is required}"
: "${APP_KEY:?APP_KEY is required}"
: "${DATABASE_URL:?DATABASE_URL is required}"
: "${REDIS_URL:?REDIS_URL is required}"
compose() { docker compose -p "$PILO_PROJECT" -f compose.yaml "$@"; }
if [ "${LARAVEL_GO_MIGRATE:-false}" = "true" ]; then
  compose --profile tools run --rm -T --no-deps console migrate --force
fi
profiles=""
for process in queue scheduler; do
  case "$process" in
    queue) wanted="${LARAVEL_GO_QUEUE:-false}" ;;
    scheduler) wanted="${LARAVEL_GO_SCHEDULER:-false}" ;;
  esac
  if [ "$wanted" = "true" ]; then
    profiles="$profiles${profiles:+,}$process"
  else
    compose --profile "$process" rm -sf "$process" >/dev/null
  fi
done
COMPOSE_PROFILES="$profiles" compose up -d --wait --remove-orphans --force-recreate
echo "url=${APP_URL:-http://localhost:8000}" > "$PILO_OUTPUT"
