# Course 8 — Put It to Work: Prepare for Cybersecurity Jobs: Complete Notes

> **Basis:** structure follows the public course description — incident escalation, stakeholders and communication, security ethics, engaging with the security community, AI in cybersecurity, job search, and a review of the full certificate. Material beyond the syllabus is standard practitioner knowledge. Add your own annotations from the Coursera videos where you have them.

---

## 1. Course Map

| Topic | You should be able to… |
|-------|------------------------|
| Incident escalation | Decide **when** and **how** to escalate; classify the incident; pick the right recipient |
| Stakeholders | Identify who is affected by an incident and what each needs to know |
| Communication | Write clear, concise, audience-appropriate incident communications |
| Ethics | Operate within authorization, protect privacy, report honestly |
| Community | Stay current and build a network that supports your career |
| AI in cybersecurity | Use AI tools safely in security workflows; recognize AI-specific risks |
| Job search | Present your work, apply, and interview effectively |
| Program review | Connect all eight courses into one working model of security operations |

---

## 2. Incident Escalation

### Definition
**Escalation** is handing an incident to a person or team with more authority, expertise, or accountability to handle it. For an analyst it is a **decision made at triage**, not an afterthought.

### Why it matters
- Incident impact grows with time; delay lets an attacker move laterally or exfiltrate data
- Handling an incident at the wrong tier wastes the window for containment
- Escalation decisions determine whether leadership, legal, and communications teams act in time

Public reporting on the 2013 Target breach (including a 2014 US Senate committee report) described security alerts that were generated but not acted upon — a standard illustration of under-escalation.

### Incident classification types
Categories vary by organization; these are the common ones.

| Type | Typical signals | Typical stakeholders |
|------|-----------------|----------------------|
| Malware / ransomware | AV detections, mass file renames, shadow-copy deletion | IT ops, IR lead, executives, legal |
| Phishing / social engineering | Reported email, credential entry on lookalike domain | Affected users, IT, awareness team |
| Unauthorized access / account compromise | Impossible travel, new MFA device, logins after failures | IAM team, system owner, IR lead |
| Data breach / exfiltration | Large outbound transfers, cloud storage uploads | Legal, privacy officer, executives, regulators |
| Denial of service | Traffic spikes, service degradation | Network ops, comms, ISP/CDN |
| Insider threat | Access outside role, bulk downloads | HR, legal, management |
| Vulnerability exploitation | Exploit signatures, web shells, unexpected processes | System owner, patching team |
| Policy violation | Unapproved software or sharing | Manager, compliance |

### Escalation triggers — checklist
Escalate when **any** of these is true:
- Confirmed or likely compromise of a privileged or service account
- Sensitive data involved (PII, health records, card data, credentials, source code)
- Evidence of lateral movement or persistence
- Critical business system or production asset affected
- Ransomware or destructive activity
- Regulatory or contractual notification clocks may apply
- The situation is outside your playbook or authority
- You cannot rule out serious impact and time matters (**uncertain + high impact → escalate with evidence**)

### Escalation path
```
Tier 1 analyst → Tier 2 / IR analyst → IR lead / SOC manager → CISO
                                         ↘ Legal · Privacy · Communications · Executives
External (as directed by leadership): vendors · law enforcement · regulators · cyber insurer
```
Follow the organization's playbook and escalation matrix; do not invent your own path during an incident.

### A good escalation contains
1. **Bottom line first** — one sentence: what happened and what you need
2. What / when / where (timestamps in UTC)
3. Affected assets and users
4. Evidence and IoCs (log excerpts, hashes, IPs — sanitized as required)
5. Actions already taken
6. The specific ask (decision, containment approval, more analysts)
7. Your contact and the ticket reference

Template: `scripts/incident-escalation-template.md`

### Failure modes
| Failure | Consequence |
|---------|-------------|
| Under-escalation | Attacker dwell time increases; compliance deadlines missed |
| Over-escalation | Alert fatigue; credibility loss |
| Escalating without evidence | Receiver must redo triage |
| No ownership handoff | Nobody acts; incident stalls |
| No follow-up | Escalation lost in a queue |

---

## 3. Stakeholders and Communication

### Definition
A **stakeholder** is any person or group with an interest in, or affected by, an incident or a security decision.

