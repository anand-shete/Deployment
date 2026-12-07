# Basic commands

Basic commands every Linux developer must know

> View as markdown recommended

## Getting Help and Shell Basics

| Command                | Description                                            |
| ---------------------- | ------------------------------------------------------ |
| `man <cmd>`            | Open the manual page for a command                     |
| `<cmd> --help`         | Short usage summary for a command                      |
| `which <cmd>`          | List the path of the executable                        |
| `echo "Hello"`         | Print text to the terminal                             |
| `echo "Hello" > file`  | Overwrite text to a file                               |
| `echo "Hello" >> file` | Append text to the EOF                                 |
| `cmd1 \| cmd2`         | **Pipe:** send the output of `cmd1` as input to `cmd2` |
| `cmd1 && cmd2`         | Run `cmd2` only if `cmd1` succeeded                    |
| `env`                  | List all environment variables                         |
| `export VAR=value`     | Set an environment variable for the current shell      |
| `echo $PATH`           | List the directories searched for commands             |
| `history`              | List command history                                   |

## File and Directory Commands

| Command                     | Description                                           |
| --------------------------- | ----------------------------------------------------- |
| `man hier`                  | Detailed information about Linux folder structure     |
| `pwd`                       | List the current working directory                    |
| `ls -la`                    | List all files (including hidden) with details        |
| `cd`                        | Change directory                                      |
| `mkdir`                     | Create a directory (errors out if it already exists)  |
| `rm <file>`                 | Delete a file                                         |
| `rm -r <dir>`               | ⚠️ Delete a directory recursively                     |
| `touch <file>`              | Create an empty file                                  |
| `cp <source> <destination>` | Copy a file from source to destination                |
| `mv <source> <destination>` | Move or rename a file, you can also use glob patterns |
| `ln -s <target> <link>`     | Create a symbolic link (shortcut) to `<target>`       |

## Search Files and Text

| Command                    | Description                                                     |
| -------------------------- | --------------------------------------------------------------- |
| `find`                     | Search for files and directories                                |
| `find <dir> -name "*.log"` | Search for files/dirs with name matching `*.log` inside `<dir>` |
| `grep`                     | Search for lines matching string or regex                       |
| `grep -rn "text" <dir>`    | Search inside `<dir>` recursive, showing line numbers           |
| `sed`                      | Stream editor for filtering and transforming text inside files  |
| `awk`                      | Text processing and manipulating language of Linux              |
| `cut`, `sort`, `uniq`,...  | Some other important commands when dealing with log files       |

## File Viewing & Editing

| Command                | Description                                                |
| ---------------------- | ---------------------------------------------------------- |
| `cat <file>`           | View contents of a file                                    |
| `less <file>`          | View file with scroll support                              |
| `head <file>`          | List the first 10 lines of a file                          |
| `tail <file>`          | List the last 10 lines of a file                           |
| `tail -f <file>`       | Follow a file as it grows (live logs), `Ctrl+C` to stop    |
| `nano <file>`          | Open file in nano text editor                              |
| `vim <file>`           | Open file in vim text editor                               |
| `wc <file>`            | Prints the number of lines, words and characters of a file |
| `diff <file1> <file2>` | Compares files line by line                                |

## User Commands

| Command         | Description                                           |
| --------------- | ----------------------------------------------------- |
| `who`           | List logged-in users                                  |
| `whoami`        | List current logged-in user                           |
| `passwd <user>` | Change user password                                  |
| `id <user>`     | List user ID (UID), group ID (GID) and other details  |
| `sudo <cmd>`    | Run a command with root privileges                    |
| `sudo -i`       | Interactive root shell with root env variables        |
| `su <user>`     | Switch user to another                                |
| `adduser`       | Add a user (or a group with `adduser --group`)        |
| `usermod`       | Modify a user account (add, remove user from group)   |
| `deluser`       | Delete a user (`--remove-home` also deletes home dir) |

## Permissions

| Command                         | Description                                                              |
| ------------------------------- | ------------------------------------------------------------------------ |
| `groups <user>`                 | Shows all groups user is in                                              |
| `chown <user> <file>`           | Change ownership for a `<file>`                                          |
| `chown :<group> <file>`         | Change only the group (keep the owner unchanged)                         |
| `chown <user>:<group> <file>`   | Change both owner and `<group>` for a `<file>`                           |
| `chown -R <user>:<group> <dir>` | Change ownership for a `<dir>` and its subdirectories                    |
| `chmod 755 <file>`              | Change mode for a file. (r=4, w=2, x=1). Digits are owner, group, others |
| `chmod +x <file>`               | Make a file executable (e.g. a script)                                   |

## Process Management

| Command                 | Description                                            |
| ----------------------- | ------------------------------------------------------ |
| `ps aux`                | List all processes                                     |
| `ps aux \| grep <name>` | Find a process by name                                 |
| `lsof -i :<PORT>`       | List which process is using `<PORT>` (may need `sudo`) |
| `kill <PID>`            | Gracefully kill process                                |
| `pkill <name>`          | Gracefully kill processes by name                      |
| `kill -9 <PID>`         | ⚠️ Forcefully kill process, last resort                |
| `<cmd> &`               | Run a command in the background                        |
| `jobs`                  | List background jobs of the current shell              |
| `Ctrl+C` / `Ctrl+Z`     | Stop the running command / suspend it                  |

