#!/bin/sh
# Writes Loki's configuration, starts it and waits until it takes requests.
set -eu
cat > config.yaml <<CONFIG
auth_enabled: false
server:
  http_listen_port: 3100
common:
  path_prefix: /loki
  replication_factor: 1
  ring:
    kvstore:
      store: inmemory
  storage:
    filesystem:
      chunks_directory: /loki/chunks
      rules_directory: /loki/rules
schema_config:
  configs:
    - from: 2024-01-01
      store: tsdb
      object_store: filesystem
      schema: v13
      index:
        prefix: index_
        period: 24h
limits_config:
  retention_period: ${LOKI_RETENTION:-744h}
compactor:
  working_directory: /loki/compactor
  retention_enabled: true
  delete_request_store: filesystem
analytics:
  reporting_enabled: false
CONFIG
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --wait-timeout 600 --remove-orphans --force-recreate
# The image has no shell to check itself with, so a container beside it asks.
docker run --rm --network "container:$(docker compose -p "$PILO_PROJECT" -f compose.yaml ps -q loki)" \
  busybox:1.37@sha256:5b0da975d434fb4475a57a353c505122dffbe8b066b7414a3a4391e20bc41028 sh -c 'for i in $(seq 1 90); do wget -q -O /dev/null http://127.0.0.1:3100/ready && exit 0; sleep 2; done; exit 1'
echo "url=http://${LOKI_BIND:-127.0.0.1}:${LOKI_PORT:-3100}" > "$PILO_OUTPUT"
