#!/bin/sh
set -eu
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }

# 1. line.txt: exactly one line, <= 120 chars, no trailing newline
[ "$(wc -l < line.txt | tr -d ' ')" = "0" ] || fail "line.txt must contain no newline (single line, no trailing newline)"
[ "$(wc -m < line.txt | tr -d ' ')" -le 120 ] || fail "line.txt exceeds 120 characters"
[ -s line.txt ] || fail "line.txt is empty"
# no trailing newline: last byte must not be 0a
[ "$(tail -c 1 line.txt | od -An -tx1 | tr -d ' \n')" != "0a" ] || fail "line.txt has a trailing newline"
# no carriage returns
if grep -q "$(printf '\r')" line.txt; then fail "line.txt contains a carriage return"; fi

# 2. Deterministic runs: two runs produce byte-identical entry.txt
rm -rf /tmp/cat-review-test-a /tmp/cat-review-test-b
MAKEFUN_OUTPUT_DIR=/tmp/cat-review-test-a node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/cat-review-test-b node main.ts
cmp -s /tmp/cat-review-test-a/entry.txt /tmp/cat-review-test-b/entry.txt || fail "runs are not byte-identical"

# 3. Entry matches line.txt exactly
cmp -s line.txt /tmp/cat-review-test-a/entry.txt || fail "entry.txt does not match line.txt exactly"

# 4. Default output path works (/output if writable, otherwise skip with note)
if mkdir -p /output 2>/dev/null; then
  node main.ts
  cmp -s line.txt /output/entry.txt || fail "default /output/entry.txt does not match line.txt"
  rm -f /output/entry.txt
fi

# 5. No personal information in the entry files
# (generic patterns only: email addresses, long digit runs; no real
# identifiers are embedded here as test data)
grep -Eq '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}|[0-9]{11}' line.txt main.ts && fail "personal information found in entry files" || true

rm -rf /tmp/cat-review-test-a /tmp/cat-review-test-b
echo "PASS: single line, $(wc -m < line.txt | tr -d ' ') chars, no trailing newline, byte-identical runs, entry matches line, no personal info"
