# Fail2ban

Fail2ban 1.1 reads log files and bans addresses with too many failures by adding firewall rules on the Host. This package turns on the SSH jail and lets you add others.

## Use it

1. Check that the SSH log exists: `/var/log/auth.log` on Debian and Ubuntu. If the Host only logs to journald, install `rsyslog` first or set `FAIL2BAN_SSHD_LOG` to another file.
2. Add your own address to `FAIL2BAN_IGNOREIP` so a typo cannot lock you out.
3. Apply. The `jails` output lists what is active; the `status` operator shows banned addresses and `unban` lifts one (set `UNBAN_IP`).

## Settings

| Name                   | Default             | Meaning                |
| ---------------------- | ------------------- | ---------------------- |
| `FAIL2BAN_SSHD`        | `true`              | SSH jail on or off     |
| `FAIL2BAN_SSH_PORT`    | `ssh`               | SSH port               |
| `FAIL2BAN_SSHD_LOG`    | `/var/log/auth.log` | SSH log                |
| `FAIL2BAN_LOG_DIR`     | `/var/log`          | Host log directory     |
| `FAIL2BAN_BANTIME`     | `1h`                | Ban time               |
| `FAIL2BAN_FINDTIME`    | `10m`               | Failure window         |
| `FAIL2BAN_MAXRETRY`    | `5`                 | Failures before a ban  |
| `FAIL2BAN_IGNOREIP`    | loopback            | Never banned           |
| `FAIL2BAN_EXTRA_JAILS` | none                | Extra jail definitions |

## Notes

- **Linux only, and it changes the Host firewall.** The container uses the Host network and `NET_ADMIN` to add `iptables` rules.
- Fail2ban cannot ban what it never sees. Behind a proxy that hides client addresses, or inside other containers, ban at the proxy instead.
- Bans live in a database in the Node's data directory and survive restarts; removing the Node keeps them.
- Jails that watch other services need those services' logs under the log directory.
