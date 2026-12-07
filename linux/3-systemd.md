# systemd

**systemd** is the primary system and service manager for most modern Linux distributions. When a Linux machine boots up, the kernel loads first and immediately starts systemd as Process ID (PID) `1`.

## units

systemd abstracts system resources into declarative configuration files called units such as `.service` (background daemons), `.socket` (network/IPC sockets), `.timer` (cron-like scheduled jobs), and `.mount` (filesystem mount points)

> unit files precedence:

1. default: `/usr/lib/systemd/system/`
2. runtime: `/run/systemd/system/`
3. local user: `/etc/systemd/system/`

### Typical unit file

```sh
[Unit]
# Human-readable name shown in status and logs
Description=My Background Application
# Wait for network stack to be up before starting (ordering only)
After=network-online.target
Wants=network-online.target

[Service]
# Process startup behavior ('simple' = foreground process, default)
Type=simple
# Run as an unprivileged user/group instead of root
User=appuser
Group=appgroup
# Directory the app executes from
WorkingDirectory=/opt/myapp
# Load environment variables from a file (optional '-' ignores if missing)
EnvironmentFile=-/etc/myapp/env
# Absolute path to the executable and its arguments
ExecStart=/opt/myapp/bin/server --port 8080
# Automatically restart if the process crashes (non-zero exit)
Restart=on-failure
# Wait 5 seconds before restarting to prevent crash loops
RestartSec=5s

[Install]
# Attach to standard multi-user boot target when 'systemctl enable' is run
WantedBy=multi-user.target
```

## Popular systemd CLI

- `systemctl`: Controls and inspects systemd services, units, and system power states.

- `journalctl`: Queries and filters centralized system and service logs from systemd-journald.

- `systemd-analyze`: Profiles system boot performance and visualizes unit dependency trees.

- `timedatectl`: Configures the system clock, timezone, and NTP time synchronization.

- `hostnamectl`: Views and sets the system's hostname and machine metadata.

- `loginctl`: Manages active user login sessions, seats, and session power states.

- `resolvectl`: Inspects and manages local DNS resolution, caches, and DNSSEC settings.

- `networkctl`: Monitors and configures network interfaces managed by systemd-networkd.

- `systemd-run`: Launches commands or scripts as transient, isolated systemd services or timers.

## systemctl

systemctl is the main command-line tool for controlling systemd, the system and service manager used by most modern Linux distributions

Start (Activate) specific unit for the current session.

```sh
systemctl start <unit>
```

Stop (Deactivate) a running unit.

```sh
systemctl stop <unit>
```

Show runtime status of units.

```sh
systemctl status <unit | PID>
```

Create symlink to start service at boot

```sh
systemctl enable <unit>
```

Disable a unit from starting at boot

```sh
systemctl disable <unit>
```

## journalctl

`journalctl` is a Linux command-line tool used to view and filter logs collected by systemd-journald from the kernel, services, and system processes.

| Option                         | Description                       |
| ------------------------------ | --------------------------------- |
| `-f`                           | Live log output                   |
| `-e`                           | End of journal                    |
| `-n 50`                        | Last 50 lines                     |
| `-u <unit>`                    | Display logs for a service        |
| `-k`                           | Kernel messages only              |
| `-b`                           | Current boot logs                 |
| `-b`                           | Previous boot logs                |
| `--disk-usage`                 | Check disk usage                  |
| `--vacuum-time=<time/storage>` | Clean logs by time, storage, etc. |
