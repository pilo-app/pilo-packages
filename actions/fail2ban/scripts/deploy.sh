#!/bin/sh
# Writes the jail settings, starts Fail2ban and reports which jails are active.
set -eu
mkdir -p data/jail.d
cat > data/jail.d/pilo.local <<JAIL
[DEFAULT]
bantime = ${FAIL2BAN_BANTIME:-1h}
findtime = ${FAIL2BAN_FINDTIME:-10m}
maxretry = ${FAIL2BAN_MAXRETRY:-5}
ignoreip = ${FAIL2BAN_IGNOREIP:-127.0.0.1/8 ::1}
backend = auto

[sshd]
enabled = ${FAIL2BAN_SSHD:-true}
port = ${FAIL2BAN_SSH_PORT:-ssh}
logpath = ${FAIL2BAN_SSHD_LOG:-/var/log/auth.log}
JAIL
if [ -n "${FAIL2BAN_EXTRA_JAILS:-}" ]; then
  printf '\n%s\n' "$FAIL2BAN_EXTRA_JAILS" >> data/jail.d/pilo.local
fi
docker compose -p "$PILO_PROJECT" -f compose.yaml up -d --wait --remove-orphans --force-recreate
{
  echo "jails=$(docker compose -p "$PILO_PROJECT" exec -T fail2ban fail2ban-client status | sed -n 's/.*Jail list:[[:space:]]*//p' | tr -d ' ')"
} > "$PILO_OUTPUT"