### Stakeholder map
| Stakeholder | Cares about | Give them |
|-------------|-------------|-----------|
| Executive leadership | Business impact, risk, reputation | Short summary, impact, decisions needed |
| IT / operations | What to isolate, fix, restore | Technical detail, IoCs, actions |
| Legal / compliance / privacy | Regulatory exposure, notification duties | Data types involved, timeline, evidence integrity |
| HR | Employee-related incidents | Facts only, through legal/management guidance |
| Communications / PR | External messaging | Approved facts, what is confirmed vs unconfirmed |
| System / data owners | Their asset's status | Impact, expected recovery |
| Customers / users | Their data and service | Clear, plain-language notices (via comms/legal) |
| Regulators / law enforcement | Statutory reporting | Formal reports, as directed by legal |
| Third-party vendors | Their product or access | Specific, minimal technical information |

### Incident → stakeholder mapping
| Incident | Notify |
|----------|--------|
| Phishing campaign | Affected users, IT, security awareness |
| Personal-data breach | Legal, privacy officer, executives, comms, regulators (as required) |
| Ransomware | Executives, IT, legal, insurer, IR lead |
| Insider activity | HR, legal, management — restricted circle |
| DDoS | Network ops, comms, ISP / CDN provider |

### Communication principles
- **Lead with the conclusion** (BLUF — bottom line up front)
- **Write for the reader**: executives need impact and decisions; engineers need artifacts
- **Separate facts, assumptions, and unknowns** — label each
- **No speculation and no blame**
- **Plain language** for non-technical audiences; define any term you must use
- **Timestamps in UTC**, with a stated time for the next update
- **Need-to-know** — mark sensitivity (e.g., FIRST Traffic Light Protocol: TLP:RED / AMBER / GREEN / CLEAR)
- **One source of truth** — the incident ticket

### Example
Weak: *"We saw weird logins and it might be bad, looking into it."*

Strong: *"At 14:05 UTC we confirmed 212 failed logins against the VPN gateway from one external IP, followed by one successful login to account `svc-backup`. Account disabled at 14:20. No data access observed so far. Escalating to Tier 2 for log review of the account's last 24 hours. Next update 15:00 UTC."*

---

## 4. Security Ethics

### Core principles
| Principle | In practice |
|-----------|-------------|
| Authorization | Act only within granted scope; written approval for testing |
| Confidentiality | Treat what you see as need-to-know; do not discuss incidents publicly |
| Privacy | Collect and retain the minimum personal data; mask PII in tickets and reports |
| Integrity | Report findings accurately — no inflating, no downplaying |
| Evidence handling | Preserve originals; hash and log chain of custody |
| Lawfulness | Know applicable laws and policies; when unsure, ask legal |
| Responsible disclosure | Report vulnerabilities to the owner privately; allow time to fix |
| Conflict of interest | Disclose it; step back from affected investigations |

### PII handling
- PII = data that identifies a person alone or in combination (name, ID numbers, email, phone, location, biometrics, account identifiers)
- Access by need-to-know; log who views sensitive records
- Redact in screenshots, tickets, and anything shared with external parties or AI tools
- Breach-notification deadlines vary by jurisdiction (e.g., GDPR requires notification to the supervisory authority within 72 hours of becoming aware, where notification is required) — **legal decides**, you supply facts fast

### Dilemmas
| Situation | Right move |
|-----------|-----------|
| You find a vulnerability outside your scope | Stop, document, report through the proper channel; do not exploit |
| An investigation exposes an executive's private messages | Limit viewing to what is relevant; document; inform legal |
| You are pressured to downplay an incident | Report the facts; escalate if pressure continues |
| A colleague violates policy | Follow the reporting procedure; do not investigate informally |

---

## 5. Engaging with the Security Community

### Why
- The threat landscape changes weekly; practitioners learn from each other faster than from courses
- Many roles are filled through referrals and relationships
- Teaching and writing consolidate your own understanding

### Staying current
- Government advisories and exploited-vulnerability lists (CISA, national CERTs)
- Vendor threat reports and security blogs
- CVE / NVD feeds, MITRE ATT&CK updates
- Newsletters and podcasts

