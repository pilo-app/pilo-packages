# Cassandra

Apache Cassandra 5 as a single node, with password sign-in turned on.

## Use it

1. Set the `CASSANDRA_PASSWORD` secret.
2. Apply. The first start takes a minute or two.
3. Connect with `cqlsh` or a driver on port 9042.

## Settings

| Name | Meaning |
| --- | --- |
| `CASSANDRA_PORT` | Host port |
| `CASSANDRA_USER` | Superuser |
| `CASSANDRA_HEAP` | Java heap |

## Notes

The first Apply creates your account and then disables the default `cassandra` account. Between the start and that step the default account exists, so keep the first Apply on `127.0.0.1`. One node has no replica: it is not highly available.
