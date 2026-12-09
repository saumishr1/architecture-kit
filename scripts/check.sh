#!/usr/bin/env bash
# Structural check for the arch plugin. Also run: claude plugin validate .
set -u
cd "$(dirname "$0")/.."
fail=0
for f in .claude-plugin/plugin.json .claude-plugin/marketplace.json hooks/hooks.json scripts/guard-expected.sh scripts/lint-artifact.sh scripts/session-check.sh \
         templates/brief.md templates/brief-rubric.md templates/evidence.md templates/adr.md templates/risk-register.md templates/traceability.md templates/adr-index.md templates/research.md templates/design.md templates/current-state.md templates/review.md templates/security.md templates/cost.md templates/result.md \
         docs/decisions/README.md evals/score-template.md; do
  [ -f "$f" ] || { echo "MISSING $f"; fail=1; }
done
# Agents: one per stage, with name/description/tools.
for role in current-state research design experiment security-reviewer cost-analyst validate; do
  f="agents/$role.md"
  [ -f "$f" ] || { echo "MISSING $f"; fail=1; continue; }
  [ "$(head -1 "$f")" = "---" ] || { echo "NO FRONTMATTER $f"; fail=1; }
  for key in name description tools; do
    sed -n '2,/^---$/p' "$f" | grep -q "^$key:" || { echo "NO $key IN $f"; fail=1; }
  done
  sed -n '2,/^---$/p' "$f" | grep -q "^name: $role$" || { echo "NAME MISMATCH $f"; fail=1; }
done
# Skills: name matches folder; user commands exist; every skill an agent preloads exists.
for d in skills/*/; do
  n=$(basename "$d")
  sed -n '2,/^---$/p' "$d/SKILL.md" 2>/dev/null | grep -q "^name: $n$" || { echo "BAD SKILL $n"; fail=1; }
done
for c in new run decide eval adr ground-rules; do [ -f "skills/$c/SKILL.md" ] || { echo "MISSING skills/$c"; fail=1; }; done
for s in $(sed -n '/^skills:/,/^[a-z-]*:\|^---$/p' agents/*.md | grep '^  - ' | sed 's/^  - arch://' | sort -u); do
  [ -f "skills/$s/SKILL.md" ] || { echo "MISSING SKILL $s"; fail=1; }
done
# Eval cases have a brief and a hidden expected outcome; the guard hook blocks it.
for d in evals/cases/*/; do
  [ -d "$d" ] || continue
  for f in brief.md expected.md; do [ -f "$d$f" ] || { echo "MISSING $d$f"; fail=1; }; done
done
echo '{"tool_input":{"file_path":"evals/cases/x/expected.md"}}' | CLAUDE_PROJECT_DIR=/nonexistent scripts/guard-expected.sh 2>/dev/null
[ $? -eq 2 ] || { echo "guard hook does not block expected.md"; fail=1; }
# Every framework ADR is listed in the decisions index.
for f in docs/decisions/[0-9]*.md; do
  [ -f "$f" ] || continue
  grep -q "($(basename "$f"))" docs/decisions/README.md || { echo "NOT IN INDEX $f"; fail=1; }
done
# Every template an agent or skill names exists.
for t in $(grep -oh 'templates/[a-z-]*\.md' agents/*.md skills/*/SKILL.md | sort -u); do
  [ -f "$t" ] || { echo "MISSING $t (referenced)"; fail=1; }
done
# Every agent the run skill launches exists.
for a in $(grep -o 'arch:[a-z-]*' skills/run/SKILL.md | sed 's/arch://' | sort -u); do
  [ -f "agents/$a.md" ] || [ "$a" = run ] || [ "$a" = decide ] || { echo "run launches missing agent $a"; fail=1; }
done
# Hook scripts are executable and pass a syntax check.
for s in scripts/*.sh; do [ -x "$s" ] && bash -n "$s" || { echo "BAD SCRIPT $s"; fail=1; }; done
[ $fail -eq 0 ] && echo "check: OK" || echo "check: FAILED"
exit $fail
