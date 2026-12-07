## htop

## ss

Socket Statistics `ss` is modern Linux utility used to inspect network sockets and connections

| Flag      | Description                                                          |
| --------- | -------------------------------------------------------------------- |
| `-t`      | Show only TCP sockets                                                |
| `-u`      | Show only UDP sockets                                                |
| `-x`      | Show only Unix domain sockets                                        |
| `-l`      | Show only listening sockets (omitted by default)                     |
| `-a`      | Show both listening and non-listening (established) sockets          |
| `-n`      | Display numeric IP addresses and ports instead of resolving names    |
| `-p`      | Show the process name and PID using the socket (often requires sudo) |
| `-s`      | Print a summary of socket statistics by protocol                     |
| `-4`/`-6` | Filter results to IPv4 or IPv6 only.                                 |

List all processes using port `1234`

```sh
ss -tlnp | grep ':1234'
```

List all active client connections hitting port `1234`

```sh
sudo ss -tnp state established '( sport = :6379 )'
```

## ps

| Flag        | Description               |
| ----------- | ------------------------- |
| `-p <PID>`  | Filter by `<PID>`         |
| `-u <user>` | Filter by `<user>`        |
| `-C <name>` | Filter by command name    |
| `--forest`  | Show ASCII process tree   |
| `--sort`    | Sort by a specific column |

Process Status `ps` takes a snapshot of the processes currently running on your Linux system.

List all process on the system along with CPU and Memory percentages.

```sh
ps aux
```

List every process in system along with its Parent Process ID `PPID` and full command arguments

```sh
ps -ef
```

## Background Processes

### `&`

Start the program, give me its Process ID (PID), and immediately hand my terminal prompt back to shell.

```sh
python long_script.py &
```

- It will still print its stdout logs directly onto your screen, interrupting whatever you are typing.
- If you close your terminal window or lose your SSH connection, the OS sends a `SIGHUP` (Hangup) signal that kills the process.

### `nohup`

No Hangup `nohup` wraps around a command and tells it to ignore the `SIGHUP` signal when your terminal closes.

```sh
nohup python long_script.py &
```

Because `nohup` assumes your terminal might disappear, it automatically detaches the output from your screen and redirects all logs into a file named `nohup.out` in your current directory.

> On its own, `nohup` actually runs in the foreground and ignores hangups. Adding `&` at the end makes it both run in the background and survive closing the terminal.
