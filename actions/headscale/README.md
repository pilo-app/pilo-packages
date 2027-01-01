# Headscale

[Headscale](https://headscale.net), a self-hosted control server for Tailscale clients, with the
[Headplane](https://headplane.net) web panel.

## Use it

1. Point a domain at the Host and add a proxy with HTTPS, such as the Caddy package, in front of port 8080.
2. Add this package, set `HEADSCALE_URL` to that `https://` address and the `HEADPLANE_COOKIE_SECRET` secret
   (`openssl rand -hex 16` makes one).
3. Apply.
4. Run the `panel-key` operator and keep the key.
5. Reach the panel through SSH: `ssh -L 3000:127.0.0.1:3000 user@host`, then open `http://localhost:3000/admin` and
   sign in with the key.
6. Add a user, then a device: `tailscale up --login-server <your URL>`.

## People and devices

Users and their devices are managed in the panel. Access rules between devices are Headscale's policy.

## Limits

- Devices need HTTPS in front of Headscale; the package does not set it up.
- Relayed connections use Tailscale's public DERP servers.
- The panel shows Headscale's configuration but cannot change it; change the package's settings and apply.
- The panel does not use the Docker socket, so it cannot restart Headscale.

## Data

The database and keys live on a volume; removing the Node never deletes them.
