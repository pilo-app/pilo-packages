#!/bin/sh
# Prints a new API key, which is what the panel asks for at sign-in. It ends after 90 days.
set -eu
cd "$(dirname "$0")/../.."
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T headscale headscale apikeys create --expiration 90d
