# Neo4j

Neo4j Community Edition with the browser and the Bolt protocol.

## Use it

1. Set the `NEO4J_PASSWORD` secret.
2. Apply.
3. Open the `url` output and sign in as `neo4j`.

## Settings

| Name | Meaning |
| --- | --- |
| `NEO4J_PORT` | Browser port |
| `NEO4J_BOLT_PORT` | Bolt port |

## Notes

The password is set on the first start only; change it later with `ALTER CURRENT USER`. Community Edition is one server with one database.
