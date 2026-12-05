# Course 2 — Manage Security Risks: Complete Notes

---

## 1. What Is Risk Management?

**Risk** = Likelihood of a threat exploiting a vulnerability × Impact on the organisation.

**Goal of risk management:** Reduce risk to an acceptable level (never zero) through deliberate,
documented decisions about which controls to implement.

**Risk appetite vs. Risk tolerance:**
- **Risk appetite** — the amount of risk an organisation is willing to accept in pursuit of objectives
- **Risk tolerance** — the acceptable variation around risk appetite (the floor/ceiling)

---

## 2. NIST Risk Management Framework (RMF) — SP 800-37

A 7-step lifecycle for managing security and privacy risk for information systems.

```
Prepare → Categorize → Select → Implement → Assess → Authorize → Monitor
```

### Step 1: Prepare
Establish context. Identify key stakeholders, define risk management strategy, identify assets.
- Assign roles: Authorizing Official (AO), System Owner, ISSO
- Document system boundaries

### Step 2: Categorize
Classify the information system based on the potential impact of a security breach.
- Uses **FIPS 199** impact levels: Low / Moderate / High
- Impact assessed across CIA dimensions
- Output: System Security Plan (SSP) initial classification

### Step 3: Select
Choose an initial set of security controls based on the system category.
- Baseline controls from **NIST SP 800-53**
- Tailor the baseline: scoping, compensating, supplemental controls
- Document in the SSP

### Step 4: Implement
Deploy the selected controls and document the implementation.
- Configuration management
- Document any deviations from the plan
- Train users on new controls

### Step 5: Assess
Determine whether controls are implemented correctly and operating as intended.
- Performed by independent assessors (3PAO for FedRAMP)
- Output: Security Assessment Report (SAR)
- Methods: interviews, testing, documentation review

### Step 6: Authorize
An Authorizing Official makes a risk-based decision to operate the system.
- Accept risk → Authority to Operate (ATO)
- Deny → Denial of ATO (DATO)
- Conditionally accept → ATO with conditions and POA&M

### Step 7: Monitor
Continuously track changes to the system and its environment.
- Ongoing security assessments
- Configuration change management
- Incident response triggers re-assessment
- Annual reviews at minimum

---

## 3. NIST Cybersecurity Framework (CSF) — Detailed

Five core functions and example activities:

### Identify (ID)
Know your assets, risks, and business context.
- Asset management (hardware, software, data, personnel)
- Business environment understanding
- Risk assessment methodology
- Supply-chain risk management

### Protect (PR)
Implement safeguards to deliver services and limit attack impact.
- Access control and identity management
- Awareness and training programs
- Data security (encryption, DLP)
- Maintenance and patch management
- Protective technology (firewalls, AV)

### Detect (DE)
Develop and implement activities to identify security events.
- Anomaly and event detection (SIEM)
- Continuous monitoring
- Detection processes documentation

### Respond (RS)
Take action on detected incidents.
- Response planning (IR plan)
- Communications (internal and external notification)
- Analysis and mitigation
- Improvements after incidents

### Recover (RC)
Restore capabilities after incidents.
- Recovery planning
- Improvements based on lessons learned
- Communication during recovery

---

## 4. Security Audits

### What Is a Security Audit?
A **security audit** is an independent assessment of an organisation's security posture
against a defined standard or policy. It identifies gaps between current state and required state.

### Types of Audits

| Type | Description |
|------|-------------|
| **Internal Audit** | Conducted by the organisation's own security team |
| **External Audit** | Conducted by an independent third party |
| **Compliance Audit** | Verifies adherence to a specific standard (PCI-DSS, HIPAA, SOC 2) |
| **Operational Audit** | Evaluates whether processes are effective and efficient |
| **Technical Audit** | Tests technical controls — vulnerability scans, pen tests |

### Security Audit Process
1. **Define scope** — what systems, processes, and time period
2. **Gather evidence** — interviews, document review, technical testing
3. **Analyse findings** — compare against standard/policy
4. **Report** — findings, risk rating, recommendations
5. **Remediate** — fix gaps, track via Plan of Action & Milestones (POA&M)
6. **Follow up** — verify remediation was effective

### Common Audit Frameworks/Standards
| Standard | Industry | Focus |
|----------|----------|-------|
| ISO 27001 | General | Information Security Management System (ISMS) |
| SOC 2 (Type I/II) | Service providers | Trust Service Criteria |
| PCI-DSS | Payment card | Cardholder data protection |
| HIPAA | Healthcare | PHI protection |
| FedRAMP | US Federal | Cloud services for government |
| GDPR | EU/global | Personal data privacy |

---

## 5. Risk Analysis

### Qualitative Risk Analysis
Descriptive ratings: Critical / High / Medium / Low
- Fast, low-cost, good for initial assessment
- Subjective — relies on expert judgement

### Quantitative Risk Analysis
Numerical calculation of risk in monetary terms.

```
Single Loss Expectancy (SLE) = Asset Value × Exposure Factor (EF)
Annual Rate of Occurrence (ARO) = How often threat expected per year
Annual Loss Expectancy (ALE) = SLE × ARO
```

