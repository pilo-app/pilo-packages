# Kibana

Kibana for an Elasticsearch with sign-in.

## Use it

1. Add Elasticsearch and this package and put both on one Board Network.
2. Set `ELASTIC_PASSWORD` (the same for both), `KIBANA_PASSWORD` and `KIBANA_ENCRYPTION_KEY`.
3. Apply Elasticsearch first, then Kibana.
4. Open Kibana and sign in as `elastic`.

## Limits

- Kibana's version must match Elasticsearch's.
- It listens on the Host only and over HTTP; put an HTTPS proxy in front to open it.
