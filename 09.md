# Infrastructure Unbroken
## Module 09: Security Operations & Compliance

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **Table of Contents**

1. **Introduction:** Security as a Process, Not a Product
2. **Chapter 1: Identity & Access Management (IAM) Deep Dive**
3. **Chapter 2: Endpoint Security & Hardening**
4. **Chapter 3: Network Defense & Segmentation**
5. **Chapter 4: Data Protection & Privacy**
6. **Chapter 5: Incident Response & Forensics Basics**
7. **Appendix A: Security Checklists & Registers**

---

### **Introduction: Security as a Process, Not a Product**

Many organizations buy expensive security tools but fail because they lack operational discipline. Security is not about having the best firewall; it’s about managing risk consistently.

The *Click Mtaa* approach to security is pragmatic:
1.  **Assume Breach:** Act as if attackers are already inside.
2.  **Least Privilege:** Give users and systems only what they need, nothing more.
3.  **Defense in Depth:** Layer controls so that if one fails, another catches it.
4.  **Visibility:** You cannot protect what you cannot see.

This module covers the operational aspects of security: how to manage identities, harden endpoints, segment networks, protect data, and respond when things go wrong.

---

### **Chapter 1: Identity & Access Management (IAM) Deep Dive**

#### 1.1 Concept: Identity is the New Perimeter
With cloud and remote work, the network perimeter is blurred. Identity (who you are) becomes the primary security boundary. If an attacker gets your credentials, they are you.

#### 1.2 Practical Implementation: Managing Identities
*   **Multi-Factor Authentication (MFA):** Mandatory for all remote access and privileged accounts. Prefer hardware keys or authenticator apps over SMS where possible.
*   **Privileged Access Management (PAM):** Limit who has Admin rights. Use Just-In-Time (JIT) access where possible.
*   **Account Lifecycle:** Automate onboarding, role changes, and offboarding. Disabled accounts should be removed after 90 days of inactivity.

**PowerShell Example: Find Unused Accounts**
```powershell
# Find disabled AD accounts older than 90 days
Search-ADAccount -AccountDisabled -UsersOnly | Where-Object { $_.LastLogonDate -lt (Get-Date).AddDays(-90) }
```

#### 1.3 Common Mistakes
*   **Shared Accounts:** Using "admin" or "root" shared among multiple people. No audit trail.
*   **Password Proliferation:** Users reusing passwords across services.
*   **Orphaned Accounts:** Ex-employees still holding active licenses or access.

#### 1.4 Checklist: IAM Health
- [ ] MFA enabled for all external-facing services.
- [ ] Privileged accounts separated from standard user accounts.
- [ ] Regular review of admin groups (Domain Admins, etc.).
- [ ] Automated deprovisioning for terminated employees.

---

### **Chapter 2: Endpoint Security & Hardening**

#### 2.1 Concept: The Device is the Attack Vector
Laptops, phones, and servers are entry points. Hardening reduces the attack surface.

#### 2.2 Practical Implementation: Hardening Steps
*   **Patch Management:** Keep OS and applications updated. Prioritize critical vulnerabilities.
*   **Antivirus/EDR:** Deploy Endpoint Detection and Response solutions. Ensure signatures are up-to-date.
*   **Firewalls:** Enable host-based firewalls. Block unnecessary inbound ports.
*   **Encryption:** Encrypt disks (BitLocker/FileVault) to protect data if devices are lost/stolen.

**Linux Hardening Basics:**
```bash
# Disable unused services
systemctl disable <service_name>

# Enable firewall (UFW example)
ufw enable
ufw default deny incoming
ufw allow ssh

# Check for open ports
sudo netstat -tulpn
```

#### 2.3 Common Risks
*   **Shadow IT:** Employees installing unauthorized software.
*   **Removable Media:** USB drives introducing malware.
*   **Unpatched Software:** Old browsers or plugins are common exploit vectors.

---

### **Chapter 3: Network Defense & Segmentation**

#### 3.1 Concept: Zero Trust Principles
Don’t trust just because you’re inside the network. Verify every request. Segment networks to limit lateral movement.

#### 3.2 Practical Implementation: Segmentation
*   **VLANs:** Separate Guest Wi-Fi, Corporate LAN, Servers, and IoT devices.
*   **Firewall Rules:** Default deny. Only allow necessary traffic between segments.
*   **DMZ:** Place public-facing servers (Web, Mail) in a Demilitarized Zone with restricted access to the internal network.

#### 3.3 Monitoring Network Traffic
*   **Intrusion Detection/Prevention Systems (IDS/IPS):** Detect known attack patterns.
*   **Traffic Analysis:** Look for unusual spikes or connections to known malicious IPs.