**Example:**
- Server worth $200,000
- Flood has 10% chance of total loss (EF = 1.0)
- Expected once every 10 years (ARO = 0.1)
- SLE = $200,000 × 1.0 = $200,000
- ALE = $200,000 × 0.1 = **$20,000/year**

If a flood-prevention control costs < $20,000/year → it's worth implementing.

### Risk Responses
| Response | Action | When to Use |
|----------|--------|------------|
| **Accept** | Live with the risk | Low impact or cost of control exceeds risk |
| **Mitigate** | Implement a control to reduce likelihood/impact | Most common approach |
| **Transfer** | Move risk to a third party | Cyber insurance, outsourcing |
| **Avoid** | Stop the activity that creates the risk | High-risk activities not worth it |

---

## 6. SIEM Tools

**Security Information and Event Management (SIEM)** collects and aggregates log data from
across an environment, normalises it, and generates alerts based on correlation rules.

### Core SIEM Functions
1. **Log aggregation** — collect from servers, endpoints, network devices, apps
2. **Normalisation** — parse different log formats into a common schema
3. **Correlation** — apply rules to link events that together indicate an incident
4. **Alerting** — notify analysts of potential threats
5. **Dashboard / Reporting** — visualise security posture, compliance reports
6. **Retention** — store logs for forensic investigation and compliance

### Google Chronicle (Cloud-Native SIEM)
- Petabyte-scale storage with flat pricing
- Threat intelligence integration (VirusTotal, MITRE ATT&CK)
- Unified Data Model (UDM) for normalisation
- YARA-L 2.0 detection rules (custom rule language)
- Retrohunting — apply new rules against historical data

**Example Chronicle query:**
```
metadata.event_type = "NETWORK_CONNECTION"
principal.ip = "10.0.0.5"
target.port = 443
```

### Splunk
- Market-leading SIEM with on-prem and cloud (Splunk Cloud) deployments
- **Search Processing Language (SPL)** for queries
- Rich ecosystem of apps and add-ons
- Dashboards, alerts, reports built from SPL searches

**Example Splunk SPL:**
```splunk
index=main sourcetype=syslog "Failed password"
| stats count by src_ip
| sort -count
| head 10
```

### Other Notable SIEMs
| Tool | Vendor | Notes |
|------|--------|-------|
| Microsoft Sentinel | Microsoft | Cloud-native, Azure integration |
| IBM QRadar | IBM | Enterprise-grade, strong correlation |
| Elastic SIEM | Elastic | Open-source foundation, affordable |
| ArcSight | Micro Focus | On-prem, long-established |

---

## 7. Incident Response Playbooks

A **playbook** is a documented set of steps for responding to a specific type of security incident.
It ensures consistent, timely, and effective responses.

### Playbook Components
1. **Trigger conditions** — what event/alert initiates this playbook
2. **Initial triage** — severity assessment, stakeholder notification
3. **Investigation steps** — evidence collection, timeline construction
4. **Containment actions** — isolate affected systems, block IPs
5. **Eradication steps** — remove malware, patch vulnerability
6. **Recovery steps** — restore systems, verify clean state
7. **Lessons learned** — post-incident review, playbook update

### Common Playbook Types
| Incident Type | Key Actions |
|---------------|-------------|
| Phishing email | Header analysis, URL detonation, block sender, user notification |
| Malware infection | Isolate host, memory dump, AV scan, reimage if needed |
| Unauthorized access | Terminate session, revoke credentials, audit logs |
| Data exfiltration | Identify exfil method, block, preserve evidence, legal notification |
| DDoS attack | Rate limiting, CDN scrubbing, ISP blackholing, WAF rules |
| Ransomware | Isolate immediately, preserve network evidence, do NOT pay (usually), restore from backup |

---

## 8. Common Threat Categories (CISSP Domain Mapping)

| Threat | CISSP Domain | Description |
|--------|-------------|-------------|
| Malware | Security Operations (7) | Viruses, worms, ransomware, spyware |
| Phishing | Security & Risk Mgmt (1) | Social engineering via email |
| Insider threat | IAM (5) | Privileged user misuse |
| SQL injection | Software Dev Security (8) | Input validation failure |
| Network sniffing | Communication & Network (4) | Packet capture on unencrypted traffic |
| Brute force | IAM (5) | Password guessing attacks |
| Zero-day | Security Assessment (6) | Unpatched, unknown vulnerability |

---

## 9. Key Vocabulary

| Term | Definition |
|------|-----------|
| Risk | Likelihood × Impact of a threat event |
| Threat | Potential cause of an unwanted incident |
| Vulnerability | Weakness that could be exploited |
| Control | Measure to reduce risk |
| POA&M | Plan of Action & Milestones — tracks remediation |
| ATO | Authority to Operate — formal risk acceptance decision |
| SLE | Single Loss Expectancy — monetary loss per incident |
| ALE | Annual Loss Expectancy — SLE × frequency per year |
| SIEM | Security Information and Event Management |
| Playbook | Documented IR procedures for a specific incident type |
