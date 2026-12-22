#!/bin/sh
# Starts HTTP service, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "url=http://${APP_BIND:-127.0.0.1}:${APP_PORT:-8080}"
} > "$PILO_OUTPUT"
