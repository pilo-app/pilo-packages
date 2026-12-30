# Meilisearch

Meilisearch in production mode, with its index on a named volume.

## Use it

1. Set the `MEILI_MASTER_KEY` secret.
2. Apply.
3. Use the master key to read the search and admin keys from `/keys`, and give applications those, not the master key.

## Settings

| Name | Meaning |
| --- | --- |
| `MEILI_PORT` | Host port |

## Notes

A newer Meilisearch cannot open the data of an older one without a dump or an explicit upgrade. Make a dump before raising the version.
