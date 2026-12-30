# Infrastructure Unbroken
## Module 10: Cloud Infrastructure & Hybrid Operations

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **Table of Contents**

1. **Introduction:** The Shift from Hardware to Hypervisors
2. **Chapter 1: Cloud Models (IaaS, PaaS, SaaS) & Deployment Models
3. **Chapter 2: Identity in the Cloud (Hybrid AD)**
4. **Chapter 3: Cloud Networking Basics
5. **Chapter 4: Cost Management & Optimization
6. **Chapter 5: Security in the Cloud (Shared Responsibility Model)
7. **Appendix A: Cloud Operational Registers**

---

### **Introduction: The Shift from Hardware to Hypervisors**

Cloud operations is not just "someone else's computer." It is a fundamental shift in how infrastructure is provisioned, scaled, and secured. In traditional IT, you buy hardware, install OS, configure network, and wait weeks. In cloud IT, you define resources in code or a portal, and they appear in minutes.

However, this speed introduces new risks:
1.  **Shadow IT:** Developers spinning up expensive servers without approval.
2.  **Cost Sprawl:** Resources left running when no longer needed.
3.  **Configuration Drift:** Cloud environments change constantly; manual tracking fails.

The *Click Mtaa* approach to cloud operations emphasizes **governance**, **automation**, and **cost awareness**. You must treat the cloud as a utility that needs careful metering and management, not a magic black hole.

---

### **Chapter 1: Cloud Models & Deployment Models**

#### 1.1 Concept: Understanding the Layers
*   **IaaS (Infrastructure as a Service):** You manage OS, patches, and apps (e.g., AWS EC2, Azure VMs). Like renting a bare server.
*   **PaaS (Platform as a Service):** You manage data and apps; provider manages OS/patches (e.g., Azure SQL, AWS RDS). Like renting a managed database.
*   **SaaS (Software as a Service):** You manage users and data; provider manages everything (e.g., Office 365, Salesforce). Like subscribing to software.

#### 1.2 Deployment Models
*   **Public Cloud:** Resources owned by a third party (AWS, Azure, GCP).
*   **Private Cloud:** Dedicated infrastructure for one organization.
*   **Hybrid Cloud:** Connection between on-premise infrastructure and public cloud. This is the most common model for enterprises today.

#### 1.3 Practical Implementation: Choosing the Right Model
*   Use **SaaS** for standard business functions (Email, HR, CRM).
*   Use **PaaS** for applications where you want to avoid OS maintenance but need control over code/data.
*   Use **IaaS** for legacy apps that require specific OS configurations or root access.

#### 1.4 Common Mistakes
*   **Lift and Shift Everything:** Moving old, inefficient workloads to the cloud without optimization.
*   **Ignoring Vendor Lock-in:** Building custom solutions that are hard to move to another provider.
*   **Assuming Cheaper:** Cloud can be cheaper for variable loads, but expensive for steady, high-volume usage if not optimized.

---

### **Chapter 2: Identity in the Cloud (Hybrid AD)**

#### 2.1 Concept: One Identity, Everywhere
In a hybrid environment, identity is the bridge between on-premise and cloud. Users should log in with the same credentials regardless of location.

#### 2.2 Key Technologies
*   **Azure Active Directory (Entra ID):** Microsoft’s cloud identity service.
*   **AWS IAM (Identity and Access Management):** Granular permissions for AWS resources.
*   **SSO (Single Sign-On):** One login for all cloud applications.

#### 2.3 Practical Implementation: Syncing Identities
Use tools like **Azure AD Connect** to sync on-premise Active Directory to the cloud.
*   **Password Hash Sync:** Users authenticate against on-prem AD, but hashes are synced to cloud.
*   **Pass-through Authentication:** On-prem AD validates passwords directly.

#### 2.4 Best Practices
*   **MFA Everywhere:** Enforce Multi-Factor Authentication for all cloud admin accounts.
*   **Least Privilege:** Don’t give everyone Global Admin rights. Use Role-Based Access Control (RBAC).
*   **Guest Accounts:** Manage external user access carefully.

#### 2.5 Checklist: Hybrid Identity Health
- [ ] On-prem AD synced to cloud daily.
- [ ] Stale cloud-only accounts cleaned up.
- [ ] MFA enforced for privileged cloud accounts.
- [ ] Conditional Policies applied (e.g., block login from unknown countries).

---

### **Chapter 3: Cloud Networking Basics**

#### 3.1 Concept: Virtual Networks
Cloud networks are software-defined. You create VPCs (Virtual Private Clouds) or VNets instead of physical switches.

#### 3.2 Key Components
*   **VPC/VNet:** Isolated network segment.
*   **Subnets:** Divide VPC into smaller segments (Public/Private).
*   **Security Groups/Firewalls:** Stateful firewalls attached to instances or subnets.
*   **Bastion Host/Jump Box:** Secure entry point to private resources.
*   **VPN/Direct Connect:** Connect on-premise network to cloud securely.

