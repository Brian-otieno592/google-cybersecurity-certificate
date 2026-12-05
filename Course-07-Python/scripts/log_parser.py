#!/usr/bin/env python3
"""
log_parser.py — Security Log Parser
Course 7: Automate Cybersecurity Tasks with Python
Google Cybersecurity Certificate

Usage:
    python3 log_parser.py /var/log/auth.log
    python3 log_parser.py /var/log/auth.log --threshold 5
    python3 log_parser.py /var/log/auth.log --output report.txt

What it does:
  - Parses Linux auth logs for failed SSH logins
  - Counts failures per source IP
  - Flags IPs that exceeded a configurable threshold
  - Detects IPs that failed many times AND later succeeded (brute-force win)
  - Outputs a summary report to stdout or a file
"""

import re
import sys
import argparse
import datetime
from collections import Counter
from pathlib import Path


# ── Compiled patterns ─────────────────────────────────────────────────────────
FAILED_PATTERN  = re.compile(r"Failed password for (\S+) from ([\d.]+) port (\d+)")
SUCCESS_PATTERN = re.compile(r"Accepted (?:password|publickey) for (\S+) from ([\d.]+)")


def parse_auth_log(log_path: str) -> dict:
    """Parse an auth log; return structured counts."""
    results = {
        "failed":          Counter(),   # {ip: count}
        "successful":      Counter(),   # {ip: count}
        "targeted_users":  Counter(),   # {username: count}
        "total_lines":     0,
        "failed_lines":    0,
        "success_lines":   0,
    }

    path = Path(log_path)
    if not path.exists():
        print(f"[ERROR] File not found: {log_path}", file=sys.stderr)
        sys.exit(1)

    try:
        with open(path, encoding="utf-8", errors="replace") as f:
            for line in f:
                results["total_lines"] += 1

                fail_m = FAILED_PATTERN.search(line)
                if fail_m:
                    username, ip, _port = fail_m.groups()
                    results["failed"][ip] += 1
                    results["targeted_users"][username] += 1
                    results["failed_lines"] += 1
                    continue

                succ_m = SUCCESS_PATTERN.search(line)
                if succ_m:
                    _user, ip = succ_m.groups()
                    results["successful"][ip] += 1
                    results["success_lines"] += 1

    except PermissionError:
        print(f"[ERROR] Permission denied: {log_path}", file=sys.stderr)
        sys.exit(1)

    return results


def identify_suspicious(results: dict, threshold: int) -> dict:
    """Flag IPs above threshold; identify possible successful brute-force."""
    over = {ip: c for ip, c in results["failed"].items() if c >= threshold}
    bf_success = {ip for ip in over if ip in results["successful"]}
    return {"over_threshold": over, "possible_successful_bf": bf_success}


def build_report(log_path: str, results: dict, suspicious: dict, threshold: int) -> str:
    """Format a human-readable security report."""
    now = datetime.datetime.now().strftime("%Y-%m-%d %H:%M:%S")
    sep = "=" * 60
    lines = [
        sep,
        "  SECURITY LOG ANALYSIS REPORT",
        sep,
        f"  Generated : {now}",
        f"  Log file  : {log_path}",
        f"  Threshold : {threshold} failures",
        sep,
        "",
        "── SUMMARY ──────────────────────────────────────────────",
        f"  Total log lines :  {results['total_lines']:,}",
        f"  Failed events   :  {results['failed_lines']:,}",
        f"  Success events  :  {results['success_lines']:,}",
        f"  Unique bad IPs  :  {len(results['failed'])}",
        "",
        "── TOP 10 ATTACKING IPs ──────────────────────────────────",
    ]

    for ip, count in results["failed"].most_common(10):
        flag = "  ⚠ POSSIBLE BREACH" if ip in suspicious["possible_successful_bf"] else ""
        lines.append(f"  {ip:<18} {count:>6} failures{flag}")

    lines += ["", "── TOP 10 TARGETED USERNAMES ─────────────────────────────"]
    for user, count in results["targeted_users"].most_common(10):
        lines.append(f"  {user:<22} {count:>6} attempts")

    lines += ["", f"── IPs EXCEEDING THRESHOLD ({threshold}) ────────────────────────"]
    if suspicious["over_threshold"]:
        for ip, count in sorted(suspicious["over_threshold"].items(),
                                key=lambda x: x[1], reverse=True):
            status = "COMPROMISED?" if ip in suspicious["possible_successful_bf"] else "BLOCK"
            lines.append(f"  [{status}] {ip:<18} {count} failures")
    else:
        lines.append(f"  No IPs exceeded {threshold} failures.")

    if suspicious["possible_successful_bf"]:
        lines += ["", "── ⚠ POSSIBLE SUCCESSFUL BRUTE FORCE ────────────────────",
                  "  These IPs failed many times AND then succeeded:"]
        for ip in suspicious["possible_successful_bf"]:
            lines.append(f"  INVESTIGATE IMMEDIATELY: {ip}")

    lines += ["", sep]
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(
        description="Parse Linux auth logs for failed-login patterns"
    )
    parser.add_argument("log_file", help="Path to auth log file")
    parser.add_argument("--threshold", type=int, default=10,
                        help="Failure count to flag an IP (default: 10)")
    parser.add_argument("--output", help="Write report to file (default: stdout)")
    args = parser.parse_args()

    results   = parse_auth_log(args.log_file)
    suspicious = identify_suspicious(results, args.threshold)
    report    = build_report(args.log_file, results, suspicious, args.threshold)

    if args.output:
        with open(args.output, "w") as f:
            f.write(report)
        print(f"[+] Report written to: {args.output}")
    else:
        print(report)


if __name__ == "__main__":
    main()
