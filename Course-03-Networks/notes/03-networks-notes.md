# Course 3 — Networks and Network Security: Complete Notes

---

## 1. The OSI Model (7 Layers)

The **Open Systems Interconnection (OSI)** model is a conceptual framework that standardises
how different network systems communicate. It is primarily a troubleshooting and educational tool.

```
Layer 7 — Application    ← User-facing: HTTP, HTTPS, FTP, DNS, SMTP
Layer 6 — Presentation   ← Encoding, encryption, compression: SSL/TLS, JPEG, ASCII
Layer 5 — Session        ← Session management: NetBIOS, RPC, PPTP
Layer 4 — Transport      ← End-to-end communication: TCP, UDP
Layer 3 — Network        ← Logical addressing, routing: IP, ICMP, OSPF, BGP
Layer 2 — Data Link      ← Physical addressing, error detection: Ethernet, MAC, ARP, 802.11
Layer 1 — Physical       ← Bits over wire: cables, hubs, NICs, radio waves
```

**Mnemonic:** "Please Do Not Throw Sausage Pizza Away" (bottom to top)  
**Attacks by layer:**
- L7: SQL injection, XSS, DNS poisoning
- L4: SYN floods, session hijacking
- L3: IP spoofing, route manipulation
- L2: ARP poisoning, MAC flooding
- L1: Physical tapping, cable cutting

---

## 2. The TCP/IP Model (4 Layers)

The **practical** model used by the internet. Maps directly to real protocols.

| TCP/IP Layer | OSI Equivalent | Protocols |
|-------------|----------------|-----------|
| Application | L5–L7 | HTTP, HTTPS, DNS, SMTP, FTP, SSH, DHCP |
| Transport | L4 | TCP, UDP |
| Internet | L3 | IP, ICMP, ARP |
| Network Access | L1–L2 | Ethernet, Wi-Fi (802.11), MAC |

---

## 3. Core Network Protocols

### Transport Layer Protocols
| Protocol | Type | Port | Use | Key Feature |
|----------|------|------|-----|-------------|
| TCP | Connection-oriented | — | Reliable data transfer | 3-way handshake, retransmission |
| UDP | Connectionless | — | Fast, low-latency | No guarantee of delivery |

**TCP 3-Way Handshake:**
```
Client ──SYN──────────────▶ Server
Client ◀──SYN-ACK───────── Server
Client ──ACK──────────────▶ Server
       [Connection established]
```

### Application Layer Protocols
| Protocol | Port (TCP unless noted) | Purpose | Security Version |
|----------|------------------------|---------|-----------------|
| HTTP | 80 | Web traffic (plaintext) | HTTPS (443) |
| HTTPS | 443 | Web traffic (TLS encrypted) | — |
| DNS | 53 (UDP/TCP) | Domain name resolution | DNS over HTTPS (DoH), DNSSEC |
| DHCP | 67/68 (UDP) | Dynamic IP assignment | — |
| SSH | 22 | Encrypted remote shell | — |
| FTP | 20/21 | File transfer (plaintext) | SFTP (22), FTPS (990) |
| SMTP | 25 | Email sending | SMTPS (465/587) |
| IMAP | 143 | Email retrieval | IMAPS (993) |
| POP3 | 110 | Email retrieval (download) | POP3S (995) |
| SNMP | 161 (UDP) | Network device management | SNMPv3 (encrypted) |
| NTP | 123 (UDP) | Time synchronisation | — |
| Telnet | 23 | Remote shell (plaintext) | Replaced by SSH |
| RDP | 3389 | Windows remote desktop | Use VPN + MFA |
| LDAP | 389 | Directory services | LDAPS (636) |

### Network Layer Protocols
| Protocol | Purpose |
|----------|---------|
| IP (IPv4/IPv6) | Logical addressing and routing |
| ICMP | Error reporting, diagnostics (ping, traceroute) |
| ARP | Resolves IP → MAC address (operates at L2/L3 boundary) |
| OSPF | Link-state routing within an autonomous system |
| BGP | Path-vector routing between autonomous systems (internet backbone) |

