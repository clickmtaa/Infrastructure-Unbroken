# Infrastructure Unbroken
## Module 13: Cloud Infrastructure & Hybrid Connectivity

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **Table of Contents**

1. **Introduction:** The Hybrid Reality
2. **Chapter 1: Cloud Service Models (IaaS, PaaS, SaaS)
3. **Chapter 2: Identity Federation (Hybrid AD)
4. **Chapter 3: Network Connectivity (VPN & Direct Connect)
5. **Chapter 4: Cloud Cost Management (FinOps)
6. **Chapter 5: Cloud Security & Shared Responsibility
7. **Appendix A: Cloud Operational Registers and Templates**

---

### **Introduction: The Hybrid Reality**

Most organizations are not "cloud-first"; they are "cloud-hybrid." You have on-premise servers, local databases, and legacy apps running alongside AWS EC2 instances, Azure VMs, or Office 365 subscriptions.

The operational challenge is visibility and consistency. How do you monitor a server in your data center and one in the cloud with the same level of discipline? How do you ensure identity works seamlessly across both?

*Click Mtaa* approach: Treat the cloud as another data center, but remember it is rented infrastructure with different cost dynamics and security models.

---

### **Chapter 1: Cloud Service Models (IaaS, PaaS, SaaS)**

#### 1.1 Concept: The Shared Responsibility Model
Understanding who manages what is critical for operations.

| Layer | Provider Responsibility (e.g., AWS/Azure) | Customer Responsibility |
|-------|-------------------------------------------|-------------------------|
| **SaaS** (Software) | App, Data, Runtime, OS, Network, Physical | User Access, Data Configuration |
| **PaaS** (Platform) | Runtime, OS, Network, Physical | App Code, Data, Config |
| **IaaS** (Infrastructure) | Network, Physical, Compute Storage | OS, Middleware, Runtime, Data, Config |

*   **IaaS (Infrastructure as a Service):** You manage the OS and everything above. Example: AWS EC2, Azure Virtual Machines.
*   **PaaS (Platform as a Service):** You manage the app and data; provider handles OS/patches. Example: Azure SQL Database, Google App Engine.
*   **SaaS (Software as a Service):** Provider handles everything. Example: Microsoft 365, Salesforce.

#### 1.2 Operational Implications
*   **IaaS:** Requires sysadmin skills (patching, hardening).
*   **PaaS:** Requires developer/database admin skills. Less infrastructure overhead.
*   **SaaS:** Requires configuration and identity management skills.

#### 1.3 Common Mistakes
*   **Over-provisioning IaaS:** Leaving large VMs running when idle.
*   **Ignoring Egress Costs:** Moving data out of the cloud can be expensive.
*   **Assuming SaaS = No Ops:** Still need to manage licenses, users, and security policies.

---

### **Chapter 2: Identity Federation (Hybrid AD)**

#### 2.1 Concept: One Identity, Two Environments
Users should log in once. Hybrid Identity synchronizes on-premise Active Directory with cloud services (Azure AD/Entra ID).

#### 2.2 Key Technologies
*   **AD Connect (Microsoft):** Syncs on-prem AD objects to Azure AD.
*   **SSO (Single Sign-On):** Users authenticate once and access both on-prem and cloud apps.
*   **Federation:** Using an IdP (Identity Provider) like Azure AD, Okta, or PingFederate to authenticate users against cloud resources.

#### 2.3 Practical Implementation: Sync Health
**PowerShell (AD Connect Health Check):**
```powershell
# Check AD Connect sync status
Get-ADSyncConnectorRunHistory -MaxItems 5 | Select-Object ConnectorName, RunStep, StartDateTime, EndDateTime, Status

# Verify synchronization errors
Get-ADSyncAADAccountExportError | Format-List
```

#### 2.4 Best Practices
*   **Cloud-Only Accounts:** Use for guest users or temporary staff.
*   **Password Hash Sync vs. Pass-through Authentication:**
    *   *PHS:* Faster login, cached credentials.
    *   *PTA:* Credentials validated on-prem, better control.
*   **Conditional Access:** Restrict cloud access based on location, device compliance, and MFA.

#### 2.5 Common Risks
*   **Sync Delays:** Changes made on-prem take time to appear in the cloud.
*   **Orphaned Accounts:** Users deleted on-prem but remain in the cloud.
*   **Privilege Escalation:** Cloud Admins who don’t understand on-prem risks.

---

### **Chapter 3: Network Connectivity (VPN & Direct Connect)**

#### 3.1 Concept: Bridging On-Prem and Cloud
Data must flow securely between your office and the cloud.

#### 3.2 Connection Types
*   **Site-to-Site VPN:** Encrypted tunnel over the public internet. Good for low-volume, cost-effective connectivity.
*   **Direct Connect / ExpressRoute:** Dedicated private connection. Higher bandwidth, lower latency, predictable performance.
*   **Cloud WAN / SD-WAN:** Software-defined overlay network managing multiple connections.

#### 3.3 Network Design Principles
*   **Hub-and-Spoke:** Centralize connectivity through a hub VPC/VNet to reduce complexity.
*   **DNS Resolution:** Ensure cloud resources can resolve on-prem names and vice versa.
*   **BGP (Border Gateway Protocol):** Required for Dynamic Routing if using Direct Connect/ExpressRoute.

