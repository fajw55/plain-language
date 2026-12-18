#!/usr/bin/env bash
# Checks the mechanical rules of the skill. Exit 0 when all pass.
cd "$(dirname "$0")" || exit 1
export LC_ALL=en_US.UTF-8
skill=skills/reading-friendly-writing/SKILL.md

fail() { echo "FAIL: $1"; exit 1; }

[ -f "$skill" ] || fail "1 $skill missing"
grep -qx 'name: reading-friendly-writing' "$skill" || fail "1 frontmatter name"
grep -q '^description:.*all writing' "$skill" || fail "2 description says all writing"
grep -q 'disable-model-invocation' "$skill" && fail "3 disable-model-invocation present"
[ "$(wc -l < "$skill")" -le 60 ] || fail "4 more than 60 lines"
for f in "$skill" README.md; do
  [ -f "$f" ] || fail "5 $f missing"
  # The copy marker is the only allowed em dash run.
  grep -oE '—+' "$f" | grep -vqx '————' && fail "5 stray em dash in $f"
  grep -q '^>' "$f" && fail "6 quote bar in $f"
done
grep -q 2f87c85 README.md && grep -q 5a9244e README.md || fail "7 README source versions"
grep -q 'Copyright (c) 2026 Lauren Tan' NOTICE.md 2>/dev/null \
  && grep -q 'Copyright (c) 2026 Ayoub Ghriss' NOTICE.md || fail "8 NOTICE licenses"
grep -q '^## Part 2:.*chat replies' "$skill" || fail "9 part 2 heading names chat replies"
for x in 'file' 'quote' 'with others'; do
  sed -n '/^## Part 2/,$p' "$skill" | grep -qi "$x" || fail "10 part 2 exception missing: $x"
done
echo "PASS"
