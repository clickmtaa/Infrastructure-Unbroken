# Infrastructure Unbroken
## Module 12: Security Operations & Identity Access Management

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **Table of Contents**

1. **Introduction:** Security as an Operational Discipline
2. **Chapter 1: The Principle of Least Privilege (PoLP)
3. **Chapter 2: Identity and Access Management (IAM)
4. **Chapter 3: Patch Management Lifecycle
5. **Chapter 4: Endpoint Security & Hardening
6. **Chapter 5: Incident Response & Forensics Basics
7. **Appendix A: Security Registers and Templates**

---

### **Introduction: Security as an Operational Discipline**

Security is not just a firewall or an antivirus; it is a continuous state of operational health. In *Click Mtaa* terms, security is "Street Smart" defense: knowing where the weak points are and reinforcing them before they are exploited.

This module moves security from a theoretical concept to daily operational tasks: managing who has access, keeping software current, hardening devices, and responding when things go wrong.

---

### **Chapter 1: The Principle of Least Privilege (PoLP)**

#### 1.1 Concept: Need-to-Know, Need-to-Do
The Principle of Least Privilege states that a user, program, or system should have only the minimum levels of access necessary to perform its function. Excessive permissions are the primary vector for lateral movement in attacks.

#### 1.2 Implementation Strategies
*   **Standard User Accounts:** Employees should use standard accounts for daily work, not Administrator/Root.
*   **Just-In-Time (JIT) Access:** Grant elevated privileges only when needed, and revoke them automatically after a set time.
*   **Service Accounts:** Ensure service accounts have minimal permissions required for their specific task.

#### 1.3 Common Mistakes
*   **"Domain Admin" Creep:** Users with Domain Admin rights who don’t need them.
*   **Shared Accounts:** Using `admin` or `root` shared across multiple people, making audit trails impossible.
*   **Over-provisioning Services:** Web servers running as `root` instead of a dedicated user.

#### 1.4 Checklist: Privilege Audit
- [ ] Review all Domain Admin members quarterly.
- [ ] Identify users with local admin rights on workstations.
- [ ] Check service account permissions.
- [ ] Remove dormant accounts (>90 days inactive).

---

### **Chapter 2: Identity and Access Management (IAM)**

#### 2.1 Concept: Identity is the New Perimeter
With cloud and remote work, the network perimeter is blurred. Identity becomes the new security boundary. If you compromise identity, you compromise the data.

#### 2.2 Key Components
*   **Authentication (MFA):** Multi-Factor Authentication is non-negotiable. Something you know (password), something you have (phone/token), something you are (biometric).
*   **Authorization:** What the authenticated user can do.
*   **Account Lifecycle Management:** Joiner-Mover-Leaver processes.

#### 2.3 Password Best Practices
*   **Length over Complexity:** Long passphrases are harder to crack than complex short passwords.
*   **No Arbitrary Rotation:** Only change passwords if compromised or suspected breach. Frequent rotation leads to weaker passwords (Password1, Password2...).
*   **Password Managers:** Encourage use of enterprise password managers to reduce reuse.

#### 2.4 Practical Implementation: MFA Enforcement
**Windows PowerShell (Enforce MFA via Conditional Access logic):**
```powershell
# Example: Check if a user has MFA registered
Get-MsolUser -All | Where-Object {$_.StrongAuthenticationRequirements.State -eq "Enabled"} | Select-Object UserPrincipalName
```

**Linux PAM Configuration:**
Ensure `/etc/pam.d/common-auth` or equivalent includes modules for TOTP or hardware tokens.

#### 2.5 Common Risks
*   **Phishing:** Bypassing strong tech with weak human behavior.
*   **Legacy Protocols:** SMTP or IMAP using basic auth without MFA.
*   **Privileged Account Theft:** Targeting admins because they have keys to the kingdom.

---

### **Chapter 3: Patch Management Lifecycle**

#### 3.1 Concept: Closing the Vulnerability Window
Patching is the most effective control against known vulnerabilities. The goal is to reduce the time between vulnerability publication and patch application.

#### 3.2 The Patch Lifecycle
1.  **Identification:** Monitor vendor advisories (Microsoft, Red Hat, Cisco).
2.  **Assessment:** Determine impact on your environment.
3.  **Testing:** Test in a non-production environment first.
4.  **Staging:** Prepare production systems.
5.  **Deployment:** Apply patches during maintenance windows.
6.  **Verification:** Confirm patch installed successfully.
7.  **Rollback:** If issues arise, revert changes.

#### 3.3 Prioritization Matrix
| Severity | Description | Target Patch Window |
|----------|-------------|---------------------|
| Critical | Exploited in wild, high impact | 24-48 hours |
| High | Significant risk, likely to be exploited | 7 days |
| Medium | Moderate risk, low exploitation chance | 30 days |
| Low | Cosmetic or minor improvement | Next scheduled cycle |

#### 3.4 Automation Tools
*   **Windows:** WSUS, Microsoft Endpoint Configuration Manager (MECM), Intune.
*   **Linux:** `unattended-upgrades`, Ansible, Puppet, Chef.

