---
name: run
disable-model-invocation: true
description: Run Research → Design → (Experiment) → Validate on an experiment brief
argument-hint: <slug> [--auto]
---

Run the Architecture by Experimentation pipeline for `experiments/<slug>/` where slug and flags come from: $ARGUMENTS

You are the orchestrator. Subagents cannot launch other subagents, so you launch each stage and pass the slug. All hand-offs are files in the experiment folder. After each stage append `<UTC ISO timestamp> | <stage>-done | <one-line summary>` to `log.md`.

**Gate 0 — brief rubric.** Score `brief.md` against `${CLAUDE_PLUGIN_ROOT}/templates/brief-rubric.md`. If any **must** check fails, show the verdict, ask the open questions in one batch, and stop. Do not proceed on a brief that fails the rubric. Read `Mode` from the brief: `paper-study` or `experiment`.

1. **Research** — launch `arch:research` with the slug. Skip if `research.md` exists and is newer than `brief.md`.
2. **Design** — launch `arch:design` with the slug and the mode. Skip if `design.md` exists and is newer than `research.md`.

**Gate 1 — shortlist approval.** Unless `--auto` was passed, show the architect the shortlist, trade-off matrix and "Needs architect input" section from `design.md` (plus the experiment plan in experiment mode), then stop. The architect re-runs `/arch:run <slug>` after approving or editing `design.md`; record `shortlist-approved` in `log.md` when it does (completed stages are skipped).

3. **Experiment** — *experiment mode only.* For every experiment id in `design.md` without a `runs/<id>/result.md`, launch one `arch:experiment` subagent per id **in parallel** (one message with one subagent call per id). In paper-study mode skip this stage and log `experiment-skipped | paper-study`.
4. **Validate** — launch `arch:validate` with the slug and the mode once the previous stage is complete.

**Gate 2 — decision.** Show the architect the Recommendation, Scorecard, Review verdict and Risks from `evidence.md`, plus elapsed time since `brief-created` from `log.md`. In paper-study mode also list the criteria still `Unproven` and the proposed experiments that would settle them. Tell them to decide with `/arch:decide <slug> approve|reject|refine "<note>"`.
