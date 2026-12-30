# Infrastructure Unbroken
## Module 07: Monitoring, Alerting, and Automation

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **1. Purpose**

Monitoring is the eyes of your infrastructure; alerting is its voice; automation is its hands. Without monitoring, you are flying blind. Without alerting, you are deaf to problems. Without automation, you are slow to react.

This module teaches how to build a resilient observability stack that detects issues before users notice them, alerts the right people without causing fatigue, and fixes common problems automatically.

---

### **2. The Monitoring Lifecycle**

1.  **Collect:** Gather data from agents, APIs, or protocols (SNMP, WMI, SSH).
2.  **Store:** Save metrics in a time-series database for historical analysis.
3.  **Analyze:** Compare current values against baselines or thresholds.
4.  **Alert:** Notify operators via email, SMS, Slack, or PagerDuty when anomalies occur.
5.  **Act:** Trigger automated remediation scripts or create incident tickets.
6.  **Review:** Analyze alert accuracy and adjust thresholds to reduce noise.

---

### **3. Key Metrics to Monitor**

Not all metrics are equal. Focus on those that indicate health, performance, and capacity.

#### 3.1 Compute Resources
*   **CPU Usage:**
    *   *Metric:* % User, % System, % Idle, Load Average.
    *   *Warning Threshold:* Sustained >80% for 5+ minutes.
    *   *Critical Threshold:* >95% for 5+ minutes or high load average indicating contention.
*   **Memory Usage:**
    *   *Metric:* Used RAM, Cached/Buffered, Swap/Page File usage.
    *   *Warning Threshold:* Swap usage increasing steadily.
    *   *Critical Threshold:* High page-out rates or out-of-memory (OOM) kills occurring.
*   **Processes:**
    *   *Metric:* Number of running processes, zombie processes, specific service status.

#### 3.2 Storage
*   **Disk Space:**
    *   *Metric:* Percentage free, IOPS, throughput (MB/s), latency (ms).
    *   *Warning Threshold:* <15% free space.
    *   *Critical Threshold:* <5% free space or high write latency impacting applications.
*   **RAID Status:**
    *   *Metric:* Drive health, rebuild progress, degraded arrays.

#### 3.3 Network
*   **Connectivity:**
    *   *Metric:* Ping latency, packet loss, jitter.
*   **Bandwidth:**
    *   *Metric:* Inbound/Outbound traffic volume (bits/sec or bytes/sec).
    *   *Warning Threshold:* >70% utilization sustained.
*   **Errors:**
    *   *Metric:* CRC errors, collisions, dropped packets on interfaces.

#### 3.4 Services & Applications
*   *Metric:* Service state (Running/Stopped), response time, error rates (HTTP 4xx/5xx), queue lengths.

---

### **4. Alerting Strategies**

Bad alerting leads to "alert fatigue," where operators ignore notifications because there are too many false positives or low-value warnings.

#### 4.1 Types of Alerts
1.  **Threshold-Based:** Simple comparison (e.g., CPU > 80%). Easy to implement but prone to noise during normal spikes.
2.  **Baseline-Based:** Compares current values to historical averages (e.g., "CPU is 2 standard deviations above the norm for this time of day"). More intelligent, reduces false positives.
3.  **Event-Driven:** Triggered by specific events (e.g., Service Down, Disk Failure, Login Failure). High value, low noise.

#### 4.2 Best Practices for Effective Alerting
*   **Actionable:** Every alert should require an action. If no one needs to do anything, it’s not an alert—it’s a log entry.
*   **Escalation:** If an alert isn’t acknowledged within X minutes, escalate to the next level.
*   **Grouping:** Group related alerts (e.g., if a switch goes down, suppress individual port-down alerts for 10 minutes).
*   **Deduplication:** Don’t send the same alert repeatedly every minute. Send once, then remind every hour until resolved.
*   **Context:** Include relevant details in the alert message (e.g., server name, IP, recent changes, link to dashboard).

#### 4.3 Example Alert Logic
*   **Low Severity:** Disk at 85%. *Action:* Investigate during next maintenance window.
*   **Medium Severity:** Disk at 95% or Service Restarted. *Action:* Ticket created, investigate within 4 hours.
*   **High Severity:** Server Unreachable or Database Offline. *Action:* Page on-call engineer immediately.

---

### **5. Automation Basics**

Automation reduces human error and frees up time for strategic work. Start small: automate repetitive, low-risk tasks.

#### 5.1 What to Automate
*   **Health Checks:** Daily reports on disk space, backup status, certificate expiry.
*   **Cleanup:** Removing old logs, temp files, or unused user profiles.
*   **Provisioning:** Creating new users, VMs, or network segments using templates.
*   **Remediation:** Restarting a stuck service, clearing a full event log, or expanding a virtual disk.

#### 5.2 PowerShell Automation Examples

**Example 1: Automated Certificate Expiry Check**
```powershell
# Check SSL certificates expiring in the next 30 days
$Certs = Get-ChildItem -Path Cert:\LocalMachine\My | Where-Object { $_.NotAfter -lt (Get-Date).AddDays(30) }

if ($Certs.Count -gt 0) {
    $Message = "The following certificates expire soon:`n" + ($Certs | Select-Object Subject, NotAfter | Out-String)
    # Send email or log warning
    Write-Warning $Message
} else {
    Write-Host "All certificates are valid for more than 30 days."
}
```

**Example 2: Automated Log Cleanup**
```powershell
# Delete log files older than 90 days
$LogPath = "C:\AppLogs"
$OldLogs = Get-ChildItem -Path $LogPath -Filter "*.log" | Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-90) }