#### 3.5 Common Mistakes
*   **Patch Tuesday Ignorance:** Missing critical updates.
*   **Reboot Delays:** Servers sitting in "Pending Reboot" state for weeks.
*   **No Rollback Plan:** Patch breaks app, no snapshot or backup to restore.

---

### **Chapter 4: Endpoint Security & Hardening**

#### 4.1 Concept: Secure Baselines
Every device (server, laptop, phone) should follow a secure baseline configuration. This reduces the attack surface.

#### 4.2 Hardening Steps
*   **Disable Unused Ports/Services:** Close ports like 135-139, 445, 3389 (if not needed).
*   **Firewall Rules:** Default deny inbound, allow outbound.
*   **Antivirus/EDR:** Install Endpoint Detection and Response agents.
*   **Disk Encryption:** BitLocker (Windows) or LUKS (Linux) for full disk encryption.
*   **Screen Lock:** Auto-lock after 5 minutes of inactivity.

#### 4.3 Windows Hardening Examples
```powershell
# Disable SMBv1 (known vulnerable)
Disable-WindowsOptionalFeature -Online -FeatureName SMB1Protocol

# Enable BitLocker if drive supports TPM
Enable-BitLocker -DriveLetter C -EncryptionMethod Aes256 -TpmAndPinProtector
```

#### 4.4 Linux Hardening Examples
```bash
# Disable SSH root login
sudo sed -i 's/^PermitRootLogin yes/PermitRootLogin no/' /etc/ssh/sshd_config
sudo systemctl restart sshd

# Update firewall rules (UFW example)
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh
sudo ufw enable
```

#### 4.5 Common Mistakes
*   **Default Credentials:** Leaving routers/printers on factory defaults.
*   **Unpatched OS:** Running old versions of Windows/Linux past end-of-life.
*   **Shadow IT:** Unmanaged devices connecting to the network.

---

### **Chapter 5: Incident Response & Forensics Basics**

#### 5.1 Concept: Preparedness Prevents Panic
When a security incident occurs (ransomware, data breach, unauthorized access), having a plan prevents chaos. The **NIST Incident Response Cycle** is the standard:

1.  **Preparation:** Tools, team, communication plans ready.
2.  **Detection & Analysis:** Identify what happened, scope, severity.
3.  **Containment:** Stop the spread (isolate infected hosts).
4.  **Eradication:** Remove the threat (delete malware, disable accounts).
5.  **Recovery:** Restore systems from clean backups.
6.  **Post-Incident Activity:** Lessons learned.

#### 5.2 Containment Strategies
*   **Short-term:** Disconnect network cable, disable Wi-Fi, isolate VLAN.
*   **Long-term:** Block IP addresses, reset passwords, patch vulnerability.

#### 5.3 Basic Forensics
*   **Preserve Evidence:** Don’t just reboot; take memory dumps if possible.
*   **Log Collection:** Gather system logs, event logs, firewall logs.
*   **Timeline Construction:** Create a timeline of events to understand attacker movement.

#### 5.4 Communication Plan
Who needs to know?
*   **Technical Team:** Immediate action.
*   **Management:** Business impact.
*   **Customers/Regulators:** Legal requirements (e.g., GDPR notification within 72 hours).
*   **Public/Media:** Press release if needed.

#### 5.5 Common Mistakes
*   **Destroying Evidence:** Rebooting before capturing volatile data.
*   **Ignoring Internal Threats:** Assuming attackers come from outside.
*   **No Playbooks:** Making up the response as you go.

---

### **Appendix A: Security Registers and Templates**

#### **Template 1: User Access Review Log**

| User Name | Department | Role | Access Level | Last Reviewed Date | Reviewed By | Approved? (Yes/No) |
|-----------|------------|------|--------------|--------------------|-------------|--------------------|
|           |            |      |              |                    |             |                    |

#### **Template 2: Patch Management Status Report**

| System/Server | OS Version | Critical Patches Due | Patches Applied | Pending Reboot | Last Scanned | Status (Compliant/Non-Compliant) |
|---------------|------------|----------------------|-----------------|----------------|--------------|----------------------------------|
|               |            |                      |                 |                |              |                                  |

#### **Template 3: Incident Response Log**

| Incident ID | Date/Time Detected | Type (Malware/Breach/DoS) | Scope (Single Host/Network-wide) | Containment Action Taken | Eradication Step | Recovery Method | Root Cause | Lessons Learned |
|-------------|--------------------|---------------------------|----------------------------------|--------------------------|------------------|-----------------|------------|-----------------|
|             |                    |                           |                                  |                          |                  |                 |            |                 |

#### **Template 4: Vulnerability Scan Report Summary**

| Asset/IP Address | Vulnerability Name | CVSS Score | Severity | Remediation Action | Due Date | Status (Open/Closed) |
|------------------|--------------------|------------|----------|--------------------|----------|----------------------|
|                  |                    |            |          |                    |          |                      |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

Graham Kasindo brings practical, field-tested experience in ICT infrastructure operations. His approach combines technical depth with operational simplicity, ensuring that professionals at all levels can apply these principles immediately.

© 2026 Click Mtaa. All rights reserved.  
*First Edition: December 2026*
