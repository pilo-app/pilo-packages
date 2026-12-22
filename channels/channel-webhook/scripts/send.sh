#!/bin/sh
# Sends one notification. The router writes the payload (schema/send.json) as JSON on stdin.
# The URL and the signing secret are read from the environment and never printed.
set -eu
: "${WEBHOOK_URL:?WEBHOOK_URL is required}"
body="$(cat)"
timeout="${WEBHOOK_TIMEOUT_SECONDS:-10}"

# Quotes and backslashes in a value must be escaped inside a curl config.
esc() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

# The URL goes in through a config on stdin, so it does not appear in the process list.
if [ -n "${WEBHOOK_SECRET:-}" ]; then
  signature="sha256=$(printf '%s' "$body" | openssl dgst -sha256 -hmac "$WEBHOOK_SECRET" | sed 's/^.* //')"
  printf 'url = "%s"\nheader = "X-Pilo-Signature: %s"\n' "$(esc "$WEBHOOK_URL")" "$signature"
else
  printf 'url = "%s"\n' "$(esc "$WEBHOOK_URL")"
fi | curl --silent --show-error --fail --max-time "$timeout" \
  --request POST --header 'Content-Type: application/json' --header 'User-Agent: Pilo-Webhook/1' \
  --data-binary "$body" --output /dev/null --config -
