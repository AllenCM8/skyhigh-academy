# Module 3 Lab Submission — Linux on the Cloud

**Student Name:** Clarence Allen
**Date Completed:** December 23, 2026

---

## Environment

- Cloud provider: AWS
- Instance type: t3.micro
- AMI: Ubuntu 26.04 LTS
- Region: us-east-2

> Note: The lab specified a t2.micro with Ubuntu 22.04 in us-east-1. I used a t3.micro with Ubuntu 26.04 in us-east-2, and all of the lab steps worked the same way.

---

## Screenshots

### 1. SSH Connection Established
![SSH Connection](./screenshots/01-ssh-connection.png)

![Logged in to the server](./screenshots/01b-ssh-logged-in.png)

### 2. Directory Structure (ls -R output)
![Directory Structure](./screenshots/02-directory-structure.png)

### 3. Script Execution Output
![Script Output](./screenshots/03-script-output.png)

### 4. File Permissions
![File Permissions](./screenshots/04-permissions.png)

### 5. Backup Archive Created
![Backup Archive](./screenshots/05-backup.png)

---

## Script Output

```
[2026-12-23 19:17:37] Starting setup script...
[2026-12-23 19:17:37] Created nginx site config.
[2026-12-23 19:17:37] Created app settings config.
[2026-12-23 19:17:37] Created 3 sample data files.
[2026-12-23 19:17:37] Total files in project directory: 7
[2026-12-23 19:17:37] Setup complete. All tasks finished successfully.

=== SETUP SUMMARY ===
Timestamp : 2026-12-23 19:17:37
Log file  : /home/ubuntu/skyhigh-project/logs/setup.log
Files created: 7
====================
```

---

## Permission Verification

```
-rw-r----- 1 ubuntu ubuntu  92 Dec 23 19:17 configs/app/settings.conf
-rw-r--r-- 1 ubuntu ubuntu 214 Dec 23 19:17 configs/nginx/site.conf
-rw------- 1 ubuntu ubuntu 327 Dec 23 19:17 logs/setup.log
```

---

## Reflection

When I first tried to SSH into my server, the connection timed out. The security group rule had an IPv6 address, but I was connecting over IPv4. Even though both can belong to my computer, they are separate addresses, and the firewall only allows an exact match. I then deleted the IPv6 rule and created a new IPv4 rule in the same security group. Next time, before starting, I will make sure my security group rule has my current IP address so I won't get timed out.

---

## Cleanup Confirmation

- [x] EC2 instance terminated
- [x] Elastic IP released
- [x] All screenshots saved locally
