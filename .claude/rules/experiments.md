---
paths:
  - "experiments/**"
---

# Experiment folder contract

Layout of `experiments/<NNN-short-name>/`:
`brief.md` · `log.md` · `research.md` · `design.md` · `runs/<X-id>/{run.sh, raw/, result.md}` · `validation/{review.md, traceability.md, risk-register.md}` · `evidence.md` · `adr.md` · `superseded/`

Ids, unique within an experiment:
| prefix | meaning | defined in |
|--------|---------|------------|
| C | constraint | brief |
| H | hypothesis | brief |
| S | success criterion | brief |
| QA | quality-attribute scenario | brief |
| O | option | research |
| F | finding | research |
| X | experiment (proposed or run) | design |
| E | experiment result | runs |
| R | risk | validation/risk-register |

- `log.md` is append-only: `<UTC ISO timestamp> | <event> | <note>`.
- Never edit files in `raw/` after capture.
- Never edit another stage's output; regenerate it by moving it to `superseded/` and re-running the stage.
