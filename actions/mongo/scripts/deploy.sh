#!/bin/sh
# Starts MongoDB, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${MONGO_BIND:-127.0.0.1}"
  echo "port=${MONGO_PORT:-27017}"
  echo "database=${MONGO_INITDB_DATABASE:-app}"
  echo "user=${MONGO_INITDB_ROOT_USERNAME:-root}"
  echo "auth_source=admin"
} > "$PILO_OUTPUT"
