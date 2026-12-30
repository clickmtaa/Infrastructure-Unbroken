# Infrastructure Unbroken
## Module 02: Service Delivery & Incident Management

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **Table of Contents**

1.  **Introduction:** The Human Side of Infrastructure
2.  **Chapter 1:** IT Service Management (ITSM) Fundamentals
3.  **Chapter 2:** Incident Management – Restoring Service Fast
4.  **Chapter 3:** Problem Management – Fixing the Root Cause
5.  **Chapter 4:** Change Management – Controlling Risk
6.  **Chapter 5:** Request Fulfillment & Self-Service
7.  **Chapter 6:** Communication & Stakeholder Management
8.  **Appendix A:** Operational Templates & Registers

---

### **Introduction: The Human Side of Infrastructure**

Module 01 covered the *things* (servers, networks, storage). Module 02 covers the *processes* and *people*. You can have perfect infrastructure, but if you cannot communicate a failure effectively or manage changes poorly, your organization will suffer.

The core philosophy here is **Service Orientation**. IT exists to serve business users. Our job is not just to keep lights on; it is to ensure those lights help the business run efficiently. This module introduces the ITIL-aligned practices that professional IT departments use to deliver consistent, reliable services.

---

### **Chapter 1: IT Service Management (ITSM) Fundamentals**

#### 1.1 Concept: What is ITSM?
IT Service Management (ITSM) is a holistic approach to designing, delivering, managing, and improving the ways that enterprises use technologies, processes, and people to operate. It shifts IT from a "tech shop" to a "service provider."

#### 1.2 Key Concepts
*   **Service vs. Product:** A product is something you build (e.g., a server); a service is something you deliver to a user (e.g., Email Access).
*   **SLA (Service Level Agreement):** A commitment to performance (e.g., "99.9% uptime").
*   **OLA (Operational Level Agreement):** Internal agreements between IT teams (e.g., Network team promises to fix router issues within 2 hours so Server team can meet their SLA).
*   **Underpinning Contract:** Agreements with external vendors (e.g., ISP support contracts).

#### 1.3 Why It Matters
Without ITSM, IT is chaotic. Priorities are arbitrary, communication is poor, and customers feel unheard. ITSM brings structure, predictability, and accountability.

---

### **Chapter 2: Incident Management – Restoring Service Fast**

#### 2.1 Concept: Firefighting with Discipline
An **Incident** is an unplanned interruption to a service or reduction in quality. The goal of Incident Management is **not** to find the root cause (that’s Problem Management), but to **restore service as quickly as possible**.

#### 2.2 The Incident Lifecycle
1.  **Identification:** Detecting the issue (via user call, monitoring alert, or manual check).
2.  **Logging:** Recording details (Who, What, When, Impact).
3.  **Classification:** Categorizing the issue (Hardware, Software, Network) and prioritizing based on Impact and Urgency.
4.  **Initial Support/Investigation:** Trying to resolve it at L1/L2 level.
5.  **Escalation:** If unresolved, move to specialized teams (L3/Specialists).
6.  **Resolution & Recovery:** Fixing the issue and verifying service restoration.
7.  **Closure:** Confirming with the user and closing the ticket.

#### 2.3 Prioritization Matrix
| | **Low Impact** | **High Impact** |
| :--- | :--- | :--- |
| **Low Urgency** | Normal Priority | Medium Priority |
| **High Urgency** | Medium Priority | **Critical Priority** |

*   **Critical:** Business down (e.g., Main Server Down). Target resolution: < 1 hour.
*   **High:** Major function impaired. Target resolution: < 4 hours.
*   **Medium:** Minor function impaired. Target resolution: < 1 day.
*   **Low:** Cosmetic issue or minor request. Target resolution: < 3 days.

#### 2.4 Common Mistakes
*   **Fixing instead of Restoring:** Spending 4 hours debugging a config when restarting the service would have taken 2 minutes. Restore first, investigate later.
*   **Ignoring Communication:** Leaving users in the dark during an outage.
*   **Poor Logging:** Closing tickets without documenting the solution, making future repeats harder.

#### 2.5 Practical Exercise: The "War Room" Simulation
*Scenario:* The primary email server goes down at 9:00 AM.
1.  **Identify:** Monitoring alerts trigger.
2.  **Log:** Create Incident INC-101.
3.  **Classify:** High Impact, High Urgency → Critical.
4.  **Communicate:** Send email to all users: *"We are aware of an email outage. We are working on a fix. Next update in 30 mins."*
5.  **Resolve:** Restart service. Verify.
6.  **Close:** Update ticket with root cause summary. Notify users: *"Service restored."*

---

### **Chapter 3: Problem Management – Fixing the Root Cause**

#### 3.1 Concept: Preventing Recurrence
While Incident Management is about speed, **Problem Management** is about depth. A **Problem** is the underlying cause of one or more Incidents.

#### 3.2 Reactive vs. Proactive Problem Management
*   **Reactive:** Analyzing incidents after they happen to find the root cause.
*   **Proactive:** Analyzing trends, logs, and metrics to identify potential problems *before* they cause outages.

#### 3.3 Root Cause Analysis (RCA) Techniques
*   **The 5 Whys:** Ask "Why?" five times to drill down to the root cause.
    *   *Example:* Server crashed → Why? Out of memory → Why? Memory leak in App X → Why? Bug in Version 2.1 → Why? Poor testing → Why? No automated test suite.
*   **Fishbone Diagram (Ishikawa):** Visual tool to categorize causes (People, Process, Technology, Environment).

