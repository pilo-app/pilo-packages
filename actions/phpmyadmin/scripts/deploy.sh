#!/bin/sh
# Starts phpMyAdmin, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "url=http://${PMA_BIND:-127.0.0.1}:${PMA_HTTP_PORT:-8081}"
} > "$PILO_OUTPUT"
