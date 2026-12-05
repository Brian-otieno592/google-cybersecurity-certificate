#!/usr/bin/env bash
# =============================================================
# Linux Security Reference — Course 4
# Google Cybersecurity Certificate
# =============================================================

# ─────────────────────────────────────────────────────────────
# SYSTEM RECONNAISSANCE (enumeration)
# ─────────────────────────────────────────────────────────────
uname -a                            # Kernel version and architecture
cat /etc/os-release                 # OS version
hostname                            # Hostname
uptime                              # System uptime and load
date                                # Current time

# Users and sessions
who                                 # Who is logged in
w                                   # Who + what they're doing
last | head -20                     # Recent logins
lastfailed 2>/dev/null || lastb | head -20  # Failed logins
id                                  # Current user identity
sudo -l                             # What can current user sudo?

# ─────────────────────────────────────────────────────────────
# LOG ANALYSIS — ANALYST DAILY TOOLKIT
# ─────────────────────────────────────────────────────────────

# Top 20 IPs hitting web server
cat /var/log/nginx/access.log | awk '{print $1}' | sort | uniq -c | sort -rn | head -20

# Failed SSH logins
grep "Failed password" /var/log/auth.log | awk '{print $11}' | sort | uniq -c | sort -rn | head -20

# Successful SSH logins
grep "Accepted" /var/log/auth.log | tail -20

# Sudo usage today
grep "sudo:" /var/log/auth.log | grep "$(date '+%b %e')" | head -20

# Web server 4xx and 5xx errors
awk '$9 ~ /^[45]/' /var/log/nginx/access.log | awk '{print $9, $7}' | sort | uniq -c | sort -rn | head -20

# Lines added to crontabs (possible persistence)
grep -r "" /var/spool/cron/crontabs/ 2>/dev/null
crontab -l 2>/dev/null
cat /etc/crontab

# Large files in /tmp (staging area for attackers)
find /tmp -type f -size +1M -ls 2>/dev/null

# Recently modified files in sensitive directories
find /etc -newer /etc/passwd -ls 2>/dev/null
find /bin /sbin /usr/bin -newer /etc/passwd -ls 2>/dev/null

# ─────────────────────────────────────────────────────────────
# PERMISSION HARDENING EXAMPLES
# ─────────────────────────────────────────────────────────────

# Lock down SSH keys
# chmod 700 ~/.ssh
# chmod 600 ~/.ssh/authorized_keys ~/.ssh/id_rsa

# Find world-writable files (security risk)
find / -perm -002 -type f 2>/dev/null

# Find SUID binaries (privilege escalation risk)
find / -perm -4000 -type f 2>/dev/null

# Find files owned by no user (orphaned)
find / -nouser -ls 2>/dev/null

# Check /tmp permissions (must be sticky bit)
ls -la / | grep tmp      # Should show drwxrwxrwt (t = sticky bit)

# ─────────────────────────────────────────────────────────────
# USER MANAGEMENT REFERENCE
# ─────────────────────────────────────────────────────────────

# Lock a compromised account
# sudo passwd -l username

# Force password reset on next login
# sudo chage -d 0 username

# Check account expiry info
# sudo chage -l username

# List all users with login shells (potential accounts)
grep -v "nologin\|false" /etc/passwd | awk -F: '{print $1, $7}'

# Users with UID 0 (all root-equivalent accounts — should be only root)
awk -F: '$3 == 0 {print $1}' /etc/passwd

# Users with empty passwords (critical vulnerability)
awk -F: '($2 == "" ) { print $1 " has no password!"}' /etc/shadow 2>/dev/null

# ─────────────────────────────────────────────────────────────
# PROCESS & NETWORK INVESTIGATION
# ─────────────────────────────────────────────────────────────

# Listening ports and processes
ss -tulnp

# Established connections
ss -tanp | grep ESTABLISHED

# Process listening on a specific port
ss -tlnp | grep :80

# Full process list with paths (look for unusual processes)
ps auxww

# Check a process's open files and connections
# lsof -p PID

# Check what process opened a network connection
# lsof -i :PORT

# ─────────────────────────────────────────────────────────────
# FILE INTEGRITY
# ─────────────────────────────────────────────────────────────

# Hash a file for integrity
sha256sum important_file.txt

# Hash all files in a directory
find /etc -type f -exec sha256sum {} \; > /tmp/etc_hashes_$(date +%Y%m%d).txt

# Compare two hash lists
diff /tmp/etc_hashes_before.txt /tmp/etc_hashes_after.txt
