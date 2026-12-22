#!/bin/sh
# Prints every jail with its banned addresses.
set -eu
for jail in $(docker compose -p "$PILO_PROJECT" exec -T fail2ban fail2ban-client status | sed -n 's/.*Jail list:[[:space:]]*//p' | tr -d ' ' | tr ',' ' '); do
  docker compose -p "$PILO_PROJECT" exec -T fail2ban fail2ban-client status "$jail"
done
