# Course 4 — Linux: Complete Notes

---

## 1. Why Linux for Cybersecurity?

- **Open source** — auditable, no hidden code, free
- **Dominant in servers** — most web servers, cloud, and network gear run Linux
- **Tool ecosystem** — Wireshark, Nmap, Metasploit, Suricata all native or first-class on Linux
- **Kali Linux** — Debian-based distro purpose-built for pen testing and security research
- **Ubuntu/Debian** — common in SOC environments for SIEM sensors and log collectors

---

## 2. Linux Architecture

```
Applications          ← User-space programs (bash, vim, python)
    ↓
Shell                 ← Command interpreter (bash, zsh, sh)
    ↓
System Libraries      ← glibc, standard libraries
    ↓
Kernel                ← Hardware abstraction, process/memory management
    ↓
Hardware              ← CPU, RAM, Disk, Network
```

**Everything is a file in Linux:** Devices (`/dev/sda`), processes (`/proc/`), sockets — all represented as files.

---

## 3. The Filesystem Hierarchy Standard (FHS)

| Path | Contents |
|------|---------|
| `/` | Root — top of the filesystem tree |
| `/bin` | Essential user binaries (ls, cp, mv) |
| `/sbin` | System binaries (fdisk, iptables) |
| `/usr/bin` | Non-essential user binaries |
| `/etc` | System configuration files |
| `/var` | Variable data — logs, spools, mail |
| `/var/log` | System and application log files |
| `/tmp` | Temporary files (world-writable!) |
| `/home` | User home directories |
| `/root` | Root user's home |
| `/dev` | Device files |
| `/proc` | Virtual filesystem — running process info |
| `/sys` | Virtual filesystem — kernel/hardware info |
| `/opt` | Optional/third-party software |
| `/mnt` and `/media` | Mount points for external drives |
| `/boot` | Kernel and bootloader |

---

## 4. Essential Commands

### Navigation
```bash
pwd                      # Print working directory
ls                       # List files
ls -l                    # Long format (permissions, owner, size, date)
ls -la                   # Include hidden files (dot files)
ls -lh                   # Human-readable file sizes
ls -lt                   # Sort by modification time
cd /etc                  # Change to /etc
cd ..                    # Go up one level
cd ~                     # Go to home directory
cd -                     # Go to previous directory
```

### File Operations
```bash
cp source dest           # Copy file
cp -r dir1 dir2          # Copy directory recursively
mv source dest           # Move or rename
rm file                  # Remove file
rm -rf dir               # Remove directory recursively (CAUTION)
mkdir -p a/b/c           # Create nested directories
touch file.txt           # Create empty file / update timestamp
ln -s target linkname    # Create symbolic link
```

### Viewing Files
```bash
cat file                 # Print entire file
less file                # Page through file (q to quit)
head -n 20 file          # First 20 lines
tail -n 20 file          # Last 20 lines
tail -f /var/log/syslog  # Follow live (great for logs)
wc -l file               # Count lines
wc -c file               # Count bytes
```

### Finding Files
```bash
find / -name "*.conf"               # Find by name
find /home -type f -name "*.sh"     # Regular files only
find / -perm -4000 2>/dev/null      # SUID files (escalation risk)
find / -perm -2000 2>/dev/null      # SGID files
find /tmp -newer /tmp/reference     # Files newer than reference
find / -user root -writable 2>/dev/null  # World/group writable root files
locate passwd                       # Fast index-based search (needs updatedb)
which python3                       # Find binary in PATH
whereis nmap                        # Find binary + man pages + source
```

---

## 5. File Permissions

### Permission Model
```
-rwxrw-r-- 1 brian analysts 4096 Jan 15 10:00 script.sh
│└──┘└──┘└─┘
│ │   │   └── Other permissions
│ │   └────── Group permissions
│ └────────── Owner (user) permissions
└──────────── File type (- file, d directory, l symlink)
```

**Permission bits:**
| Symbol | Binary | Octal | Meaning |
|--------|--------|-------|---------|
| r | 100 | 4 | Read |
| w | 010 | 2 | Write |
| x | 001 | 1 | Execute |
| rw- | 110 | 6 | Read + Write |
| rwx | 111 | 7 | Read + Write + Execute |
| r-x | 101 | 5 | Read + Execute |
| --- | 000 | 0 | No permissions |

### chmod (Change Mode)
```bash
chmod 755 script.sh        # rwxr-xr-x
chmod 644 config.txt       # rw-r--r--
chmod 600 private.key      # rw------- (SSH keys must be 600)
chmod 700 ~/.ssh           # rwx------ (SSH dir must be 700)
chmod +x script.sh         # Add execute for all
chmod u+x script.sh        # Add execute for owner only
chmod o-r file.txt         # Remove read from other
chmod -R 755 /var/www      # Recursive change
```

### Common Secure Permissions
| File Type | Recommended | Octal |
|-----------|-------------|-------|
| Private keys (SSH, TLS) | -rw------- | 600 |
| SSH directory | drwx------ | 700 |
| Web files | -rw-r--r-- | 644 |
| Scripts | -rwxr-xr-x | 755 |
| Config with secrets | -rw------- | 600 |
| World-writable (avoid) | -rw-rw-rw- | 666 |

### chown (Change Owner)
```bash
chown brian file.txt           # Change owner to brian
chown brian:analysts file.txt  # Change owner and group
chown -R www-data /var/www     # Recursive ownership change
chgrp analysts file.txt        # Change group only
```

