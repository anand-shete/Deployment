## Installation

Install the pm2 npm package globally

```sh
npm install pm2@latest -g
```

## Start & Manage

```sh
pm2 start path/to/server.js
```

| Option                          | Description                             |
| ------------------------------- | --------------------------------------- |
| `--name <app_name>`             | Specify an app name                     |
| `--watch`                       | Watch and Restart app when files change |
| `--max-memory-restart <200MB>`  | Set memory threshold for app reload     |
| `--log <log_path>`              | Specify your log file                   |
| `--arg1 arg2 arg3`              | Pass extra arguments to the script      |
| `--restart-delay <delay in ms>` | Delay between automatic restarts        |
| `--time`                        | Prefix logs with time                   |
| `--no-autorestart`              | Do not auto restart app                 |
| `--cron <cron_pattern>`         | Specify cron for forced restart         |
| `--no-daemon`                   | Attach to application log               |
| `-i max`                        | Start application in cluster mode       |

### Examples

Start a new app with a custom name

```sh
pm2 start <id>
```

Execute npm `<script>`

```sh
pm2 start npm --name "test-app" -- run <script>
```

> any options to the npm command must be after `--`

| Name               | Description              |
| ------------------ | ------------------------ |
| `pm2 start <id>`   | Start app from PM2       |
| `pm2 stop <id>`    | Stop app from PM2        |
| `pm2 delete <id>`  | Delete app from PM2      |
| `pm2 restart <id>` | Hard Restart (fork mode) |
| `pm2 reload <id>`  | Zero downtime restart    |

## Monitor

| Name            | Description                                   |
| --------------- | --------------------------------------------- |
| `pm2 show <id>` | Show exact folder path, log paths, and uptime |
| `pm2 list`      | Show all running apps, status, CPU, and RAM   |
| `pm2 monit`     | Open live interactive dashboard               |

## Logs

| Name                 | Description                                    |
| -------------------- | ---------------------------------------------- |
| `pm2 logs`           | Show log stream                                |
| `pm2 logs --err`     | Show error logs                                |
| `pm2 logs --out`     | Show access logs                               |
| `pm2 logs --lines n` | Show lines from last `n` lines                 |
| `pm2 flush`          | Empty all current log files to free disk space |

## Auto Start on Boot

| Name                  | Description                                                                                     |
| --------------------- | ----------------------------------------------------------------------------------------------- |
| `pm2 startup systemd` | Outputs command that creates pm2 service and enables it (`/etc/systemd/system/pm2-app.service`) |
| `pm2 save`            | Save current process list at `/home/app/.pm2/dump.pm2` so it survives reboots                   |

> `<id>` is the app name or the index of the process in pm2 list

## Modules

PM2 module to automatically rotate logs of processes managed by PM2.

```sh
pm2 install pm2-logrotate
```

> Docs at https://www.npmjs.com/package/pm2-logrotate

## PM2 Reload vs Restart

| Point               | `pm2 reload`                                                                                                     | `pm2 restart`                                                                                        |
| ------------------- | ---------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| Execution Process   | Sequential (Rolling): Boots Worker 2 → waits for "ready" → kills Worker 1. Repeats for all workers.              | Simultaneous (Hard): Instantly sends a kill signal to all processes at once, then starts new ones.   |
| User Downtime       | 0 Seconds: Nginx/load balancer routes traffic to active workers while old ones swap out.                         | 1–5 Seconds: Users hitting the site during the reboot get a 502 Bad Gateway or connection drop.      |
| Execution Mode      | Requires **Cluster Mode** (exec_mode: 'cluster').                                                                | Works in Both (fork and cluster modes).                                                              |
| Active Requests     | Graceful: Waits for in-flight HTTP requests to finish before shutting down the old worker.                       | Abrupt: Cuts off active HTTP requests mid-flight (unless you write custom SIGINT handlers).          |
| Version Overlap     | Brief overlap: For a few seconds, old code and new code run side-by-side in different workers.                   | No overlap: All old code stops completely before any new code starts serving traffic.                |
| Database Migrations | Risky for breaking changes: Old workers running alongside new ones can crash if a DB column was renamed/deleted. | Safe for breaking changes: Ensures no old code queries a newly altered database schema.              |
| Memory & Leaks      | Clears per worker: Slowly refreshes RAM as each worker gets replaced one by one.                                 | Instant wipe: Immediately clears all stuck processes, hung sockets, and memory leaks across the app. |
| Stateful Apps       | Breaks WebSockets / local RAM: Clients connected to an old worker get disconnected when it swaps.                | Expected reset: Cleanly resets local states, caches, and WebSocket pools all at once.                |

## notes

see all pm2 managed projects

```sh
pm2 jlist | python3 -c "import sys, json; [print(f\"{p['name']} | CWD: {p['pm2_env']['pm_cwd']} | Script: {p['pm2_env']['pm_exec_path']}\") for p in json.load(sys.stdin)]"
```

all running node and python processes and their start commands

```sh
ps -eo user,pid,cmd | grep -E "node|python|gunicorn|uvicorn|pm2" | grep -v grep
```

all ports using node and python

```sh
sudo ss -tulpn | grep -E "node|python"
```
