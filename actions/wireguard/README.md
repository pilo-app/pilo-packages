# WireGuard

WireGuard VPN with the [wg-easy](https://github.com/wg-easy/wg-easy) web panel.

## Use it

1. Add the package to your Board and place it on a Linux Host with Docker and Compose.
2. Set `WIREGUARD_HOST` to the Host's public domain or IP address, and the `WIREGUARD_ADMIN_PASSWORD` secret.
3. Open UDP port 51820 in the Host's firewall and in your provider's.
4. Apply.
5. Open the panel. It listens on the Host only, so reach it through SSH:
   `ssh -L 51821:127.0.0.1:51821 user@host`, then open `http://localhost:51821`.
6. Create one client per device and hand over its QR code or configuration file.

## People and devices

The panel adds, disables and removes clients and shows what each one has transferred. A client can be given an end
date. The panel has one administrator account made here; it is not a directory of users with roles.

## Settings read only once

`WIREGUARD_HOST`, `WIREGUARD_PORT`, `WIREGUARD_ADMIN_USER` and the password are written to the volume on the first
start. Change them later in the panel. A changed `WIREGUARD_PORT` also has to be set in the panel, or devices cannot
connect.

## Limits

- IPv4 only.
- The panel has no HTTPS of its own. To open it to the network, put a proxy with HTTPS in front.
- The kernel needs WireGuard (Linux 5.6 or later). The container asks for `NET_ADMIN`.

## Data

Keys, clients and settings live on the volume; removing the Node never deletes it.
