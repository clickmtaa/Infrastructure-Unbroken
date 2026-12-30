# Infrastructure Unbroken
## Module 06: Enterprise Network Operations

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **1. Purpose**

Network operations is the art of maintaining connectivity, performance, and security across an infrastructure. A well-run network is invisible; a poorly run one is the source of every complaint. This module moves beyond basic configuration to active management, monitoring, and optimization of enterprise networks.

We focus on visibility, control, and resilience.

---

### **2. Core Concepts**

#### 2.1 OSI Model in Operations
While vendors often abstract layers, operational issues usually map to specific OSI layers:
*   **Layer 1 (Physical):** Cables, ports, SFPs, signal loss, duplex mismatches.
*   **Layer 2 (Data Link):** VLANs, MAC addresses, STP loops, ARP issues.
*   **Layer 3 (Network):** IP routing, subnets, NAT, firewall rules, latency.
*   **Layer 4+ (Transport/Application):** TCP/UDP ports, bandwidth utilization, application-specific protocols.

#### 2.2 Key Performance Indicators (KPIs)
*   **Latency:** Time for a packet to travel from source to destination. Measured in milliseconds (ms). Critical for VoIP and video.
*   **Jitter:** Variation in latency. High jitter causes choppy audio/video.
*   **Packet Loss:** Percentage of packets that do not reach their destination. >1% is generally unacceptable for real-time apps.
*   **Bandwidth Utilization:** How much of the available capacity is used. Sustained usage >70-80% requires capacity planning.
*   **Availability:** Uptime percentage (e.g., 99.9%, 99.99%).

#### 2.3 Network Segmentation
*   **VLANs (Virtual LANs):** Segment broadcast domains. Improves security and performance.
    *   *Management VLAN:* For admin access only.
    *   *User VLAN:* For general employee traffic.
    *   *Server VLAN:* For backend services.
    *   *Guest VLAN:* Isolated internet-only access.
*   **Subnetting:** Efficiently allocating IP address space. Avoid overlapping subnets.

---

### **3. Monitoring and Troubleshooting Tools**

#### 3.1 Essential Commands

**Windows:**
```cmd
:: Check route table
route print

:: Trace route to identify where latency/loss occurs
tracert <target_ip_or_domain>

:: Ping with specific count and size
ping -t <target_ip> :: Continuous ping
ping -n 100 -l 1472 <target_ip> :: Large packet ping to test fragmentation MTU issues

:: Check DNS resolution
nslookup <domain_name>
ipconfig /flushdns
```

**Linux:**
```bash
# Trace route
traceroute <target_ip_or_domain>
mtr -c 50 <target_ip_or_domain> :: Combines ping and traceroute, excellent for ongoing monitoring

# Check network interfaces and IP config
ip addr show
ip route show

# Check listening ports and connections
ss -tulpn
netstat -tulpn

# Packet capture (basic)
tcpdump -i eth0 host <target_ip> -w capture.pcap
```

#### 3.2 SNMP (Simple Network Management Protocol)
SNMP allows centralized monitoring of network devices (switches, routers, firewalls).
*   **MIBs (Management Information Bases):** Define what data can be queried.
*   **OIDs (Object Identifiers):** Unique keys for specific metrics (e.g., interface traffic, CPU load).
*   **Traps:** Alerts sent by devices when an event occurs (e.g., link down).

**Best Practice:** Use SNMPv3 for encryption and authentication. Avoid SNMPv1/v2c which send community strings in plaintext.

#### 3.3 NetFlow/sFlow/IPFIX
These protocols provide visibility into *who* is using *what* bandwidth.
*   Identify bandwidth hogs (e.g., a user streaming 4K video).
*   Detect anomalous traffic patterns (potential DDoS or malware).

---

### **4. Change Management**

Network changes are high-risk. A single misconfigured ACL (Access Control List) or routing update can take down the entire office.

#### 4.1 The Change Process
1.  **Request:** Document the change, reason, and scope.
2.  **Risk Assessment:** What happens if it fails? Who is affected?
3.  **Approval:** Get sign-off from stakeholders.
4.  **Backout Plan:** If it fails, how do you revert quickly? (e.g., "Revert to previous config backup").
5.  **Execution:** Perform during maintenance windows if possible.
6.  **Verification:** Test connectivity and performance immediately after.
7.  **Documentation:** Update network diagrams and IP tables.

