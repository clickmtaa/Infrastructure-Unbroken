# Infrastructure Unbroken
## Module 05: Storage, Backup, and Disaster Recovery

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **1. Purpose**

Data is the most valuable asset of any organization. If data is lost, corrupted, or inaccessible, operations halt. This module covers the lifecycle of data: from how it is stored on disks to how it is protected against failure and how it is recovered when disaster strikes.

We move from "we have backups" to "we can restore with confidence."

---

### **2. Core Concepts**

#### 2.1 Storage Types
*   **Direct-Attached Storage (DAS):** Disks connected directly to a server (SATA, SAS, NVMe). Fastest I/O but limited sharing.
*   **Network-Attached Storage (NAS):** File-level storage accessed via NFS (Linux) or SMB/CIFS (Windows). Easy to manage, good for file shares.
*   **Storage Area Network (SAN):** Block-level storage presented over Fibre Channel (FC) or iSCSI. High performance, complex management.
*   **Object Storage:** Cloud-native storage (e.g., S3) for unstructured data like images, videos, and logs.

#### 2.2 RAID Levels
RAID (Redundant Array of Independent Disks) provides redundancy and/or performance.
*   **RAID 0:** Striping only. No redundancy. Fast, but one drive failure = total data loss.
*   **RAID 1:** Mirroring. 50% capacity utilization. Good for OS drives.
*   **RAID 5:** Striping with distributed parity. Tolerates 1 drive failure. Good read performance, slower writes.
*   **RAID 6:** Striping with double distributed parity. Tolerates 2 drive failures. Slower writes, higher capacity overhead.
*   **RAID 10:** Mirror + Stripe. Best performance and redundancy. Expensive (50% capacity loss).

**Recommendation:** Use RAID 10 for databases; RAID 6 or SHR (Synology Hybrid RAID) for file servers.

#### 2.3 Thin vs. Thick Provisioning
*   **Thick Provisioning:** Allocates all space immediately. Better performance, no risk of running out of physical space unexpectedly.
*   **Thin Provisioning:** Allocates space on-demand. Saves initial cost but requires careful monitoring to avoid host exhaustion.

---

### **3. Backup Strategies**

#### 3.1 The 3-2-1 Rule (Revisited & Expanded)
*   **3** copies of your data (Primary + 2 Backups).
*   **2** different media types (e.g., Disk + Tape, or Disk + Cloud).
*   **1** copy offsite (or air-gapped/offline).

**Modern Extension: The 3-2-1-1-0 Rule**
*   **1** copy is immutable (cannot be deleted/encrypted by ransomware for a set period).
*   **0** errors in verification (automated backup validation).

#### 3.2 Backup Types
*   **Full Backup:** Copies all selected data. Slowest backup, fastest restore.
*   **Incremental Backup:** Copies only data changed since the *last backup* (of any type). Fastest backup, slowest restore (must restore full + all increments).
*   **Differential Backup:** Copies data changed since the *last full backup*. Moderate speed for both backup and restore.

**Strategy Recommendation:**
*   Daily Incrementals with Weekly Fulls.
*   Or: Hourly Incrementals with Daily Fulls.

#### 3.3 RPO and RTO
*   **RPO (Recovery Point Objective):** How much data can you afford to lose? (e.g., Last hour’s transactions). Determines backup frequency.
*   **RTO (Recovery Time Objective):** How long can you tolerate downtime? Determines restore priority and infrastructure readiness.

---

### **4. Implementation: Windows Server Backup**

#### 4.1 Native Tools
Windows Server includes `wbadmin` for command-line backups.

**Backup Command Example:**
```cmd
:: Create a one-time backup of C: and D: to E:
wbadmin start backup -backupTarget:E: -include:C:,D: -allCritical -quiet
```

**Check Backup Status:**
```cmd
wbadmin get details -itemType:BackupVersion
```

#### 4.2 VSS (Volume Shadow Copy Service)
VSS allows backups while files are open. Ensure VSS writers are healthy.

**Check VSS Writers:**
```cmd
vssadmin list writers
```
*Look for "State: [1] Stable". Any other state indicates a problem.*

---

### **5. Implementation: Linux Backup**

#### 5.1 rsync
The standard tool for incremental file synchronization.

**Basic Sync:**
```bash
rsync -avz /home/user/data/ /mnt/backup/server1/
```
*   `-a`: Archive mode (preserves permissions, timestamps, etc.)
*   `-v`: Verbose
*   `-z`: Compress during transfer

