# Wireshark Display Filters — Reference

## Basic Protocol Filters
```
http
https or ssl or tls
dns
tcp
udp
icmp
arp
ftp
ssh
smtp
pop
imap
dhcp or bootp
```

## IP Address Filters
```
ip.addr == 192.168.1.1          # Either direction
ip.src == 10.0.0.5              # Source only
ip.dst == 8.8.8.8               # Destination only
ip.addr != 192.168.1.1          # Exclude address
!(ip.addr == 192.168.1.1)       # Same as above
ip.addr == 192.168.1.0/24       # Entire subnet
```

## Port Filters
```
tcp.port == 80
tcp.srcport == 443
tcp.dstport == 8080
udp.port == 53
tcp.port == 80 || tcp.port == 443   # HTTP or HTTPS
```

## HTTP Analysis
```
http.request                             # All requests
http.response                            # All responses
http.request.method == "GET"
http.request.method == "POST"
http.response.code == 200
http.response.code == 404
http.response.code >= 400               # All 4xx and 5xx errors
http.host == "example.com"
http.request.uri contains "login"
http contains "password"                 # Credential hunting in cleartext HTTP
```

## DNS Analysis
```
dns
dns.qry.name == "malicious.com"
dns.qry.name contains "dga"
dns.resp.len > 512                       # Large DNS responses (possible exfil)
dns.flags.rcode == 3                     # NXDOMAIN (domain doesn't exist)
```

## TCP Flag Filters
```
tcp.flags.syn == 1 && tcp.flags.ack == 0   # SYN only (new connections)
tcp.flags.syn == 1 && tcp.flags.ack == 1   # SYN-ACK (server response)
tcp.flags.fin == 1                          # FIN packets (connection teardown)
tcp.flags.rst == 1                          # RST packets (aborted connections)
tcp.analysis.retransmission                 # Retransmissions
tcp.analysis.duplicate_ack                  # Duplicate ACKs
```

## TLS/SSL Analysis
```
tls.handshake                              # Handshake messages
tls.handshake.type == 1                    # ClientHello
tls.handshake.type == 2                    # ServerHello
tls.record.version < 0x0303               # TLS < 1.2 (insecure versions)
```

## ARP Analysis
```
arp
arp.opcode == 1                            # ARP request
arp.opcode == 2                            # ARP reply
arp.duplicate-address-detected             # Possible ARP poisoning indicator
```

## Security Investigation Filters
```
# Potential port scanning (many different destination ports from one source)
tcp.flags.syn == 1 && tcp.flags.ack == 0 && ip.src == <suspect_ip>

# ICMP flood
icmp && ip.src == <suspect_ip>

# Large data transfers (potential exfiltration)
tcp.len > 1000 && ip.dst == <external_ip>

# Cleartext credentials in HTTP POST
http.request.method == "POST" && http contains "password"

# FTP credentials (always cleartext)
ftp.request.command == "PASS"

# Telnet sessions (cleartext)
telnet

# LDAP queries
ldap
```

## Export / Follow Stream
Right-click any packet → **Follow → TCP Stream** to see the full conversation in ASCII.
File → Export → Specified Packets → to save a filtered subset.

## Column Tips
- Right-click column header → Column Preferences to add: Time (since previous), Delta Time, Destination Port
- Use **Statistics → Conversations** for top talkers summary
- Use **Statistics → Protocol Hierarchy** for traffic breakdown
- Use **Statistics → IO Graphs** to visualise traffic spikes