foreach ($Log in $OldLogs) {
    Remove-Item $Log.FullName -Force
    Write-Host "Deleted: $($Log.Name)"
}
```

#### 5.3 Linux Automation Examples

**Example 1: Disk Space Alert Script**
```bash
#!/bin/bash
THRESHOLD=90
ALERT_EMAIL="admin@clickmtaa.com"

df -h | awk 'NR>1 {print $5}' | sed 's/%//' | while read usage; do
    if [ "$usage" -ge "$THRESHOLD" ]; then
        echo "Disk usage is at ${usage}% on $(df -h | grep $usage | awk '{print $6}')" | mail -s "Disk Alert" $ALERT_EMAIL
    fi
done
```

**Example 2: Automated Backup Verification**
```bash
#!/bin/bash
BACKUP_DIR="/backup/daily"
LOG_FILE="/var/log/backup_verify.log"

if [ ! -d "$BACKUP_DIR" ]; then
    echo "$(date): Backup directory missing!" >> $LOG_FILE
    exit 1
fi

# Check if backup file exists and is not empty
LATEST_BACKUP=$(ls -t $BACKUP_DIR/*.tar.gz 2>/dev/null | head -n 1)
if [ -z "$LATEST_BACKUP" ] || [ ! -s "$LATEST_BACKUP" ]; then
    echo "$(date): No valid backup found!" >> $LOG_FILE
    exit 1
else
    echo "$(date): Latest backup verified: $LATEST_BACKUP" >> $LOG_FILE
fi
```

---

### **6. Tools Overview**

You don’t need expensive tools. Open-source solutions are powerful and flexible.

*   **Nagios / Icinga:** Classic, robust, plugin-based monitoring. Steep learning curve but highly customizable.
*   **Zabbix:** Modern, web-based interface, excellent auto-discovery, strong community support. Great for beginners and pros alike.
*   **Prometheus + Grafana:** Modern stack. Prometheus collects metrics; Grafana visualizes them. Ideal for cloud-native and containerized environments.
*   **PRTG (Paessler):** Windows-friendly, easy setup, good for small-to-medium environments. Has a free tier for up to 100 sensors.
*   **Uptime Kuma:** Lightweight, self-hosted uptime monitor with a beautiful UI. Perfect for monitoring simple HTTP/TCP services.

---

### **7. Common Mistakes**

1.  **Alerting on Everything:** If everything is critical, nothing is. Prioritize.
2.  **Ignoring Baselines:** Setting arbitrary thresholds (e.g., "CPU > 50%") without understanding normal behavior.
3.  **No Runbooks:** An alert tells you *what* happened, but not *how* to fix it. Link alerts to documentation.
4.  **Automating Bad Processes:** Automating a broken process just makes it fail faster. Fix the process first.
5.  **Silent Failures:** Monitoring the server but not the application. A web server can be "up" but serving 500 errors.

---

### **8. Practical Exercises**

**Exercise 1: Build a Baseline**
1.  Install a monitoring tool (e.g., Zabbix Agent or Prometheus Node Exporter) on one server.
2.  Collect CPU, Memory, and Disk metrics for 7 days.
3.  Identify the peak, average, and minimum values.
4.  Set alert thresholds based on these baselines (e.g., Warning at Avg + 20%, Critical at Peak).

**Exercise 2: Create an Alert Rule**
1.  Configure an alert for Disk Space > 90%.
2.  Simulate filling the disk (use `dd` or `fallocate`).
3.  Verify the alert triggers correctly.
4.  Clean up the disk and verify the alert clears (or note if it requires manual acknowledgment).

**Exercise 3: Automate a Routine Task**
1.  Write a script to check for Windows Updates pending reboot.
2.  Schedule it to run daily via Task Scheduler (Windows) or Cron (Linux).
3.  Email the results to the admin team.

---

### **Appendix A: Operational Registers**

#### **Template 1: Alert Configuration Register**

| Alert Name | Metric Monitored | Threshold Type (Fixed/Baseline) | Warning Value | Critical Value | Escalation Path | Frequency | Owner |
|------------|------------------|---------------------------------|---------------|----------------|-----------------|-----------|-------|
|            |                  |                                 |               |                |                 |           |       |

#### **Template 2: Automation Inventory**

| Automation Name | Tool/Script Language | Trigger (Scheduled/Event) | Description | Last Run Date | Success Rate (%) | Notes |
|-----------------|----------------------|---------------------------|-------------|---------------|------------------|-------|
|                 |                      |                           |             |               |                  |       |

#### **Template 3: Incident Response Runbook Index**

| Incident Type | Symptoms | Immediate Action | Root Cause Analysis Steps | Preventive Measure | Document Link |
|---------------|----------|------------------|---------------------------|--------------------|---------------|
|               |          |                  |                           |                    |               |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

© 2026 Click Mtaa. All rights reserved.  
*Seventh Edition: December 2026*