### Participating
| Channel | Examples |
|---------|----------|
| In person | BSides events, OWASP chapters, local meetups, conferences |
| Practice | CTFs, TryHackMe, Blue Team Labs, LetsDefend, CyberDefenders |
| Open source | Contribute rules, tools, documentation |
| Writing | Short technical write-ups of labs and investigations |
| Professional bodies | ISC2, ISACA |
| Online | Practitioner Discords, forums, LinkedIn |

### Etiquette
- Never share confidential or customer data — sanitize everything
- Credit sources
- Share lessons, not weaknesses of a named employer
- Ask specific questions; show what you tried

### 30-day starter plan
1. Week 1 — subscribe to two advisories/newsletters; follow practitioners whose work you actually read
2. Week 2 — attend one meetup or online event
3. Week 3 — complete one lab platform room and write it up in your repo
4. Week 4 — post one technical write-up; message two people with a specific question

---

## 6. AI in Cybersecurity

### Uses in professional workflows
**From the course:** identify bugs, refine code, understand potential vulnerabilities.

**Common additional uses:**
- Summarize long logs or alerts for faster triage
- Explain unfamiliar commands, scripts, or payloads
- Draft detection queries (SPL, YARA-L, Suricata rules) for review
- Translate between query languages
- Draft incident communications and reports
- Generate synthetic data or scenarios for labs

### Safe workflow
```
1. Define the task precisely
2. Sanitize inputs (remove PII, secrets, internal identifiers)
3. Prompt with context, constraints, and desired format
4. Treat the output as an untrusted draft
5. Verify — run it in a test environment, check against documentation
6. Document what the AI contributed
7. A human makes every containment / disclosure decision
```
Templates and redaction rules: `scripts/ai-assisted-triage-guidelines.md`

### Risks
| Risk | Description | Mitigation |
|------|-------------|-----------|
| Hallucination | Fluent but wrong answers, invented commands or CVEs | Verify against primary documentation |
| Data leakage | Sensitive data sent to external services | Redact; use only approved tools |
| Prompt injection | Untrusted text (log lines, emails, web pages) containing instructions that hijack the model | Treat all ingested content as data; restrict tool permissions |
| Insecure generated code | Vulnerable or unsafe patterns | Code review, testing, static analysis |
| Over-reliance | Skills and judgment atrophy | Understand before you run; practice without AI |
| IP / licensing | Output may conflict with licenses or policy | Follow organization policy |

### Securing AI systems (AI security)
| Threat | Description |
|--------|-------------|
| Prompt injection | Inputs that override intended behavior |
| Data poisoning | Corrupting training or retrieval data |
| Model extraction | Reconstructing a model through queries |
| Membership inference / model inversion | Inferring whether data was in training data, or recovering sensitive attributes — a **privacy** attack |
| Adversarial examples | Inputs crafted to cause misclassification |
| Supply chain | Malicious models, datasets, or dependencies |
| Insecure output handling | Downstream systems trusting model output |

Reference frameworks: **NIST AI RMF**, **OWASP Top 10 for LLM Applications**, **MITRE ATLAS**.

---

## 7. Job Search

### Entry-level roles
| Role | Core skills | Where it shows in this repo |
|------|-------------|------------------------------|
| SOC Analyst (Tier 1) | SIEM triage, log analysis, escalation | Courses 2, 6; SIEM lab |
| Security Analyst | Risk, audits, monitoring | Courses 1, 2, 5 |
| Incident Response (junior) | Playbooks, evidence, communication | Courses 6, 8 |
| Vulnerability Analyst | Scanning, CVSS, prioritization | Course 5 |
| GRC / Compliance Analyst | Frameworks, audits, policy | Courses 1, 2 |
| IT Security Specialist | Hardening, access control | Courses 3, 4 |
| Junior Penetration Tester | Recon, exploitation basics | Courses 3, 4, 5 |

### Résumé
- One page; ATS-friendly (plain text layout, no tables or images)
- Order: headline → skills (grouped) → projects → education → certifications
- Mirror keywords from the job description truthfully
- Bullet formula: **Action + what + tool/method + result**
  - *Wrote 15 Suricata rules covering scanning, brute force, and DNS tunnelling; validated against sample captures*
  - *Built a Python log parser that flags IPs exceeding a failure threshold and identifies failed-then-successful logins*
