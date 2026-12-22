#!/bin/sh
# Sends a test notification through the configured webhook.
set -eu
now="$(date -u +%Y-%m-%dT%H:%M:%SZ)"
printf '{"event_type":"test","severity":"info","title":"Pilo test notification","body":"This channel works.","deep_link":"","resource_refs":{},"occurred_at":"%s"}' "$now" | sh "$(dirname "$0")/../send.sh"
echo "sent"
