## Documentation

[GCP Free Tier](https://cloud.google.com/free)  
[GCP Compute Engine](https://cloud.google.com/free/docs/free-cloud-features#free-tier-usage-limits)

## Tips

- Pick `us-central1` if we want 100% free VMs (but latency to India will be low).
- Set up budget alerts immediately. Google won’t charge automatically, but better safe than sorry.
- Use MongoDB Atlas — no billing, no nonsense.
- Consider Cloud Run instead of a VM — serverless, free tier generous, runs containerized backend cleanly.

## Region

A Region is a specific geographical location where you can host your resources. Example `asia-south1` (Mumbai), `asia-south2` (Delhi), `us-central1` (Iowa), `europe-west1` (Belgium).

## Zone

A Zone is an isolated deployment area (essentially one or more physical data centers) within a region. Most regions have at least 3 zones, labeled with letters (`-a`, `-b`, `-c`).

## GCP Billing

You won’t be auto-charged once your trial ends. However, your resources are marked for deletion and may be lost immediately. After activating your full account, you'll pay only for what you use.

## GCP Compute Engine

Raw virtual machines (VMs), like EC2. Infrastructure-level control (we manage OS, updates). Billed per uptime (24/7 unless we shut it down manually). Always-on, no startup delay. DIY load balancer, DNS, etc. Full control — patching, scaling, monitoring

## Google Cloud Run

Cloud Run run applications inside a Docker containers. You can host a full Docker container, your entire backend, not just one function. It’s serverless, scales to zero, and only billed only per-request, per-second billing (only when app runs).

## Google Cloud Build

It’s GCP’s CI/CD tool (like GitHub Actions, GitLab CI). It Builds Docker images from your code, Pushes images to Artifact Registry, Deploys to Cloud Run or other GCP services. Think of it as a production-grade pipeline to automatically turn your repo into a running container in the cloud.

> Google Cloud run is used for REST APIs, microservice and webhook

## Content Delivery Network (CDN)

A content delivery network (CDN) is a group of interconnected servers distributed around the world that accelerate the delivery of web content by serving it from locations closer to users. By storing copies of files (caching) — CDNs minimize the time it takes for content like web pages, images, and video to reach a user’s device.

## Ephemeral IP

Ephemeral IP is used by default and it changes every time you stop and start the VM. It survives simple reboots, not full stop/start. Cost is Standard external IP pricing while the VM is running.

> Ephemeral IP is used temporarily or internal worker machines.
