# Uptime Kuma

Uptime Kuma 2: monitors for HTTP, TCP, ping and more, notifications, and public status pages.

## Use it

1. Add the package to your Board and place it on a Host with Docker and Compose.
2. Apply, then open the `url` output.
3. The first person to open it creates the admin account. Do that right away, before the address is shared.

## Settings

| Name                | Default     | Meaning                                                              |
| ------------------- | ----------- | -------------------------------------------------------------------- |
| `UPTIME_KUMA_PORT`  | `3001`      | Host port                                                            |
| `UPTIME_KUMA_BIND`  | `127.0.0.1` | Listen address. Put a proxy with HTTPS in front before exposing it.  |

## Notes

The image is pinned by digest and follows the 2.x line. Monitors, history and the admin account live on the volume;
removing the Node never deletes it. The Docker socket is not mounted, so Uptime Kuma cannot watch other containers.
