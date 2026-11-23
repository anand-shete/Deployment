## Google Compute Engine
Google Compute Engine (GCE) is the Infrastructure-as-a-Service (IaaS) offering in Google Cloud Platform (GCP) that lets you create and run customizable virtual machines (VMs) on Google's global infrastructure



## Creating a Virtual Machine
1. Create a local SSH key for GCP virtual machine inside
```sh
ssh-keygen -t ed25519 -C "<username>" -f ~/.ssh/<filename>
```
> For GCE, `<username>` is your Linux username you want to be created on the Virtual Machine (use lowercase letters/numbers only, no `@` or spaces).


2. Set correct permission of private key file
```sh
chmod 600 ~/.ssh/<filename>
```

3. Print the contents of the Public key
```sh
cat ~/.ssh/<filename>.pub
```

4. From Sidebar, GCP Console > Compute Engine > VM Instances 
5. Select your Server > Edit > SSH Keys > Add Item > add contents of your Public SSH key

6. SSH into the Virtual machine using your Private key.
```sh
ssh -i ~/.ssh/id_ed25519 <username>@<host_ip>
```
> `<username>` is the comment in your `.pub` file

If you see Permission denied, your ssh connection worked, authentication is the issue. Verify that
- `<username>` in the ssh command matches the one in SSH Keys section
- Make sure you passed the right private key `-i ~/.ssh/<filename>`
- Check VPC network > Firewall and ensure a rule allows ingress traffic on TCP port 22




## Allowing inbound traffic
1. Sidebar > VPC Network > Firewall
2. **Create Firewall Rule**
    Name: `allow-3000`
    Network: `default` (or whichever VPC your VM uses)
    Direction of traffic > Ingress
    Action on match > Allow
    Targets: Specified target tags
    Target tags: Enter `allow-8000` (this is the tag you will attach to your VM)
    Source filter: IPv4 ranges
    Source IPv4 ranges: 0.0.0.0/0 (allow traffic from anywhere on the internet)
    Protocols and ports: Select Specified protocols and ports, check TCP, and type `8000` (or your custom port).
3. Click **Create**
4. Sidebar > Compute Engine > VM instances > Select your Virtual Machine
5. Edit > Networking section > Network tags > Add `allow-8000` > Click **Save**

> It's NOT recommended to open a port other than HTTP/HTTPS for `0.0.0.0` in production



## Adding a SSL certificate to domain
1. Install Certbot and Nginx packages
```sh
sudo apt install certbot python3-certbot-nginx
```

2. Use certbot to get SSL certifiate for your domain.
```sh
sudo certbot --nginx -d blogify.anandshete.dev
```
It installs a cron job or systemd timer to renew the cert automatically every ~60 days. Let’s Encrypt certs last 90 days, and certbot auto-renews via cron. Zero maintenance once it’s set.




## Adding an external static IP to the VM
Name
    Just give it something meaningful like casino-backend-ip
Network Service Tier: Premium
    It uses Google’s global fiber network (faster and more reliable). Standard tier uses regular ISP paths — slower, higher latency. Always use Premium for production.
IP Version: IPv4
    99.9% of internet traffic and clients (browsers, mobile) use IPv4. IPv6 isn’t fully supported everywhere yet. Keep it simple and compatible. Avoid IPv6 unless there's a specific reason.
Type: Regional
    You’re assigning it to a Compute Engine VM in a specific region (e.g., asia-south1 for India). Global is only used for load balancers, not VMs.
Region: Same region as your Compute Engine VM (eg. asia-south1 for Mumbai)
    A regional IP must match the region of the VM you’ll attach it to. Mismatched region = GCP won’t let you attach it.




// Google Cloud Run
GCP will ask for GitHub access — read + write permissions
It will create a Cloud Build Trigger
On every push to a branch (like main), it will:
    Build the Docker image
    Push to Artifact Registry
    Deploy to Cloud Run (if configured)
You’ll need:
    cloudbuild.yaml build config (optional but preferred)
    Dockerfile in the root or specified path
