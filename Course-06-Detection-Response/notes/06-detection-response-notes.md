# Course 6 — Detection and Response: Complete Notes

---

## 1. Incident Response Lifecycles

### NIST SP 800-61 (4 phases)

> Rev. 2 lifecycle, as taught in the course. NIST SP 800-61 **Rev. 3** (April 2025) supersedes Rev. 2 and organizes incident response around the CSF 2.0 functions. See `Course-08-Capstone/resources/resources.md`.
```
1. Preparation
       ↓
2. Detection & Analysis
       ↓
3. Containment, Eradication & Recovery
       ↓
4. Post-Incident Activity (Lessons Learned)
       ↑___________________________________↑ (continuous improvement loop)
```

### SANS / PICERL (6 phases)
1. **Preparation** — IR plan, team roles, tools, training
2. **Identification** — detect and confirm an incident occurred
3. **Containment** — stop the bleeding (short-term + long-term containment)
4. **Eradication** — remove the root cause (malware, compromised accounts)
5. **Recovery** — restore to normal operations, monitor for re-infection
6. **Lessons Learned** — post-mortem, update playbooks and controls

---

## 2. Incident Classification

### Severity Levels
| Level | Label | Response Time | Example |
|-------|-------|--------------|---------|
| P1 | Critical | Immediate (< 15 min) | Ransomware spreading, data exfiltration live |
| P2 | High | < 1 hour | Compromised admin account, C2 detected |
| P3 | Medium | < 4 hours | Phishing campaign with no confirmed compromise |
| P4 | Low | Next business day | Policy violation, failed scan |

### Event vs Alert vs Incident
- **Event:** Any observable occurrence (a user logged in, a firewall rule triggered)
- **Alert:** An event flagged by a detection rule as potentially malicious — requires triage
- **Incident:** A confirmed event that violates policy or causes/threatens harm

### True vs False Positives
| | Positive (Alert Fired) | Negative (No Alert) |
|-|----------------------|-------------------|
| **True** | True Positive (TP) — real threat, correctly alerted | True Negative (TN) — no threat, correctly quiet |
| **False** | False Positive (FP) — no threat, alert fired (noise) | False Negative (FN) — real threat, missed |

> FPs waste analyst time; FNs are dangerous. Tune rules to minimise both.

---

## 3. Splunk SPL (Search Processing Language)

### Basic Search Syntax
```splunk
-- Full-text search
index=main "failed password"

-- Time range
index=main earliest=-24h latest=now

-- Field value filter
index=main sourcetype=syslog host="web-server-01"

-- Boolean operators
index=main (action=blocked OR action=denied) NOT src_ip=192.168.1.1

-- Wildcard
index=main src_ip=10.*
```

### Core Commands
```splunk
-- Count events
index=main sourcetype=syslog | stats count

-- Count by field
index=main "Failed password" | stats count by src_ip | sort -count

-- Top values
index=main | top limit=10 src_ip

-- Rare values (anomaly detection)
index=main | rare limit=10 user

-- Table output
index=main | table _time, host, src_ip, user, action

-- Rename columns
index=main | stats count as attempts by src_ip

-- Dedup (unique values only)
index=main | dedup user | table user, department

-- Time chart (for dashboards)
index=main "Failed password" | timechart span=1h count by src_ip

-- Transaction (group events into sessions)
index=main | transaction user maxspan=30m | where duration > 300
```

### Security Investigation SPL
```splunk
-- Brute force detection: > 10 failures from same IP in 5 min
index=main sourcetype=auth "Failed password"
| bin span=5m _time
| stats count by _time, src_ip
| where count > 10

-- After-hours logins
index=main sourcetype=auth action=success
| eval hour=strftime(_time, "%H")
| where hour < 8 OR hour > 18
| table _time, user, src_ip

-- Data exfiltration: large outbound transfers
index=network bytes_out > 10000000
| stats sum(bytes_out) as total_bytes by src_ip, dest_ip
| sort -total_bytes

-- Lateral movement: same user, multiple hosts, short window
index=main sourcetype=auth action=success
| stats dc(host) as unique_hosts by user
| where unique_hosts > 5
```

---

## 4. Google Chronicle

Chronicle is Google's cloud-native SIEM built on the Google Security Operations platform.

### Key Concepts
- **Unified Data Model (UDM):** Normalises all logs into a common schema
- **YARA-L 2.0:** Detection rule language (rule-based alerting)
- **Retrohunting:** Apply a new detection rule against historical data
- **Asset-centric investigation:** Pivot by IP, hostname, or user across all events
- **VirusTotal integration:** Automatic IoC reputation lookups

