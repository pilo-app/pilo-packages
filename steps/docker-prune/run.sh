#!/bin/sh
# Removes unused images and build cache. Volumes and containers are left alone.
set -eu
hours="${PILO_INPUT_OLDER_HOURS:-168}"
case "$hours" in *[!0-9]*|'') echo "the hours must be a whole number" >&2; exit 1 ;; esac
all=""
[ "${PILO_INPUT_ALL_IMAGES:-false}" = "true" ] && all="--all"
images="$(docker image prune --force $all --filter "until=${hours}h")"
cache="$(docker builder prune --force --filter "until=${hours}h")"
freed="$(printf '%s\n%s\n' "$images" "$cache" | sed -n 's/^Total[^:]*:[[:space:]]*//p' | tr '\n' ' ')"
echo "reclaimed=$freed" >> "$PILO_OUTPUT"
