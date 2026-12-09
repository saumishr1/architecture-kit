#!/usr/bin/env bash
# Structural check: required files exist and every agent has name/description/tools frontmatter.
set -u
cd "$(dirname "$0")/.."
fail=0
for f in templates/brief.md templates/brief-rubric.md templates/evidence.md templates/adr.md \
         .claude/commands/arch-new.md .claude/commands/arch-run.md .claude/commands/arch-decide.md; do
  [ -f "$f" ] || { echo "MISSING $f"; fail=1; }
done
for role in research design experiment validate; do
  f=".claude/agents/arch-$role.md"
  [ -f "$f" ] || { echo "MISSING $f"; fail=1; continue; }
  [ "$(head -1 "$f")" = "---" ] || { echo "NO FRONTMATTER $f"; fail=1; }
  for key in name description tools; do
    sed -n '2,/^---$/p' "$f" | grep -q "^$key:" || { echo "NO $key IN $f"; fail=1; }
  done
  sed -n '2,/^---$/p' "$f" | grep -q "^name: arch-$role$" || { echo "NAME MISMATCH $f"; fail=1; }
done
# Every experiment folder needs a brief and a log.
for d in experiments/*/; do
  [ -d "$d" ] || continue
  [ -f "$d/brief.md" ] || { echo "MISSING $d/brief.md"; fail=1; }
  [ -f "$d/log.md" ] || { echo "MISSING $d/log.md"; fail=1; }
done
[ $fail -eq 0 ] && echo "check: OK" || echo "check: FAILED"
exit $fail
