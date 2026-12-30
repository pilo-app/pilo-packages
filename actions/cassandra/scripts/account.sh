#!/bin/sh
# Runs inside the container: makes the configured superuser and disables the default account. Safe to run again.
set -eu
umask 077
# cqlsh reads the password from a file, so it is not on a command line.
login() {
  printf '[PlainTextAuthProvider]\nusername = %s\npassword = %s\n' "$1" "$2" > /tmp/credentials
  cqlsh --credentials /tmp/credentials -e "$3"
}
trap 'rm -f /tmp/credentials' EXIT
user="$CASSANDRA_USER"
if login "$user" "$CASSANDRA_PASSWORD" "SELECT now() FROM system.local" > /dev/null 2>&1; then exit 0; fi
# The default account appears a few seconds after the server starts listening.
tries=0
until login cassandra cassandra "SELECT now() FROM system.local" > /dev/null 2>&1; do
  tries=$((tries + 1))
  if [ "$tries" -ge 30 ]; then
    echo "cannot sign in: the password of $user does not match the one set on the first start" >&2
    exit 1
  fi
  sleep 5
done
printf "CREATE ROLE IF NOT EXISTS %s WITH SUPERUSER = true AND LOGIN = true AND PASSWORD = '%s';\n" "$user" "$CASSANDRA_PASSWORD" > /tmp/role.cql
login cassandra cassandra "SOURCE '/tmp/role.cql'"
rm -f /tmp/role.cql
if [ "$user" != cassandra ]; then
  login "$user" "$CASSANDRA_PASSWORD" "ALTER ROLE cassandra WITH LOGIN = false AND SUPERUSER = false"
fi
