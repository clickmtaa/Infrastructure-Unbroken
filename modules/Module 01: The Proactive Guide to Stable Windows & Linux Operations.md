# Infrastructure Unbroken

### Module 01: The Proactive Guide to Stable Windows & Linux Operations

**Compiled by Graham Kasindo**
*Click Mtaa — Smart Learning | Street Thinking*

---

> **"Support fixes broken things. Operations keeps things from breaking."**

---

## Table of Contents

1. [Introduction: From Reactive to Proactive](#introduction-from-reactive-to-proactive)
2. [Chapter 1: The Operational Mindset & Asset Management](#chapter-1-the-operational-mindset--asset-management)
3. [Chapter 2: Windows Server Environments](#chapter-2-windows-server-environments)
4. [Chapter 3: Linux Infrastructure](#chapter-3-linux-infrastructure)
5. [Chapter 4: Identity, Naming, and Addressing (AD, DNS, DHCP)](#chapter-4-identity-naming-and-addressing-ad-dns-dhcp)
6. [Chapter 5: Storage, Backup, and Recovery](#chapter-5-storage-backup-and-recovery)
7. [Chapter 6: Enterprise Network Operations](#chapter-6-enterprise-network-operations)
8. [Chapter 7: Monitoring, Alerting, and Automation](#chapter-7-monitoring-alerting-and-automation)
9. [Appendix A: Operational Registers and Templates](#appendix-a-operational-registers-and-templates)
10. [About the Author](#about-the-author)

---

## Introduction: From Reactive to Proactive

ICT operations is often mistaken for IT support. Support fixes broken things; operations keeps things from breaking. This handbook bridges that gap — moving the reader from **firefighting** to **fire prevention**.

The core philosophy of *Click Mtaa* is simple:

> **Street Thinking meets Smart Learning.**

You don't need a PhD to run a stable infrastructure. You need **discipline, documentation, and a systematic approach.**

This module covers the foundational pillars of modern ICT infrastructure:

| Pillar | Focus |
|---|---|
| **Servers** | Windows & Linux health, patching, configuration control |
| **Identity** | AD, DNS, DHCP — the backbone of connectivity |
| **Storage** | Backup strategy, recovery testing, capacity planning |
| **Network** | Visibility, change management, security hygiene |
| **Monitoring** | Alerting discipline, automation, incident response |

Each chapter provides **theory, practical commands, common pitfalls, and actionable checklists.**

---

## Chapter 1: The Operational Mindset & Asset Management

### 1.1 Concept: Why Assets Matter

You cannot manage what you cannot measure. An asset inventory is not just a list of serial numbers — it is the foundation of **risk management, budgeting, and troubleshooting**. Without an accurate inventory:

- Patching becomes guesswork.
- Capacity planning is impossible.
- Troubleshooting wastes time on unknowns.

### 1.2 Practical Implementation: Building the Inventory

Start with discovery. Use automated tools where possible, but **verify manually**.

#### Windows PowerShell (PowerShell 5.1 Compatible)

```powershell
# Get basic system info
Get-CimInstance -ClassName Win32_ComputerSystem |
    Select-Object Manufacturer, Model, NumberOfLogicalProcessors

Get-CimInstance -ClassName Win32_BIOS |
    Select-Object SMBIOSBIOSVersion, ReleaseDate

Get-CimInstance -ClassName Win32_Processor |
    Select-Object Name, NumberOfCores, NumberOfLogicalProcessors

Get-CimInstance -ClassName Win32_PhysicalMemory |
    Select-Object Capacity, Speed, Manufacturer
```

#### Linux

```bash
# Gather hardware details
sudo lscpu
sudo lsblk
sudo dmidecode -t memory
sudo cat /proc/cpuinfo
```

### 1.3 Common Mistakes

| Mistake | Why It Hurts |
|---|---|
| **Static Lists** | Keeping inventories in Excel files that no one updates |
| **Ignoring Virtual Assets** | Forgetting to track VMs — they are ephemeral and easily forgotten |
| **No Lifecycle Tracking** | Not recording purchase dates or warranty expirations |

### 1.4 Checklist: Initial Asset Audit

- [ ] All physical servers tagged with asset labels
- [ ] IP addresses documented and mapped to MAC addresses
- [ ] Firmware/BIOS versions recorded
- [ ] Virtual machines inventoried (including snapshots)
- [ ] Network devices (switches, routers, firewalls) listed

---

## Chapter 2: Windows Server Environments

### 2.1 Concept: Stability Through Configuration

Windows Server environments fail due to **misconfiguration, resource exhaustion, or unpatched vulnerabilities**. Operational excellence requires:

- Understanding resource baselines
- Maintaining configuration drift control

### 2.2 Practical Implementation: Health Checks

Monitor key performance indicators (KPIs) **daily**.

#### PowerShell Commands for Daily Health

```powershell
# Check disk space
Get-Volume |
    Where-Object DriveType -eq 'Fixed' |
    Select-Object DriveLetter, FileSystemLabel, SizeRemaining, Size

# Check CPU load (last 5 minutes average)
Get-Counter -Counter '\Processor(_Total)\% Processor Time' `
    -SampleInterval 5 -MaxSamples 1

# Check Event Log for Critical Errors
Get-WinEvent -FilterHashtable @{LogName='System'; Level=1} -MaxEvents 10 |
    Format-Table TimeCreated, Message
```

### 2.3 Preventive Maintenance

| Task | Cadence | Notes |
|---|---|---|
| **Patch Tuesday** | Monthly | Align testing cycles with Microsoft's monthly release |
| **Disk Cleanup** | Automated | Remove temporary files on schedule |
| **Certificate Expiry** | Continuous | Monitor SSL/TLS certs to avoid service outages |

### 2.4 Common Risks

- **Admin Privilege Creep** — Too many users with Domain Admin rights
- **Unmonitored Updates** — Letting Windows Update install reboots without approval
- **Default Accounts** — Leaving `Guest` or unused accounts enabled

---

## Chapter 3: Linux Infrastructure

### 3.1 Concept: Minimalism and Logs

Linux stability relies on **minimal footprint, rigorous log management, and package consistency**. Unlike Windows, Linux does not hide its state — you must read the logs.

### 3.2 Practical Implementation: System Health

#### Commands for Daily Checks

```bash
# Check disk usage
df -h
du -sh /var/log/*

# Check memory and swap
free -m
vmstat 1 5

# Check running processes (top CPU consumers)
top -bn1 | head -20

# Check system uptime and load
uptime
cat /proc/loadavg
```

### 3.3 Package Management

Use consistent repositories. **Avoid downloading `.bin` or `.sh` scripts from random URLs.** Prefer:

- `apt` (Debian/Ubuntu)
- `yum` / `dnf` (RHEL/CentOS/Fedora)

### 3.4 Common Mistakes

| Mistake | Consequence |
|---|---|
| **Ignoring Logs** | `/var/log/syslog` or `/var/log/messages` contain early warnings of failure |
| **Over-provisioning** | Running GUI desktops on servers unnecessarily consumes RAM/CPU |
| **Root Login** | Logging in directly as root instead of using `sudo` |

---

## Chapter 4: Identity, Naming, and Addressing (AD, DNS, DHCP)

### 4.1 Concept: The Backbone of Connectivity

| Service | Failure Impact |
|---|---|
| **Active Directory** | Users can't log in |
| **DNS** | Nothing resolves |
| **DHCP** | New devices can't connect |

These three services are **interdependent and critical**.

### 4.2 Active Directory (AD) Health

#### PowerShell AD Checks

```powershell
# Check replication status
Get-ADReplicationPartnerMetadata -Target * |
    Where-Object LastReplicationSuccess -lt (Get-Date).AddHours(-24)

# Find disabled accounts older than 90 days
Search-ADAccount -AccountDisabled -UsersOnly |
    Where-Object { ($_.LastLogonDate -lt (Get-Date).AddDays(-90)) }
```

### 4.3 DNS Troubleshooting

- **Zone Transfers** — Ensure secondary DNS servers receive zone updates
- **Forwarders** — Verify external DNS forwarding works
- **Scavenging** — Enable DNS scavenging to remove stale records

### 4.4 DHCP Best Practices

- **Reservations** — Use reservations for servers and printers
- **Scope Monitoring** — Alert when IP pool usage exceeds 80%
- **Lease Time** — Balance lease times between mobility and stability

### 4.5 Checklist: Identity Services

- [ ] AD replication latency < 15 seconds within site
- [ ] DNS forwarders responding < 1 second
- [ ] DHCP scopes have > 20% free IP address space
- [ ] Stale DNS records cleaned up quarterly

---

## Chapter 5: Storage, Backup, and Recovery

### 5.1 Concept: The 3-2-1 Rule

| Rule | Meaning |
|---|---|
| **3** | Copies of data |
| **2** | Different media types |
| **1** | Copy offsite (or air-gapped) |

> Without this rule, you have **backup, not recovery**.

### 5.2 Storage Management

| Concept | Key Insight |
|---|---|
| **Thin vs. Thick Provisioning** | Understand the difference to avoid storage overcommitment |
| **IOPS vs. Throughput** | Databases need IOPS; backups need throughput |

### 5.3 Backup Verification

Backups are useless if they don't restore.

- **Automated Restore Tests** — Schedule quarterly restore tests for critical systems
- **RPO/RTO Alignment** — Ensure backup frequency matches Recovery Point Objective (RPO) and restore speed matches Recovery Time Objective (RTO)

### 5.4 Common Mistakes

| Mistake | Risk |
|---|---|
| **Backup Window Overflow** | Backups taking longer than available time, causing overlap |
| **Single Point of Failure** | Storing backups on the same SAN/NAS as primary data |
| **Ignoring Encryption** | Backups containing sensitive data left unencrypted |

---

## Chapter 6: Enterprise Network Operations

### 6.1 Concept: Visibility and Bandwidth

Network operations focus on **latency, jitter, packet loss, and bandwidth utilization**. Assume the network will fail under peak load; design accordingly.

### 6.2 Monitoring Tools

| Tool | Purpose |
|---|---|
| **SNMP** | Simple Network Management Protocol for device polling |
| **NetFlow/sFlow** | Traffic analysis for identifying bandwidth hogs |
| **Ping/MTR** | Basic connectivity and route tracing |

#### Linux MTR Example

```bash
mtr -r -c 100 target_domain.com
```

### 6.3 Change Management

> **Never change network configurations during business hours without approval.**

Use maintenance windows. Document every change:

- **Who** — Technician/engineer
- **What** — Exact change made
- **When** — Timestamp
- **Why** — Justification
- **Rollback Plan** — How to reverse if needed

### 6.4 Security Hygiene

- **Port Security** — Disable unused ports on switches
- **VLAN Segmentation** — Separate user, server, and management traffic
- **Firmware Updates** — Keep switch/router firmware current to patch known exploits

---

## Chapter 7: Monitoring, Alerting, and Automation

### 7.1 Concept: Alert Fatigue

Too many alerts cause operators to ignore them. Good monitoring distinguishes between:

- **Warning** — Investigate soon
- **Critical** — Act now

### 7.2 Key Metrics to Monitor

| Metric | Threshold |
|---|---|
| **CPU** | Sustained >80% for 5+ minutes |
| **Memory** | Swap usage increasing steadily |
| **Disk Space** | <10% free on system volumes |
| **Network** | Packet loss >1% or high latency spikes |
| **Service Status** | Critical services (SQL, Web Server) running |

### 7.3 Automation Basics

Automate repetitive tasks:

- **Log Rotation** — Automatically compress and archive old logs
- **Disk Cleanup** — Remove temp files older than 7 days
- **Alert Escalation** — If an alert isn't acknowledged in 15 minutes, notify the next level

#### PowerShell Automation Example

```powershell
# Automated Disk Cleanup Script
$Logs = Get-ChildItem -Path "C:\Logs" -Recurse |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-30) }

foreach ($Log in $Logs) {
    Remove-Item $Log.FullName -Force
    Write-Host "Deleted old log: $($Log.Name)"
}
```

### 7.4 Incident Management

Every incident must be logged. Use an **incident register** (see [Appendix A](#appendix-a-operational-registers-and-templates)). Track:

- Time detected
- Time resolved
- Root cause
- Resolution steps

---

## Appendix A: Operational Registers and Templates

> These templates are designed for conversion into Excel or Google Sheets. Use them to maintain operational discipline.

### Template 1: Daily Infrastructure Health-Check Checklist

| Date | Server/Device Name | CPU Load OK? | Memory Usage OK? | Disk Space >10% Free? | Services Running? | Alerts Cleared? | Checked By | Notes |
|------|--------------------|--------------|------------------|-----------------------|-------------------|-----------------|------------|-------|
|      |                    |              |                  |                       |                   |                 |            |       |
|      |                    |              |                  |                       |                   |                 |            |       |

### Template 2: IT Asset Inventory

| Asset ID | Device Name | Type (Server/PC/Network) | IP Address | MAC Address | OS/Version | Purchase Date | Warranty Expiry | Location | Owner |
|----------|-------------|--------------------------|------------|-------------|------------|---------------|-----------------|----------|-------|
|          |             |                          |            |             |            |               |                 |          |       |

### Template 3: Incident Register

| Incident ID | Date/Time Detected | Description | Severity (Low/Med/High) | Assigned To | Resolution Steps | Time Resolved | Root Cause | Preventive Action |
|-------------|--------------------|-------------|-------------------------|-------------|------------------|---------------|------------|-------------------|
|             |                    |             |                         |             |                  |               |            |                   |

### Template 4: Capacity Monitoring Register

| Resource | Current Usage (%) | Peak Usage (%) | Threshold for Expansion (%) | Projected Exhaustion Date | Responsible Person | Last Reviewed |
|----------|-------------------|----------------|-----------------------------|---------------------------|--------------------|---------------|
| CPU      |                   |                |                             |                           |                    |               |
| Memory   |                   |                |                             |                           |                    |               |
| Storage  |                   |                |                             |                           |                    |               |
| Network  |                   |                |                             |                           |                    |               |

### Template 5: Preventive Maintenance Schedule

| Task | Frequency (Daily/Weekly/Monthly/Quarterly) | Next Due Date | Performed By | Status (Pending/Done) | Notes |
|------|--------------------------------------------|---------------|--------------|-----------------------|-------|
| Patching | Monthly | | | | |
| Backup Verification | Quarterly | | | | |
| Certificate Renewal | As Needed | | | | |
| Firmware Updates | Quarterly | | | | |

### Template 6: Backup and Recovery Register

| System/Data Set | Backup Type (Full/Incremental/Differential) | Frequency | Retention Period | Last Successful Backup | Next Scheduled Backup | Recovery Test Date | Status |
|-----------------|---------------------------------------------|-----------|------------------|------------------------|-----------------------|--------------------|--------|
|                 |                                             |           |                  |                        |                       |                    |        |

---

## About the Author

**Compiled by Graham Kasindo**
*Click Mtaa — Smart Learning | Street Thinking*

Graham Kasindo brings practical, field-tested experience in ICT infrastructure operations. His approach combines technical depth with operational simplicity, ensuring that professionals at all levels can apply these principles immediately.

---

**© 2026 Click Mtaa. All rights reserved.**
*First Edition: December 2026*

---

*If you found this useful, ⭐ star the repo and share it with your team.*
