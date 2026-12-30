# Infrastructure Unbroken
## Module 03: User Identity & Access Management (IAM)

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **1. Purpose**

Identity is the new perimeter. In modern infrastructure, users and services are the primary attack vector. This module focuses on the operational management of identity: creating, maintaining, and revoking access efficiently and securely. It covers Active Directory hygiene, Group Policy management, privileged access control, and the transition toward modern authentication principles.

The goal is to move from "manual account creation" to "automated lifecycle management."

---

### **2. Core Concepts**

#### 2.1 The Principle of Least Privilege (PoLP)
Users should have only the minimum access necessary to perform their job functions. Excessive permissions lead to privilege escalation attacks.

#### 2.2 Just-In-Time (JIT) Access
Instead of permanent admin rights, grant elevated privileges for a specific duration during an incident or maintenance window.

#### 2.3 Identity Lifecycle
Every identity has a lifecycle:
1.  **Onboarding:** Creation based on HR data.
2.  **Maintenance:** Regular reviews, password changes, role adjustments.
3.  **Offboarding:** Immediate disabling and eventual deletion upon departure.

---

### **3. Windows Server & Active Directory Operations**

#### 3.1 AD Hygiene: Cleaning Up Technical Debt
Active Directory accumulates "zombie" objects over time. Regular cleanup is essential for performance and security.

**PowerShell Scripts for AD Hygiene:**

**A. Find Disabled Users Older Than 90 Days**
```powershell
# Get disabled accounts inactive for more than 90 days
$DisabledUsers = Search-ADAccount -AccountDisabled -UsersOnly | 
    Where-Object { $_.LastLogonDate -lt (Get-Date).AddDays(-90) }

foreach ($User in $DisabledUsers) {
    Write-Host "Found disabled user: $($User.SamAccountName) - Last Logon: $($User.LastLogonDate)"
    # Uncomment the next line to delete them after verification
    # Remove-ADUser -Identity $User.DistinguishedName -Confirm:$false
}
```

**B. Find Orphaned Groups**
Groups with no members can indicate misconfiguration or forgotten resources.
```powershell
# Find empty security groups
Get-ADGroup -Filter { GroupCategory -eq 'Security' -and MemberCount -eq 0 } | 
    Select-Object Name, DistinguishedName
```

**C. Audit Admin Groups**
Ensure only necessary users are in high-privilege groups.
```powershell
# List members of Domain Admins
Get-ADGroupMember -Identity "Domain Admins" | Select-Object Name, SamAccountName, ObjectClass
```

#### 3.2 Group Policy Object (GPO) Management
GPOs drive configuration consistency. Poor GPO management leads to slow logins and inconsistent security postures.

**Best Practices:**
*   **Link Order Matters:** Policies applied later override earlier ones (unless Enforced).
*   **Block Inheritance:** Use sparingly; it complicates troubleshooting.
*   **Test Before Deploying:** Use `gpresult /h report.html` on test machines before rolling out globally.
*   **Remove Old GPOs:** Unused GPOs consume CPU during login processing.

**Common GPO Issues:**
*   **Slow Logins:** Caused by too many GPOs or network latency between client and Domain Controller.
*   **Conflicting Settings:** Multiple GPOs setting the same value without clear precedence.

#### 3.3 Password Policy & Complexity
*   **Enforce Password History:** Prevent reuse of last 12 passwords.
*   **Max Age:** Set to 90–180 days depending on risk profile.
*   **Minimum Length:** At least 14 characters if complexity is enforced.
*   **Consider MFA:** Passwords alone are insufficient. Implement Multi-Factor Authentication (MFA) for remote access and privileged accounts.

---

### **4. Linux Identity & Access Management**

#### 4.1 Local vs. Centralized Identity
Linux environments often rely on `/etc/passwd` and `/etc/shadow`. For scalability, use centralized directories like LDAP, FreeIPA, or Active Directory (via Samba/SSSD).

**Key Files:**
*   `/etc/passwd`: User definitions.
*   `/etc/shadow`: Password hashes.
*   `/etc/group`: Group memberships.
*   `/etc/sudoers`: Privilege escalation rules.

#### 4.2 Sudo Configuration
Never edit `/etc/sudoers` directly; use `visudo` to prevent syntax errors that lock you out.

**Example `/etc/sudoers.d/custom_rules`:**
```bash
# Allow IT admins to run any command but require password
%it-admins ALL=(ALL) PASSWD: ALL

# Allow developers to restart web services without password
%web-devs ALL=(www-data) NOPASSWD: /usr/sbin/service apache2 restart
```