### Special Bits
```bash
# SUID (Set User ID) — file runs as owner, not caller
chmod u+s /usr/bin/passwd      # passwd runs as root regardless of who calls it
# Find SUID files (potential privilege escalation): find / -perm -4000

# SGID (Set Group ID)
chmod g+s /shared/dir          # Files created in dir inherit dir's group

# Sticky Bit — only owner can delete their own files
chmod +t /tmp                  # /tmp is sticky bit set
```

---

## 6. Users and Groups

```bash
# User info
whoami                         # Current user
id                             # User ID, group ID, all groups
id username                    # Info for specific user
who                            # Logged-in users
w                              # Logged-in users + activity
last                           # Login history
lastlog                        # Last login for all users

# User management (requires root)
useradd -m -s /bin/bash brian  # Create user with home dir and bash shell
passwd brian                   # Set password
usermod -aG sudo brian         # Add to sudo group
userdel -r brian               # Delete user and home directory

# Groups
groups                         # Current user's groups
getent group sudo              # List members of sudo group
groupadd analysts              # Create new group
gpasswd -a brian analysts      # Add brian to analysts group

# Sudo
sudo command                   # Run as root
sudo -u www-data command       # Run as specific user
sudo -l                        # List sudo permissions for current user
visudo                         # Edit sudoers file safely
cat /etc/sudoers               # Sudoers configuration

# Password files
cat /etc/passwd                # User accounts (no actual passwords)
sudo cat /etc/shadow           # Hashed passwords (root only)
```

---

## 7. Text Processing for Log Analysis

### grep — Global Regular Expression Print
```bash
grep "ERROR" app.log                     # Lines containing ERROR
grep -i "error" app.log                  # Case-insensitive
grep -n "error" app.log                  # Show line numbers
grep -c "error" app.log                  # Count matching lines
grep -v "INFO" app.log                   # Invert — exclude matches
grep -r "password" /etc/                 # Recursive search
grep -E "error|warn|critical" app.log    # Extended regex (alternation)
grep -A 3 "ERROR" app.log               # 3 lines after each match
grep -B 3 "ERROR" app.log               # 3 lines before each match
grep -P "\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}" log  # Perl regex (IP pattern)
```

### cut — Extract Fields
```bash
cut -d: -f1 /etc/passwd                  # Field 1, colon delimiter (usernames)
cut -d: -f1,3 /etc/passwd                # Fields 1 and 3
cut -c1-10 file                          # Characters 1-10
```

### awk — Field Processing
```bash
awk '{print $1}' file                    # Print first field
awk '{print $1, $3}' file               # Print fields 1 and 3
awk -F: '{print $1}' /etc/passwd        # Colon delimiter
awk '/ERROR/ {print}' app.log           # Print lines matching pattern
awk '{sum+=$5} END {print sum}' data    # Sum column 5
awk 'NR==5,NR==10' file                 # Print lines 5-10
```

### sed — Stream Editor
```bash
sed 's/old/new/g' file                   # Replace all occurrences
sed -i 's/old/new/g' file               # In-place edit
sed '/ERROR/d' file                      # Delete lines matching pattern
sed -n '5,10p' file                     # Print lines 5-10
sed 's/[0-9]*\.[0-9]*\.[0-9]*\.[0-9]*/X.X.X.X/g' log  # Anonymise IPs
```

### sort, uniq, wc — Aggregation Pipeline
```bash
sort file                                # Alphabetical sort
sort -n file                             # Numeric sort
sort -rn file                            # Reverse numeric
sort -t: -k3 -n /etc/passwd             # Sort by UID (field 3, colon delimiter)
uniq file                                # Remove consecutive duplicates
sort file | uniq                         # Remove all duplicates
sort file | uniq -c                      # Count occurrences
sort file | uniq -c | sort -rn | head   # Top 10 most frequent

# Classic analyst pipeline: who is hitting the web server?
cat /var/log/nginx/access.log | awk '{print $1}' | sort | uniq -c | sort -rn | head -20
```

---

## 8. Process Management
```bash
ps aux                           # All running processes
ps aux | grep nginx              # Filter for specific process
top                              # Real-time process monitor
htop                             # Better interactive process monitor
kill PID                         # Send SIGTERM to process
kill -9 PID                      # Force kill (SIGKILL)
killall nginx                    # Kill by name
jobs                             # List background jobs
command &                        # Run in background
fg                               # Bring background job to foreground
nohup command &                  # Run after logout
```

---

## 9. Important Log Files
```bash
/var/log/syslog          # General system log (Debian/Ubuntu)
/var/log/messages        # General system log (RHEL/CentOS)
/var/log/auth.log        # Authentication events (sudo, SSH, logins)
/var/log/secure          # Auth log (RHEL/CentOS)
/var/log/kern.log        # Kernel messages
/var/log/dmesg           # Boot and hardware messages
/var/log/apache2/        # Apache web server logs
/var/log/nginx/          # Nginx web server logs
/var/log/mysql/          # MySQL database logs
/var/log/cron            # Cron job execution log
journalctl -xe           # systemd journal (live with errors)
journalctl -u ssh        # SSH service journal
journalctl --since "2 hours ago"  # Filtered by time
```

---

## 10. Network Commands
```bash
ip addr show             # Network interfaces and IPs
ip route show            # Routing table
ss -tuln                 # Open ports
netstat -tuln            # Open ports (legacy)
ping -c 4 host           # Connectivity test
traceroute host          # Network path
dig domain               # DNS lookup
curl -I https://host     # HTTP headers
wget -q URL              # Download file
```
