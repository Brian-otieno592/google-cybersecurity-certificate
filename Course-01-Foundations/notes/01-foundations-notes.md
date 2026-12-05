# Course 1 — Foundations of Cybersecurity: Complete Notes

---

## 1. What Is Cybersecurity?

**Cybersecurity** is the practice of protecting networks, devices, people, and data from
unauthorised access or criminal exploitation, and ensuring confidentiality, integrity,
and availability of information.

**Core goal:** Defend against both external threats (hackers, malware) and internal threats
(negligent or malicious insiders).

---

## 2. The CIA Triad

The fundamental model underpinning every security decision.

| Pillar | Definition | Attack that breaks it | Defence example |
|--------|-----------|----------------------|-----------------|
| **Confidentiality** | Only authorised parties access data | Eavesdropping, data exfil, sniffing | Encryption, access controls, MFA |
| **Integrity** | Data is accurate, complete, unmodified | Tampering, injection, MITM | Hashing (SHA-256), digital signatures, audit logs |
| **Availability** | Systems/data accessible when needed | DoS/DDoS, ransomware, hardware failure | Redundancy, backups, rate limiting, failover |

**Non-repudiation** (sometimes added as a 4th pillar): a party cannot deny having performed
an action — enforced through digital signatures and audit trails.

---

## 3. NIST Cybersecurity Framework (CSF 2.0)

A voluntary, risk-based framework for managing cybersecurity risk.
Used by organisations of all sizes globally.

```
Govern ──► Identify ──► Protect ──► Detect ──► Respond ──► Recover
```

| Function | Purpose | Example Activities |
|----------|---------|-------------------|
| **Govern** | Set strategy, policy, roles (CSF 2.0 addition) | Risk appetite, executive ownership |
| **Identify** | Understand assets, risks, and business context | Asset inventory, risk assessments |
| **Protect** | Safeguards to limit or contain impact | Access control, training, encryption |
| **Detect** | Activities to identify security events | SIEM, IDS, continuous monitoring |
| **Respond** | Take action on detected incidents | IR plans, communication, mitigation |
| **Recover** | Restore capabilities after incidents | Backups, lessons learned, system rebuild |

> NIST CSF 2.0 (released Feb 2024) added the **Govern** function and expanded supply-chain guidance.

---

## 4. CIS Controls (v8)

18 prioritised security controls divided into 3 implementation groups (IG1 = essential hygiene).

**Top 6 (IG1 — every organisation must do these):**
1. Inventory and control of enterprise assets
2. Inventory and control of software assets
3. Data protection
4. Secure configuration of enterprise assets and software
5. Account management
6. Access control management

---

## 5. CISSP 8 Security Domains

The professional knowledge domains of the Certified Information Systems Security Professional.

| # | Domain | Key Focus |
|---|--------|-----------|
| 1 | Security and Risk Management | Governance, compliance, ethics, risk analysis |
| 2 | Asset Security | Data classification, ownership, retention, privacy |
| 3 | Security Architecture and Engineering | Secure design, cryptography, system security |
| 4 | Communication and Network Security | Network architecture, protocols, attacks |
| 5 | Identity and Access Management (IAM) | AuthN, AuthZ, MFA, least privilege |
| 6 | Security Assessment and Testing | Audits, pen testing, vulnerability scanning |
| 7 | Security Operations | SOC, SIEM, incident handling, forensics |
| 8 | Software Development Security | Secure SDLC, code review, OWASP |

---

## 6. Types of Threat Actors

| Type | Motivation | Sophistication | Example |
|------|-----------|---------------|---------|
| **Nation-State / APT** | Espionage, sabotage | Very high | Fancy Bear, Lazarus Group |
| **Organised Crime** | Financial gain | High | Ransomware gangs |
| **Hacktivist** | Ideology, protest | Medium | Anonymous |
| **Insider Threat** | Disgruntlement, greed, negligence | Varies | Employee exfil, accidental breach |
| **Script Kiddie** | Notoriety, curiosity | Low | Using pre-built tools |
| **Competitor** | Corporate espionage | Medium-High | Industrial spying |

---

## 7. Common Attack Categories

### Social Engineering
Exploits human psychology rather than technical vulnerabilities.
- **Phishing** — mass email impersonating a trusted entity
- **Spear phishing** — targeted phishing at a specific individual
- **Vishing** — voice/phone-based phishing
- **Smishing** — SMS-based phishing
- **Business Email Compromise (BEC)** — impersonating executives to authorise transfers
- **Baiting** — leaving infected USB drives for victims to plug in
- **Pretexting** — fabricating a scenario to extract information
- **Tailgating / Piggybacking** — physical access by following authorised personnel

