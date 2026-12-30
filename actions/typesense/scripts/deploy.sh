#!/bin/sh
# Starts Typesense, waits until it is healthy, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "host=${TYPESENSE_BIND:-127.0.0.1}"
  echo "port=${TYPESENSE_PORT:-8108}"
} > "$PILO_OUTPUT"
