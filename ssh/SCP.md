# Copying files using SCP

For SCP to work, ensure that your public key is listed under `~/.ssh/authorized_keys` inside the remote SSH server. If you want to copy files from host (local) machine to remote server, you can use Secure CoPy (SCP)

```sh
scp <file> remote_user@<remote_ip>:<remote_dir>
```

- To copy an entire directory recursively from your local machine to the remote server, run from local terminal:

```sh
scp -r <local_dir> remote_user@<remote_ip>:<remote_dir>
```

- If password based authentication is disabled, then you need to pass ssh key with -i flag

```sh
scp -i path/to/key -r <local_dir> remote_user@<remote_ip>:<remote_dir>
```

- To copy file `remote_file.log` from the remote server to your local machine's current directory

```sh
scp remote_user@<remote_ip>:/var/log/remote_file.log .
```

- To copy file `data.txt` from server1 to server2 from your local machine. Note that Passwords for both remote users will be required.

```sh
scp user1@server1_ip:/path/to/data.txt user2@server2_ip:/path/to/destination
```

- If your remote server is listening on a port other than the default SSH port (22), use the `-P` flag

```sh
scp -P 2222 local_file.txt remote_user@192.168.1.1:/home/remote_user
```

There are many useful options you can configure by reading the manual page.
