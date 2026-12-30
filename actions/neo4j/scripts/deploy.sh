#!/bin/sh
# Starts Neo4j, waits until it answers a query, and reports its addresses.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans
{
  echo "url=http://${NEO4J_BIND:-127.0.0.1}:${NEO4J_PORT:-7474}"
  echo "bolt_url=bolt://${NEO4J_BIND:-127.0.0.1}:${NEO4J_BOLT_PORT:-7687}"
} > "$PILO_OUTPUT"