#### 3.3 Practical Implementation: Connectivity
*   **Site-to-Site VPN:** Encrypt traffic between on-prem and cloud.
*   **Direct Connect/Azure ExpressRoute:** Dedicated, high-bandwidth connection (paid service).

#### 3.4 Common Mistakes
*   **Overly Permissive Security Groups:** Allowing `0.0.0.0/0` (Anywhere) on port 22 or 3389.
*   **Missing NAT Gateways:** Public IPs not properly routed.
*   **Ignoring DNS:** Cloud DNS vs. On-prem DNS resolution conflicts.

---

### **Chapter 4: Cost Management & Optimization**

#### 4.1 Concept: Pay-as-you-go Requires Discipline
In cloud, every button click costs money. Without monitoring, bills can spiral.

#### 4.2 Key Strategies
*   **Tagging:** Tag every resource with Owner, Environment, Project. This allows cost allocation.
*   **Reserved Instances/Savings Plans:** Commit to 1-3 years for significant discounts on steady workloads.
*   **Auto-scaling:** Scale down when demand is low, scale up when high.
*   **Shutdown Schedules:** Turn off dev/test environments nights and weekends.

#### 4.3 Monitoring Costs
*   **Cloud Billing Dashboards:** View real-time spend.
*   **Alerts:** Set budget alerts (e.g., notify at 50%, 80%, 100% of budget).
*   **Anomaly Detection:** Alert on unusual spending spikes.

#### 4.4 Common Mistakes
*   **Orphaned Resources:** Unattached disks, unused IP addresses, abandoned snapshots.
*   **Data Transfer Costs:** Data egress (leaving the cloud) can be expensive.
*   **Over-provisioning:** Using large instance types when small ones would suffice.

---

### **Chapter 5: Security in the Cloud (Shared Responsibility Model)**

#### 5.1 Concept: Who Does What?
The cloud provider secures the **Cloud** (hardware, hypervisor, physical security). You secure what’s **in** the Cloud (data, OS, apps, config).

| Responsibility | Provider (e.g., AWS/Azure) | Customer (You) |
|--------------|---------------------------|----------------|
| Physical Security | ✅ | |
| Network Infrastructure | ✅ | |
| Hypervisor | ✅ | |
| Guest OS Patching | | ✅ |
| Data Encryption | | ✅ |
| Identity & Access | | ✅ |
| Firewall Config | | ✅ |

#### 5.2 Practical Implementation: Securing Cloud Workloads
*   **Encryption at Rest:** Enable encryption for storage buckets, databases, disks.
*   **Encryption in Transit:** Use TLS/SSL for all communications.
*   **Logging & Auditing:** Enable CloudTrail (AWS) or Activity Log (Azure) to track who did what.
*   **Backup:** Ensure cloud resources are backed up independently of on-prem strategies.

#### 5.3 Common Risks
*   **Public Buckets:** S3 buckets or Blob containers exposed to the internet with sensitive data.
*   **Hardcoded Keys:** API keys stored in source code repositories.
*   **Misconfigured IAM Roles:** Giving too much permission to services.

---

### **Appendix A: Cloud Operational Registers**

#### **Template 1: Cloud Resource Inventory**

| Resource ID | Name | Type (VM/DB/Bucket) | Region | Environment (Prod/Dev) | Owner | Monthly Cost | Tags | Status |
|-------------|------|---------------------|--------|------------------------|-------|--------------|------|--------|
|             |      |                     |        |                        |       |              |      |        |

#### **Template 2: Cloud Cost Allocation Report**

| Department/Project | Total Spend | % of Total Budget | Trend (Up/Down) | Top Cost Driver | Action Required |
|--------------------|-------------|-------------------|-----------------|-----------------|-----------------|
|                    |             |                   |                 |                 |                 |

#### **Template 3: Cloud Security Configuration Checklist**

| Control | Status (Yes/No) | Notes |
|---------|-----------------|-------|
| MFA Enabled for Root/Admin Accounts | | |
| Security Groups Restrictive | | |
| Storage Buckets Not Public | | |
| Logging Enabled (Audit/Activity) | | |
| Encryption Enabled for Data at Rest | | |
| Backups Configured | | |
| Unused Resources Identified | | |

#### **Template 4: Cloud Incident Response Plan**

| Step | Action | Responsible Team | Tools Used |
|------|--------|------------------|------------|
| 1. Detect | Monitor alerts/logs | SOC Team | CloudWatch, Sentinel |
| 2. Contain | Isolate affected resource | Ops Team | Security Groups, Stop Instance |
| 3. Investigate | Analyze logs/history | Sec Team | CloudTrail, Activity Log |
| 4. Eradicate | Remove threat/vulnerability | Dev/Ops Team | Patch, Delete Malicious Resource |
| 5. Recover | Restore from backup | Ops Team | Restore Instance, Reconnect |
| 6. Review | Post-mortem meeting | All Teams | Document Lessons Learned |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

Graham Kasindo brings practical, field-tested experience in ICT infrastructure operations. His approach combines technical depth with operational simplicity, ensuring that professionals at all levels can apply these principles immediately.

© 2026 Click Mtaa. All rights reserved.  
*First Edition: December 2026*
