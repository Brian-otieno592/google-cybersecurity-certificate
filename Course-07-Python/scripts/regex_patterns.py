#!/usr/bin/env python3
"""
regex_patterns.py — IoC Extractor
Course 7: Automate Cybersecurity Tasks with Python
Google Cybersecurity Certificate

Usage:
    python3 regex_patterns.py /var/log/auth.log
    python3 regex_patterns.py logfile.txt --type ip
    python3 regex_patterns.py logfile.txt --type all --output iocs.json
    cat access.log | python3 regex_patterns.py -

Extracts from text: IPv4, IPv6, domains, URLs, emails, MD5, SHA1, SHA256, CVEs,
                    Windows paths, Unix paths, registry keys
"""

import re
import sys
import json
import argparse
from pathlib import Path


# ── Compiled IoC patterns ─────────────────────────────────────────────────────
PATTERNS: dict[str, re.Pattern] = {
    "ip": re.compile(
        r"\b(?:(?:25[0-5]|2[0-4]\d|1?\d{1,2})\.){3}"
        r"(?:25[0-5]|2[0-4]\d|1?\d{1,2})\b"
    ),
    "ipv6": re.compile(
        r"\b(?:[0-9a-fA-F]{1,4}:){7}[0-9a-fA-F]{1,4}\b"
    ),
    "domain": re.compile(
        r"\b(?:[a-zA-Z0-9](?:[a-zA-Z0-9\-]{0,61}[a-zA-Z0-9])?\.)"
        r"+(?:com|net|org|edu|gov|io|co|uk|de|ru|cn|tk|top|xyz|info|biz)\b",
        re.IGNORECASE,
    ),
    "url": re.compile(
        r"https?://[a-zA-Z0-9\-._~:/?#\[\]@!$&'()*+,;=%]+"
    ),
    "email": re.compile(
        r"[a-zA-Z0-9._%+\-]+@[a-zA-Z0-9.\-]+\.[a-zA-Z]{2,}"
    ),
    "md5":    re.compile(r"\b[a-fA-F0-9]{32}\b"),
    "sha1":   re.compile(r"\b[a-fA-F0-9]{40}\b"),
    "sha256": re.compile(r"\b[a-fA-F0-9]{64}\b"),
    "cve":    re.compile(r"CVE-\d{4}-\d{4,}", re.IGNORECASE),
    "windows_path": re.compile(
        r"[A-Za-z]:\\(?:[^<>:\"\\|?*\n\r]+\\)*[^<>:\"\\|?*\n\r]*"
    ),
    "registry_key": re.compile(
        r"(?:HKLM|HKCU|HKCR|HKU|HKCC)\\[a-zA-Z0-9\\_ \-]+"
    ),
}


def extract_iocs(text: str, ioc_types: list) -> dict:
    """Extract all requested IoC types from text; return {type: sorted_unique_list}."""
    results = {}
    for t in ioc_types:
        if t not in PATTERNS:
            continue
        matches = PATTERNS[t].findall(text)
        flat = [m[0] if isinstance(m, tuple) else m for m in matches]
        results[t] = sorted(set(flat))
    return results


def read_input(source: str) -> str:
    """Read from a file path or stdin (use '-' for stdin)."""
    if source == "-":
        return sys.stdin.read()
    path = Path(source)
    if not path.exists():
        print(f"[ERROR] File not found: {source}", file=sys.stderr)
        sys.exit(1)
    return path.read_text(errors="replace")


def main():
    parser = argparse.ArgumentParser(description="Extract IoCs from log files using regex")
    parser.add_argument("input", help="Log file path, or - for stdin")
    parser.add_argument(
        "--type",
        choices=list(PATTERNS.keys()) + ["all"],
        default="all",
        help="IoC type to extract (default: all)",
    )
    parser.add_argument("--output", help="Write JSON results to file")
    args = parser.parse_args()

    text  = read_input(args.input)
    types = list(PATTERNS.keys()) if args.type == "all" else [args.type]
    iocs  = extract_iocs(text, types)
    total = sum(len(v) for v in iocs.values())

    if args.output:
        with open(args.output, "w") as f:
            json.dump(iocs, f, indent=2)
        print(f"[+] {total} unique IoCs written to: {args.output}")
    else:
        for ioc_type, values in iocs.items():
            if values:
                print(f"\n── {ioc_type.upper()} ({len(values)}) {'─' * 40}")
                for v in values:
                    print(f"  {v}")
        print(f"\n[+] Total unique IoCs found: {total}")


if __name__ == "__main__":
    main()
