// TODO Learn to use grep, awk, sed, cat, head, tail, cut, find.
Know how pipes `|` and redirections (>, >>, <, 2>) work.

Here is the cleaned-up Markdown version, preserving the original meaning, content, commands, and structure.


# The Practical VM Administrator Roadmap

## Introduction

You don't need to dive into kernel namespaces or build custom containers from scratch to confidently manage your 22 servers day-to-day.

**Phase 1 (Processes/System) and Phase 2 (Networking) are 100% sufficient** to build a strong practical foundation in VM administration.

If you master the solid, practical basics of these two areas, you will easily know more than 90% of developers and be fully capable of handling your startup's infrastructure.

This roadmap focuses purely on the practical basics of VM administration, skipping complex kernel internals.

---

## Module 1: Process Basics (Where Is My Code Running?)

You don't need to know how the kernel schedules threads. You just need to know how to find, track, and stop services when an 8GB instance starts choking.

### 1. Service Management (systemd)

Systemd is the master manager of your VM.

Know how to:

- Start, stop, restart, and check the status of your applications.bash
  ```bash
  sudo systemctl status celery
  ```
- View application crash logs instantly without digging through files.bash
  ```bash
  journalctl -u celery -n 50 -f
  ```

### 2. Resource Tracking

Master **htop**.

Know how to:

- Sort processes by memory usage (press `M`).
- Sort processes by CPU usage (press `P`).
- Instantly identify which background script or Node.js process is consuming your instance's 8GB memory limit.

### 3. Process Exit States

Understand:

- What a background process actually is (`&`, `nohup`).
- How to stop a stuck application gracefully.bash
  ```bash
  kill -15 [PID]
  ```
- How to stop a process forcefully when necessary.bash
  ```bash
  kill -9 [PID]
  ```

---

## Module 2: Network Basics (Why Can't My Apps Talk?)

Since your 22 instances are constantly communicating with databases and external APIs, network configuration issues will be one of your most common headaches.

### 1. Port Auditing

Master these commands:

bash

```bash
ss -tupn
```

bash

```bash
sudo lsof -i :[PORT]
```

You should be able to look at a machine and instantly answer:

- Is Redis actually running on port `6379` right now?
- Which processes are using that port?
- Who is connected to it?

### 2. Connectivity Testing

**Check external connectivity using curl:**

bash

```bash
curl -I [URL]
```

Use this to check whether your server can successfully reach an external API or AWS bucket over the web.

**Test port connectivity using Netcat:**

bash

```bash
nc -zv [IP] [PORT]
```

This is your ultimate tool for checking network connectivity.

For example, if your Node.js application cannot connect to your PostgreSQL database machine, run this command.

It will tell you whether the port is reachable or whether the connection is being refused or blocked by a GCP firewall.

### 3. Basic DNS

Learn to use:

bash

```bash
dig [DOMAIN]
```

Use this to quickly check whether your server can resolve domain names (such as your GitLab link) to the correct IP address.

---

## Module 3: Storage Basics (Why Is My Disk Full?)

With 22 instances running databases and generating logs, your disks will eventually fill up.

### 1. Finding Space Hogs

**Check overall disk usage:**

bash

```bash
df -h
```

This tells you what percentage of your total hard drive is full.

**Find large directories and files:**

bash

```bash
du -sh *
```

Run this inside a directory (such as `/var/log`) to find out exactly which log file or folder is taking up 40GB of hidden space.

---

## Your Action Plan for This Week

Instead of doing anything complicated, next time you log into one of your 22 unlabelled company instances, run these three safe, read-only commands to practice finding your way around.

### 1. Check Resource Usage

bash

```bash
htop
```

See what your baseline memory usage looks like.

### 2. Check Network Connections

bash

```bash
sudo ss -tupn
```

See which databases and other services that specific machine is communicating with.

### 3. Check Disk Usage

bash

```bash
df -h
```

Make sure your logs aren't about to crash the server because of insufficient disk space.

## Final Goal

Focus on mastering these practical fundamentals rather than diving into complex kernel internals.

You should become comfortable with:

- Managing processes and services.
- Monitoring CPU and memory usage.
- Identifying and troubleshooting network connectivity issues.
- Checking open ports and active connections.
- Understanding basic DNS resolution.
- Monitoring disk usage and identifying large files.

**The goal is simple:** Build enough practical Linux and VM administration knowledge to confidently manage your startup's 22 servers day-to-day.

Start with one tool at a time, such as `systemctl` or `nc`, and learn the 2–3 commands you'll use 99% of the time on the job.