---

## 4. IP Addressing

### IPv4
- 32-bit address: `192.168.1.100`
- Private ranges (RFC 1918): 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16
- Loopback: 127.0.0.1

### Subnetting Quick Reference
| CIDR | Subnet Mask | Usable Hosts |
|------|------------|-------------|
| /24 | 255.255.255.0 | 254 |
| /25 | 255.255.255.128 | 126 |
| /26 | 255.255.255.192 | 62 |
| /27 | 255.255.255.224 | 30 |
| /28 | 255.255.255.240 | 14 |
| /30 | 255.255.255.252 | 2 |

### IPv6
- 128-bit: `2001:0db8:85a3::8a2e:0370:7334`
- No NAT needed; every device gets a globally unique address
- Loopback: ::1

---

## 5. Network Devices

| Device | Layer | Function |
|--------|-------|---------|
| Hub | L1 | Broadcasts to all ports — legacy, avoid |
| Switch | L2 | Forwards based on MAC address table |
| Router | L3 | Forwards based on IP routing table, connects networks |
| Firewall | L3–L7 | Filters traffic based on rules |
| Load Balancer | L4/L7 | Distributes traffic across servers |
| Proxy Server | L7 | Intermediary between client and internet |
| IDS/IPS | L3–L7 | Detects/blocks malicious traffic |
| WAF | L7 | Web application firewall — filters HTTP/HTTPS |

---

## 6. Firewalls

### Stateless Firewall
- Inspects individual packets in isolation against ACL rules
- Fast, simple; no context of connection state
- Easier to bypass with fragmented packets

### Stateful Firewall
- Tracks connection state (SYN, SYN-ACK, ESTABLISHED, FIN)
- Only allows return traffic for established connections
- Much more effective than stateless
- Used as default in modern networks

### Next-Generation Firewall (NGFW)
- Deep Packet Inspection (DPI) — inspects payload, not just headers
- Application awareness — can identify apps regardless of port
- Integrated IPS, SSL inspection, user-identity based rules
- Examples: Palo Alto, Fortinet, Check Point, Cisco Firepower

### Cloud Firewalls
- AWS Security Groups (stateful, instance-level)
- AWS Network ACLs (stateless, subnet-level)
- Azure NSGs
- GCP VPC Firewall Rules

---

## 7. VPNs (Virtual Private Networks)

Creates an encrypted tunnel over a public network.

### VPN Protocols
| Protocol | Encryption | Speed | Security | Notes |
|----------|-----------|-------|----------|-------|
| OpenVPN | AES-256 | Medium | High | Open-source, very trusted |
| WireGuard | ChaCha20 | Fast | High | Modern, minimal codebase |
| IPSec/IKEv2 | AES-256 | Fast | High | Mobile-friendly |
| L2TP/IPSec | AES-256 | Medium | Medium | Older, being deprecated |
| PPTP | MPPE-128 | Fast | Low | Broken — do not use |

### VPN Types
- **Remote Access VPN** — user to network (employees working remotely)
- **Site-to-Site VPN** — network to network (office branches)
- **Split Tunneling** — only corporate traffic goes through VPN (security risk)
- **Full Tunneling** — all traffic through VPN (more secure)

---

## 8. Network Attacks

### Passive Attacks (eavesdropping, no modification)
| Attack | Description | Defence |
|--------|-------------|---------|
| Packet Sniffing | Capturing network traffic with Wireshark/tcpdump | Encryption (TLS, SSH, VPN) |
| Traffic Analysis | Inferring info from metadata even if encrypted | VPN, padding |

