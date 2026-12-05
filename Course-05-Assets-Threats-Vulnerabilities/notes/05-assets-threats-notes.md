# Course 5 — Assets, Threats, and Vulnerabilities: Complete Notes

---

## 1. Asset Management

**Asset:** Any resource of value that must be protected — hardware, software, data, people, facilities.

### Asset Classification

| Tier | Label | Description | Examples |
|------|-------|-------------|---------|
| 1 | **Restricted / Top Secret** | Most sensitive; breach = severe harm | PII, PHI, trade secrets, source code |
| 2 | **Confidential** | Internal use; limited distribution | Financial data, HR records, passwords |
| 3 | **Internal** | Employees only; not public | Internal memos, org charts |
| 4 | **Public** | No restriction | Marketing, press releases, public APIs |

### Asset Inventory
Every asset should be tracked with:
- Asset ID, name, description
- Owner (person/team responsible)
- Classification level
- Location (physical + logical)
- Custodian (who manages it day-to-day)
- Criticality to business operations

**Tools:** Nmap + spreadsheet, Nessus Asset View, Qualys VMDR, Microsoft Defender for Endpoint

---

## 2. The Risk Formula

```
Risk = Likelihood of Threat × Impact on Business

Likelihood = Probability that a vulnerability will be exploited
Impact     = Consequence if the threat materialises
```

**Risk matrix:**

|  | Low Impact | Medium Impact | High Impact |
|--|-----------|--------------|------------|
| **High Likelihood** | Medium | High | Critical |
| **Medium Likelihood** | Low | Medium | High |
| **Low Likelihood** | Low | Low | Medium |

---

## 3. Threat Modeling

A structured process to identify, classify, and prioritise threats to a system.

### PASTA (Process for Attack Simulation and Threat Analysis)
7-stage methodology — business-aligned threat modeling.

| Stage | Activity |
|-------|---------|
| 1. Define Objectives | Business goals, compliance requirements |
| 2. Define Technical Scope | Architecture, components, data flows |
| 3. App Decomposition | Identify use cases, trust boundaries, data flows |
| 4. Threat Analysis | Research threat actors, TTPs (using ATT&CK) |
| 5. Vulnerability Analysis | Map weaknesses using CVE/NVD, SAST/DAST |
| 6. Attack Modeling | Simulate attacks with attack trees |
| 7. Risk & Impact Analysis | Calculate risk, prioritise remediation |

### STRIDE (Microsoft's model — per component)
| Threat | Description | Violates | Example |
|--------|-------------|---------|---------|
| **S**poofing | Fake identity | Authentication | ARP poisoning, phishing |
| **T**ampering | Modify data | Integrity | SQL injection, MITM |
| **R**epudiation | Deny actions | Non-repudiation | Deleting logs |
| **I**nformation Disclosure | Data exposure | Confidentiality | Directory traversal |
| **D**enial of Service | Disrupt availability | Availability | DDoS, resource exhaustion |
| **E**levation of Privilege | Gain higher access | Authorization | SUID abuse, privilege escalation |

### Attack Trees
Hierarchical diagram: root = attacker goal, leaves = attack methods.
Used to systematically enumerate how a goal could be achieved.

---

## 4. Vulnerability Management

### CVSS (Common Vulnerability Scoring System) v3.1
Score range: 0.0 – 10.0

| Score Range | Severity |
|------------|---------|
| 0.0 | None |
| 0.1 – 3.9 | Low |
| 4.0 – 6.9 | Medium |
| 7.0 – 8.9 | High |
| 9.0 – 10.0 | Critical |

**Base Score Metrics:**
- Attack Vector (AV): Network / Adjacent / Local / Physical
- Attack Complexity (AC): Low / High
- Privileges Required (PR): None / Low / High
- User Interaction (UI): None / Required
- Scope (S): Unchanged / Changed
- Confidentiality (C), Integrity (I), Availability (A): None / Low / High

