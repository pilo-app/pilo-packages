# OpenObserve

One OpenObserve node: logs, metrics and traces in one place, stored on local disk in a volume. It accepts OTLP and the usual log shippers.

## Use it

1. Set `ZO_ROOT_USER_EMAIL` and the secret `ZO_ROOT_USER_PASSWORD`.
2. Apply, then open the `url` output.
3. Send data to `http://<host>:5080/api/<org>/...` or the OTLP endpoint with the root credentials (Basic auth).

## Settings

| Name                    | Default     | Meaning                        |
| ----------------------- | ----------- | ------------------------------ |
| `ZO_ROOT_USER_EMAIL`    | none        | Required. Root user            |
| `ZO_ROOT_USER_PASSWORD` | none        | Required secret. Root password |
| `OPENOBSERVE_PORT`      | `5080`      | Host port                      |
| `OPENOBSERVE_BIND`      | `127.0.0.1` | Listen address                 |

## Notes

- The password must have 8-128 characters with a lowercase letter, an uppercase letter, a digit and a special character, or OpenObserve exits at start. The root account is created on first start only. Changing the values later does not change the stored account.
- Local disk storage suits one node. For a cluster or object storage, copy the package and configure `ZO_S3_*`.
- Removing the Node keeps the volume.