- Link to your GitHub and the portfolio repository

### Portfolio
Hiring managers open one or two items. Lead with the strongest: `google-cybersecurity-portfolio` (audit, network incident report, vulnerability assessment, incident journal).

### Application workflow
1. Shortlist roles that match your skills
2. Tailor résumé and cover note to each posting
3. Seek a referral where possible
4. Track every application: `scripts/job-application-tracker.csv`
5. Follow up once, after about a week

### Interview preparation
| Type | Prepare |
|------|---------|
| Behavioral | STAR: Situation, Task, Action, Result — 5 stories |
| Technical | Fundamentals below; be able to demonstrate your lab work |
| Scenario | Walk through triage out loud: detect → scope → escalate → contain → communicate |

### Technical questions — short answers
1. **CIA triad?** Confidentiality (only authorized access), Integrity (data not altered improperly), Availability (accessible when needed).
2. **TCP vs UDP?** TCP is connection-oriented and reliable (handshake, retransmission); UDP is connectionless and faster with no delivery guarantee.
3. **TCP three-way handshake?** SYN → SYN-ACK → ACK.
4. **IDS vs IPS?** IDS detects and alerts (passive); IPS sits inline and can block.
5. **What does a SIEM do?** Collects and normalizes logs, correlates events, alerts, retains data for investigation and compliance.
6. **False positive vs false negative?** FP: alert with no threat (wastes time). FN: real threat missed (more dangerous). Tune to reduce both.
7. **Vulnerability, threat, risk?** Weakness; something that can exploit it; likelihood × impact.
8. **Hashing vs encryption?** Hashing is one-way (integrity, password storage); encryption is reversible with a key (confidentiality).
9. **Symmetric vs asymmetric?** One shared key (fast) vs key pair (solves key exchange, slower).
10. **Triage a phishing report?** Check headers (SPF/DKIM/DMARC results, From vs Return-Path), analyze URLs and attachments in a sandbox / reputation check, find other recipients, block sender/URL, reset credentials if clicked, document.
11. **50 failed logins then a success from one IP?** Likely brute force or credential stuffing that succeeded — verify the account, disable or reset, check post-login activity, block the source, and escalate.
12. **Least privilege?** Grant only the access required for the role, nothing more.
13. **When do you escalate?** Sensitive data, privileged account, lateral movement, critical asset, outside playbook, or uncertain with high impact.
14. **What is MITRE ATT&CK?** A knowledge base of adversary tactics and techniques used to describe and detect attacker behavior.

### Questions to ask the interviewer
- What does a Tier 1 analyst's first 90 days look like?
- Which SIEM and ticketing tools does the team use?
- How are escalations handled between tiers?
- What training and mentoring is available?

---

## 8. Program Review — The Whole Certificate

| Course | Core takeaway | Folder |
|--------|---------------|--------|
| 1 — Foundations | CIA triad, frameworks, threat actors, roles | `Course-01-Foundations` |
| 2 — Risk Management | NIST RMF/CSF, audits, SIEM, playbooks | `Course-02-Risk-Management` |
| 3 — Networks | OSI/TCP-IP, protocols, firewalls, packet analysis | `Course-03-Networks` |
| 4 — Linux & SQL | Permissions, log processing, security queries | `Course-04-Linux-SQL` |
| 5 — Assets, Threats, Vulnerabilities | Threat modeling, CVSS, OWASP, cryptography | `Course-05-Assets-Threats-Vulnerabilities` |
| 6 — Detection & Response | IR lifecycle, SIEM queries, IDS, triage | `Course-06-Detection-Response` |
| 7 — Python | Automation, regex, log parsing, integrity checks | `Course-07-Python` |
| 8 — Prepare for Jobs | Escalation, stakeholders, ethics, AI, job search | `Course-08-Capstone` |

**One model that ties them together:** *identify assets → understand threats and vulnerabilities → protect → detect → respond → recover — and communicate and escalate at every step.*

---

## 9. After the Certificate
- Entry-level roles commonly ask for CompTIA Security+ or equivalent knowledge
- Keep building public, verifiable work: labs, write-ups, tools
- Specialize deliberately: detection engineering, incident response, cloud security, AppSec, or security research
