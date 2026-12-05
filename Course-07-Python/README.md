# Course 7: Automate Cybersecurity Tasks with Python

**Status:** ✅ Complete


**Certificate** [view certificate](https://www.coursera.org/account/accomplishments/verify/1BAMUDS2651J?utm_source=link&utm_medium=certificate&utm_content=cert_image&utm_campaign=pdf_header_button&utm_product=course)


---

## 📁 Folder Contents

| Folder | What's Inside |
|--------|--------------|
| `notes/` | Python fundamentals, file I/O, regex, automation patterns, hashing, networking |
| `resources/` | Python docs, security libraries, automation guides, practice platforms |
| `screenshots/` | Script output, debugger sessions, IDE setup |
| `scripts/` | Four production-quality cybersecurity automation scripts |

---

## 🎯 Learning Objectives

- Write Python using core data types, control flow, and functions
- Read and process log files programmatically
- Use regular expressions to extract IoCs (IPs, hashes, CVEs, domains)
- Handle exceptions so scripts fail gracefully
- Build reusable functions for security tasks
- Automate: log analysis, file integrity checking, IoC extraction, password validation

---

## 🛠️ Scripts

| Script | What It Does | Run |
|--------|-------------|-----|
| `log_parser.py` | Parse auth logs, detect brute force, flag IPs above threshold | `python3 log_parser.py /var/log/auth.log` |
| `file_hash_checker.py` | SHA-256 baseline + verify file integrity | `python3 file_hash_checker.py baseline /etc baseline.json` |
| `regex_patterns.py` | Extract IPs, hashes, CVEs, domains, URLs from any text | `python3 regex_patterns.py logfile.txt --type all` |
| `password_analyzer.py` | Evaluate password strength with entropy + wordlist check | `python3 password_analyzer.py --wordlist rockyou.txt` |

---

## 📝 Notes

See [`notes/07-python-notes.md`](notes/07-python-notes.md) for the full breakdown covering:
data types, control flow, functions, string methods, file I/O, regex, exception handling,
standard library modules, script structure best practices, hashing, and network utilities.

---

## 💭 Reflection

Python makes the gap between "I see a problem in this log" and "I have a tool that solves it"
very small. The regex IoC extractor went from concept to working script in under an hour —
that's the value of scripting fluency for a security analyst.