#### 4.2 Best Practices
*   **One Change at a Time:** Don’t apply five updates simultaneously. If something breaks, you won’t know which one caused it.
*   **Backup Configurations:** Always backup the current configuration before making changes.
*   **Document Everything:** If it’s not documented, it didn’t happen.

---

### **5. Security Hygiene**

#### 5.1 Port Security
*   Disable unused ports on switches.
*   Set unused ports to "shutdown" or "err-disable" mode.
*   Enable Port Security to limit MAC addresses per port (prevents unauthorized devices).

#### 5.2 Firmware Updates
*   Keep switch/router firmware current to patch known vulnerabilities.
*   Test firmware upgrades in a lab environment before production deployment.

#### 5.3 Access Control
*   **SSH vs. Telnet:** Use SSH for remote management. Teltransmits passwords in plaintext.
*   **AAA (Authentication, Authorization, Accounting):** Use RADIUS/TACACS+ for centralized user management and logging.
*   **Firewall Rules:** Follow the principle of least privilege. Default deny inbound, allow required outbound.

---

### **6. Capacity Planning**

#### 6.1 Traffic Analysis
Use NetFlow or SNMP polling data to identify trends:
*   Are certain links consistently saturated?
*   Are there seasonal spikes (e.g., end-of-month reporting)?
*   Is new technology (e.g., video conferencing) increasing bandwidth needs?

#### 6.2 Upgrade Triggers
*   Sustained utilization >70% over 30 days.
*   Frequent congestion during peak hours.
*   Application performance degradation due to latency/jitter.

---

### **7. Common Mistakes and Risks**

1.  **Spanning Tree Protocol (STP) Loops:** Misconfigured STP can cause broadcast storms, taking down the network. Monitor STP topology changes.
2.  **MTU Mismatches:** Different MTU settings on connected devices can cause fragmentation and slow performance. Ensure consistent MTU across paths.
3.  **DNS Bottlenecks:** Slow DNS resolution makes everything feel slow. Monitor DNS query times and cache hit rates.
4.  **Ignoring Logs:** Switch/router logs contain early warnings of hardware failure or security breaches.
5.  **Single Point of Failure:** Using a single ISP, single core switch, or single firewall without redundancy.

---

### **8. Practical Exercises**

**Exercise 1: Baseline Your Network**
1.  Use `mtr` or a monitoring tool to baseline latency and packet loss to key destinations (internet gateway, critical servers).
2.  Record these values as your "healthy state."

**Exercise 2: Simulate a Link Failure**
1.  In a lab or non-critical environment, shut down a primary uplink.
2.  Observe failover behavior (if redundant links exist).
3.  Measure recovery time.

**Exercise 3: Audit Unused Ports**
1.  Run `show mac address-table` on switches.
2.  Identify ports with no active MAC addresses.
3.  Disable those ports or document them as reserved.

---

### **Appendix A: Network Operations Registers**

#### **Template 1: Network Device Inventory**

| Device Name | Type (Switch/Router/FW) | Model | Serial Number | IP Address | Location | Rack/U Position | Warranty Expiry | Last Firmware Version |
|-------------|-------------------------|-------|---------------|------------|----------|-----------------|-----------------|-----------------------|
|             |                         |       |               |            |          |                 |                 |                       |

#### **Template 2: VLAN Assignment Register**

| VLAN ID | Name | Subnet | Description | Assigned Ports/Switches | DHCP Scope? |
|---------|------|--------|-------------|-------------------------|-------------|
|         |      |        |             |                         |             |

#### **Template 3: Network Incident Log**

| Date/Time | Incident Description | Affected Systems | Root Cause | Resolution | Time to Resolve | Preventive Action |
|-----------|----------------------|------------------|------------|------------|-----------------|-------------------|
|           |                      |                  |            |            |                 |                   |

#### **Template 4: Change Request Form**

| Change ID | Date | Requester | Description | Risk Level (Low/Med/High) | Backout Plan | Approval Status | Implemented By | Verification Result |
|-----------|------|-----------|-------------|---------------------------|--------------|-----------------|----------------|---------------------|
|           |      |           |             |                           |              |                 |                |                     |

#### **Template 5: Capacity Planning Tracker**

| Link/Device | Current Utilization (%) | Peak Utilization (%) | Growth Trend | Projected Saturation Date | Upgrade Action Required | Owner |
|-------------|-------------------------|----------------------|--------------|---------------------------|-------------------------|-------|
|             |                         |                      |              |                           |                         |       |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

© 2026 Click Mtaa. All rights reserved.  
*Sixth Edition: December 2026*
