# ELK stack

Logstash takes your logs, Elasticsearch keeps them and Kibana shows them. It needs about 4 GB of memory.

## Use it

1. Add the template to your Board and place every Node on the same Host.
2. **Create one Board Network and put every Node on it.** The template cannot do this yet, and without it the Nodes
   cannot reach each other.
3. Set the `ELASTIC_PASSWORD`, `KIBANA_PASSWORD` and `KIBANA_ENCRYPTION_KEY` secrets.
4. Apply. Sign in to Kibana as `elastic`.

Elasticsearch needs `vm.max_map_count` of at least 1048576 on the Host:
`sysctl -w vm.max_map_count=1048576`, and the same line in `/etc/sysctl.d/` to keep it after a restart.

Keep the Nodes' names: they are the addresses the Nodes use for each other.