**Automate with Cron:**
```bash
# Run daily at 2 AM
0 2 * * * /usr/bin/rsync -avz /data/ /backup/data/ >> /var/log/rsync.log 2>&1
```

#### 5.2 Tar/Gzip for Archiving
Create compressed archives for long-term retention.

```bash
tar -czvf backup_$(date +%F).tar.gz /etc/ /var/www/
```

#### 5.3 dd for Disk Imaging
Create bit-for-bit copies of entire disks. Useful for cloning or forensic recovery.

```bash
dd if=/dev/sda of=/mnt/backup/sda_image.img bs=4M status=progress
```

---

### **6. Disaster Recovery (DR)**

#### 6.1 DR Planning
A backup is not a DR plan. DR involves restoring services in a new environment if the primary site fails.

**Steps:**
1.  **Identify Critical Systems:** What must come back first? (AD, DNS, Email, ERP).
2.  **Define Recovery Priority:** Tier 1 (Critical), Tier 2 (Important), Tier 3 (Nice to have).
3.  **Test Restore Procedures:** Don’t wait for a disaster to find out your restore process takes 48 hours instead of 4.

#### 6.2 Failover Scenarios
*   **Site Failure:** Switch traffic to a secondary site (requires replication).
*   **Ransomware Attack:** Isolate infected systems, restore from clean offline backups.
*   **Hardware Failure:** Replace failed drive/server, restore data from backup.

#### 6.3 Replication
*   **Asynchronous Replication:** Data is sent periodically (e.g., every 15 mins). Some data loss possible.
*   **Synchronous Replication:** Data is written to both sites simultaneously. Zero RPO, but higher latency and cost.

---

### **7. Common Mistakes and Risks**

1.  **"Set and Forget":** Assuming backups are working because no alert was triggered. *Always verify.*
2.  **Single Point of Failure:** Storing backups on the same SAN/NAS as primary data.
3.  **Ignoring Encryption:** Backups often contain sensitive data. Encrypt them at rest and in transit.
4.  **Long Retention Periods:** Keeping backups for years increases storage cost and ransomware exposure (attackers may wait months before encrypting).
5.  **No Restore Test:** A backup that cannot be restored is useless.

---

### **8. Practical Exercises**

**Exercise 1: Backup Verification**
1.  Perform a test restore of a critical file from your latest backup.
2.  Verify file integrity (checksum comparison).
3.  Document the time taken to restore.

**Exercise 2: Ransomware Simulation**
1.  Delete a critical folder.
2.  Attempt to recover it from the previous day’s backup.
3.  Check if the backup was taken after the last known good state.

**Exercise 3: RAID Degraded State**
1.  Simulate a disk failure in a software RAID setup (mdadm on Linux or Storage Spaces on Windows).
2.  Observe system behavior.
3.  Replace the virtual disk and rebuild.
4.  Measure rebuild time.

---

### **Appendix A: Storage and Backup Registers**

#### **Template 1: Backup Schedule Register**

| System/Data Set | Backup Type (Full/Inc/Diff) | Frequency | Start Time | Duration Est. | Retention Period | Storage Location | Last Success | Next Due | Responsible |
|-----------------|-----------------------------|-----------|------------|---------------|------------------|------------------|--------------|----------|-------------|
|                 |                             |           |            |               |                  |                  |              |          |             |

#### **Template 2: Restore Test Log**

| Date Tested | System/Tested | Source Backup | Restore Method | Time Taken | Issues Found | Verified By | Status (Pass/Fail) |
|-------------|---------------|---------------|----------------|------------|--------------|-------------|--------------------|
|             |               |               |                |            |              |             |                    |

#### **Template 3: Storage Capacity Forecast**

| Volume/LUN | Current Size | Used Space (%) | Growth Rate (%/Month) | Projected Full Date | Action Required | Owner |
|------------|--------------|----------------|-----------------------|---------------------|-----------------|-------|
|            |              |                |                       |                     |                 |       |

#### **Template 4: Disaster Recovery Plan Checklist**

| Step | Description | Responsible Person | Contact Info | Status (Ready/Not Ready) | Notes |
|------|-------------|--------------------|--------------|--------------------------|-------|
| 1    | Notify DR Team | | | | |
| 2    | Assess Damage | | | | |
| 3    | Activate DR Site | | | | |
| 4    | Restore Critical Services | | | | |
| 5    | Validate Operations | | | | |
| 6    | Communicate to Stakeholders | | | | |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

© 2026 Click Mtaa. All rights reserved.  
*Fifth Edition: December 2026*
