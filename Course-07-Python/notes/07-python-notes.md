# Course 7 — Python for Cybersecurity: Complete Notes

---

## 1. Why Python for Cybersecurity?

- Readable, rapid to write — good for scripting one-off analysis tasks
- Huge standard library covers file I/O, networking, regex, cryptography
- Dominant in security tooling: Metasploit modules, Scapy, Volatility, Impacket, YARA
- Automation: parse 100,000-line log files in seconds instead of hours manually
- Cross-platform — Linux (SOC sensors), macOS, Windows

---

## 2. Data Types

```python
# Strings
username = "brian"
path     = "/var/log/auth.log"
ip       = "192.168.1.100"

# Numbers
port       = 443
threshold  = 10
cvss_score = 7.8

# Booleans
is_authenticated = True
is_blocked       = False

# Lists — ordered, mutable
allowed_ips   = ["10.0.0.1", "10.0.0.2", "192.168.1.1"]
ports_to_scan = [22, 80, 443, 8080, 8443]

# Tuples — ordered, immutable
rgb = (255, 0, 0)

# Dictionaries — key-value
user = {
    "username":   "brian",
    "department": "Security",
    "role":       "analyst",
    "active":     True,
}

# Sets — unordered, unique values
unique_ips = {"10.0.0.1", "10.0.0.2", "10.0.0.1"}  # 2 items stored
```

---

## 3. Control Flow

```python
# if / elif / else
cvss = 7.8
if   cvss >= 9.0: severity = "Critical"
elif cvss >= 7.0: severity = "High"
elif cvss >= 4.0: severity = "Medium"
elif cvss >  0.0: severity = "Low"
else:             severity = "None"

# for loop
for ip in ["192.168.1.5", "10.0.0.3"]:
    print(f"Checking {ip}")

# while with break
attempts = 0
while attempts < 3:
    pw = input("Password: ")
    if pw == "correct":
        print("Access granted")
        break
    attempts += 1
else:
    print("Account locked")       # runs only if loop completed without break

# List comprehensions (Pythonic filtering)
high_ports   = [p for p in ports if p > 1024]
failed_lines = [l for l in log_lines if "Failed" in l]
```

---

## 4. Functions

```python
def classify_cvss(score: float) -> str:
    # Returns CVSS v3 severity label for a given score
    if   score >= 9.0: return "Critical"
    elif score >= 7.0: return "High"
    elif score >= 4.0: return "Medium"
    elif score >  0.0: return "Low"
    return "None"

# Default parameter
def count_failed_logins(log_path: str, threshold: int = 5) -> dict:
    # Count failed logins per IP; return those exceeding threshold
    counts: dict = {}
    with open(log_path) as f:
        for line in f:
            if "Failed password" in line:
                parts = line.split()
                ip    = parts[-4] if len(parts) > 4 else "unknown"
                counts[ip] = counts.get(ip, 0) + 1
    return {ip: c for ip, c in counts.items() if c >= threshold}

# Lambda
top_ips = sorted(counts.items(), key=lambda x: x[1], reverse=True)
```

---

## 5. String Methods

```python
line = "Jan 15 10:23:45 server sshd[1234]: Failed password for root from 192.168.1.100 port 54321 ssh2"

line.lower()                       # all lowercase
line.strip()                       # remove leading/trailing whitespace
line.split()                       # list of tokens, split on whitespace
line.split(":")                    # split on colon
"Failed" in line                   # True  (membership test)
line.startswith("Jan")             # True
line.replace("root", "[REDACTED]") # substitution
line.count("s")                    # count occurrences

# f-strings (preferred for formatting)
print(f"IP {ip} had {count} failures — BLOCK")

# .format() alternative
msg = "Alert: {ip} — {count} attempts".format(ip=ip, count=count)
```

---

## 6. File I/O

```python
# Read entire file
with open("/var/log/auth.log") as f:
    content = f.read()

# Read line by line — memory-efficient for large logs
with open("/var/log/auth.log") as f:
    for line in f:
        if "Failed password" in line:
            process(line.strip())

# Write
with open("report.txt", "w") as f:
    f.write("Security Report\n")

# Append
with open("alerts.log", "a") as f:
    f.write(f"{timestamp} - {message}\n")

# CSV
import csv
with open("logins.csv", newline="") as f:
    for row in csv.DictReader(f):
        print(row["username"], row["ip_address"])

# JSON
import json
with open("config.json") as f:
    cfg = json.load(f)
with open("output.json", "w") as f:
    json.dump(results, f, indent=2)
```

---

## 7. Regular Expressions

