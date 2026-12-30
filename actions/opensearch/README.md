# OpenSearch

OpenSearch as a single node with the security plugin on.

## Use it

1. Set the `OPENSEARCH_PASSWORD` secret.
2. Apply. The first start takes a minute or two.
3. Sign in as the administrator.

## Settings

| Name | Meaning |
| --- | --- |
| `OPENSEARCH_PORT` | Host port |
| `OPENSEARCH_HEAP` | Java heap |

## Notes

**It uses the demo TLS certificates shipped in the image, which are public.** Keep it on `127.0.0.1` or behind your own TLS proxy, and do not treat its HTTPS as protection on an open network. A Linux Host needs `vm.max_map_count` of at least 262144: `sysctl -w vm.max_map_count=262144`. The password is applied on the first start only.
