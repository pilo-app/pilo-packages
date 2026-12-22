#!/bin/sh
# Starts OpenObserve, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  i=0
  until curl -fsS -o /dev/null "http://127.0.0.1:${OPENOBSERVE_PORT:-5080}/healthz"; do
    i=$((i + 1))
    [ "$i" -le 60 ] || { echo "OpenObserve did not become ready" >&2; docker compose -p "$PILO_PROJECT" logs --tail 20 >&2; exit 1; }
    sleep 2
  done
  echo "url=http://${OPENOBSERVE_BIND:-127.0.0.1}:${OPENOBSERVE_PORT:-5080}"
  echo "user=$ZO_ROOT_USER_EMAIL"
} > "$PILO_OUTPUT"
