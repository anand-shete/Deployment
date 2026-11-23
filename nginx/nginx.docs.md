# Nginx

Nginx is a high-performance web server, reverse proxy server, and load balance written in C. It is widely used for serving websites and applications due to its speed, scalability, and flexibility.

## Documentations

- [Official Nginx Documentation](https://nginx.org/en/docs)
- [Beginners guide](https://www.freecodecamp.org/news/the-nginx-handbook)
- [Make sure to check](https://github.com/iam-veeramalla/nginx-zero-to-hero)
- [Custom Nginx config](https://www.digitalocean.com/community/tools/nginx)
- [Command line parameters](https://nginx.org/en/docs/switches.html)
- [Serving Static Content](https://github.com/iam-veeramalla/nginx-zero-to-hero/blob/main/02-nginx-as-web-server.md)
- [Reverse proxy server](https://github.com/iam-veeramalla/nginx-zero-to-hero/blob/main/03-nginx-as-reverse-proxy.md)
- [Nginx as Load Balancer](https://github.com/iam-veeramalla/nginx-zero-to-hero/blob/main/04-nginx-as-load-balancer.md)
- [How nginx processes a request](https://nginx.org/en/docs/http/request_processing.html)

## Web server

A web server is software that serves static files (like .html, .css, .js, .png) over HTTP. When users visit your website, the web server responds with these files. NGINX is one of the fastest and most popular web servers used for this purpose.

## Reverse proxy

A reverse proxy is a server that receives client requests and forwards them to backend servers running locally, then sends the response back to the client.

## Upstream and Downstream server

Upstream servers refer to traffic going from a client towards the source or high-level infra, in this case application server. upstream block defines a group of backend servers that will handle requests forwarded by Nginx
Downstream server refer to the traffic going back to the client

## Nginx Processes

There are two types of processes in Nginx, Master process and worker process. When Nginx starts, it uses a multi-process model:

- **1 Master process** → manages configuration, signals, restarts
- **1 Worker process (default)** → do the actual work: handle client requests, read/write sockets, etc.

Each **worker process is single-threaded**. The kernel (via epoll, kqueue, etc.) distributes incoming client connections across the workers. So, workers don’t talk to each other, but they do share the same listening sockets — the OS hands requests to whichever worker is free.
That’s not load balancing like an external reverse proxy, but more like load distribution across CPU cores. This is where Nginx shines: it avoids threads, uses event-driven I/O, and leverages multiple processes to scale efficiently across CPUs.

## Configuration File’s Structure

Simple directive — ends with a semicolon`;`
Block directive — surrounded by a `{}`
Context — a block directive having another `{}` is called context

> The events and http directives reside in the main context, server in http, and location in server.

## Connection processing methods

The "connection processing method" refers to the kernel-level mechanism Nginx uses to monitor multiple client connections efficiently. Nginx is designed to be event-driven and asynchronous. When compiled on a platform:
It automatically selects the most efficient available method (epoll on Linux, kqueue on macOS/BSD).
If that’s not available, it falls back to poll, then select.
To check which method is currently being used, run

```sh
nginx -V
```

Look for line that mentions something like `--with-epoll_module`

## How nginx processes a request

Each server block directive inside the config file is just a virtual server — think of it as a routing rule for handling requests differently based on domain/port.  
In HTTP, Host refers to the value inside the `Host`: header of the incoming HTTP request. In Nginx, the `server_name` directive matches this Host header. Let’s say someone does:

```sh
curl -H "Host: google.com" http://<your-server-ip>
```

If you don’t define a `server_name` block for `google.com`, Nginx just picks the first matching server block. That’s bad. A misconfigured site could respond to garbage domains.

If you want to return a specific status code for a virtual server, you do that by using `return` directive;

```sh
    server {
        listen 80 default_server;
        server_name _;
        return 444;
    }
A common production practice is to use this server block
    server {
        listen 80 default_server;
        server_name _;
        return 444;
    }
```

This block Catches all unmatched domains, Drops the connection with no response, Used for bot protection and junk traffic filtering

## TODO

nginx event driven architecture
non-blocking behavioud
concurrency handling in nginx