## Scheduling

| Command      | Description                     |
| ------------ | ------------------------------- |
| `crontab -e` | Edit your scheduled (cron) jobs |
| `crontab -l` | List your scheduled (cron) jobs |

## Disk and Storage Commands

| Command                    | Description                                      |
| -------------------------- | ------------------------------------------------ |
| `lsblk`                    | List block devices (disks & partitions)          |
| `umount /mount/path`       | Unmount a filesystem, like ejecting a USB safely |
| `mount /fs /path/to/mount` | Mounts a filesystem                              |
| `df -h`                    | Shows disk usage of all filesystems              |
| `du -sh <dir>`             | Check disk usage of a file or directory          |

## Network Commands

| Command                                | Description                                                |
| -------------------------------------- | ---------------------------------------------------------- |
| `ip a`                                 | List all network interfaces                                |
| `ss -tulnp`                            | Socket statistics. Modern replacement for `netstat`        |
| `ping google.com`                      | Test connectivity to a host                                |
| `wget <url>`                           | Download files via HTTP/HTTPS or FTP                       |
| `curl <url>`                           | Client URL, transfer data (e.g. call an API)               |
| `ssh user@host`                        | Get secure access to a machine                             |
| `ssh-keygen`                           | Generate an SSH key pair                                   |
| `ssh-copy-id user@host`                | Install your public key on a server for passwordless login |
| `scp file.txt user@server:/home/user/` | Securely copy files over SSH                               |
| `rsync -avz <src> user@host:<dest>`    | Sync files over SSH, only transfers what changed           |

## System and Performance Monitoring

| Command    | Description                                                      |
| ---------- | ---------------------------------------------------------------- |
| `uname -a` | Shows system information like kernel release, architecture, etc. |
| `lscpu`    | Shows information about the CPU architecture                     |
| `uptime`   | Shows system uptime and load averages                            |
| `top`      | Shows real-time system resource usage                            |
| `htop`     | Real-time system monitor (install via `apt`)                     |
| `free -h`  | Shows memory usage                                               |
| `dmesg`    | Shows kernel messages (may need `sudo`)                          |

## Package Management (Debian-based systems)

| Command                              | Description                                               |
| ------------------------------------ | --------------------------------------------------------- |
| `apt list --installed`               | List installed packages                                   |
| `dpkg -l \| grep <package>`          | Search for an installed package on this system            |
| `apt search <package>`               | Search for a package in the repositories                  |
| `apt show <package>`                 | List detailed info about a package                        |
| `sudo apt update`                    | Refresh the list of available packages and their versions |
| `sudo apt upgrade`                   | Install the latest versions of packages that have updates |
| `sudo apt install <package>`         | Install a package                                         |
| `sudo apt install /path/to/file.deb` | Install software from a local .deb file                   |
| `sudo apt remove <package>`          | Remove a package                                          |
| `sudo apt purge <package>`           | Remove package and config files                           |

## Archiving and Compression

- **`tar` flags:** `-c` create, `-x` extract, `-t` list, `-z` gzip, `-v` verbose, `-f` file
- **`zip` flags:** `-r` (recursive), `-e` (encrypt), `-q` (quiet), `-x` (exclude)
- **`unzip` flags:** `-d` (destination dir), `-l` (list), `-o` (overwrite), `-q` (quiet)

| Command                        | Description                                                    |
| ------------------------------ | -------------------------------------------------------------- |
| `tar -cvf <result> <dir>`      | Create a tar archive from a dir and call it `<result>`         |
| `tar -xvf <file.tar>`          | Extract a .tar archive (also works for .tar.gz)                |
| `tar -xvf <file.tar> -C <dir>` | Extract a .tar archive to a specific `<dir>`                   |
| `tar -tvf <file.tar>`          | List files inside a tar archive before extracting              |
| `tar -czvf <result> <dir>`     | Create a tar.gz archive (a tar archive compressed with gzip)   |
| `zip <result> <file>`          | Create a zip archive `<result>` from one or more files         |
| `zip -r <result> <dir>`        | Create a zip archive `<result>` from a dir (`-r` is recursive) |
| `unzip -l <file.zip>`          | See the contents before extracting a zip file                  |
| `unzip <file>`                 | Extract a zip archive                                          |
| `unzip <file> -d <dir>`        | Extract a zip archive to a specific `<dir>`                    |

## ⚠️ Danger Zone

These can destroy data or break the system. Double-check the path and target before pressing Enter.

- `rm -rf <dir>`: deletes without asking, no undo
- `chown -R` / `chmod -R`: a wrong path changes thousands of files
- `kill -9`: no cleanup, can leave corrupted state
- `fdisk`, `mkfs`: can wipe disks (intentionally left out of this basics list)
