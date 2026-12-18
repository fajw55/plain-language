#!/usr/bin/env bash
# Checks the mechanical rules of both skills. Exit 0 when all pass.
cd "$(dirname "$0")" || exit 1
export LC_ALL=en_US.UTF-8
pw=skills/plain-writing/SKILL.md
er=skills/easy-reading/SKILL.md

fail() { echo "FAIL: $1"; exit 1; }

for s in "$pw" "$er"; do
  [ -f "$s" ] || fail "1 $s missing"
  n=$(basename "$(dirname "$s")")
  grep -qx "name: $n" "$s" || fail "1 frontmatter name in $s"
  grep -q 'disable-model-invocation' "$s" && fail "3 disable-model-invocation in $s"
  [ "$(wc -l < "$s")" -le 60 ] || fail "4 more than 60 lines in $s"
done
grep -q '^description:.*all writing' "$pw" || fail "2 plain-writing description says all writing"
grep -q '^description:.*chat repl' "$er" || fail "2 easy-reading description says chat replies"
# plain-writing has no em dash at all; the copy marker lives in easy-reading.
grep -q '—' "$pw" && fail "5 em dash in $pw"
for f in "$er" README.md; do
  grep -oE '—+' "$f" | grep -vqx '————' && fail "5 stray em dash in $f"
done
for f in "$pw" "$er" README.md; do
  grep -q '^>' "$f" && fail "6 quote bar in $f"
done
grep -q 2f87c85 README.md && grep -q 5a9244e README.md || fail "7 README source versions"
grep -q 'Copyright (c) 2026 Lauren Tan' NOTICE.md 2>/dev/null \
  && grep -q 'Copyright (c) 2026 Ayoub Ghriss' NOTICE.md || fail "8 NOTICE licenses"
for x in 'file' 'quote' 'with others' '————' 'code block'; do
  grep -qi -- "$x" "$er" || fail "9 easy-reading missing: $x"
done
grep -q 'plain-writing' "$er" || fail "10 easy-reading names plain-writing"
echo "PASS"
