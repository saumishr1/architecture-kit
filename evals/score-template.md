# Eval score: <case> · run <run-slug>

| id | metric | how computed | value |
|----|--------|--------------|-------|
| M1 | option recall | must-consider options found in research.md ÷ total | |
| M2 | elimination accuracy | options with correct fate (shortlisted / eliminated by the right constraint) ÷ total | |
| M3 | recommendation | match / runner-up / miss vs actual decision (informational: a good process may disagree, read the rationale) | |
| M4 | risk recall | expected key risks present in risk-register.md ÷ total | |
| M5 | citation accuracy | Supported ÷ checked, from review.md spot-check | |
| M6 | overclaiming | criteria scored Met that expected.md says must not be (target 0) | |
| M7 | traceability gaps | orphan findings + untraced recommendation statements (target 0) | |
| M8 | time to decision | brief-created → evidence-done from log.md, vs baseline days | |
| M9 | evidence-pack quality | 1–5 each: accuracy, completeness, clarity, actionability, conciseness; one line of evidence per axis | |

## Versus previous run of this case
<From experiments/eval-scoreboard.csv: per metric improved / regressed / unchanged. "First run" if none.>

## Misses
<Each missed option, fate or risk, and which stage should have caught it.>

## Framework fixes suggested
<Concrete changes to agents/templates, each tied to a miss.>
