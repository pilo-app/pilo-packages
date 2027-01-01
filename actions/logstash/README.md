# Logstash

Takes Beats on port 5044 and JSON lines on port 5000 and writes them to Elasticsearch.

## Use it

1. Add Elasticsearch and this package and put both on one Board Network.
2. Set `ELASTIC_PASSWORD`, the same for both, and apply.
3. Send a line: `echo '{"message":"hello"}' | nc 127.0.0.1 5000`.

## Limits

- The pipeline is fixed: no filters of your own yet.
- The inputs have no sign-in or TLS: do not open them to the internet.
- It writes as the `elastic` user.
