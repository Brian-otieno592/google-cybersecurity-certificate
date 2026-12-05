# Security Audit Checklist Template

## Organisation: ___________________
## Audit Date: ___________________
## Auditor: ___________________
## Scope: ___________________

---

## 1. Access Control

- [ ] MFA enforced for all privileged accounts
- [ ] MFA enforced for all remote access (VPN, cloud console)
- [ ] Shared/generic accounts eliminated or documented
- [ ] Privileged Access Management (PAM) tool in use
- [ ] Access reviewed quarterly (user access reviews)
- [ ] Terminated employees de-provisioned within 24 hours
- [ ] Principle of least privilege applied — no over-permissioning
- [ ] Default credentials changed on all systems and devices

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## 2. Network Security

- [ ] Firewall rules documented and reviewed annually
- [ ] Unnecessary ports and services disabled
- [ ] Network segmentation in place (DMZ, VLANs)
- [ ] Wireless networks use WPA3 or WPA2-Enterprise
- [ ] Guest Wi-Fi isolated from corporate network
- [ ] Intrusion Detection / Prevention System (IDS/IPS) deployed
- [ ] Vulnerability scans run monthly or more frequently
- [ ] Remote access via VPN only (no open RDP to internet)

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## 3. Patch Management

- [ ] Patch policy documented (critical: <24-72h; high: <30 days)
- [ ] All OS patches current
- [ ] All third-party software patches current
- [ ] Firmware up to date on network devices
- [ ] End-of-life systems inventoried and compensating controls applied
- [ ] Patch compliance reported monthly

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## 4. Data Protection

- [ ] Sensitive data classified and inventoried
- [ ] Data at rest encrypted (AES-256 minimum)
- [ ] Data in transit encrypted (TLS 1.2+ minimum)
- [ ] DLP solution in place for sensitive data categories
- [ ] Data retention policy defined and enforced
- [ ] Backup encryption enabled
- [ ] Backup restoration tested (at least annually)

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## 5. Logging & Monitoring

- [ ] Centralised logging in place (SIEM)
- [ ] Log retention meets compliance requirements (12 months minimum)
- [ ] Logs include: authentication events, privilege escalation, network connections, file access
- [ ] Alerts configured for critical events (failed logins, mass file access, AV detections)
- [ ] Log integrity protection (write-once or signed)
- [ ] 24/7 monitoring capability (SOC or MDR)

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## 6. Incident Response

- [ ] IR plan documented and approved
- [ ] IR plan tested (tabletop exercise ≥ annually)
- [ ] Playbooks for top 5 incident types
- [ ] IR team roles and contacts current
- [ ] Breach notification obligations understood (GDPR 72h, state laws)
- [ ] Evidence preservation procedures documented
- [ ] Cyber insurance in place

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## 7. Physical Security

- [ ] Server rooms and data centres access-controlled
- [ ] Access logs reviewed regularly
- [ ] Clean desk policy enforced
- [ ] Visitor logs maintained
- [ ] CCTV operational and recordings retained
- [ ] Tailgating controls in place (mantrap, awareness training)
- [ ] Secure disposal of hardware and media (shredding, degaussing)

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## 8. Security Awareness

- [ ] Annual security awareness training mandatory for all staff
- [ ] Phishing simulations run quarterly
- [ ] Training completion tracked and reported
- [ ] New hire security onboarding in place
- [ ] Acceptable Use Policy (AUP) signed by all employees

**Finding:** ___________________  
**Risk Rating:** Critical / High / Medium / Low  
**Recommendation:** ___________________

---

## Summary Table

| Control Area | Rating | Priority |
|-------------|--------|----------|
| Access Control | | |
| Network Security | | |
| Patch Management | | |
| Data Protection | | |
| Logging & Monitoring | | |
| Incident Response | | |
| Physical Security | | |
| Security Awareness | | |

**Overall Risk Rating:** ___________________  
**Signed:** ___________________  
**Date:** ___________________
