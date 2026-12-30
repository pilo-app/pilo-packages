#!/bin/sh
# Starts HAProxy, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "url=http://localhost:${HAPROXY_HTTP_PORT:-80}"
} > "$PILO_OUTPUT"
