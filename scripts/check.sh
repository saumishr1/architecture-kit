#!/usr/bin/env bash
# Structural check: required files exist and every agent has name/description/tools frontmatter.
set -u
cd "$(dirname "$0")/.."
fail=0
for f in templates/brief.md templates/brief-rubric.md templates/evidence.md templates/adr.md templates/risk-register.md templates/traceability.md templates/adr-index.md \
         .claude/commands/arch-new.md .claude/commands/arch-run.md .claude/commands/arch-decide.md .claude/commands/arch-eval.md .claude/commands/arch-adr.md docs/decisions/README.md evals/score-template.md; do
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
# Every eval case has a brief and a hidden expected outcome.
for d in evals/cases/*/; do
  [ -d "$d" ] || continue
  for f in brief.md expected.md; do [ -f "$d$f" ] || { echo "MISSING $d$f"; fail=1; }; done
done
grep -q 'evals/\*\*/expected.md' .claude/settings.json || { echo "expected.md not denied in settings"; fail=1; }
# Every skill has a SKILL.md whose name matches its folder; every skill an agent preloads exists.
for d in .claude/skills/*/; do
  n=$(basename "$d")
  sed -n '2,/^---$/p' "$d/SKILL.md" 2>/dev/null | grep -q "^name: $n$" || { echo "BAD SKILL $n"; fail=1; }
done
for s in $(sed -n '/^skills:/,/^[a-z-]*:\|^---$/p' .claude/agents/*.md | grep '^  - ' | sed 's/^  - //' | sort -u); do
  [ -f ".claude/skills/$s/SKILL.md" ] || { echo "MISSING SKILL $s"; fail=1; }
done
for f in .claude/rules/evidence.md .claude/rules/governance.md .claude/rules/experiments.md; do [ -f "$f" ] || { echo "MISSING $f"; fail=1; }; done
# Every framework ADR is listed in the decisions index.
for f in docs/decisions/[0-9]*.md; do
  [ -f "$f" ] || continue
  grep -q "($(basename "$f"))" docs/decisions/README.md || { echo "NOT IN INDEX $f"; fail=1; }
done
# Every experiment folder needs a brief and a log.
for d in experiments/*/; do
  [ -d "$d" ] || continue
  [ -f "$d/brief.md" ] || { echo "MISSING $d/brief.md"; fail=1; }
  [ -f "$d/log.md" ] || { echo "MISSING $d/log.md"; fail=1; }
done
[ $fail -eq 0 ] && echo "check: OK" || echo "check: FAILED"
exit $fail
