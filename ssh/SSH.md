# SSH

1. Create a key on host
   `ssh-keygen -f ~/.ssh/oracle-vm -C oracle-vm`

2. Change file permission on host
   `chmod 600 ~/.ssh/oracle-vm`

3. Add private key to ssh-agent on host
   `ssh-add ~/.ssh/oracle-vm`

4. Temporarily enable Password authentication in server
   `sudo vim /etc/ssh/sshd_config`
   Modify the following lines
   `PasswordAuthentication yes`
   `KbdInteractiveAuthentication yes`
   Restart SSH service
   `sudo systemctl restart ssh`

5. Add public key to `~/.ssh/authorized_keys` file of server from host
   `ssh-copy-id -i ~/.ssh/oracle-vm anand@10.210.33.141`

6. Connect via SSH
   `ssh -i ~/.ssh/oracle-vm anand@10.210.33.141`

7. Disable the Password authentication
   `sudo vim /etc/ssh/sshd_config`
   Restart SSH service
   `sudo systemctl restart ssh`

# Debug Connection

```sh
ssh -i ~/.ssh/oracle-vm -vvv anand@10.210.33.141
```






## Setup FileZilla
Edit -> Setting -> SFTP -> Add key file
Win + R -> sysdm.cpl -> System Properties -> Remote -> Allow remote connection to computer
File -> Site Manager -> Protocol -> SFTP -> Enter host,port:22, Normal login, username:ubuntu -> Connect