### Chronicle Query Examples
```
-- Events from a specific IP
ip = "192.168.1.100"

-- Authentication failures
metadata.event_type = "USER_LOGIN" AND
security_result.action = "BLOCK"

-- Network connection to external IP
metadata.event_type = "NETWORK_CONNECTION" AND
target.ip != /^(10|172\.(1[6-9]|2[0-9]|3[01])|192\.168)\./

-- File events by extension (suspicious)
metadata.event_type = "FILE_CREATION" AND
target.file.full_path = /\.(exe|ps1|vbs|js|bat)$/i
```

### YARA-L 2.0 Rule Structure
```
rule suspicious_external_connection {
  meta:
    author = "analyst"
    description = "Detects connections to non-RFC1918 addresses"
    severity = "MEDIUM"
  events:
    $e.metadata.event_type = "NETWORK_CONNECTION"
    not re.regex($e.target.ip, `^(10\.|172\.(1[6-9]|2[0-9]|3[01])\.|192\.168\.)`)
    $e.principal.hostname = $host
  condition:
    $e
}
```

---

## 5. IDS / IPS

### Intrusion Detection System (IDS)
- **Passive:** Monitors traffic, generates alerts — does NOT block
- **Deployment:** Span/mirror port or network tap — out-of-band
- **If it fails:** No impact on traffic (fail-open)

### Intrusion Prevention System (IPS)
- **Active:** Monitors and can block traffic inline
- **Deployment:** Inline — traffic passes through the device
- **If it fails:** Can block all traffic (fail-closed) — high availability required

### Detection Methods
| Method | How | Strength | Weakness |
|--------|-----|---------|---------|
| Signature-based | Match known patterns (regex, hash) | Low false positives | Misses zero-days and obfuscated attacks |
| Anomaly-based | Baseline normal, alert on deviations | Catches novel attacks | High false positives, needs tuning |
| Heuristic | Rule-based logic about suspicious behaviour | Flexible | Needs expert tuning |

### Suricata (Open Source IDS/IPS)
```
# Install
sudo apt install suricata

# Run in IDS mode (read a pcap)
sudo suricata -r capture.pcap -c /etc/suricata/suricata.yaml -l /var/log/suricata/

# Example Suricata rule
alert tcp $EXTERNAL_NET any -> $HOME_NET 22 (
    msg:"Potential SSH brute force";
    flags:S;
    threshold:type threshold, track by_src, count 5, seconds 60;
    sid:1000001;
    rev:1;
)

# Alert on HTTP traffic with password in URI
alert http any any -> any 80 (
    msg:"HTTP cleartext credential submission";
    http.uri;
    content:"password=";
    sid:1000002;
    rev:1;
)
```

---

## 6. Log Analysis

### Log Sources and What They Reveal
| Log Source | Location | Key Fields | Use |
|------------|---------|-----------|-----|
| Auth log | /var/log/auth.log | timestamp, user, src_ip, action | Login investigation |
| Syslog | /var/log/syslog | timestamp, host, service, message | General system events |
| Web server | /var/log/nginx/ | src_ip, method, URL, status, bytes | Web attack investigation |
| Firewall | Varies (vendor) | src/dst IP, port, action, bytes | Network investigation |
| DNS | Varies | query, response, TTL | C2 / exfil detection |
| Windows Event Log | Event Viewer | EventID, user, host | AD investigation |

### Critical Windows Event IDs
| Event ID | Description |
|----------|-------------|
| 4624 | Successful logon |
| 4625 | Failed logon |
| 4648 | Logon with explicit credentials (pass-the-hash indicator) |
| 4672 | Special privileges assigned (admin logon) |
| 4697 | Service installed |
| 4698 | Scheduled task created |
| 4719 | Audit policy changed |
| 4720 | User account created |
| 4728/4732 | User added to security/local group |
| 4756 | User added to universal group |
| 7045 | New service installed |

---

## 7. Alert Triage Process

**Standard SOC triage workflow (5-step):**

1. **Acknowledge** — claim the alert, set status to investigating
2. **Contextualise** — who is the user/system? What do they normally do?
   - Check SIEM: has this happened before?
   - Check threat intel: is the IP/domain/hash known malicious?
   - Check asset inventory: is this a critical system?
3. **Correlate** — look for related alerts within the same timeframe
4. **Determine** — True Positive or False Positive?
   - If FP: close, document why, suggest rule tuning
   - If TP: escalate to Tier 2 / open incident ticket
5. **Document** — write clear notes: what you found, what you checked, your decision

---

## 8. IR Documentation Standards

### Incident Ticket Must Include
- Incident ID and severity
- Detection source (which SIEM alert, analyst discovery, user report)
- Affected assets (hostname, IP, user)
- Timeline of events
- Indicators of Compromise (IoCs): IPs, domains, file hashes, usernames
- Actions taken (containment, eradication, recovery steps)
- Evidence artifacts (log excerpts, pcap file hashes)
- Lessons learned and recommended control improvements

### Chain of Custody
- Record who accessed evidence and when
- Hash all evidence files before and after analysis (SHA-256)
- Use read-only copies for analysis — never modify originals
- Document storage location of all evidence
