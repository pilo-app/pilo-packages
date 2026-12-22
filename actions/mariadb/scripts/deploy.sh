#!/bin/sh
# Starts MariaDB, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${MARIADB_BIND:-127.0.0.1}"
  echo "port=${MARIADB_PORT:-3306}"
  echo "database=${MARIADB_DATABASE:-app}"
  echo "user=${MARIADB_USER:-app}"
} > "$PILO_OUTPUT"
