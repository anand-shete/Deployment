Ways to run a backend like production giving you HTTPS, a real hostname, or a public URL so you can test webhooks, OAuth, and cookies on your machine.

## /etc/hosts

`/etc/hosts` maps a name to an IP before DNS is queried. Use `127.0.0.1` so the name only hits this machine. A LAN IP (like `10.210.33.141`) is only useful if another device on the same network should reach this host.

```
sudo nano /etc/hosts
# add:
127.0.0.1   nginx.test
```

Visit `http://nginx.test` (or HTTPS if you terminated TLS). The app or Nginx must listen and have a matching `server_name`.

## HTTPS on localhost (mkcert)

Browsers trust mkcert because it installs a local Certificate Authority on your machine. A raw OpenSSL self-signed cert will still show a warning. `fs.readFileSync` paths are relative to the process working directory, not to `server.js`.

```
sudo apt install mkcert libnss3-tools
mkcert -install
mkcert localhost 127.0.0.1 ::1
```

That writes `localhost.pem` and `localhost-key.pem` in the current directory. Keep them at the project root and start the app from that root.

```js
import https from "https";
import fs from "fs";

const options = {
  key: fs.readFileSync("./localhost-key.pem"),
  cert: fs.readFileSync("./localhost.pem"),
};

https.createServer(options, app).listen(PORT, () => {
  console.log(`Server started on https://localhost:${PORT}`);
});
```

In Vite, import `fs` and point `server.https` at the same two files. Switch frontend `.env` API URLs to `https://...` and set `NODE_ENV` as you would in production (`cross-env NODE_ENV=development node ./src/server.js` if you need it).

## Ngrok

Ngrok gives your local port a public HTTPS URL so external services (GitHub, Stripe, Google OAuth) can reach it. The free URL changes every time you restart, so update callback and webhook URLs after each session.

```
# sign up: https://dashboard.ngrok.com/signup
# install: https://dashboard.ngrok.com/get-started/setup/linux
ngrok config add-authtoken <token>
ngrok http <port>
```

Use the `https://....ngrok-free.app` URL as the public origin. No VPS required; the free tier is enough for local tests.

## Oracle VirtualBox

Run the full stack inside a VM when you want a Linux box that behaves like a small cloud instance (Nginx, firewall, systemd). Notes are in [`oracle-virtualbox/`](./oracle-virtualbox/), not under `linux/`.

Use NAT plus port-forward for a closed lab, or a bridged adapter if the VM should look like another machine on your LAN.

## OpenSSL self-signed certificate

OpenSSL can mint a cert without a local CA. Clients will not trust it unless you add an exception. Use this for Nginx labs; prefer mkcert when you care about a clean browser padlock.

```
openssl req -x509 -nodes -days 365 -newkey rsa:4096 -sha256 \
  -keyout localhost.key -out localhost.crt -subj "/CN=localhost"
```

Point Nginx `ssl_certificate` and `ssl_certificate_key` at those files in the `sites-available` server block (`listen 443 ssl`). Walkthrough: [nginx-zero-to-hero TLS notes](https://github.com/iam-veeramalla/nginx-zero-to-hero/blob/main/05-nginx-with-ssl-or-tls.md).
