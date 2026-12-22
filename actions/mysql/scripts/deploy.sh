#!/bin/sh
# Starts MySQL, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${MYSQL_BIND:-127.0.0.1}"
  echo "port=${MYSQL_PORT:-3306}"
  echo "database=${MYSQL_DATABASE:-app}"
  echo "user=${MYSQL_USER:-app}"
} > "$PILO_OUTPUT"
