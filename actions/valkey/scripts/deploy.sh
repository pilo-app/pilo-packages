#!/bin/sh
# Starts Valkey, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${VALKEY_BIND:-127.0.0.1}"
  echo "port=${VALKEY_PORT:-6379}"
} > "$PILO_OUTPUT"
