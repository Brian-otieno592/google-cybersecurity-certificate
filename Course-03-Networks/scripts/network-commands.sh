#!/usr/bin/env bash
# =============================================================
# Network Security Command Reference — Course 3
# Google Cybersecurity Certificate
# =============================================================
# Usage: Reference file — read and copy individual commands.
#        Do NOT run blindly. Some require root/sudo.
#        Only run against systems you have permission to test.
# =============================================================

# ─────────────────────────────────────────────────────────────
# 1. INTERFACE & CONNECTIVITY
# ─────────────────────────────────────────────────────────────
ip addr show                      # List all interfaces and IPs
ip link show                      # Physical layer status
ifconfig -a                       # Legacy alternative

ping -c 4 8.8.8.8                 # Basic connectivity test
traceroute 8.8.8.8                # Path to target (Linux)
tracepath 8.8.8.8                 # Like traceroute, no root needed

ip route show                     # Routing table
ip neigh show                     # ARP table
arp -a                            # ARP cache (legacy)

# ─────────────────────────────────────────────────────────────
# 2. DNS
# ─────────────────────────────────────────────────────────────
dig google.com                    # Full DNS lookup
dig google.com A                  # A record only
dig google.com MX                 # MX records (mail)
dig google.com TXT                # TXT records (SPF, DKIM)
dig -x 8.8.8.8                   # Reverse DNS lookup
nslookup google.com               # Windows-compatible DNS query
host google.com                   # Concise lookup
dig @8.8.8.8 google.com           # Query specific resolver

# ─────────────────────────────────────────────────────────────
# 3. NETSTAT / SS — OPEN PORTS & CONNECTIONS
# ─────────────────────────────────────────────────────────────
ss -tuln                          # Listening ports (TCP+UDP, no hostname resolve)
ss -tulnp                         # Same + process name (needs root for all)
ss -s                             # Socket statistics summary
netstat -tuln                     # Legacy alternative
netstat -anp | grep LISTEN        # Listening sockets with PIDs
lsof -i :80                      # What process is using port 80?
lsof -i tcp                       # All open TCP connections

# ─────────────────────────────────────────────────────────────
# 4. NMAP — NETWORK SCANNING
# ─────────────────────────────────────────────────────────────
# ALWAYS obtain written authorisation before scanning
# Unauthorised scanning may violate laws and terms of service

nmap 192.168.1.1                             # Basic scan (top 1000 ports)
nmap 192.168.1.0/24                          # Scan entire subnet
nmap -sV 192.168.1.1                         # Service version detection
nmap -O 192.168.1.1                          # OS detection (requires root)
nmap -sC 192.168.1.1                         # Default scripts
nmap -sC -sV -A 192.168.1.1                  # Aggressive: scripts+version+OS+traceroute
nmap -p- 192.168.1.1                         # All 65535 ports (slow)
nmap -p 22,80,443 192.168.1.1                # Specific ports
nmap -p 1-1000 192.168.1.1                   # Port range
nmap -sU 192.168.1.1                         # UDP scan (slow, requires root)
nmap -sS 192.168.1.1                         # SYN scan / stealth (requires root)
nmap --script vuln 192.168.1.1               # Vulnerability scripts
nmap -oN scan.txt 192.168.1.1                # Save output (normal format)
nmap -oX scan.xml 192.168.1.1                # Save output (XML)
nmap -oG scan.gnmap 192.168.1.1              # Save output (grepable)
nmap -sn 192.168.1.0/24                      # Ping sweep only (host discovery)
nmap --min-rate=1000 192.168.1.1             # Faster scan

# ─────────────────────────────────────────────────────────────
# 5. TCPDUMP — PACKET CAPTURE
# ─────────────────────────────────────────────────────────────
# Requires root or cap_net_raw capability

tcpdump -i eth0                              # Capture on eth0
tcpdump -i any                               # Capture on all interfaces
tcpdump -i eth0 -n                           # No hostname resolution
tcpdump -i eth0 -nn                          # No hostname or port resolution
tcpdump -i eth0 -w capture.pcap              # Write to file
tcpdump -r capture.pcap                      # Read from file
tcpdump -i eth0 -c 100                       # Capture 100 packets then stop
tcpdump -i eth0 -v                           # Verbose output
tcpdump -i eth0 -vv                          # More verbose

# BPF Filters
tcpdump -i eth0 host 192.168.1.1             # Traffic to/from specific host
tcpdump -i eth0 src 192.168.1.1              # Traffic FROM specific host
tcpdump -i eth0 dst 192.168.1.1              # Traffic TO specific host
tcpdump -i eth0 port 80                      # Traffic on port 80
tcpdump -i eth0 'port 80 or port 443'        # HTTP and HTTPS
tcpdump -i eth0 tcp                          # TCP only
tcpdump -i eth0 udp                          # UDP only
tcpdump -i eth0 icmp                         # ICMP only
tcpdump -i eth0 'tcp[tcpflags] & tcp-syn != 0 and tcp[tcpflags] & tcp-ack = 0'  # SYN only
tcpdump -i eth0 'net 192.168.1.0/24'         # Subnet filter
tcpdump -i eth0 -A 'port 80'                 # ASCII output for HTTP

# ─────────────────────────────────────────────────────────────
# 6. NETCAT — NETWORK SWISS ARMY KNIFE
# ─────────────────────────────────────────────────────────────
nc -zv 192.168.1.1 80                        # Port probe (is port open?)
nc -zv 192.168.1.1 20-100                    # Port range probe
nc -l -p 4444                                # Listen on port 4444
nc 192.168.1.1 4444                          # Connect to listener
echo "hello" | nc 192.168.1.1 4444           # Send data

# ─────────────────────────────────────────────────────────────
# 7. CURL — HTTP TESTING
# ─────────────────────────────────────────────────────────────
curl -I https://example.com                  # HTTP headers only
curl -v https://example.com                  # Verbose (shows TLS handshake)
curl -k https://self-signed.example.com      # Ignore cert errors (testing only)
curl -L https://example.com                  # Follow redirects
curl -o output.html https://example.com      # Save to file
curl -d "user=admin&pass=test" http://site/login  # POST data

# ─────────────────────────────────────────────────────────────
# 8. SSH
# ─────────────────────────────────────────────────────────────
ssh user@192.168.1.1                         # Basic SSH
ssh -p 2222 user@192.168.1.1                 # Custom port
ssh -i ~/.ssh/id_rsa user@192.168.1.1        # Key-based auth
ssh -L 8080:target:80 user@jumphost          # Local port forward
ssh -R 4444:localhost:22 user@remote         # Reverse tunnel
ssh-keygen -t ed25519 -C "label"             # Generate key pair
ssh-copy-id user@192.168.1.1                 # Copy public key to server
