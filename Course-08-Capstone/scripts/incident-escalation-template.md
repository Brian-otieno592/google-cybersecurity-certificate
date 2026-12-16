# Incident Escalation and Stakeholder Communication Templates

Use alongside `notes/08-prepare-for-cybersecurity-jobs-notes.md`. Replace bracketed fields. Sanitize PII and secrets before sharing outside the security team.

---

## Part A — Escalation Decision Checklist

Answer Yes / No.

| # | Question | Y / N |
|---|----------|:-----:|
| 1 | Is a privileged, admin, or service account involved? | |
| 2 | Is sensitive data (PII, health, card, credentials, source code) involved? | |
| 3 | Is there evidence of lateral movement or persistence? | |
| 4 | Is a critical or production system affected? | |
| 5 | Is there ransomware or destructive activity? | |
| 6 | Could a regulatory or contractual notification clock apply? | |
| 7 | Is this outside my playbook or authority? | |
| 8 | Can I rule out serious impact? (If **No**, answer Yes here) | |

**Any Yes → escalate.** Record the reason in the ticket.

---

## Part B — Escalation Message

```
Subject: [Severity] [Incident type] — [one-line summary] — Ticket [ID]

BOTTOM LINE
[One or two sentences: what happened and what I need from you.]

WHAT / WHEN / WHERE
- First seen: [YYYY-MM-DD HH:MM UTC]
- Detection source: [SIEM alert / user report / IDS signature]
- Affected: [hosts, accounts, systems]

EVIDENCE
- [Log excerpt, alert ID, hash, IP, domain — sanitized]

ACTIONS TAKEN
- [HH:MM UTC] [action]

ASSESSMENT
- Confirmed: [facts]
- Assumed: [assumptions]
- Unknown: [open questions]

REQUEST
- [Decision / approval / additional analyst / containment authority]

NEXT UPDATE: [HH:MM UTC]
CONTACT: [name, channel]
```

### Filled example
```
Subject: [High] Account compromise — svc-backup — Ticket INC-0412

BOTTOM LINE
Service account svc-backup logged in after 212 failed attempts from one external IP.
Requesting Tier 2 review of the account's last 24 hours of activity.

WHAT / WHEN / WHERE
- First seen: 2025-03-04 14:05 UTC
- Detection source: SIEM rule "Failed-then-successful VPN login"
- Affected: svc-backup; VPN gateway vpn-01

EVIDENCE
- 212 failed logins from 203.0.113.50 between 13:40–14:04 UTC; success at 14:05 UTC

ACTIONS TAKEN
- 14:20 UTC account disabled; 14:22 UTC source IP blocked at perimeter

ASSESSMENT
- Confirmed: successful login from external IP after failures
- Assumed: credential guessing or stuffing
- Unknown: whether any data was accessed

REQUEST
- Tier 2 log review for post-login activity; decision on credential rotation for related accounts

NEXT UPDATE: 15:00 UTC
CONTACT: [analyst name], #soc-incidents
```

---

## Part C — Stakeholder Status Update

```
[Incident ID] Status Update #[n] — [HH:MM UTC]

STATUS: [Investigating / Contained / Eradicating / Recovering / Closed]
IMPACT: [who or what is affected, in plain language]
CONFIRMED: [facts only]
IN PROGRESS: [what the team is doing]
DECISIONS NEEDED: [from whom, by when]
NEXT UPDATE: [HH:MM UTC]
SENSITIVITY: [TLP:AMBER / internal only]
```

---

## Part D — Closing Summary

```
Incident: [ID, title]            Severity: [level]
Duration: [start] – [end]        Owner: [name]

Summary: [3–4 sentences]
Root cause: [what allowed it]
Impact: [systems, data, users, business]
Response: [key actions with timestamps]
Lessons learned: [what worked, what did not]
Follow-up actions: [action — owner — due date]
```
