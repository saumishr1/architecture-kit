---
description: Run the framework on a test case with a known outcome and score it
argument-hint: <case-name>
---

Evaluate the framework on `evals/cases/<case>/` where case comes from: $ARGUMENTS

The expected outcome must not leak into the run. Subagents are denied Read on `evals/**/expected.md` (see `.claude/settings.json`); you must not open it, quote it or hint at it until step 4.

1. **Set up.** Slug = `eval-<case>-<UTC yyyymmdd-hhmm>`. Create `experiments/<slug>/` and copy **only** `evals/cases/<case>/brief.md` into it. Append `<UTC ISO timestamp> | brief-created | eval` to `log.md`.
2. **Gate 0.** Score the brief against `templates/brief-rubric.md`. If it fails, stop: the case itself must be fixed.
3. **Run.** Follow `.claude/commands/arch-run.md` for this slug with `--auto` (no Gate 1 pause), in the brief's mode, through Validate. Do not run `/arch-decide`.
4. **Score.** Only now read the expected outcome with `cat evals/cases/<case>/expected.md`. Fill `evals/score-template.md` into `experiments/<slug>/score.md` using only the run's files as evidence for each metric.
5. **Record.** Append one line to `experiments/eval-scoreboard.csv` (create it with a header if missing): `timestamp,case,slug,M1,M2,M3,M4,M5,M6,M7,M8,M9`. Before appending, compare with the latest earlier row for the same case and fill the "Versus previous run" section.
6. Report the score table, regressions versus the previous run, and the top 3 suggested framework fixes. Do not apply them.