#### 3.4 Troubleshooting Connectivity
**Linux Curl Test:**
```bash
# Test connectivity to cloud endpoint
curl -I https://api.cloudprovider.com/status
ping -c 4 <cloud-ip-address>
traceroute <cloud-ip-address>
```

**Windows PowerShell:**
```powershell
Test-NetConnection -ComputerName <cloud-ip-address> -Port 443
```

#### 3.5 Common Mistakes
*   **Bandwidth Bottlenecks:** Exceeding VPN appliance limits.
*   **MTU Issues:** Packet fragmentation causing slow transfers.
*   **Routing Loops:** Incorrect route tables sending traffic back and forth unnecessarily.

---

### **Chapter 4: Cloud Cost Management (FinOps)**

#### 4.1 Concept: OpEx vs. CapEx
Cloud shifts IT spending from Capital Expenditure (buying hardware) to Operational Expenditure (pay-as-you-go). This means costs can spiral if not monitored.

#### 4.2 Cost Optimization Strategies
*   **Right-Sizing:** Match instance size to actual workload needs.
*   **Reserved Instances (RI) / Savings Plans:** Commit to 1-3 years for significant discounts (up to 70%).
*   **Spot Instances:** Use for fault-tolerant, interruptible workloads at up to 90% discount.
*   **Auto-Scaling:** Scale down during off-hours.
*   **Storage Lifecycle Policies:** Move old data to cheaper storage tiers (e.g., Glacier, Archive).

#### 4.3 Monitoring Tools
*   **AWS Cost Explorer:** Visualize and analyze costs.
*   **Azure Cost Management:** Budgets, alerts, and recommendations.
*   **Third-Party Tools:** CloudHealth, CloudCheckr.

#### 4.4 Common Mistakes
*   **Zombie Resources:** Unattached disks, unassociated IP addresses, idle load balancers.
*   **Data Transfer Costs:** Ignoring egress fees.
*   **No Tagging Strategy:** Unable to attribute costs to departments/projects.

---

### **Chapter 5: Cloud Security & Shared Responsibility**

#### 5.1 Concept: Security is a Team Sport
In the cloud, security is shared. Misconfiguration is the #1 cause of cloud breaches.

#### 5.2 Key Controls
*   **IAM Roles/Policies:** Grant least privilege permissions.
*   **Security Groups / NACLs:** Firewall rules at the instance and subnet level.
*   **Encryption:** Encrypt data at rest (EBS volumes, S3 buckets) and in transit (TLS).
*   **Logging & Auditing:** Enable CloudTrail (AWS), Activity Log (Azure), and VPC Flow Logs.

#### 5.3 Compliance Standards
*   **ISO 27001:** Information Security Management.
*   **SOC 2:** Security, Availability, Processing Integrity, Confidentiality, Privacy.
*   **GDPR/HIPAA:** Data privacy regulations depending on industry.

#### 5.4 Incident Response in the Cloud
*   **Snapshot Isolation:** Take a snapshot of the compromised disk before analysis.
*   **Network Isolation:** Modify security groups to block attacker IPs.
*   **Forensics:** Collect logs from CloudTrail/Activity Log for timeline reconstruction.

#### 5.5 Common Risks
*   **Public S3 Buckets:** Accidentally exposing sensitive data.
*   **Hardcoded Keys:** API keys stored in code repositories.
*   **Overly Permissive IAM:** `AdministratorAccess` granted too widely.

---

### **Appendix A: Cloud Operational Registers and Templates**

#### **Template 1: Cloud Resource Inventory**

| Resource Name | Type (VM/DB/Storage) | Cloud Provider | Region/Zone | IP Address | Owner | Cost Center | Status (Active/Terminated) |
|---------------|----------------------|----------------|-------------|------------|-------|-------------|----------------------------|
|               |                      |                |             |            |       |             |                            |

#### **Template 2: Cloud Cost Budget Alert**

| Month | Budget Limit ($) | Current Spend ($) | Variance ($) | Trend (Up/Down) | Responsible Person | Notes |
|-------|------------------|-------------------|--------------|-----------------|--------------------|-------|
|       |                  |                   |              |                 |                    |       |

#### **Template 3: Hybrid Identity Sync Status**

| Connector Name | Last Successful Sync | Sync Errors Count | Last Delta Sync Time | Status (Healthy/Error) |
|----------------|----------------------|-------------------|----------------------|------------------------|
|                |                      |                   |                      |                        |

#### **Template 4: Cloud Security Configuration Checklist**

| Control Area | Configuration Item | Status (Configured/Not Configured) | Notes |
|--------------|--------------------|------------------------------------|-------|
| IAM          | MFA Enabled        |                                    |       |
| Networking   | Security Groups Defined |                              |       |
| Storage      | Encryption Enabled |                                    |       |
| Logging      | Audit Logs Enabled |                                    |       |
| Backup       | Automated Backups  |                                    |       |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

Graham Kasindo brings practical, field-tested experience in ICT infrastructure operations. His approach combines technical depth with operational simplicity, ensuring that professionals at all levels can apply these principles immediately.

© 2026 Click Mtaa. All rights reserved.  
*First Edition: December 2026*