### Malware
- **Virus** — attaches to legitimate programs, spreads on execution
- **Worm** — self-replicates across networks without user action
- **Trojan** — disguised as legitimate software
- **Ransomware** — encrypts data, demands payment for decryption key
- **Spyware** — covertly collects data (keyloggers, screen capture)
- **Rootkit** — hides presence at OS or firmware level
- **Botnet / Bot** — compromised device used in coordinated attacks

### Technical Attacks
- **SQL Injection** — inserting malicious SQL into input fields
- **Cross-Site Scripting (XSS)** — injecting client-side scripts
- **Man-in-the-Middle (MITM)** — intercepting communications
- **Denial of Service (DoS)** — overwhelming a system with traffic
- **Distributed DoS (DDoS)** — same, using a botnet
- **Brute Force** — systematically guessing passwords
- **Password Spraying** — trying one common password against many accounts

---

## 8. Brief History of Cybersecurity Threats

| Year | Event | Significance |
|------|-------|-------------|
| 1971 | Creeper (first worm concept) | Proof-of-concept self-replicating program |
| 1986 | Brain virus | First IBM PC virus; targeted boot sector |
| 1988 | Morris Worm | First internet worm; crashed ~6,000 systems; led to founding of CERT/CC |
| 1999 | Melissa virus | Email-spreading macro virus; caused $80M in damage |
| 2000 | ILOVEYOU worm | 50M+ infections; $10B in damage |
| 2010 | Stuxnet | First known cyber weapon; targeted Iranian nuclear centrifuges |
| 2013 | Target breach | 40M payment cards compromised via HVAC vendor |
| 2017 | WannaCry | Global ransomware attack exploiting EternalBlue; shut down NHS |
| 2020 | SolarWinds (Sunburst) | Supply-chain APT; compromised 18,000 organisations including US gov |
| 2021 | Colonial Pipeline | Ransomware caused fuel shortages across US East Coast |

---

## 9. Security Controls Classification

### By Type
| Type | Description | Examples |
|------|-------------|---------|
| **Technical** | Hardware/software mechanisms | Firewalls, encryption, MFA, IDS |
| **Administrative** | Policies, procedures, training | Security policies, background checks, awareness training |
| **Physical** | Physical barriers and deterrents | Locks, CCTV, mantrap, badge readers |

### By Function
| Function | Description | Examples |
|----------|-------------|---------|
| **Preventive** | Stop incidents before they occur | Firewalls, access control, MFA |
| **Detective** | Identify incidents as they occur | IDS, SIEM, audit logs |
| **Corrective** | Restore systems after incidents | Backups, patch management, IR |
| **Deterrent** | Discourage attacks | Warning banners, prosecution policies |
| **Compensating** | Alternative when primary control fails | Manual review if automation fails |
| **Directive** | Mandate behaviour | Acceptable Use Policies |

---

## 10. Cybersecurity Roles & Career Paths

### Entry-Level Roles
- **SOC Analyst (Tier 1)** — monitor SIEM, triage alerts, escalate incidents
- **Security Analyst** — investigate threats, conduct assessments
- **Junior Penetration Tester** — test systems for vulnerabilities
- **IT Security Support** — implement controls, assist with audits

### Technical Skills Needed
- Linux command line proficiency
- Basic networking (OSI model, TCP/IP, protocols)
- SQL for log and database querying
- Python for automation
- Understanding of SIEM tools (Splunk, Chronicle)

### Soft Skills
- Analytical thinking and problem-solving
- Communication (writing clear incident reports)
- Attention to detail (critical for log analysis)
- Curiosity and continuous learning mindset
- Ethics — handling sensitive data responsibly

---

## 11. Ethics in Cybersecurity

**The key ethical obligation:** Use skills and access only for authorised, legitimate purposes.

**Core principles:**
- **Confidentiality** — protect sensitive data you encounter professionally
- **Privacy** — respect individuals' personal information
- **Laws** — act within the law; know CFAA, GDPR, local regulations
- **Disclosure** — responsible disclosure of discovered vulnerabilities
- **Non-maleficence** — do no harm, even when you have capability to

**Counterintelligence / Ethical hacking:**
- Always obtain explicit written authorisation before testing
- Scope must be clearly defined — stay within it
- Never exceed authorised access, even accidentally — document and stop

---

## 12. Key Vocabulary

| Term | Definition |
|------|-----------|
| Threat | Any circumstance or event that could harm assets |
| Vulnerability | A weakness in a system that can be exploited |
| Risk | The likelihood that a threat will exploit a vulnerability × impact |
| Asset | Something of value that must be protected |
| Exploit | Code or technique that takes advantage of a vulnerability |
| Zero-day | Vulnerability unknown to the vendor; no patch exists |
| Attack vector | The path an attacker uses to access a target |
| Attack surface | Total set of points where an attacker could try to enter |
| Defence-in-depth | Layered security controls so no single failure = full breach |
| Least privilege | Grant only the minimum access needed to perform a function |
| Need-to-know | Further restrict access beyond least privilege |
