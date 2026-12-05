#!/usr/bin/env bash
# =============================================================
# File Permission Reference — Course 4
# Google Cybersecurity Certificate
# =============================================================

# ─────────────────────────────────────────────────────────────
# OCTAL PERMISSION QUICK REFERENCE
# ─────────────────────────────────────────────────────────────
# r=4  w=2  x=1
# owner | group | other
#  7(rwx)  5(r-x)  5(r-x)  → 755 (executable scripts, dirs)
#  6(rw-)  4(r--)  4(r--)  → 644 (regular files)
#  6(rw-)  0(---)  0(---)  → 600 (private keys, passwords)
#  7(rwx)  0(---)  0(---)  → 700 (private directories)
#  7(rwx)  7(rwx)  5(r-x)  → 775 (shared group directories)

# ─────────────────────────────────────────────────────────────
# SETTING PERMISSIONS
# ─────────────────────────────────────────────────────────────

# Regular file (config, documents)
chmod 644 config.txt

# Executable script
chmod 755 deploy.sh

# Private key (SSH, TLS) — MUST be 600
chmod 600 ~/.ssh/id_rsa
chmod 600 ~/.ssh/id_ed25519

# SSH directory — MUST be 700
chmod 700 ~/.ssh

# Private directory (personal data)
chmod 700 ~/private/

# Shared group directory (team can read/write, others cannot)
chmod 770 /shared/team/

# Web content (web server reads, others cannot write)
chmod 644 /var/www/html/index.html
chmod 755 /var/www/html/

# ─────────────────────────────────────────────────────────────
# SYMBOLIC (RELATIVE) MODE
# ─────────────────────────────────────────────────────────────
# u=user(owner)  g=group  o=other  a=all
# +=add  -=remove  ==set exactly

chmod u+x script.sh           # Add execute for owner
chmod go-w file.txt           # Remove write from group and other
chmod o-rwx private.conf      # Remove all permissions for other
chmod a+r public.txt          # Add read for everyone
chmod u=rwx,g=rx,o= dir/      # Set precisely: 750

# ─────────────────────────────────────────────────────────────
# OWNERSHIP
# ─────────────────────────────────────────────────────────────
chown brian file.txt              # Change owner
chown brian:analysts file.txt     # Change owner and group
chown :analysts file.txt          # Change group only (same as chgrp)
chgrp analysts file.txt           # Change group
chown -R www-data:www-data /var/www/  # Recursive

# ─────────────────────────────────────────────────────────────
# SPECIAL BITS
# ─────────────────────────────────────────────────────────────

# SUID (Set User ID) — file runs as file's owner
# Example: /usr/bin/passwd runs as root so it can write /etc/shadow
# ls -la shows: -rwsr-xr-x (s in owner execute position)
chmod u+s /path/to/binary

# SGID on a directory — new files inherit directory's group
# Useful for shared team directories
chmod g+s /shared/team/
# ls -la shows: drwxrwsr-x

# Sticky bit on a directory — only file owner can delete their file
# /tmp must always have sticky bit
chmod +t /tmp
# ls -la shows: drwxrwxrwt (t in other execute position)

# ─────────────────────────────────────────────────────────────
# FINDING PERMISSION PROBLEMS
# ─────────────────────────────────────────────────────────────

# World-writable files (anyone can overwrite — dangerous)
find / -perm -002 -type f 2>/dev/null

# World-writable directories (not sticky bit — dangerous)
find / -perm -002 -type d -not -perm -1000 2>/dev/null

# SUID files — potential privilege escalation
find / -perm -4000 -type f 2>/dev/null

# SGID files
find / -perm -2000 -type f 2>/dev/null

# Files with no owner (orphaned — may indicate deleted user account)
find / -nouser 2>/dev/null

# Files with no group
find / -nogroup 2>/dev/null

# Check specific file permissions
stat -c "%n %a %U %G" /etc/passwd  # name, octal perms, owner, group

# ─────────────────────────────────────────────────────────────
# UMASK
# ─────────────────────────────────────────────────────────────
# umask subtracts permissions from the default:
# Default for files: 666 → 666 - umask
# Default for dirs:  777 → 777 - umask

umask                    # Show current umask (usually 022)
umask 027               # Set: new files = 640, new dirs = 750 (more secure)
# umask 022 → files: 644, dirs: 755  (common default)
# umask 027 → files: 640, dirs: 750  (better: group can read, others nothing)
# umask 077 → files: 600, dirs: 700  (strict: owner only)