### Active Attacks (modify, inject, disrupt)
| Attack | Description | Defence |
|--------|-------------|---------|
| **IP Spoofing** | Faking source IP address | Ingress/egress filtering, BCP38 |
| **ARP Poisoning** | Poisoning ARP cache to redirect traffic (MITM) | Dynamic ARP Inspection (DAI), encryption |
| **DNS Spoofing** | Returning false DNS records | DNSSEC, DNS over HTTPS |
| **MITM** | Intercepting and potentially altering traffic | TLS, certificate pinning, VPN |
| **SYN Flood** | Sending many SYN packets without completing handshake | SYN cookies, rate limiting |
| **DDoS** | Overwhelming target with traffic from many sources | CDN scrubbing, rate limiting, anycast |
| **Smurf Attack** | ICMP broadcast amplification | Block directed broadcasts |
| **Evil Twin AP** | Rogue Wi-Fi that mimics legitimate AP | 802.1X/WPA-Enterprise, certificate validation |
| **Deauth Attack** | 802.11 deauthentication flood | WPA3 (Management Frame Protection) |

---

## 9. Network Hardening

### Firewall Best Practices
- Default-deny: block all, allow only what's needed
- Review and prune rules at least annually
- Separate trust zones: internet, DMZ, internal, management
- Block RFC 1918 inbound from internet (ingress filtering)
- Block your own IP space outbound spoofed (egress filtering — BCP38)

### Wireless Security
| Standard | Security | Recommendation |
|----------|----------|----------------|
| WEP | Broken in minutes | Never use |
| WPA | Broken | Never use |
| WPA2-Personal | TKIP: broken; AES: OK | Acceptable for home |
| WPA2-Enterprise | 802.1X/RADIUS | Use in corporate |
| WPA3 | SAE, forward secrecy | Use wherever possible |

### Network Segmentation
- Separate IoT devices from corporate network
- PCI-DSS requires cardholder data environment (CDE) isolation
- VLANs reduce broadcast domain size and limit lateral movement
- Micro-segmentation (SDN) — control at individual workload level

### DNS Security
- Use internal resolvers, not public 8.8.8.8 (or at least monitor)
- Enable DNSSEC validation
- Configure DNS Response Policy Zones (RPZ) to block malicious domains
- Monitor for DNS tunnelling (long queries, high entropy names)

---

## 10. Wireshark Basics

### Key Display Filters
```wireshark
# Protocol filters
http
https
dns
tcp
udp
icmp
arp

# IP address filters
ip.addr == 192.168.1.1
ip.src == 10.0.0.5
ip.dst == 8.8.8.8

# Port filters
tcp.port == 80
tcp.dstport == 443

# Content filters
http.request.method == "POST"
http contains "password"
dns.qry.name contains "malicious"

# Combination
ip.addr == 192.168.1.1 && tcp.port == 80

# TCP SYN packets only (SYN flag set, ACK not set)
tcp.flags.syn == 1 && tcp.flags.ack == 0
```

---

## 11. tcpdump Basics

See `scripts/tcpdump-reference.sh` for the full command reference.

**Key concepts:**
- `-i <interface>` — specify interface (eth0, wlan0, any)
- `-w <file.pcap>` — write to pcap file
- `-r <file.pcap>` — read from pcap file
- `-n` — don't resolve hostnames (faster, more accurate)
- `-v / -vv / -vvv` — verbosity levels
- `BPF filters` — Berkeley Packet Filter syntax for inline filtering

---

## 12. Key Vocabulary

| Term | Definition |
|------|-----------|
| Bandwidth | Maximum data transfer rate of a network |
| Latency | Time for a packet to travel from source to destination |
| Packet | Unit of data transmitted on a network |
| Frame | L2 data unit (includes MAC addresses) |
| Encapsulation | Each layer wraps data with its own header |
| NAT | Network Address Translation — maps private to public IPs |
| DMZ | Demilitarised Zone — semi-trusted network segment hosting public services |
| ACL | Access Control List — firewall rules ordered by priority |
| BGP | Border Gateway Protocol — routes between autonomous systems |
| Zero Trust | No implicit trust based on network location — verify every access |
