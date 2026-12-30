# Typesense

Typesense as a single node, with its data on a named volume.

## Use it

1. Set the `TYPESENSE_API_KEY` secret.
2. Apply.
3. Send the key in the `X-TYPESENSE-API-KEY` header. Make narrower keys for applications.

## Settings

| Name | Meaning |
| --- | --- |
| `TYPESENSE_PORT` | Host port |

## Notes

The index is held in memory, so the Host needs RAM for the whole data set.
