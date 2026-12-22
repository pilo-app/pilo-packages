#!/bin/sh
# Runs one artisan command in the application image. Set ARTISAN_ARGS, for example "migrate:status".
set -eu
: "${ARTISAN_ARGS:?ARTISAN_ARGS is required}"
cd "$(dirname "$0")/../.."
# shellcheck disable=SC2086
docker compose -p "$PILO_PROJECT" -f compose.yaml --profile tools run --rm -T --no-deps migrate php artisan $ARTISAN_ARGS
