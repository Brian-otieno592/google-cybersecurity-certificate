#!/usr/bin/env python3
"""
password_analyzer.py — Password Strength Analyzer
Course 7: Automate Cybersecurity Tasks with Python
Google Cybersecurity Certificate

Usage:
    python3 password_analyzer.py
    python3 password_analyzer.py --wordlist /usr/share/wordlists/rockyou.txt
    echo "MyPassword1!" | python3 password_analyzer.py --stdin

Checks:
  - Length (12+ recommended)
  - Complexity (uppercase, lowercase, digit, special character)
  - Common wordlist hit
  - Keyboard walk / common pattern detection
  - Date-pattern detection
  - Shannon entropy estimate
"""

import re
import sys
import math
import argparse
import getpass


# ── Common bad patterns ───────────────────────────────────────────────────────
COMMON_PATTERNS = [
    "qwerty", "asdfgh", "zxcvbn", "password", "admin", "letmein",
    "welcome", "monkey", "dragon", "master", "123456", "654321",
    "111111", "000000", "abc123", "iloveyou", "sunshine", "shadow",
    "football", "baseball", "superman", "batman", "trustno1",
]


def entropy_bits(password: str) -> float:
    """Estimate search-space entropy based on detected character classes."""
    pool = 0
    if re.search(r"[a-z]", password): pool += 26
    if re.search(r"[A-Z]", password): pool += 26
    if re.search(r"\d",    password): pool += 10
    if re.search(r"[!@#$%^&*()\[\]{},.?\":;'\\|/<>_=+\-]", password): pool += 32
    return len(password) * math.log2(pool) if pool else 0.0


def evaluate(password: str, wordlist_path: str = None) -> dict:
    """Full strength evaluation; returns structured result dict."""
    issues   = []
    warnings = []
    score    = 0

    # Length
    n = len(password)
    if   n < 8:  issues.append("Too short — minimum 8 characters required")
    elif n < 12: warnings.append("Short — 12+ characters strongly recommended"); score += 10
    elif n < 16: score += 20
    else:        score += 30

    # Complexity
    for pattern, label, pts in [
        (r"[A-Z]", "uppercase letter",   10),
        (r"[a-z]", "lowercase letter",   10),
        (r"\d",    "digit",              10),
        (r"[!@#$%^&*()\[\]{},.?\":;'\\|/<>_=+\-]", "special character", 20),
    ]:
        if re.search(pattern, password): score += pts
        else:                            issues.append(f"Missing {label}")

    # Common pattern check
    lower = password.lower()
    for pat in COMMON_PATTERNS:
        if pat in lower:
            warnings.append(f"Contains common sequence: '{pat}'")
            score = max(0, score - 20)
            break

    # Repeated characters
    if re.search(r"(.)\1{2,}", password):
        warnings.append("3+ identical consecutive characters detected")
        score = max(0, score - 10)

    # Date-like (year)
    if re.search(r"(?:19|20)\d{2}", password):
        warnings.append("Looks like it contains a year — avoid personal dates")
        score = max(0, score - 5)

    # Wordlist check
    if wordlist_path:
        try:
            with open(wordlist_path, encoding="latin-1") as f:
                for line in f:
                    if line.strip().lower() == password.lower():
                        issues.append("Found in common wordlist — change immediately")
                        score = 0
                        break
        except (FileNotFoundError, PermissionError) as e:
            warnings.append(f"Could not check wordlist: {e}")

    score  = max(0, min(100, score))
    entropy = entropy_bits(password)

    if   issues:    rating = "Weak"
    elif score < 50: rating = "Fair"
    elif score < 75: rating = "Good"
    else:            rating = "Strong"

    return {
        "length":       n,
        "entropy_bits": round(entropy, 1),
        "score":        score,
        "rating":       rating,
        "issues":       issues,
        "warnings":     warnings,
    }


def display(result: dict) -> None:
    bar  = "█" * (result["score"] // 5) + "░" * (20 - result["score"] // 5)
    sep  = "=" * 52
    print(f"\n{sep}")
    print(f"  Password Strength  :  {result['rating']}")
    print(f"  Score              :  [{bar}] {result['score']}/100")
    print(f"  Length             :  {result['length']} characters")
    print(f"  Entropy (est.)     :  {result['entropy_bits']} bits")
    print(sep)

    if result["issues"]:
        print("\n  ✗ Issues (must fix):")
        for i in result["issues"]:
            print(f"    · {i}")
    if result["warnings"]:
        print("\n  ⚠ Warnings:")
        for w in result["warnings"]:
            print(f"    · {w}")
    if not result["issues"] and not result["warnings"]:
        print("\n  ✓ No issues detected.")
    print()


def main():
    parser = argparse.ArgumentParser(description="Evaluate password strength")
    parser.add_argument("--wordlist", help="Path to wordlist (e.g. rockyou.txt)")
    parser.add_argument("--stdin", action="store_true", help="Read password from stdin")
    args = parser.parse_args()

    if args.stdin:
        password = sys.stdin.readline().strip()
    else:
        password = getpass.getpass("Enter password to analyse: ")

    if not password:
        print("[ERROR] Empty password.")
        sys.exit(1)

    result = evaluate(password, args.wordlist)
    display(result)
    sys.exit(0 if result["rating"] in ("Good", "Strong") else 1)


if __name__ == "__main__":
    main()
