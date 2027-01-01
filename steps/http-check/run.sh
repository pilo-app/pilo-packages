#!/bin/sh
# Asks an address until it answers 2xx or 3xx. The Host needs curl.
set -eu
: "${PILO_INPUT_URL:?the address is required}"
attempts="${PILO_INPUT_ATTEMPTS:-30}"
delay="${PILO_INPUT_DELAY:-2}"
case "$PILO_INPUT_URL" in http://*|https://*) ;; *) echo "the address must start with http:// or https://" >&2; exit 1 ;; esac
command -v curl >/dev/null || { echo "curl is not installed on the Host" >&2; exit 1; }
i=1
while :; do
  status="$(curl -s -o /dev/null -w '%{http_code}' --max-time 10 -- "$PILO_INPUT_URL" || true)"
  case "$status" in 2??|3??) break ;; esac
  [ "$i" -lt "$attempts" ] || { echo "the address answered $status after $attempts attempts" >&2; exit 1; }
  i=$((i + 1))
  sleep "$delay"
done
echo "status=$status" >> "$PILO_OUTPUT"