### Vulnerability Databases
| Resource | URL | Purpose |
|----------|-----|---------|
| NVD (NIST) | https://nvd.nist.gov | Authoritative CVE database with CVSS scores |
| CVE | https://cve.mitre.org | Unique IDs for known vulnerabilities |
| CISA KEV | https://www.cisa.gov/known-exploited-vulnerabilities-catalog | Actively exploited vulns — patch immediately |
| Exploit DB | https://www.exploit-db.com | Public exploit code |
| Shodan | https://www.shodan.io | Internet-exposed assets |

### Vulnerability Scanning vs Penetration Testing
| | Vulnerability Scan | Penetration Test |
|-|-------------------|-----------------|
| Goal | Identify weaknesses | Exploit weaknesses to prove impact |
| Automated? | Mostly automated | Manual + tools |
| Credentials | Authenticated or unauthenticated | Usually starts unauthenticated |
| Output | List of CVEs + severity | Exploit chains, evidence of access |
| Frequency | Continuous / scheduled | Annually or after major changes |
| Tools | Nessus, OpenVAS, Qualys | Metasploit, Burp Suite, manual |

---

## 5. OWASP Top 10 (2021)

The ten most critical web application security risks.

| # | Category | Description | Example Attack |
|---|---------|-------------|---------------|
| A01 | **Broken Access Control** | Users can act beyond their permissions | Accessing /admin without being admin |
| A02 | **Cryptographic Failures** | Weak or missing encryption | MD5 passwords, HTTP instead of HTTPS |
| A03 | **Injection** | Untrusted data interpreted as commands | SQL injection, command injection |
| A04 | **Insecure Design** | Fundamental design flaws | No rate limiting on login |
| A05 | **Security Misconfiguration** | Insecure default configs | Default credentials, exposed debug info |
| A06 | **Vulnerable & Outdated Components** | Unpatched libraries/frameworks | Unpatched Log4j (Log4Shell) |
| A07 | **Identification & Auth Failures** | Broken authentication | No MFA, weak password policy |
| A08 | **Software & Data Integrity Failures** | Untrusted code/update pipelines | Malicious npm package, CI/CD attack |
| A09 | **Security Logging & Monitoring Failures** | Can't detect or respond to attacks | No SIEM, no alerting |
| A10 | **Server-Side Request Forgery (SSRF)** | Server makes requests to unintended locations | Accessing AWS metadata endpoint |

---

## 6. Social Engineering

Exploits human psychology — the most reliable attack vector in most breaches.

### Attack Types
| Attack | Channel | Description |
|--------|---------|-------------|
| Phishing | Email | Mass impersonation of trusted entity |
| Spear Phishing | Email | Targeted; uses personal details |
| Whaling | Email | Targets C-level executives |
| Vishing | Voice | Phone-based pretexting |
| Smishing | SMS | Text message phishing |
| BEC | Email | CEO fraud — impersonate executive to authorise wire |
| Pretexting | Any | Fabricated scenario to extract info |
| Baiting | Physical | Infected USB left for victim |
| Tailgating | Physical | Following authorised person through secure door |
| Watering Hole | Web | Compromise a site the target visits |
| Quid Pro Quo | Any | Offer something in exchange for info |

### Defence
- Security awareness training (phishing simulations)
- SPF, DKIM, DMARC for email authentication
- MFA — even if credentials are stolen, MFA blocks access
- Verify unusual requests through a second channel (call back on known number)

---

## 7. Malware Deep Dive

| Type | Mechanism | Key Characteristic | Example |
|------|-----------|-------------------|---------|
| Virus | Attaches to files, spreads on execution | Needs host file | ILOVEYOU |
| Worm | Self-replicates across networks | No host needed | WannaCry |
| Trojan | Disguised as legitimate software | Social engineering delivery | Zeus banking trojan |
| Ransomware | Encrypts files, demands payment | Often spreads like a worm | LockBit, REvil |
| Spyware | Covertly monitors/exfiltrates | Keyloggers, screen capture | FinFisher |
| Rootkit | Hides presence at OS/firmware level | Hardest to detect/remove | Stuxnet kernel rootkit |
| Botnet | C2-controlled compromised hosts | Used for DDoS, spam, cryptomining | Mirai |
| RAT | Remote Access Trojan | Full attacker control | DarkComet |
| Adware | Displays ads, often bundles spyware | Often downloaded with free software | — |
| Fileless Malware | Runs in memory / uses legit tools | No binary on disk — evades AV | PowerShell-based attacks |

