# Documnetation

[AWS Free tier](https://aws.amazon.com/rds/free/)

# Creating AWS RDS database setup (maxx free tier)

## 1. Engine & Template Selection

- Go to **AWS RDS** service
- **Create a database**: `Standard Create`
- **Engine Options**: `PostgreSQL`
- **Templates**: `Free Tier Template`

## 2. Availability & Instance Settings

- **Availability and durability**: `Single-AZ DB instance deployment`
- **Settings** - Enter unique **DB instance identifier** \* Choose your preferred **Credentials management**
  **Instance Configuration**: Uncheck `Enable storage autoscaling`

## 3. Connectivity & Networking

- **Compute Resource:** Select `Connect to an EC2 compute resource`.

> This automatically configures the appropriate VPC settings to match your target EC2 instance

- **Virtual Private Cloud (VPC):** Set to `Auto-configured`.
- **Public Access:** Select `No` _(keep the DB isolated from the internet)_.
- **VPC Security Group (Firewall):** Choose `Create new` and give it a descriptive name.
- **RDS Proxy:** Uncheck `Create an RDS Proxy`.
- **Additional Configuration (Network):** Choose your custom database port if needed _(Defaults to 5432)_.

## 4. Authentication & Monitoring

- **Database Authentication:** Select `Password authentication`.
- **Monitoring:** Leave as default.

## 5. Additional Configuration (Cost & Security)

- **Backup:** Uncheck `Enable automated backups` _(Reduces extra snapshot storage costs)_.
- **Encryption:** Keep **Encryption enabled** _(Ensures data-at-rest is encrypted by default without impacting free tier status)_.

Finally, click **Create database**.

# Connecting to AWS RDS database

## Method 1: Direct Connection (Bad Security Practice)

Connecting directly from your local machine requires exposing your database to the public internet.

### Prerequisites

- **Public Accessibility:** Set to `Yes` in the RDS console.
- **RDS Security Group:** Requires an Inbound Rule matching:
  - **Type:** `PostgreSQL` (Port `5432`)
  - **Source:** `MyIP` (Restricts access to your current network location)

### Connection String

```sh
psql -h <host> -p 5432 -U postgres -d postgres
```

## Method 2: SSH Tunneling (Best Practice)

A better way is to connect your RDS database from the EC2 instance, then use port forwarding using your ssh credentials. This keeps the database isolated (`Public Access: No`). Traffic routes through an intermediary EC2 instance inside the same VPC.

### 1. Establish the SSH Tunnel

Run this command from your local terminal. Leave this window open to maintain the connection:

```sh
    ssh -i ~/.aws/production-instance.pem -N -L 5436:<rds-endpoint>:5432 ubuntu@<ec2-public-ip>
```

- `-i`: Path to your EC2 private key file.
- `-N`: Tells SSH not to execute a remote command (ideal for port forwarding).
- `-L`: Maps local port `5436` to the remote RDS endpoint's port `5432`.

### 2. Connect via Localhost

Open a second terminal window and execute `psql` pointing directly to your local loopback on the forwarded port:

```sh
psql -U postgres -h localhost -p 5436 -d postgres
```

> When prompted, enter your **AWS RDS password**, not your local computer password.

## 3. Application Environment Variable (`.env`)

To point your local application (e.g., Prisma, Node.js) through the active tunnel, format your connection URL like this:

```sh
DATABASE_URL=postgresql://postgres:<password>@<host>:<port>/<user>
```

## Notes

Even with perfect security group rules, traffic can be silently dropped by:

- **Network ACLs (NACLs):** Subnet-level firewalls blocking the ephemeral port ranges.
- **Route Tables:** The private subnet missing a route to route internal VPC traffic cleanly to the public EC2 subnet.
- **Local Corporate VPNs/Firewalls:** Outbound traffic restrictions on your local machine blocking port `5436` or standard SSH port `22`.

# Deploying to EC2

1. Clone the github repository

```sh
git clone https://github.com/anand-shete/C-R-U-D
```

2. Install dependencies

```sh
npm install
```

3. Compile typescript

```sh
npm run build
```

4. Run prisma migrations in production

```sh
npx prisma migrate deploy
```

5. Start the application

```sh
npm run start
```