#### 3.4 Common Mistakes
*   **Flat Networks:** Everything connected to the same switch/VLAN.
*   **Overly Permissive Rules:** "Allow All" rules for convenience.
*   **Ignoring Internal Traffic:** Focusing only on inbound attacks.

---

### **Chapter 4: Data Protection & Privacy**

#### 4.1 Concept: Protect the Data, Not Just the Box
Data can move outside the network (cloud, email, USB). Protect it wherever it lives.

#### 4.2 Practical Implementation: Data Classification
Classify data into levels:
1.  **Public:** Marketing materials.
2.  **Internal:** Employee directories.
3.  **Confidential:** Customer PII, Financial records.
4.  **Restricted:** Trade secrets, Medical records.

Apply controls based on classification:
*   **Encryption:** At rest and in transit.
*   **Access Control:** Who can read/write/delete?
*   **DLP (Data Loss Prevention):** Tools to prevent sensitive data from leaving the organization via email or upload.

#### 4.3 Compliance Basics
*   **GDPR/CCPA:** Understand data privacy laws relevant to your region.
*   **Right to be Forgotten:** Ability to delete user data upon request.
*   **Breach Notification:** Know the timeline for reporting breaches to authorities.

#### 4.4 Common Mistakes
*   **Sending Sensitive Data via Email:** Unencrypted emails containing passwords or SSNs.
*   **Storing Data Everywhere:** Data scattered across personal drives without backup.
*   **Ignoring Retention Policies:** Keeping data forever increases risk.

---

### **Chapter 5: Incident Response & Forensics Basics**

#### 5.1 Concept: Chaos vs. Procedure
When a breach happens, panic sets in. A documented Incident Response (IR) plan reduces chaos and improves outcomes.

#### 5.2 The IR Lifecycle (NIST Framework)
1.  **Preparation:** Have tools, team, and plans ready.
2.  **Identification:** Detect and confirm the incident.
3.  **Containment:** Stop the spread (isolate hosts, block IPs).
4.  **Eradication:** Remove the threat (delete malware, patch vulnerability).
5.  **Recovery:** Restore systems from clean backups.
6.  **Lessons Learned:** Review what happened and improve.

#### 5.3 Practical Implementation: Initial Response
*   **Preserve Evidence:** Don’t reboot infected machines immediately if forensics are needed (memory dump).
*   **Communication:** Notify stakeholders calmly. Avoid speculation.
*   **Root Cause Analysis:** Find out *how* they got in to prevent recurrence.

#### 5.4 Common Mistakes
*   **Restarting Too Quickly:** Losing volatile evidence (RAM).
*   **Blaming Individuals:** Focus on process failures, not people.
*   **Skipping Lessons Learned:** Repeating the same mistakes.

---

### **Appendix A: Security Checklists & Registers**

#### **Template 1: Endpoint Hardening Checklist**

| Control | Status (Yes/No) | Notes |
|---------|-----------------|-------|
| OS Updated to Latest Version | | |
| Antivirus/EDR Installed & Active | | |
| Host Firewall Enabled | | |
| Disk Encryption Enabled | | |
| Auto-Lock Screen (< 5 mins) | | |
| USB Write-Protection Configured | | |
| Unused Ports Disabled | | |

#### **Template 2: Incident Register**

| Incident ID | Date/Time Detected | Description | Severity (Low/Med/High/Critical) | Root Cause | Containment Action | Resolution | Post-Incident Review Date | Lessons Learned |
|-------------|--------------------|-------------|----------------------------------|------------|--------------------|------------|---------------------------|-----------------|
|             |                    |             |                                  |            |                    |            |                           |                 |

#### **Template 3: Data Classification Guide**

| Level | Definition | Examples | Handling Requirements |
|-------|------------|----------|-----------------------|
| Public | Can be shared freely | Website content, Press Releases | None |
| Internal | For internal use only | Memos, Org Charts | Basic Access Control |
| Confidential | Sensitive business data | Customer DB, Financial Reports | Encryption, Strict Access Control |
| Restricted | Critical data | IP, Medical Records | High Encryption, Audit Logging |

#### **Template 4: Vendor Security Questionnaire (Key Questions)**

1.  How do you store our data?
2.  Is data encrypted at rest and in transit?
3.  What is your backup and recovery strategy?
4.  How do you handle employee access reviews?
5.  Do you have third-party security audits (e.g., SOC 2)?
6.  What is your SLA for incident response?

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

Graham Kasindo brings practical, field-tested experience in ICT infrastructure operations. His approach combines technical depth with operational simplicity, ensuring that professionals at all levels can apply these principles immediately.

© 2026 Click Mtaa. All rights reserved.  
*First Edition: December 2026*
