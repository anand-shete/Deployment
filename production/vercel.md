## Point a domain to Vercel deployment

Add the domain on Vercel first, then create the exact DNS records it shows

1. Project → Settings → Domains → add e.g. `anandshete.dev`. Add `www.anandshete.dev` too

2. Redirect one to another (e.g. redirect `www.anandshete.dev` to `anandshete.dev`).

3. Open the domain card and copy the A / CNAME values

4. Spaceship → Launchpad → Advanced DNS → `anandshete.dev` → DNS records. Leave Spaceship's nameservers. Remove any old apex A or `www` CNAME that still points at a previous host, or Vercel will say Invalid Configuration.

5. Example records (confirm against the dashboard; the CNAME target is often project-specific now):

| Type  | Host | Value                  | TTL     |
| ----- | ---- | ---------------------- | ------- |
| A     | @    | `76.76.21.21`          | Default |
| CNAME | www  | `cname.vercel-dns.com` | Default |

6. `@` is the apex (`anandshete.dev`). A real CNAME cannot sit on `@` (SOA/NS already live there), so do not point the root at `anandshete.vercel.app`. If Vercel lists extra A or AAAA values, add them.

7. Set the TTL config to minimum. Resolvers cache the old records until TTL expires .Check with command `dig A anandshete.dev` and `dig CNAME www.anandshete.dev` to verify. Vercel issues a Let's Encrypt certificate automatically

## vercel.json configuration for Single Page Applications

React Router (and similar) only has `index.html` on the server. A refresh of `/dashboard` is a real **GET** request, the file is missing, and you get `404` not found. A rewrite sends those paths back to `index.html` so the client router can run.

```json
{
  "rewrites": [
    {
      "source": "/((?!api/).*)",
      "destination": "/index.html"
    }
  ]
}
```

`/(.*)` also works for a pure static SPA. The slightly narrower source above avoids swallowing `/api/*` if you later add Vercel functions in the same project. [Vercel docs](https://vercel.com/docs).
