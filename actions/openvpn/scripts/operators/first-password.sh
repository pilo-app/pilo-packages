#!/bin/sh
# Prints the user name and password of the first sign-in to the panel.
set -eu
cd "$(dirname "$0")/../.."
docker compose -p "$PILO_PROJECT" -f compose.yaml exec -T pritunl pritunl default-password
