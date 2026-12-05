#!/usr/bin/env python3
"""
file_hash_checker.py — File Integrity Checker
Course 7: Automate Cybersecurity Tasks with Python
Google Cybersecurity Certificate

Usage:
    # Hash a single file
    python3 file_hash_checker.py hash /path/to/file

    # Create a baseline snapshot
    python3 file_hash_checker.py baseline /etc /tmp/etc_baseline.json

    # Verify directory against a saved baseline
    python3 file_hash_checker.py verify /etc /tmp/etc_baseline.json

What it does:
  - Computes SHA-256 hashes for every file in a directory tree
  - Saves a JSON baseline for future comparison
  - On verify: reports modified, added, and removed files
"""

import os
import sys
import json
import hashlib
import argparse
import datetime
from pathlib import Path


def sha256_file(filepath: str) -> str:
    """Compute SHA-256 of a file in 64 KB chunks (handles large files safely)."""
    h = hashlib.sha256()
    try:
        with open(filepath, "rb") as f:
            for chunk in iter(lambda: f.read(65536), b""):
                h.update(chunk)
        return h.hexdigest()
    except (PermissionError, OSError):
        return "UNREADABLE"


def build_baseline(directory: str) -> dict:
    """Walk directory recursively; return {relative_path: sha256}."""
    baseline = {}
    base = Path(directory)
    for path in sorted(base.rglob("*")):
        if path.is_file():
            rel = str(path.relative_to(base))
            baseline[rel] = sha256_file(str(path))
    return baseline


def verify_baseline(directory: str, baseline: dict) -> dict:
    """Diff current state against saved baseline."""
    current   = build_baseline(directory)
    all_paths = set(baseline) | set(current)
    report    = {"modified": [], "added": [], "removed": [], "unchanged": 0}

    for path in sorted(all_paths):
        old = baseline.get(path)
        new = current.get(path)
        if   old is None:              report["added"].append(path)
        elif new is None:              report["removed"].append(path)
        elif old != new:               report["modified"].append({"path": path, "old": old, "new": new})
        else:                          report["unchanged"] += 1

    return report


def cmd_hash(args):
    if not os.path.isfile(args.file):
        print(f"[ERROR] Not a file: {args.file}")
        sys.exit(1)
    digest = sha256_file(args.file)
    print(f"SHA-256: {digest}")
    print(f"File   : {args.file}")


def cmd_baseline(args):
    if not os.path.isdir(args.directory):
        print(f"[ERROR] Not a directory: {args.directory}")
        sys.exit(1)
    print(f"[*] Building baseline for: {args.directory}")
    hashes = build_baseline(args.directory)
    data = {
        "created":    datetime.datetime.now().isoformat(),
        "directory":  os.path.abspath(args.directory),
        "file_count": len(hashes),
        "hashes":     hashes,
    }
    with open(args.output, "w") as f:
        json.dump(data, f, indent=2)
    print(f"[+] Baseline created : {args.output}")
    print(f"[+] Files hashed     : {len(hashes)}")


def cmd_verify(args):
    if not os.path.isfile(args.baseline):
        print(f"[ERROR] Baseline file not found: {args.baseline}")
        sys.exit(1)

    with open(args.baseline) as f:
        data = json.load(f)
    baseline = data["hashes"]
    created  = data.get("created", "unknown")

    print(f"[*] Verifying : {args.directory}")
    print(f"[*] Baseline  : {args.baseline}  (created {created})")
    changes = verify_baseline(args.directory, baseline)
    total   = len(changes["modified"]) + len(changes["added"]) + len(changes["removed"])

    sep = "=" * 55
    print(f"\n{sep}")
    print("  FILE INTEGRITY CHECK RESULTS")
    print(sep)
    print(f"  Unchanged : {changes['unchanged']}")
    print(f"  Modified  : {len(changes['modified'])}  {'⚠ ALERT'      if changes['modified'] else ''}")
    print(f"  Added     : {len(changes['added'])}  {'⚠ INVESTIGATE' if changes['added']    else ''}")
    print(f"  Removed   : {len(changes['removed'])}  {'⚠ INVESTIGATE' if changes['removed'] else ''}")
    print(sep)

    if changes["modified"]:
        print("\n── MODIFIED (tamper indicator) ──────────────────────")
        for item in changes["modified"]:
            print(f"  {item['path']}")
            print(f"    was: {item['old']}")
            print(f"    now: {item['new']}")

    if changes["added"]:
        print("\n── ADDED (investigate) ──────────────────────────────")
        for path in changes["added"]:
            print(f"  + {path}")

    if changes["removed"]:
        print("\n── REMOVED (investigate) ────────────────────────────")
        for path in changes["removed"]:
            print(f"  - {path}")

    if total == 0:
        print("\n[✓] No changes detected. Integrity verified.")
    else:
        print(f"\n[!] {total} change(s) detected. Investigate.")
        sys.exit(1)


def main():
    parser = argparse.ArgumentParser(description="SHA-256 file integrity checker")
    sub = parser.add_subparsers(dest="command", required=True)

    p_hash = sub.add_parser("hash", help="Hash a single file")
    p_hash.add_argument("file")

    p_base = sub.add_parser("baseline", help="Create a hash baseline for a directory")
    p_base.add_argument("directory")
    p_base.add_argument("output", help="Output JSON file")

    p_ver = sub.add_parser("verify", help="Verify directory against a saved baseline")
    p_ver.add_argument("directory")
    p_ver.add_argument("baseline", help="Baseline JSON file")

    args = parser.parse_args()
    {"hash": cmd_hash, "baseline": cmd_baseline, "verify": cmd_verify}[args.command](args)


if __name__ == "__main__":
    main()
