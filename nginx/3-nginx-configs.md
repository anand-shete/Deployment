## Nginx configurations

Below example configurations show only server block. The full config looks like

```sh
events {}

http {
    # Paste following block templates here
}

```

### Hosting 2 simple websites `nginx1.test` and `nginx2.test`

```sh
server {
    listen 80;
    server_name nginx1.test;

    return 200 "First Nginx website!\n";
}


server {
    listen 80;
    server_name nginx2.test;

    return 200 "Second Nginx website!\n";
}
```

### Serve static files using Nginx

```sh

include /etc/nginx/mime.types;              # use types present in /etc/nginx directory

server {

    listen 80;
    server_name nginx.test;

    root /srv/nginx-handbook-projects/static-demo;  # root directive serves static files
}
```

### Cache static content

```sh
server {

    listen 80;
    server_name nginx-handbook.test;

    root /srv/nginx-handbook-demo/static-demo;

    location ~* \.(css|js|jpg)$ {
        access_log off;

        add_header Cache-Control public;                # cache response by anyone (user, intermediate server...)
        add_header Pragma public;
        add_header Vary Accept-Encoding;
        expires 1M;                                     # cache files for 1 month
    }
}
```

### `try_files` to try for multiple files from `root` directive

```sh
server {

    listen 80;
    server_name anandshete.dev;

    root /srv/nginx-handbook-projects/static-demo;
    try_files $uri /not_found;                          # Check if the file specified by $uri exists. Else, serve /not_found

    try_files $uri $uri/ /not_found;                    # Try for $uri first, then as a directory. Else, serve /not_found
    location /not_found {
        return 404 "sadly, you've hit a brick wall buddy!\n";
    }
}
```

### Nginx reverse proxy configuration

```sh
server {     
    listen 80;                                  # Nginx will handle request from default HTTP port 80 for 0.0.0.0
    server_name anandshete.dev;                 # Your domain name

    location / {
        proxy_pass http://localhost:3000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }

    # Add your static files configuration here, if required...
}
```

### Nginx Load balancer configuration

```sh
upstream backend_servers {
    server localhost:3001;
    server localhost:3002;
    server localhost:3003;
}

server {

    listen 80;
    server_name anandshete.dev;

    location / {
        proxy_pass http://backend_servers;
    }
}
```

### Nginx `websocket` location block

```sh
    location /socket.io/ {
        proxy_pass http://app2_backend; # Same upstream as your API

        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection "upgrade";

        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;

        # Disable cache for sockets
        proxy_cache_bypass $http_upgrade;
    }
```

### Nginx configuration for a `t2.micro` instance

```sh
upstream app1_backend {
    server 127.0.0.1:3000;
    keepalive 32;                                   # Always keep 32 connections open with backend app
}

server {
    listen 80;
    server_name blogify.anandshete.dev;

    # if application processes large videos, images set max payload size to 10 MB instead of default 1MB
    # client_max_body_size 10M;

    # If your app uses websockets, add seperate location block

    # Pass requests starting with /api/v1/ to backend server
    location /api/v1/ {
        proxy_pass http://app1_backend;            # `app1_backend` must be unique accross nginx configs

        proxy_http_version 1.1;                    # use http 1.1 instead of default 1.0
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;

        # Keepalive support
        proxy_set_header Connection "";

        # timeouts
        proxy_read_timeout 90;
        proxy_connect_timeout 90;
        proxy_send_timeout 90;
    }
}
```
