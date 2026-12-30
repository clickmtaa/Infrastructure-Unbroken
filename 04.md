# Infrastructure Unbroken
## Module 04: Enterprise Network Infrastructure

**Compiled by Graham Kasindo**  
*Smart Learning | Street Thinking*

---

### **1. Purpose**

The network is the central nervous system of any ICT infrastructure. If the network fails, identity services drop, storage becomes inaccessible, and applications stall. This module focuses on the operational management of enterprise networks: designing for resilience, managing connectivity, troubleshooting efficiently, and securing the transport layer.

We move from "it works or it doesn't" to "here is exactly where the bottleneck is."

---

### **2. Core Concepts**

#### 2.1 The OSI Model in Operations
You don’t need to memorize all seven layers, but you must understand where problems live:
*   **Layer 1 (Physical):** Cables, ports, SFPs, power. *Symptom: Link down.*
*   **Layer 2 (Data Link):** MAC addresses, VLANs, Switching. *Symptom: Broadcast storms, loop detection.*
*   **Layer 3 (Network):** IP addressing, Routing, Firewalls. *Symptom: No route to host, ACL blocking traffic.*
*   **Layer 7 (Application):** DNS, HTTP, SMTP. *Symptom: High latency, timeouts.*

Troubleshooting starts at Layer 1 and moves up. Never assume a software issue if the cable is unplugged.

#### 2.2 Segmentation and VLANs
VLANs (Virtual Local Area Networks) isolate traffic logically.
*   **Benefits:** Reduced broadcast domains, improved security, easier management.
*   **Best Practice:** Separate Voice, Data, Guest Wi-Fi, Servers, and Management traffic into distinct VLANs.

#### 2.3 Redundancy
Single points of failure cause outages.
*   **Link Aggregation (LACP/802.3ad):** Bundles multiple physical links for higher bandwidth and failover.
*   **STP (Spanning Tree Protocol):** Prevents loops while providing redundant paths. Ensure Rapid STP (RSTP) or MSTP is used for faster convergence.
*   **HA (High Availability):** Pair firewalls, switches, and routers in active-active or active-standby configurations.

---

### **3. Switching Operations**

#### 3.1 Port Security & Configuration
*   **Disable Unused Ports:** Prevent unauthorized devices from plugging in.
*   **Port Security:** Limit MAC addresses per port to prevent MAC flooding attacks.
*   **Shutdown Default Ports:** Ensure ports not in use are administratively shut down.

**Cisco IOS Example:**
```bash
interface GigabitEthernet0/1
 description User_Port
 switchport mode access
 switchport port-security maximum 2
 switchport port-security violation shutdown
 spanning-tree portfast
 spanning-tree bpduguard enable
!
```

#### 3.2 Monitoring Traffic
Use SNMP (Simple Network Management Protocol) to monitor interface utilization.
*   **Alert Thresholds:** Alert when an interface exceeds 70% utilization for more than 5 minutes.
*   **Error Counters:** Monitor `input errors`, `output errors`, and `CRC errors`. High CRC errors indicate bad cabling or duplex mismatches.

#### 3.3 Common Switching Mistakes
*   **Duplex Mismatch:** One side Full, one side Auto/Duplex. Causes collisions and performance drops.
*   **Broadcast Storms:** A loop in the network floods traffic. Detected via high CPU on switches and slow user experience.
*   **Over-provisioned Uplinks:** Access switches with 1Gbps uplinks but heavy server traffic creates bottlenecks.

---

### **4. Routing and Connectivity**

#### 4.1 Static vs. Dynamic Routing
*   **Static Routes:** Simple, low overhead, good for small networks or default gateways.
*   **Dynamic Routing (OSPF/EIGRP/BGP):** Scalable, automatic failover, better for large enterprise networks. OSPF is the most common internal routing protocol.

**OSPF Basics:**
*   Divides network into areas (Area 0 is the backbone).
*   Calculates shortest path first (SPF).
*   Converges quickly after topology changes.

#### 4.2 Default Gateway and DHCP
Ensure every subnet has a valid default gateway pointing to the router or firewall. Verify that DHCP scopes include the correct gateway option (Option 003).

#### 4.3 Internet Connectivity
*   **Dual ISP Links:** Use two different internet service providers for redundancy.
*   **SD-WAN:** Modern approach to manage multiple WAN links intelligently based on application needs.

---

### **5. Wireless LAN (WLAN) Operations**

