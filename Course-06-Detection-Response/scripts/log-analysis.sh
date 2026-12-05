#!/usr/bin/env bash
# =============================================================
# Log Analysis Reference — Course 6
# Google Cybersecurity Certificate
# =============================================================

# ─────────────────────────────────────────────────────────────
# AUTHENTICATION LOGS
# ─────────────────────────────────────────────────────────────

# Failed SSH logins — top attacking IPs
grep "Failed password" /var/log/auth.log | awk '{print $(NF-3)}' | sort | uniq -c | sort -rn | head 20

# Successful SSH logins
grep "Accepted password\|Accepted publickey" /var/log/auth.log | tail -30

# Sudo command usage
grep "sudo:" /var/log/auth.log | grep COMMAND | awk -F'COMMAND=' '{print $2}' | sort | uniq -c | sort -rn | head 20

# Root logins (should be none if PermitRootLogin=no in sshd_config)
grep "session opened for user root" /var/log/auth.log

# New user creation
grep "useradd\|adduser" /var/log/auth.log

# ─────────────────────────────────────────────────────────────
# WEB SERVER LOGS
# ─────────────────────────────────────────────────────────────

# Top 20 requesting IPs
awk '{print $1}' /var/log/nginx/access.log | sort | uniq -c | sort -rn | head 20

# HTTP 4xx errors (client errors — scanning, brute force, 404 probing)
awk '$9 ~ /^4/' /var/log/nginx/access.log | awk '{print $9, $1, $7}' | sort | uniq -c | sort -rn | head 20

# HTTP 5xx errors (server errors — may indicate exploitation)
awk '$9 ~ /^5/' /var/log/nginx/access.log | tail -20

# SQL injection in URL
grep -i "union\|select\|drop\|insert\|'\|--\|;--" /var/log/nginx/access.log | head -20

# Directory traversal attempts
grep "\.\./\|\.\.\\" /var/log/nginx/access.log | head -20

# Large response bodies (potential data exfiltration from web)
awk '{if ($10 > 1000000) print $1, $7, $10}' /var/log/nginx/access.log | sort -k3 -rn | head 10

# Requests by user agent (look for scanners, bots)
awk -F'"' '{print $6}' /var/log/nginx/access.log | sort | uniq -c | sort -rn | head 20

# ─────────────────────────────────────────────────────────────
# SYSTEM LOGS
# ─────────────────────────────────────────────────────────────

# Recent kernel/hardware errors
dmesg --level=err,crit,alert,emerg | tail -20

# Recently installed packages
grep "install\|upgrade" /var/log/dpkg.log | tail -20

# Services started/stopped
grep "Started\|Stopped\|Failed" /var/log/syslog | tail -30

# Cron job execution
grep "CRON" /var/log/syslog | tail -20

# ─────────────────────────────────────────────────────────────
# NETWORK CONNECTIONS
# ─────────────────────────────────────────────────────────────

# Current established connections
ss -tanp | grep ESTABLISHED | awk '{print $5}' | cut -d: -f1 | sort | uniq -c | sort -rn | head 20

# Listening services (verify everything should be listening)
ss -tulnp

# High connection count per IP (potential DoS)
netstat -n | awk '/^tcp/ {print $5}' | cut -d: -f1 | sort | uniq -c | sort -rn | head 20

# DNS queries going out (check for unusual domains)
tcpdump -r capture.pcap -n port 53 2>/dev/null | grep "A?" | awk '{print $NF}' | sort | uniq -c | sort -rn | head 20
