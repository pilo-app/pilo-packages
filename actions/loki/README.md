# Loki

Grafana Loki, a log database, on one server.

## Use it

1. Add the package, place it on a Host and apply.
2. Send logs to it, for example with the Alloy package, and read them in Grafana.
3. To reach it from another Node, put both on the same Board Network and use `http://loki:3100` (the Node's name).

## Limits

- No sign-in: keep it on `127.0.0.1` or a Board Network, never open to the internet.
- One server, with files on a volume.
