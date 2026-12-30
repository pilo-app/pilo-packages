# InfluxDB

InfluxDB 3 Core with its data on a named volume. Every request needs a token.

## Use it

1. Make a token: `echo apiv3_$(openssl rand -hex 32)`, and set it as the `INFLUXDB_TOKEN` secret.
2. Apply.
3. Write line protocol to `/api/v3/write_lp` and query `/api/v3/query_sql` with `Authorization: Bearer <token>`.

## Settings

| Name | Meaning |
| --- | --- |
| `INFLUXDB_PORT` | Host port |

## Notes

The token is registered on the first start only; changing the secret later has no effect. Core is made for recent data; long-range queries are part of InfluxDB 3 Enterprise.
