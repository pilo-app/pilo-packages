# Elasticsearch

Elasticsearch as a single node. Sign-in is on; HTTP is not encrypted, so keep it on the Host or behind a TLS proxy.

## Use it

1. Set the `ELASTIC_PASSWORD` secret.
2. Apply. The first start takes a minute or two.
3. Sign in as the administrator.

## Settings

| Name | Meaning |
| --- | --- |
| `ELASTICSEARCH_PORT` | Host port |
| `ELASTICSEARCH_HEAP` | Java heap |

## Notes

Machine learning is off. Elasticsearch is offered under the Elastic License, SSPL or AGPL; read them before you offer it as a service. A Linux Host needs `vm.max_map_count` of at least 262144: `sysctl -w vm.max_map_count=262144`. The password is applied on the first start only.
