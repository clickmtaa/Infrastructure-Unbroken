# Infrastructure Unbroken
## Module 11: IT Service Management (ITSM) & Operational Governance

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **Table of Contents**

1. **Introduction:** From Fixing Things to Managing Services
2. **Chapter 1: The ITIL Framework Simplified
3. **Chapter 2: Incident Management
4. **Chapter 3: Problem Management
5. **Chapter 4: Change Management
6. **Chapter 5: Service Level Agreements (SLAs)**
7. **Appendix A: ITSM Templates and Registers**

---

### **Introduction: From Fixing Things to Managing Services**

In the early days of IT, operations was purely technical: "The server is down, fix it." Today, IT is a business enabler. Users don’t care about the OS version; they care that their email works. They don’t care about the network switch model; they care that the Wi-Fi connects.

**IT Service Management (ITSM)** bridges the gap between technical operations and business value. It ensures that IT services are reliable, efficient, and aligned with business needs.

The *Click Mtaa* philosophy here is simple: **Process without bureaucracy.** You don’t need a 200-page document for every change. You need clear rules that prevent chaos while allowing speed.

---

### **Chapter 1: The ITIL Framework Simplified**

#### 1.1 Concept: ITIL Core Practices
ITIL (Information Technology Infrastructure Library) is the global standard for ITSM. For daily operations, focus on these three core practices:

1.  **Incident Management:** Restore service as quickly as possible (minimize downtime).
2.  **Problem Management:** Find the root cause to prevent recurrence (stop fires from restarting).
3.  **Change Enablement:** Control changes to minimize risk (prevent bad updates from breaking things).

#### 1.2 Why It Matters
Without these processes:
*   **Chaos:** Everyone fixes everything, leading to conflicting changes.
*   **Blame Game:** When things break, no one knows why or who did it.
*   **Reactive Culture:** You’re always putting out fires, never preventing them.

#### 1.3 Common Mistakes
*   **Over-engineering:** Creating complex workflows for simple tasks.
*   **Ignoring Problem Management:** Treating symptoms but ignoring diseases.
*   **Change Board Bureaucracy:** Requiring approval for changing a lightbulb.

---

### **Chapter 2: Incident Management**

#### 2.1 Concept: Speed vs. Accuracy
An **Incident** is an unplanned interruption to a service. The goal is **restoration**, not necessarily resolution. Sometimes you restart a service to get users back online, then investigate later.

#### 2.2 Key Concepts
*   **Priority:** Based on Impact (how many users affected) and Urgency (how fast it needs fixing).
    *   *High Priority:* Critical system down for many users.
    *   *Low Priority:* One user’s printer offline.
*   **Classification:** Categorize the issue (Hardware, Software, Network, Access).
*   **Resolution:** The actual fix.
*   **Closure:** Confirm with the user that the issue is resolved.

#### 2.3 Practical Implementation: The Lifecycle
1.  **Detection:** User reports via ticket, or monitoring alerts trigger.
2.  **Logging:** Create a ticket with all details.
3.  **Categorization & Prioritization:** Assign severity.
4.  **Diagnosis:** Investigate logs, talk to users.
5.  **Escalation:** If L1 can’t fix it, pass to L2/L3.
6.  **Resolution & Recovery:** Apply fix, verify service.
7.  **Closure:** Close ticket, ask for feedback.

#### 2.4 Best Practices
*   **Communication:** Update users regularly. Silence causes anxiety.
*   **Known Errors:** Document workarounds for known issues so L1 can apply them instantly.
*   **Post-Incident Review:** For major incidents, hold a brief meeting to discuss what went well and what didn’t.

#### 2.5 Checklist: Incident Response
- [ ] Ticket created within 5 minutes of detection.
- [ ] Priority assigned correctly.
- [ ] User notified of initial assessment.
- [ ] Workaround provided if full fix takes time.
- [ ] Root cause identified (even if just documented).
- [ ] Ticket closed with user confirmation.

---

### **Chapter 3: Problem Management**

#### 3.1 Concept: Finding the Root Cause
A **Problem** is the underlying cause of one or more Incidents. While Incident Management is about speed, Problem Management is about depth.

#### 3.2 Techniques
*   **Root Cause Analysis (RCA):** Use techniques like the **"5 Whys"** or **Fishbone Diagram** to dig deeper.
    *   *Example:* Server crashed -> Why? Out of memory -> Why? Memory leak in app -> Why? New code deployed -> Why? No testing in staging -> **Root Cause: Inadequate Testing Process.**
*   **Trend Analysis:** Look for recurring incidents that seem unrelated but share a pattern.

#### 3.3 Known Error Database (KEDB)
Maintain a database of known problems and their workarounds. This empowers L1 support to resolve incidents faster without waiting for L3.