#### 5.1 Design Principles
*   **Coverage vs. Capacity:** Libraries need coverage; conference halls need capacity.
*   **Channel Planning:** Avoid overlapping channels (1, 6, 11 in 2.4GHz). Use a site survey tool to plan AP placement.
*   **Roaming:** Ensure seamless roaming between Access Points (APs) using 802.11k/v/r protocols.

#### 5.2 Security
*   **WPA3-Enterprise:** Use 802.1X authentication with RADIUS servers (e.g., FreeRADIUS, Microsoft NPS).
*   **Guest Isolation:** Guest Wi-Fi should have no access to internal resources.
*   **SSID Broadcasting:** Hide SSID is not security; just disable beaconing if desired, but WPA3 is sufficient.

#### 5.3 Troubleshooting Wi-Fi
*   **Signal Strength:** Aim for -65 dBm minimum for data, -55 dBm for voice/video.
*   **SNR (Signal-to-Noise Ratio):** Should be >25 dB.
*   **Interference:** Check for non-Wi-Fi interference (microwaves, Bluetooth) using spectrum analyzers.

---

### **6. Firewall and Security Operations**

#### 6.1 Stateful Inspection
Firewalls track the state of connections. Ensure rules are ordered correctly: specific denies before general allows.

#### 6.2 Rule Hygiene
*   **Unused Rules:** Delete rules that haven’t matched traffic in 90 days.
*   **Wide Open Rules:** Avoid `Any to Any` rules unless necessary.
*   **Default Deny:** Always have a final rule denying all traffic not explicitly allowed.

**Checklist:**
- [ ] Review firewall logs weekly for blocked traffic.
- [ ] Update firmware quarterly.
- [ ] Backup configuration daily.

#### 6.3 NAT (Network Address Translation)
Ensure proper NAT policies for outbound internet access. For inbound services (Web, Mail), use Port Forwarding or DMZ zones carefully.

---

### **7. Network Documentation and Diagrams**

#### 7.1 Logical vs. Physical Topology
*   **Logical Diagram:** Shows VLANs, IP subnets, routing protocols, and logical flows.
*   **Physical Diagram:** Shows rack layouts, cabling, patch panels, and device locations.

#### 7.2 IP Address Management (IPAM)
Use a centralized IPAM solution (or even Excel for small sites) to track:
*   Subnet allocations.
*   Reserved IPs for servers/printers.
*   DHCP ranges.
*   Used vs. Available addresses.

---

### **8. Practical Exercises**

**Exercise 1: Traceroute Analysis**
1.  Run `traceroute` (Linux/macOS) or `tracert` (Windows) to a public website.
2.  Identify where latency spikes occur.
3.  Determine if the delay is within your network or with your ISP.

**Exercise 2: VLAN Audit**
1.  List all VLANs configured on your core switch.
2.  Verify which ports belong to each VLAN.
3.  Remove VLANs that are no longer in use.

**Exercise 3: Wi-Fi Site Survey**
1.  Use a free tool like NetSpot or Ekahau SideKick (trial).
2.  Walk through the office space.
3.  Identify dead zones and high-interference areas.
4.  Adjust AP placement or channel settings accordingly.

---

### **Appendix A: Network Operational Registers**

#### **Template 1: Network Device Inventory**

| Device Name | Type (Switch/Firewall/AP) | IP Address | MAC Address | Location/Rack | Firmware Version | Support Contract Expiry |
|-------------|---------------------------|------------|-------------|---------------|------------------|-------------------------|
|             |                           |            |             |               |                  |                         |

#### **Template 2: VLAN Registry**

| VLAN ID | Name | Description | Subnet | Gateway | Associated Devices |
|---------|------|-------------|--------|---------|--------------------|
|         |      |             |        |         |                    |

#### **Template 3: Incident Log – Network Outage**

| Date/Time | Duration | Affected Segment | Root Cause | Resolution | Preventive Action |
|-----------|----------|------------------|------------|------------|-------------------|
|           |          |                  |            |            |                   |

#### **Template 4: Change Request Form**

| Change ID | Date | Description | Risk Level (Low/Med/High) | Backout Plan | Approved By | Implemented By | Status |
|-----------|------|-------------|---------------------------|--------------|-------------|----------------|--------|
|           |      |             |                           |              |             |                |        |

---

### **About the Author**

**Compiled by Graham Kasindo**  
*Click Mtaa – Smart Learning | Street Thinking*

© 2026 Click Mtaa. All rights reserved.  
*Fourth Edition: December 2026*
