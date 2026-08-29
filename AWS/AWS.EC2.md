## Deploy node application in EC2

Update package indexes

```sh
sudo apt update
```

Install Node.js into server, get the script [here](https://nodejs.org/en/download)
Use `scp` or clone the repository into the VPS

```sh
git clone <project-url>
```

Install dependencies, setup `.env` file and install PM2

```sh
npm install pm2 -g
```

Run the npm start script from the root where your .env file is present

```sh
pm2 start <path/to/server.js> --name <name>
```

Your app is now running on localhost

> Make sure that your path to server.js is from the root because the dotenv package looks for `.env` file in current working directory.

> To execute prod script from package.json: `pm2 start npm --name "test-app" -- run prod`

> Update the IP address of your EC2 machine to MongoDB Atlas production project under Database and Network access > IP Access List.

## Nginx as Reverse Proxy

To setup Nginx as reverse proxy server, refer to [nginx.txt](../Nginx/nginx.txt) line 42.

## Adding SSL certificate to domain

Install Certbot and Nginx plugin

```sh
sudo apt install certbot python3-certbot-nginx
```

Use certbot to get SSL certifiate for your domain.

```sh
sudo certbot --nginx -d api.blogify.anandshete.dev
```

> Certbot auto-renews via cron. Zero maintenance needed once set.

## Secure Shell Copy (SCP)

Make sure that you remove the `node_modules` and other big directories and files.

```sh
scp /path/to/local/file <username>@<ip>:/path/on/remote/server
```

To copy a directory, use the -r flag. Make sure to delete `node_modules`

```sh
scp -i <path_to_privKey> -r /path/to/local/dir <username>@<ip>:/path/on/remote/server
```

> For more information about SCP, refer to [virtualbox.txt](../Virtualbox/virtualbox.txt) line no. 70

## Create swapfile

Allocate 2GB (128MB x 16 blocks) to a file named `/swapfile`

```sh
sudo dd if=/dev/zero of=/swapfile bs=128M count=16
```

For security, only the root user should have read/write access to swap data.

```sh
sudo chmod 600 /swapfile
```

Marks the file as a Linux swap area.

```sh
sudo mkswap /swapfile
```

Activate it immediately for the current session.

```sh
sudo swapon /swapfile
```

Append the mount instruction to your file systems table to keep swap after reboot

```sh
echo '/swapfile none swap sw 0 0' | sudo tee -a /etc/fstab
```

Check current swapiness

```sh
cat /proc/sys/vm/swappiness
```

Switch to swap only after server memory is full

```sh
sudo sysctl vm.swappiness=10
echo 'vm.swappiness=10' | sudo tee -a /etc/sysctl.conf
```

Verify

```sh
free -h
```

> You now have 1GB of high-speed RAM + 2GB of emergency "slow" RAM.

## Persist PM2 processes after Reboot

Generate the startup script

```sh
pm2 startup
```

Execute the output command starting from `sudo env PATH=...` in terminal

Save current running processes to pm2's persistant dump file

```sh
pm2 save
```

## Change SSH default port

Go to EC2 instance > security > Inbound > Edit Inbound rules
Type: Custom TCP
Port range: 4832 (random)
CIDR block: `0.0.0.0/0` (since we are on mobile hotspot)
Save rules
SSH into EC2 instance and open file

```sh
sudo systemctl edit ssh.socket
```

Add below the line `### Anything between here and the comment below will become the contents of the drop-in file`

```sh
[Socket]
ListenStream=
ListenStream=0.0.0.0:4832
ListenStream=[::]:4832
```

This binds 4832 to all incoming rules. Restart SSH socket service

```sh
sudo systemctl restart ssh.socket
```

Before closing, test the connection

```sh
ssh -p 4832 -i <private-key.pem> ubuntu@your-server-ip
```

Delete rule for Port 22 from Inboud rules

> If you fuck up, create same instance with same OS config and detach and reattach volumes after changing ssh config