#### 4.3 SSH Key Management
Replace password-based SSH login with key-based authentication for servers.
*   Disable `PasswordAuthentication yes` in `/etc/ssh/sshd_config`.
*   Use `AllowUsers` or `AllowGroups` to restrict SSH access.

---

### **5. Privileged Access Management (PAM)**

#### 5.1 The Danger of Domain Admins
Having 50 users with Domain Admin rights is a security risk. Each compromised account becomes a domain-wide breach.

**Strategies:**
1.  **Standard User Accounts:** Users log in as standard users daily.
2.  **Elevation Mechanism:** Use tools like Microsoft LAPS (Local Administrator Password Solution), CyberArk, or even simple PowerShell scripts to elevate when needed.
3.  **Break-Glass Accounts:** Dedicated emergency accounts stored offline or in a secure vault, used only when primary systems are down.

#### 5.2 LAPS Implementation
LAPS rotates local administrator passwords on member servers/workstations automatically.

**PowerShell Deployment:**
```powershell
# Install LAPS Client
msiexec.exe /i LAPSClients-x64.msi /quiet

# Configure GPO for LAPS
# 1. Create a GPO linked to OU containing computers.
# 2. Enable: Computer Configuration > Policies > Administrative Templates > LAPS > Apply LAPS policy to this computer.
# 3. Set password length and complexity.
```

---

### **6. Access Reviews & Certification**

#### 6.1 Quarterly Access Reviews
Managers should review who has access to what every quarter. This reduces "access creep."

**Process:**
1.  Export current access lists (from AD, SharePoint, Azure AD, etc.).
2.  Send to resource owners for validation.
3.  Revoke access for those who don’t need it.
4.  Document results.

#### 6.2 Automated Provisioning (If Available)
Integrate HR systems with IAM solutions. When HR creates a new employee, create the AD account, assign licenses, and join devices automatically.

---

### **7. Common Mistakes & Risks**

| Mistake | Risk | Mitigation |
| :--- | :--- | :--- |
| **Shared Service Accounts** | Cannot attribute actions to individuals. | Use individual service accounts with managed passwords. |
| **Overprivileged Service Accounts** | Service account has Domain Admin rights. | Grant only required permissions (e.g., Read AD, Write to Specific OU). |
| **Orphaned Accounts** | Former employees retain access. | Automate offboarding via HR integration. |
| **Static Admin Passwords** | Easy to crack if exposed. | Use LAPS or PAM solutions for rotation. |
| **Ignoring MFA** | Password theft leads to full compromise. | Enforce MFA for all remote and privileged access. |

---

### **8. Practical Exercises**

**Exercise 1: AD Cleanup**
1.  Run the script to find disabled users older than 90 days.
2.  Verify they are truly inactive.
3.  Move them to an "Archived Users" OU instead of deleting immediately.

**Exercise 2: GPO Audit**
1.  Run `Get-GPOReport` to generate an HTML report of all GPOs.
2.  Identify GPOs linked to the Root Domain that aren't being used.
3.  Delete or disable unused GPOs.

**Exercise 3: LAPS Deployment**
1.  Download LAPS binaries.
2.  Create a GPO to deploy the LAPS MSI package.
3.  Configure the GPO settings for password complexity.
4.  Test on a pilot machine.

---

### **Appendix A: IAM Operational Registers**

#### **Template 1: Privileged Account Register**

| Account Name | Type (Local/Domain) | Description | Assigned To | Last Used | Password Rotation Date | Next Review Date |
|--------------|---------------------|-------------|-------------|-----------|------------------------|------------------|
|              |                     |             |             |           |                        |                  |

#### **Template 2: Access Request Form**

| Requester ID | Name | Resource/System | Required Access Level | Reason | Duration (Permanent/Term) | Approver | Date Approved |
|--------------|------|-----------------|-----------------------|--------|---------------------------|----------|---------------|
|              |      |                 |                       |        |                           |          |               |

#### **Template 3: Offboarding Checklist**

- [ ] Disable AD Account.
- [ ] Revoke Office 365/Microsoft 365 License.
- [ ] Revoke VPN Access.
- [ ] Revoke Physical Badges.
- [ ] Collect Hardware (Laptop, Phone, Keys).
- [ ] Forward Email to Manager/Successor.
- [ ] Change Shared Passwords (if used).
- [ ] Update Documentation.

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

© 2026 Click Mtaa. All rights reserved.  
*Third Edition: December 2026*