#### 3.4 Known Error Database (KEDB)
Maintain a database of known issues with documented workarounds. This speeds up future incident resolution because L1 staff can look up the workaround immediately.

---

### **Chapter 4: Change Management – Controlling Risk**

#### 4.1 Concept: Changes Cause Breakages
Most outages are caused by changes (updates, config changes, new deployments). Change Management ensures every change is assessed for risk, approved, and has a rollback plan.

#### 4.2 Types of Changes
1.  **Standard Change:** Low risk, pre-approved, frequent (e.g., Password reset, Patching routine servers).
2.  **Normal Change:** Requires assessment and approval (e.g., Upgrading a core switch, Installing new ERP module).
3.  **Emergency Change:** Urgent need to restore service or prevent major impact (e.g., Security patch for critical vulnerability). Needs rapid approval.

#### 4.3 The Change Advisory Board (CAB)
A group of stakeholders (IT Leads, Business Reps) who review Normal Changes to assess risk and schedule implementation during maintenance windows.

#### 4.4 Change Template Essentials
*   **Description:** What is changing?
*   **Risk Assessment:** What could go wrong?
*   **Backout Plan:** How do we revert if it fails?
*   **Testing Plan:** How do we verify success?
*   **Implementation Window:** When will it happen?

#### 4.5 Common Mistakes
*   **Scope Creep:** Adding extra tasks during a change window without reassessing risk.
*   **No Backout Plan:** Getting stuck with a broken system because you didn’t plan how to undo the change.
*   **Friday Afternoon Changes:** Implementing risky changes when there’s no time to fix issues over the weekend.

---

### **Chapter 5: Request Fulfillment & Self-Service**

#### 5.1 Concept: Routine Requests
Not every interaction is an incident. **Service Requests** are standard, pre-approved requests from users (e.g., "I need a new laptop," "Reset my password," "Access to Folder X").

#### 5.2 Self-Service Portals
Allow users to fulfill their own low-level requests via a portal. This reduces IT workload and improves user satisfaction.
*   **Examples:** Password resets, software installation requests, access rights requests.

#### 5.3 Automation
Automate fulfillment where possible.
*   *Example:* An HR system triggers a request for a new hire account. ITSM system automatically creates the AD account, assigns groups, and sends credentials via email. No human touch required.

---

### **Chapter 6: Communication & Stakeholder Management**

#### 6.1 The Importance of Communication
During an incident, **communication is as important as the technical fix**. Users don’t care if you’re swapping a hard drive or rewriting code; they care that they can’t work.

#### 6.2 Communication Channels
*   **Status Page:** Public or internal web page showing current service status.
*   **Email Updates:** For major incidents affecting many users.
*   **SMS/Chat Alerts:** For immediate updates to key stakeholders.
*   **War Room:** Dedicated chat channel or physical room for major incident response.

#### 6.3 Stakeholder Mapping
Identify who needs to know what:
*   **End Users:** Need simple updates ("Service is down," "Service is back").
*   **Management:** Need business impact info ("Sales delayed by 2 hours").
*   **Technical Team:** Need detailed technical updates.

#### 6.4 Post-Incident Review (PIR) / Blameless Post-Mortem
After a major incident, hold a meeting to discuss:
*   What happened?
*   Why did it happen?
*   What went well?
*   What could be improved?
*   **Key Rule:** Focus on **process**, not **people**. Avoid blaming individuals; focus on systemic fixes.

---

### **Appendix A: Operational Templates & Registers**

These templates are designed for conversion into Excel, Google Sheets, or integrated into ITSM tools like Jira, ServiceNow, or Zendesk.

#### **Template 1: Incident Log**

| Incident ID | Date/Time Reported | User Name | Description of Issue | Category | Priority | Assigned To | Status | Resolution Summary | Closure Time |
|-------------|--------------------|-----------|----------------------|----------|----------|-------------|--------|--------------------|--------------|
|             |                    |           |                      |          |          |             |        |                    |              |

#### **Template 2: Problem Record (Root Cause Analysis)**

| Problem ID | Related Incidents | Problem Description | Root Cause Identified | Workaround Available? | Permanent Solution | Status (Open/Closed) | Owner |
|------------|-------------------|---------------------|-----------------------|-----------------------|--------------------|----------------------|-------|
|            |                   |                     |                       |                       |                    |                      |       |

#### **Template 3: Change Request Form**

| Change ID | Change Type (Standard/Normal/Emergency) | Title | Description | Risk Level (Low/Med/High) | Backout Plan | Implementation Window | Approved By | Status |
|-----------|-----------------------------------------|-------|-------------|---------------------------|--------------|-----------------------|-------------|--------|
|           |                                         |       |             |                           |              |                       |             |        |

#### **Template 4: Service Request Log**

| Request ID | Date | User Name | Request Type (Laptop/Access/Software) | Status | Fulfillment Method (Auto/Manual) | Notes |
|------------|------|-----------|---------------------------------------|--------|----------------------------------|-------|
|            |      |           |                                       |        |                                  |       |

#### **Template 5: Post-Incident Review (PIR) Summary**

| Incident ID | Date | Duration | Impact Summary | Root Cause | What Went Well | Areas for Improvement | Action Items | Owner | Due Date |
|-------------|------|----------|----------------|------------|----------------|-----------------------|--------------|-------|----------|
|             |      |          |                |            |                |                       |              |       |          |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

Graham Kasindo brings practical, field-tested experience in ICT operations and service delivery. His approach combines technical depth with operational simplicity, ensuring that professionals at all levels can apply these principles immediately.

© 2026 Click Mtaa. All rights reserved.  
*Second Edition: December 2026*
