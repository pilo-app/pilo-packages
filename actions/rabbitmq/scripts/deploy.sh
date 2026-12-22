#!/bin/sh
# Starts RabbitMQ, waits until it is ready, and reports where it listens.
set -eu
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans
{
  echo "host=${RABBITMQ_BIND:-127.0.0.1}"
  echo "port=${RABBITMQ_AMQP_PORT:-5672}"
  echo "management_url=http://${RABBITMQ_MANAGEMENT_BIND:-127.0.0.1}:${RABBITMQ_MANAGEMENT_PORT:-15672}"
  echo "user=${RABBITMQ_DEFAULT_USER:-pilo}"
  echo "vhost=/"
} > "$PILO_OUTPUT"
