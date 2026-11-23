## Nginx commands

| Command                                                                            | Description                           |
| ---------------------------------------------------------------------------------- | ------------------------------------- |
| Verify if nginx is running                                                         | `sudo systemctl status nginx.service` |
| shut down quickly                                                                  | `sudo nginx -s stop`                  |
| shut down gracefully                                                               | `sudo nginx -s quit`                  |
| gracefully shuts down old worker processes essentially giving sero downtime reload | `sudo nginx -s reload`                |
| re-open log files                                                                  | `sudo nginx -s reopen`                |
| test the nginx configuration file for any syntax errors                            | `sudo nginx -t`                       |
| nginx default error log file                                                       | `tail -f /var/log/nginx/error.log`    |
| nginx default access log file                                                      | `tail -f /var/log/nginx/access.log`   |
| displays all the running process related to Nginx accross all users                | `ps aux grep nginx`                   |

## Nginx as Reverse Proxy Server

Remove symlink of the default nginx config file

```sh
sudo rm /etc/nginx/sites-enabled/default
```

Create file with same name as your domain

```sh
sudo vim /etc/nginx/sites-available/test.anandshete.dev
```

Use the config from [Nginx configuration for a `t2.micro` instance](./3-nginx-configs.md) and paste it inside the file. Make sure that you set Websocket headers, `client_max_body_size`, location blocks correctly

Create a symbolic link to enable the configuration

```sh
sudo ln -s /etc/nginx/sites-available/test.anandshete.dev  /etc/nginx/sites-enabled/test.anandshete.dev
```

Go to the DNS management page for your domain and Add an **A Record**

- Type: `A`
- Name: `<subdomain>` only
- Value: `<VM_IP_address>`

Test Nginx configuration and reload

```sh
sudo nginx -t
sudo nginx -s reload
```

After add the record, wait until domain settings are applied. Access subdomain on browser. Check Nginx error logs using

```sh
tail -f /var/log/nginx/error.log
```

## Add SSL certificate

Install Certbot and Nginx plugin

```sh
sudo apt install certbot python3-certbot-nginx
```

Use certbot to get SSL certifiate for your domain.

```sh
sudo certbot --nginx -d api.blogify.anandshete.dev
```

> Certbot auto-renews via cron. Zero maintenance needed once set.
