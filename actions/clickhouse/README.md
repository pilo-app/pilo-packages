# ClickHouse

ClickHouse 26.8, the long-term support release, as a single server. Data is kept on a named volume and a password is required.

## Use it

1. Set the `CLICKHOUSE_PASSWORD` secret.
2. Apply. The Node is ready when the server answers a query.
3. Query it over HTTP on port 8123 or with `clickhouse-client` on port 9000.

## Settings

| Name | Meaning |
| --- | --- |
| `CLICKHOUSE_PORT` | HTTP port |
| `CLICKHOUSE_NATIVE_PORT` | Native port |
| `CLICKHOUSE_USER` | First user |
| `CLICKHOUSE_DB` | First database |

## Notes

The user and database are created on the first start only. Changing the secret later does not change the password; use `ALTER USER`. Removing the Node keeps the data volume.
