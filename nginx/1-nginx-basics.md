## Installation

Update the indexes of all the packages locally

```sh
sudo apt update
```

Install nginx

```sh
sudo apt install nginx
```

> Make sure that ports 80 and 443 are allowed inbound traffic by security policies of your virtual machine.

Verify nginx is enabled on startup and running

```sh
systemctl status nginx
```

Go to the IP of your virtual machine, you should see the default nginx welcome page!

# Config files

| File / Directory              | Description                                  |
| ----------------------------- | -------------------------------------------- |
| `/etc/nginx/nginx.conf`       | Nginx main configuration file                |
| `/var/www/html/`              | Default web root (HTML/static)               |
| `/var/log/nginx/`             | Logs (access/error)                          |
| `/etc/nginx/sites-available/` | Virtual host configurations go here          |
| `/etc/nginx/sites-enabled/`   | Symbolic links that point to sites-available |
| `/etc/nginx/snippets`         | Reusable configuration chunks                |

> When you add a config file for a domain at `/etc/nginx/sites-available`, you need to add a symbolic link of that in `/etc/nginx/sites-enabled`

# Nginx Directives

- **Block directives**: end with `{ }`. A block directive capable of containing other directives is called a context. There are four core contexts in Nginx:
  - `main` : The global top-level area of the configuration file.
    - `events { }` : Defines how Nginx handles connections. There can be only one events context in configuration file.
    - `http { }` : Defines how Nginx handles HTTP and HTTPS requests. There can be only one http context in configuration file.
    - `server { }` : Nested inside `http` context, each `server` context represents virtual host (website).

- **Simple directive**: consists of the directive name and these are terminated by semicolons eg. `listen 80;`

# Typical Nginx configuration file

```sh
events {}

http {
    server {
        # actual configuration starts here...
    }
}
```

# Variables

- variables can be declared anywhere in config file using `$set <name> <value>`
- Only three types are allowed: String, Integer and Boolean
- Some default varaiables are already used by Nginx. They are listed [here](https://nginx.org/en/docs/varindex.html)

## main

Recommended directives for main block:

- `worker_processes auto;` : auto sets the worker_processes to number of CPU cores
- `error_log /var/log/error.log warn;` : set the min error log level to warn.

## events {}

Recommended directives inside events block:

- `worker_connections 1024;` : set to output from `ulimit -n`

## server {}

Common directives used inside the server block:

- `listen <port>` : Nginx listens for requests on `<port>` for all addresses
- `server_name <domain>`: Each server block has website `<domain>`
- `location <modifiers> <URI>` : Match incoming requests. Refer [location directive](https://www.digitalocean.com/community/tutorials/nginx-location-directive#location-modifiers-explained)

### location block

Common directives used in location block are:

- `return <status> <response>` : Return status code and response. Eg. `return 200 "API healthcheck passed"`, `return 307 /index.html`
- `proxy_pass <URI>` : Pass incoming request to `<URI>`
- `proxy_set_header <name> <value>` : Set header for backend server

### Nginx logs

- Nginx logs are stored inside `/var/log/nginx/` directory
- There are eight levels of error messages:
  - `debug` : Useful debugging information to help determine where the problem lies.
  - `info` : Informational messages that aren't necessary to read but may be good to know.
  - `notice` : Something normal happened that is worth noting.
  - `warn` : Something unexpected happened, however is not a cause for concern.
  - `error` : Something was unsuccessful.
  - `crit` : There are problems that need to be critically addressed.
  - `alert` : Prompt action is required.
  - `emerg` : The system is in an unusable state and requires immediate attention

- Example set minimum error_log to warn, add to server {} block

## Debug

- On receiving error eg. `502 Bad Gateway`, check error logs at `/var/log/nginx/error.log`