#### 3.4 Common Mistakes
*   **Stopping at Symptoms:** Restarting the server is a fix, not a solution.
*   **Ignoring Recurring Minor Issues:** Ten small annoyances cost more than one big outage over time.
*   **No Follow-up:** Identifying the problem but never implementing the fix.

---

### **Chapter 4: Change Management**

#### 4.1 Concept: Controlled Evolution
Changes introduce risk. Every patch, configuration update, or hardware replacement could break something. Change Management ensures risks are assessed and approved before implementation.

#### 4.2 Types of Changes
1.  **Standard Change:** Low risk, pre-approved, frequent (e.g., password reset, routine patching).
2.  **Normal Change:** Requires assessment and approval (e.g., new server deployment, firewall rule change).
3.  **Emergency Change:** High urgency, high risk (e.g., security breach requiring immediate patch).

#### 4.3 The Change Advisory Board (CAB)
For Normal Changes, a CAB reviews the request.
*   **Who:** IT Managers, Technical Leads, sometimes Business Stakeholders.
*   **What:** Assess impact, risk, rollback plan, and timing.
*   **Outcome:** Approve, Reject, or Request More Info.

#### 4.4 Rollback Plan
Always have a plan to undo the change if it fails.
*   *Example:* If updating firmware breaks the switch, do you have the old firmware image ready? Do you know how to revert config?

#### 4.5 Common Mistakes
*   **Friday Afternoon Changes:** Making risky changes when support teams are leaving for the weekend.
*   **No Rollback Plan:** "We’ll figure it out if it breaks."
*   **Silent Changes:** Changing production without telling anyone.

---

### **Chapter 5: Service Level Agreements (SLAs)**

#### 5.1 Concept: Defining Expectations
An **SLA** is a contract between IT and the business (or customer) defining the level of service expected. Without SLAs, everyone expects "everything now."

#### 5.2 Key Metrics
*   **Availability:** e.g., 99.9% uptime ("Three Nines").
*   **Response Time:** How long until someone acknowledges the issue.
*   **Resolution Time:** How long until the issue is fixed.
*   **MTTR (Mean Time To Repair):** Average time to fix incidents.
*   **MTBF (Mean Time Between Failures):** Average time between failures.

#### 5.3 SLA Tiers
*   **Gold:** Critical systems, 24/7 support, 1-hour response.
*   **Silver:** Important systems, business hours support, 4-hour response.
*   **Bronze:** Non-critical systems, best-effort support.

#### 5.4 Reporting
Regularly report on SLA performance. If you promise 99.9% availability but achieve 98%, you must explain why and how you will improve.

#### 5.5 Common Mistakes
*   **Too Many SLAs:** Tracking metrics that don’t matter.
*   **Unrealistic Promises:** Agreeing to 99.99% availability without the infrastructure to support it.
*   **Ignoring Internal SLAs:** Sales promises customers 24/7 support, but IT only provides 9-5.

---

### **Appendix A: ITSM Templates and Registers**

#### **Template 1: Incident Log**

| Incident ID | Date/Time Reported | User/Department | Description | Category | Priority (L1-L4) | Assigned To | Status (Open/In Progress/Closed) | Resolution Summary | Time Resolved |
|-------------|--------------------|-----------------|-------------|----------|------------------|-------------|----------------------------------|--------------------|---------------|
|             |                    |                 |             |          |                  |             |                                  |                    |               |

#### **Template 2: Problem Record (Root Cause Analysis)**

| Problem ID | Related Incidents | Description | Root Cause Identified | Solution Implemented | Preventive Action Taken | Status (Open/Closed) |
|------------|-------------------|-------------|-----------------------|----------------------|-------------------------|----------------------|
|            |                   |             |                       |                      |                         |                      |

#### **Template 3: Change Request Form**

| Change ID | Title | Type (Standard/Normal/Emergency) | Proposed By | Date Proposed | Risk Assessment (Low/Med/High) | Rollback Plan | Approval Status (Approved/Rejected) | Implementation Window | Post-Implementation Review Date |
|-----------|-------|-----------------------------------|-------------|---------------|-------------------------------|---------------|-------------------------------------|-----------------------|---------------------------------|
|           |       |                                   |             |               |                               |               |                                     |                       |                                 |

#### **Template 4: SLA Performance Report**

| Service Name | SLA Target | Actual Performance | Variance | Notes/Reason for Variance | Trend (Up/Down/Stable) |
|--------------|------------|--------------------|----------|---------------------------|------------------------|
| Email        | 99.9%      | 99.95%             | +0.05%   | None                      | Stable                 |
| ERP System   | 99.5%      | 98.0%              | -1.5%    | Downtime due to power outage | Down                   |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

Graham Kasindo brings practical, field-tested experience in ICT infrastructure operations. His approach combines technical depth with operational simplicity, ensuring that professionals at all levels can apply these principles immediately.

© 2026 Click Mtaa. All rights reserved.  
*First Edition: December 2026*
