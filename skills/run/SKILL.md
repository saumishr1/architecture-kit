---
name: run
disable-model-invocation: true
description: Run Current state → Research → Design → (Experiment) → Security and Cost reviews → Validate on an experiment brief, with architect gates
argument-hint: <slug> [--auto]
---

Run the Architecture by Experimentation pipeline for `experiments/<slug>/`. Slug and flags: $ARGUMENTS

You are the orchestrator in the main session (subagents cannot launch subagents). Every hand-off is a file in the experiment folder. After each stage append `<UTC ISO timestamp> | <stage>-done | <one-line summary>` to `log.md`. A stage is skipped when its output exists and is newer than its inputs, so re-running resumes where it stopped.

## Gate 0: brief rubric
Score `brief.md` against `${CLAUDE_PLUGIN_ROOT}/templates/brief-rubric.md`. If any **must** check fails, show the verdict, ask the open questions in one batch and stop. Read `Mode` (`paper-study` or `experiment`). Make sure `experiments/` is in the project's `.gitignore`; add it if missing and say so.

## Stages
1. **Current state** (only if the brief's Current state section is filled): launch `arch:current-state`. Output `current-state.md`.
2. **Research**: launch `arch:research`. Output `research.md`.
3. **Design**: launch `arch:design` with the mode. Output `design.md`.

## Gate 1: shortlist approval
Unless `--auto` was passed, show the shortlist, the weighted totals, the sensitivity check and *Needs architect input* from `design.md` (plus the experiment plan in experiment mode), then stop. When the architect re-runs `/arch:run <slug>` after approving or editing `design.md`, log `shortlist-approved` and continue.

4. **Experiment** (experiment mode only): for each X id without `runs/<X id>/result.md`, launch one `arch:experiment` per id in parallel (one message, one subagent call per id). In paper-study mode log `experiment-skipped | paper-study`.
5. **Specialist reviews**: launch `arch:security-reviewer` and `arch:cost-analyst` in parallel. Outputs `validation/security.md` and `validation/cost.md`.
6. **Validate**: launch `arch:validate` with the mode. Outputs `validation/review.md`, `validation/traceability.md`, `validation/risk-register.md`, `evidence.md`.

If a subagent fails or its output is missing required sections (the lint hook reports this), re-launch it once with the lint message. If it fails again, stop and show the architect what is missing.

## Gate 2: decision
Show the Recommendation, Review verdict, Scorecard, Top risks, Security and Cost summaries from `evidence.md`, and the elapsed time since `brief-created` split into agent time and time waiting at gates (from `log.md`). In paper-study mode list the decision-relevant Unproven criteria and the X ids that would settle them. Tell the architect to decide with `/arch:decide <slug> approve|reject|refine "<note>"`.
