#!/bin/sh
# Starts Meilisearch, waits until it is healthy, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "host=${MEILI_BIND:-127.0.0.1}"
  echo "port=${MEILI_PORT:-7700}"
} > "$PILO_OUTPUT"
