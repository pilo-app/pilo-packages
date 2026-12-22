#!/bin/sh
# Sends one notification by email. The router writes the payload (schema/send.json) as JSON on stdin.
set -eu
: "${SMTP_HOST:?SMTP_HOST is required}"
: "${SMTP_FROM:?SMTP_FROM is required}"
: "${SMTP_TO:?SMTP_TO is required}"
payload="$(cat)"
port="${SMTP_PORT:-587}"
security="${SMTP_SECURITY:-starttls}"
timeout="${SMTP_TIMEOUT_SECONDS:-10}"

# Quotes and backslashes in a value must be escaped inside a curl config.
esc() { printf '%s' "$1" | sed 's/\\/\\\\/g; s/"/\\"/g'; }

# Addresses end up in message headers: refuse anything that could add a header.
case "$SMTP_FROM$SMTP_TO$SMTP_HOST" in
  *[![:print:]]*) echo "SMTP_FROM, SMTP_TO and SMTP_HOST must be one line of printable text" >&2; exit 2 ;;
esac

subject="$(printf '%s' "$payload" | jq -r '"[" + (.severity | ascii_upcase) + "] " + .title' | tr -d '\r\n')"
text="$(printf '%s' "$payload" | jq -r '
  .title + "\n\n" + .body
  + (if (.deep_link // "") != "" then "\n\nOpen in Pilo: " + .deep_link else "" end)
  + "\n\n--\nEvent: " + .event_type + "\nTime: " + .occurred_at
  + ((.resource_refs // {}) | to_entries | map("\n" + .key + ": " + .value) | join(""))')"

message="$(mktemp)"
trap 'rm -f "$message"' EXIT
{
  printf 'From: %s\n' "$SMTP_FROM"
  printf 'To: %s\n' "$SMTP_TO"
  printf 'Subject: =?UTF-8?B?%s?=\n' "$(printf '%s' "$subject" | base64 | tr -d '\n')"
  printf 'Date: %s\n' "$(LC_ALL=C date -u '+%a, %d %b %Y %H:%M:%S +0000')"
  printf 'MIME-Version: 1.0\nContent-Type: text/plain; charset=UTF-8\nContent-Transfer-Encoding: base64\n\n'
  printf '%s\n' "$text" | base64
} > "$message"

case "$security" in
  tls) url="smtps://$SMTP_HOST:$port"; options="" ;;
  starttls) url="smtp://$SMTP_HOST:$port"; options="--ssl-reqd" ;;
  none) url="smtp://$SMTP_HOST:$port"; options="" ;;
  *) echo "SMTP_SECURITY must be starttls, tls or none" >&2; exit 2 ;;
esac

# Recipients: one --mail-rcpt for each address. The sign-in goes in through a config on stdin.
rcpts=""
for address in $(printf '%s' "$SMTP_TO" | tr ',' ' '); do rcpts="$rcpts --mail-rcpt $address"; done
{
  printf 'url = "%s"\n' "$(esc "$url")"
  if [ -n "${SMTP_USER:-}" ]; then printf 'user = "%s:%s"\n' "$(esc "$SMTP_USER")" "$(esc "${SMTP_PASSWORD:-}")"; fi
} | curl --silent --show-error --max-time "$timeout" $options --mail-from "$SMTP_FROM" $rcpts \
  --upload-file "$message" --config -
