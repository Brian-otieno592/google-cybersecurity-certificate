# Google Cybersecurity Professional Certificate 🔐

**Student:** Brian Otieno  
**Program:** Google Cybersecurity Professional Certificate  
**Platform:** Coursera  
**Status:** ✅ Complete — all 8 courses


> This repository documents the full learning journey — notes, scripts, resources, and labs —
> for every course in the program. It is also embedded as a directory inside
> [secure-computing](https://github.com/Brian-otieno592/secure-computing),
> which unifies all cybersecurity work.

---

## 📂 Repository Structure

Each course folder is self-contained:

```
google-cybersecurity-certificate/
├── Course-01-Foundations/
│   ├── notes/              ← comprehensive study notes
│   ├── resources/          ← curated references & links
│   ├── screenshots/        ← lab evidence & tool output
│   ├── scripts/            ← reusable commands / scripts
│   └── README.md
├── Course-02-Risk-Management/
├── Course-03-Networks/
├── Course-04-Linux-SQL/
├── Course-05-Assets-Threats-Vulnerabilities/
├── Course-06-Detection-Response/
├── Course-07-Python/
├── Course-08-Capstone/     ← escalation, communication, AI in security, job prep
├── progress.md
├── CONTRIBUTING.md
├── SECURITY.md
└── README.md
```

---

## 📊 Course Progress

| # | Title | Status | Certificate |
|---|-------|:------:|-------------|
| 1 | Foundations of Cybersecurity | ✅ Complete | — |
| 2 | Play It Safe: Manage Security Risks | ✅ Complete | — |
| 3 | Connect and Protect: Networks & Network Security | ✅ Complete | [View](https://coursera.org/share/cb0685cc01319525b2725670bab5596d) |
| 4 | Tools of the Trade: Linux and SQL | ✅ Complete | [View](https://coursera.org/share/08e7b7b13d79b8ece335657bf6ca963f) |
| 5 | Assets, Threats, and Vulnerabilities | ✅ Complete | — |
| 6 | Sound the Alarm: Detection and Response | ✅ Complete | — |
| 7 | Automate Cybersecurity Tasks with Python | ✅ Complete | — |
| 8 | Put It to Work: Prepare for Cybersecurity Jobs | ✅ Complete | [View](https://coursera.org/share/bb4586f59bd291864980b447e5838d37) |

> Certificates for Courses 1 & 2 were earned before per-course tracking was set up.

---

## 🛠️ Tools & Technologies Covered

| Domain | Tools |
|--------|-------|
| Operating Systems | Linux (Ubuntu / Kali), Windows CLI |
| Networking | Wireshark, tcpdump, Nmap |
| Databases | MySQL, PostgreSQL, SQLite |
| SIEM | Google Chronicle, Splunk |
| IDS / IPS | Suricata, Snort |
| Programming | Python 3 |
| Threat Intel | MITRE ATT&CK, OWASP, NVD/CVE |

---

## ⚡ Quick Command Reference

```bash
# Network reconnaissance
nmap -sC -sV -A <target_ip>
nmap -p- --min-rate=1000 <target_ip>

# Packet capture
tcpdump -i eth0 -w capture.pcap
tcpdump -r capture.pcap 'port 80'

# Linux privilege checks
id && whoami
sudo -l
find / -perm -4000 2>/dev/null       # SUID binaries

# Log analysis
grep -i "failed" /var/log/auth.log | tail -50
journalctl -u ssh --since "1 hour ago"

# File integrity
sha256sum <file>
md5sum <file>
```

---

## 📌 Key Frameworks Quick-Reference

| Framework | Purpose | Core Elements |
|-----------|---------|---------------|
| NIST CSF | Risk management | Identify · Protect · Detect · Respond · Recover |
| NIST RMF | Authorization lifecycle | Prepare · Categorize · Select · Implement · Assess · Authorize · Monitor |
| MITRE ATT&CK | Adversary tactics | Tactics → Techniques → Procedures (TTPs) |
| OWASP Top 10 | Web security | Injection · Auth failures · Cryptographic failures … |
| SANS IR | Incident response | Prep · ID · Containment · Eradication · Recovery · Lessons |
| CIS Controls | Security baseline | 18 controls, 3 implementation groups |

---

## 🔗 Related Repositories

| Repository | Purpose |
|------------|---------|
| [confidential-computing](https://github.com/Brian-otieno592/confidential-computing) | Practical projects, labs, and tools |
| [google-cybersecurity-portfolio](https://github.com/Brian-otieno592/google-cybersecurity-portfolio) | Portfolio deliverables for job applications |
| [SIEM-Simulations-Log-Analysis](https://github.com/Brian-otieno592/SIEM-Simulations-Log-Analysis) | Suricata / SIEM detection lab |
