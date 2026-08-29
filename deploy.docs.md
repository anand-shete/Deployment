## Hosting

Hosting means putting our website files (HTML, CSS, JS, databases, etc.) on a server so that people can access it via the internet.

### Types of Hosting

#### 1. Shared Hosting

Multiple websites share CPU, RAM, and disk on one server, like rooms sharing a dorm. Cheap and easy, with little server knowledge needed. Fine for small sites with light traffic. Tradeoff: noisy neighbors, weaker isolation, and little control over the machine.

#### 2. Virtual Private Server (VPS Hosting)

One physical server is split into isolated virtual machines, each with its own reserved RAM and CPU. You get root access and can install what you want, so it fits medium sites and custom setups. Examples: DigitalOcean Droplets, Linode, Vultr.

#### 3. Dedicated Hosting

You rent an entire physical server for your site or app. Full control and no shared neighbors, but it costs more and you (or a managed plan) must run the machine. Used when you need high, predictable capacity or custom hardware.

#### 4. Cloud Hosting

A provider lets you rent compute, storage, and networking from a large pool of machines, usually billed as you go. You can scale up or down and spread across zones for higher availability. Examples: AWS, Google Cloud, Azure, DigitalOcean.

#### 5. Managed WordPress hosting

Hosting built only for WordPress: the provider handles updates, backups, caching, and a lot of security. Setup is simpler and performance is tuned for WP. It often costs more than generic shared hosting and may block plugins or custom server changes.

## www subdomain

`www` is just a subdomain (`www.anandshete.dev`). DNS does not create it for you — you must add records for `www`, the naked domain (`anandshete.dev`), or both, and usually redirect one to the other. You do not need `www`; pick one hostname as canonical. It originally separated web traffic from mail, ftp, and other services.

## Domain Name System

Domain Name System (DNS) is the internet's phonebook. It translates names like `google.com` into IP addresses so browsers and other clients can open a connection to the right machine.

## DNS Records

DNS records are instructions published for a domain. They tell resolvers where the website lives, which host handles email, and other services tied to the name.

## DNS Server

A DNS server is a machine that answers those lookups. Recursive resolvers find the answer for a client; authoritative servers hold the real records for a domain (for example Cloudflare or your registrar's nameservers).

## A Record (Address Record)

Maps a name to an IPv4 address. Example: `anandshete.dev` → `76.76.21.21`. Without an A or AAAA (or an alias that ends in one), the name has no address on the internet. Do not use private IPs like `192.168.1.1` for a public site.

## AAAA Record

Same as A, but for IPv6. Example: `example.com` → `2606:4700:4700::1111`.

## CNAME Record (Canonical Name Record)

An alias from one name to another name, not to an IP. Example: `www.anandshete.dev` CNAME → `anandshete.dev`. A real CNAME cannot sit on the apex/naked domain because that name already has SOA and NS records. Some providers fake this with ALIAS, ANAME, or CNAME flattening.

## NS Record (Name Server Record)

Lists the authoritative nameservers for the domain — who answers DNS queries for it. The registrar delegates the domain to those servers (yours, Cloudflare, Route 53, and so on). Those servers then serve the A, CNAME, MX, and other records.

## MX Record (Mail Exchange)

Points email for the domain to a mail host. Each MX has a priority; lower number is tried first. The MX target must be a hostname that itself has an A or AAAA record, not a raw IP.

## TXT Record (Text Record)

Holds text attached to a name. Common uses: SPF, DKIM, DMARC, and proving you own the domain to a provider.

## SPF (Sender Policy Framework)

A TXT record that lists which hosts may send mail as your domain. Receivers use it to reject or flag spoofed mail that claims to be from you. It does not encrypt mail; it only publishes allowed senders.

## DKIM (DomainKeys Identified Mail)

A TXT record that publishes a public key. The sending server signs outgoing messages; receivers check the signature with that key. That proves the message was not altered and came from a signer you authorized.

## DMARC (Domain-based Message Authentication, Reporting & Conformance)

A TXT record that says what to do when mail fails aligned SPF and DKIM checks: `none` (monitor), `quarantine`, or `reject`. It also asks receivers to send reports so you can see who is sending as your domain.

## SRV Record (Service Record)

Points a service at a hostname and port, with priority and weight. Used by SIP, XMPP, LDAP, and similar. Name shape is `_service._protocol.domain`.

## PTR Record (Pointer Record)

Reverse DNS: IP → name, the opposite of an A/AAAA. It lives on the IP owner (often the VPS/cloud provider), not in your normal domain zone. Mail servers commonly check it when judging inbound mail.

## SOA Record (Start of Authority)

Required at the apex of every zone. It names the primary nameserver, a responsible contact, a serial number, and refresh/retry/expire timers that secondaries use.

## CAA Record (Certification Authority Authorization)

Lists which certificate authorities may issue TLS certificates for the domain. CAs are supposed to refuse issuance if they are not allowed. It does not replace HTTPS; it only limits who can mint a cert.

## Time To Live (TTL)

How long, in seconds, a resolver may cache that one DNS record before asking again. Low TTL (for example 300) makes changes show up faster but causes more DNS queries. High TTL (for example 14400) does the reverse. Browsers do not control this; recursive resolvers and the OS cache do.

## Self-signed certificate

A TLS certificate signed by you, not by a public Certificate Authority. Browsers and clients will not trust it unless you install it by hand. Fine for localhost and lab use; not for a public site.

## Certificate Authority signed certificate (CA signed)

A TLS certificate issued by a trusted CA (Let's Encrypt, DigiCert, and so on) after they verify you control the domain. Clients already trust those CAs, so HTTPS works without extra setup on the visitor's machine.
