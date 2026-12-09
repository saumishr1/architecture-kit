#!/usr/bin/env bash
# PostToolUse hook: after a Write/Edit to an experiment artefact, check that required
# sections exist and that findings carry evidence labels. Exit 2 sends the problems back to Claude.
input=$(cat)
file=$(printf '%s' "$input" | grep -o '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*"\([^"]*\)"$/\1/')
case "$file" in
  */experiments/*|experiments/*) ;;
  *) exit 0;;
esac
[ -f "$file" ] || exit 0
name=$(basename "$file")
case "$name" in
  research.md)       req="## Decision to be made|## Options|## Findings|## Constraint map|## Facts to verify";;
  design.md)         req="## Shortlist|## Scenario-weighted trade-off matrix|## Completeness checklist|## Growth horizons|## Sensitivity check|## Experiment plan|## Needs architect input";;
  current-state.md)  req="## Scope|## Containers and responsibilities|## Integration points and contracts|## Technical debt";;
  security.md)       req="## Trust boundaries|## STRIDE|## Findings for the risk register";;
  cost.md)           req="## Model per option|## Totals|## Assumptions";;
  review.md)         req="## Citation spot-check|## Red team|## ATAM-style analysis";;
  evidence.md)       req="## Recommendation|## Review verdict|## Scorecard|## Top risks|## Remaining unknowns";;
  *) exit 0;;
esac
problems=""
IFS='|'; for h in $req; do grep -qF "$h" "$file" || problems="$problems\n- missing section: $h"; done; unset IFS
case "$name" in
  research.md|evidence.md|security.md|cost.md)
    grep -qE '\b(Direct|Indirect|None)\b' "$file" || problems="$problems\n- no evidence labels (Direct / Indirect / None) found";;
esac
case "$name" in
  research.md) grep -qE '\bF[0-9]+\b' "$file" || problems="$problems\n- no finding ids (F1, F2, …)";;
  design.md)   grep -qE '\bO[0-9]+\b' "$file" || problems="$problems\n- no option ids (O0, O1, …)";;
esac
grep -qE '<[a-z][^>]*>' "$file" && grep -qE '<(title|Option|One sentence|Summary)' "$file" && problems="$problems\n- template placeholders left in the file"
[ -z "$problems" ] && exit 0
printf "arch lint: %s is incomplete:%b\nFix these before finishing the stage.\n" "$file" "$problems" >&2
exit 2
