# Monitoring stack

The metrics of a Linux Host and the logs of its containers, in Grafana.

## Use it

1. Add the template to your Board and place every Node on the same Host.
2. **Create one Board Network and put every Node on it.** The template cannot do this yet, and without it the Nodes
   cannot reach each other.
3. Set the `GF_SECURITY_ADMIN_PASSWORD` secret.
4. Apply. Open Grafana; both data sources are already there.

Keep the Nodes' names: they are the addresses the Nodes use for each other.
