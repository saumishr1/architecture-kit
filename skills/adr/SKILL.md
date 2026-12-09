---
name: adr
disable-model-invocation: true
description: Record an architecture decision about the current repo as a MADR ADR in docs/decisions/
argument-hint: "<decision title>" [context]
---

Record an architecture decision for the repo you are in. Arguments: $ARGUMENTS

1. Follow the `architecture-decision-records` skill. Read `docs/decisions/README.md`; if it does not exist, create it with the index table from `${CLAUDE_PLUGIN_ROOT}/templates/adr-index.md`. The new number is the highest existing ADR number + 1, zero-padded to 4 digits.
2. Check whether an existing ADR already covers this decision. If so, say which and ask whether this supersedes it.
3. Draft `docs/decisions/NNNN-<kebab-title>.md` from `${CLAUDE_PLUGIN_ROOT}/templates/adr.md` with `status: proposed`, today's date and the architect as decision-maker. Fill Context, Decision Drivers, at least two Considered Options and Consequences from the conversation and arguments. Label any cited fact Direct / Indirect / None with its source. Do not invent rationale: ask for anything missing, in one batch.
4. Add the row to the index table in `docs/decisions/README.md`.
5. Show the draft and ask the architect to accept, reject or edit. On their answer set the status. If it supersedes an earlier ADR, set that ADR to `superseded by ADR-NNNN` and update both index rows.
