#!/bin/sh
# Runs one application command in the image. Set CONSOLE_ARGS, for example "migrate:status".
set -eu
: "${CONSOLE_ARGS:?CONSOLE_ARGS is required}"
cd "$(dirname "$0")/../.."
# shellcheck disable=SC2086
docker compose -p "$PILO_PROJECT" -f compose.yaml --profile tools run --rm -T --no-deps console $CONSOLE_ARGS
