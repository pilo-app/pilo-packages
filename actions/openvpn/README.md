# OpenVPN

OpenVPN with the [Pritunl](https://pritunl.com) web panel.

## Use it

1. Add the package to your Board and place it on a Linux `amd64` Host with Docker and Compose.
2. Open UDP port 1194 in the Host's firewall and in your provider's.
3. Apply.
4. Run the `first-password` operator to get the first user name and password.
5. Open the panel. It listens on the Host only, so reach it through SSH:
   `ssh -L 9443:127.0.0.1:9443 user@host`, then open `https://localhost:9443`. The certificate is self-signed.
6. Change the password. Add an organisation and its users.
7. Add a server with protocol **UDP** and port **1194**, attach the organisation and start it.
8. Download each user's profile and import it into an OpenVPN client.

## Limits

- `amd64` only: Pritunl's image is not built for `arm64`.
- One VPN port is published. A second server in the panel is not reachable.
- Some Pritunl features, such as single sign-on, need a paid Pritunl subscription.
- The image is built from Pritunl's releases by a community project,
  [jippi/docker-pritunl](https://github.com/jippi/docker-pritunl), not by Pritunl.
- The container asks for `NET_ADMIN` and the `/dev/net/tun` device.

## Data

Users and settings live in MongoDB, keys on a second volume; removing the Node never deletes them. The database has no
password and is reachable only by Pritunl.
