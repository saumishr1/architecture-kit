---
description: Record the architect's decision on an experiment and write the ADR
argument-hint: <slug> approve|reject|refine "<note>"
---

Record the architect's decision for the experiment. Arguments: $ARGUMENTS

1. Read `experiments/<slug>/brief.md` and `evidence.md`.
2. Append `<UTC ISO timestamp> | decision-<approve|reject|refine> | <note>` to `log.md`.
3. **approve / reject**: write `experiments/<slug>/adr.md` from `templates/adr.md` (MADR 4.0). Status accepted for approve, rejected for reject. Decision Drivers come from the brief's constraints and H-weighted scenarios; Confirmation lists the proposed experiments still Unproven. Use only facts in `evidence.md` and the architect's note; do not add new claims.
4. **refine**: append a `## Refinement <n>` section to `brief.md` with the note, and delete nothing. Tell the architect which stage files must be regenerated (normally `design.md` and the affected `runs/`), and that `/arch-run <slug>` will redo them once they move those files to `superseded/`.
5. Report **time to validated decision** = decision timestamp − `brief-created` timestamp, and the number of experiments run. These are the pilot metrics.
