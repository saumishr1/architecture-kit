---
status: proposed
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0016: One template per artefact, checked by a lint hook

## Context and Problem Statement
Agents described their output structure inline, so artefacts drifted and nothing checked them. A missing section was only noticed by a human or by Validate, late.

## Decision Drivers
* Consistent artefacts across runs and people
* Problems caught when the file is written, not at the decision gate
* Deterministic checks, no extra model calls

## Considered Options
* Templates per artefact plus a PostToolUse lint hook
* Templates only
* A separate review agent per artefact

## Decision Outcome
Chosen option: "Templates plus lint hook". `templates/` holds research, design, current-state, security, cost, review, result, evidence, risk register, traceability, brief and ADR. After any Write or Edit under `experiments/`, `scripts/lint-artifact.sh` checks required sections, ids and evidence labels and returns problems to the agent (exit 2). A SessionStart hook warns when `experiments/` is not git-ignored.

### Consequences
* Good, because every run produces the same shape, which `/arch:eval` can score.
* Bad, because the lint checks structure, not quality; Validate still judges content.

### Confirmation
`scripts/check.sh` fails if an agent or skill names a template that does not exist; the lint script is tested against a template (fails) and a filled file (passes).

## More Information
Plugin hooks: https://code.claude.com/docs/en/plugins/components.md#hooks (Direct). Whether plugin hooks fire for subagent tool calls is not stated in what we read (None); verify on the first run.
