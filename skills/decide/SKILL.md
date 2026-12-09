---
name: decide
disable-model-invocation: true
description: Record the architect's decision on an experiment and write the ADR
argument-hint: <slug> approve|reject|refine|deprecate "<note>" [--supersedes ADR-NNNN]
---

Record the architect's decision for the experiment. Arguments: $ARGUMENTS

1. Read `experiments/<slug>/brief.md` and `evidence.md`. Follow the `architecture-decision-records` skill.
2. Append `<UTC ISO timestamp> | decision-<approve|reject|refine> | <note>` to `log.md`.
3. **approve / reject**: take the next number from `experiments/adr-index.md` (create it from `${CLAUDE_PLUGIN_ROOT}/templates/adr-index.md` if missing) and write `experiments/<slug>/adr.md` from `${CLAUDE_PLUGIN_ROOT}/templates/adr.md` (MADR 4.0), titled `ADR-NNNN: <title>`. Status accepted for approve, rejected for reject. Decision Drivers come from the brief's constraints and H-weighted scenarios; Confirmation lists the proposed experiments still Unproven. Use only facts in `evidence.md` and the architect's note; do not add new claims. Add a row to the index.
   - With `--supersedes ADR-NNNN`: set the old ADR's status to `superseded by ADR-<new>`, link both ways, and update both index rows.
   - **deprecate**: set the existing ADR's status to `deprecated` with the note and date; update the index. No new ADR.
4. **refine**: append a `## Refinement <n>` section to `brief.md` with the note, and delete nothing. Tell the architect which stage files must be regenerated (normally `design.md` and the affected `runs/`), and that `/arch:run <slug>` will redo them once they move those files to `superseded/`.
5. Report **time to validated decision** = decision timestamp − `brief-created` timestamp, and the number of experiments run. These are the pilot metrics.