```python
import re

# Common IoC patterns
IP_PATTERN     = r"\b(?:\d{1,3}\.){3}\d{1,3}\b"
EMAIL_PATTERN  = r"[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}"
URL_PATTERN    = r"https?://[^\s'\"]+"
MD5_PATTERN    = r"\b[a-fA-F0-9]{32}\b"
SHA256_PATTERN = r"\b[a-fA-F0-9]{64}\b"
CVE_PATTERN    = r"CVE-\d{4}-\d{4,}"

# Core functions
re.search(pattern, string)         # First match anywhere  → Match or None
re.findall(pattern, string)        # All matches           → list
re.sub(pattern, replacement, s)    # Replace all matches   → str

# Example: extract IP from log line
log = "Failed password from 192.168.1.100 port 54321"
m   = re.search(IP_PATTERN, log)
if m:
    print(m.group())               # 192.168.1.100

# Named capture groups
p = r"from (?P<ip>[\d.]+) port (?P<port>\d+)"
m = re.search(p, log)
if m:
    print(m.group("ip"), m.group("port"))

# Compile once, reuse for performance
ip_re   = re.compile(IP_PATTERN)
all_ips = ip_re.findall(big_log_content)
```

---

## 8. Exception Handling

```python
try:
    with open("/var/log/auth.log") as f:
        content = f.read()
except FileNotFoundError:
    print("Log file not found")
    sys.exit(1)
except PermissionError:
    print("Permission denied — run with sudo")
    sys.exit(1)
except Exception as e:
    print(f"Unexpected error: {e}")
else:
    print("Read OK")          # runs only if no exception was raised
finally:
    print("Done")             # always runs — good for cleanup
```

---

## 9. Useful Standard Library Modules

| Module | Key Uses in Security |
|--------|---------------------|
| `re` | Regex / IoC extraction |
| `hashlib` | sha256, md5 — file integrity |
| `socket` | Port checking, IP validation |
| `subprocess` | Run nmap, tcpdump, grep from Python |
| `pathlib` | Clean file path handling |
| `json` | Config and report I/O |
| `csv` | Log and spreadsheet I/O |
| `logging` | Proper script logging (not just print) |
| `argparse` | CLI argument parsing |
| `ipaddress` | IP/subnet validation and comparisons |
| `datetime` | Timestamp handling |
| `collections.Counter` | Count occurrences fast |

```python
# ipaddress — common in analyst scripts
import ipaddress
ip  = ipaddress.ip_address("192.168.1.100")
net = ipaddress.ip_network("10.0.0.0/8")
print(ip.is_private)        # True
print(ip in net)            # False

# subprocess — run shell commands
import subprocess
result = subprocess.run(
    ["nmap", "-sn", "192.168.1.0/24"],
    capture_output=True, text=True, timeout=60
)
print(result.stdout)

# hashlib — file integrity
import hashlib
h = hashlib.sha256()
with open("file.bin", "rb") as f:
    for chunk in iter(lambda: f.read(65536), b""):
        h.update(chunk)
print(h.hexdigest())

# logging — structured log output (use instead of print in scripts)
import logging
logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s [%(levelname)s] %(message)s"
)
logging.info("Script started")
logging.warning("Brute force detected: 192.168.1.100")
logging.error("Failed to open log file")
```

---

## 10. Script Structure Best Practices

```python
#!/usr/bin/env python3
# Module docstring: what this script does and how to run it

import sys
import argparse

def parse_args():
    p = argparse.ArgumentParser(description="Script description")
    p.add_argument("input",       help="Input file or - for stdin")
    p.add_argument("--threshold", type=int, default=10)
    p.add_argument("--output")
    return p.parse_args()

def main():
    args = parse_args()
    # ... logic here ...

if __name__ == "__main__":
    main()
```

**Rules every script should follow:**
- `if __name__ == "__main__"` — allows importing the module without running it
- `argparse` over raw `sys.argv` — adds `--help` and type checking for free
- `with open(...)` blocks — file is always closed, even on exception
- `sys.exit(1)` on error — signals failure to any calling shell script or CI pipeline
- Compile regex patterns once at module level, never inside loops
- Use `logging` over `print` in production scripts — adds timestamps and levels
- Write to stdout for results, stderr for errors/warnings
- Validate inputs at the top — fail fast with a clear error message

---

## 11. Hashing and Cryptography

```python
import hashlib

# Hash a string
h = hashlib.sha256(b"hello world").hexdigest()
print(h)   # b94d27b9...

# Hash a file efficiently (chunked for large files)
def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

# Available algorithms
print(hashlib.algorithms_guaranteed)
# frozenset({'sha256', 'sha512', 'sha1', 'md5', 'sha3_256', ...})

# HMAC — keyed hash for message authentication
import hmac
key     = b"secret_key"
message = b"data to authenticate"
mac     = hmac.new(key, message, hashlib.sha256).hexdigest()
```

---

## 12. Working with Network Data

```python
import socket

# Reverse DNS lookup
try:
    hostname = socket.gethostbyaddr("8.8.8.8")[0]
    print(hostname)   # dns.google
except socket.herror:
    print("No reverse DNS")

# Check if port is open
def is_open(host: str, port: int, timeout=1.0) -> bool:
    try:
        with socket.create_connection((host, port), timeout=timeout):
            return True
    except (socket.timeout, ConnectionRefusedError, OSError):
        return False

# Validate IP address
import ipaddress
def is_valid_ip(addr: str) -> bool:
    try:
        ipaddress.ip_address(addr)
        return True
    except ValueError:
        return False

def is_private_ip(addr: str) -> bool:
    try:
        return ipaddress.ip_address(addr).is_private
    except ValueError:
        return False
```
