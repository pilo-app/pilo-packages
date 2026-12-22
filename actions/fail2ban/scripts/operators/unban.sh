#!/bin/sh
# Lifts the ban on one address in every jail. Set UNBAN_IP.
set -eu
: "${UNBAN_IP:?UNBAN_IP is required}"
docker compose -p "$PILO_PROJECT" exec -T fail2ban fail2ban-client unban "$UNBAN_IP"