---

## 8. Cryptography

### Symmetric Encryption (one key)
- Same key encrypts and decrypts
- Fast — good for bulk data
- Problem: key exchange (how do you safely share the key?)

| Algorithm | Key Size | Status |
|-----------|---------|--------|
| AES-128 | 128-bit | Secure |
| AES-256 | 256-bit | Secure (preferred) |
| 3DES | 112/168-bit | Deprecated (slow, weaker) |
| DES | 56-bit | Broken — never use |
| ChaCha20 | 256-bit | Secure (used in TLS 1.3) |
| RC4 | Variable | Broken — never use |

### Asymmetric Encryption (key pair)
- Public key encrypts, private key decrypts
- Or: private key signs, public key verifies
- Solves key exchange problem
- Much slower than symmetric

| Algorithm | Use | Status |
|-----------|-----|--------|
| RSA-2048+ | Encryption, signatures | Secure (2048-bit minimum) |
| RSA-1024 | Encryption | Broken — never use |
| ECC (ECDSA, ECDH) | Signatures, key exchange | Secure (smaller keys = faster) |
| Ed25519 | Signatures | Modern, secure, fast |
| Diffie-Hellman | Key exchange | Secure with 2048+ bit groups |

### Hashing (one-way)
| Algorithm | Output Size | Status |
|-----------|------------|--------|
| SHA-256 | 256-bit | Secure |
| SHA-3 | 224–512-bit | Secure (newer standard) |
| bcrypt | Variable | Secure for passwords |
| Argon2 | Variable | Secure for passwords (winner of PHC) |
| SHA-1 | 160-bit | Broken for collision resistance |
| MD5 | 128-bit | Broken — never for security |

**Password hashing:** Always use slow algorithms (bcrypt, Argon2, scrypt) — not SHA-256.
Fast hashes make brute force trivial.

### PKI (Public Key Infrastructure)
- **Certificate Authority (CA):** Issues and signs digital certificates
- **Root CA:** Self-signed, top of the chain (inherently trusted by OS/browser)
- **Intermediate CA:** Signed by Root CA, issues end-entity certs
- **End-entity Certificate:** Issued to a website, server, or person
- **Certificate Transparency (CT):** Public log of issued certs — prevents rogue certs
- **OCSP / CRL:** Check if a certificate has been revoked

### TLS Handshake (simplified)
```
1. Client → Server:  ClientHello (supported cipher suites, TLS version)
2. Server → Client:  ServerHello (chosen cipher suite + Certificate)
3. Client:           Verify certificate (chain to trusted CA, not expired/revoked)
4. Key Exchange:     ECDHE — establish shared secret
5. Both:             Derive session keys from shared secret
6. Client → Server:  Finished (encrypted with session key)
7. Server → Client:  Finished
       [Encrypted application data flows]
```

---

## 9. Key Vocabulary

| Term | Definition |
|------|-----------|
| Threat Actor | Entity that poses a threat to assets |
| TTP | Tactics, Techniques, and Procedures — how threat actors operate |
| CVE | Common Vulnerabilities and Exposures — unique ID for a known vulnerability |
| CVSS | Common Vulnerability Scoring System — standardised severity score |
| Zero-day | Vulnerability with no patch; unknown to vendor |
| Exploit | Code or technique that takes advantage of a vulnerability |
| Payload | The malicious code that executes after a vulnerability is exploited |
| C2 / C&C | Command and Control — attacker infrastructure communicating with malware |
| Indicator of Compromise (IoC) | Evidence that a system has been breached |
| Attack Surface | Total set of points where an attacker can enter a system |
| Hardening | Reducing attack surface by removing unnecessary services, applying configs |
