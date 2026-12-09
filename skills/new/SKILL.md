---
name: new
disable-model-invocation: true
description: Start a new architecture experiment from a problem statement
argument-hint: <short-name> [problem statement]
---

Create a new experiment and interview the architect until the brief passes the rubric.

1. Find the highest existing number in `experiments/` and use the next one, zero-padded to 3 digits. Slug = `<NNN>-<short-name>` where short-name is the first word of: $ARGUMENTS
2. Create `experiments/<slug>/` and `experiments/<slug>/references/`, and copy `${CLAUDE_PLUGIN_ROOT}/templates/brief.md` into it as `brief.md`. Make sure `experiments/` is in the project's `.gitignore`; add it if missing. Tell the architect they can drop specs, vendor docs or internal designs into `references/`; agents treat them as the most trusted sources.
3. Pre-fill the brief from the rest of the arguments. Do not invent constraints, thresholds, weights or deadlines: leave them as placeholders. Default `Mode` to `paper-study` unless the architect says otherwise.
4. Append to `experiments/<slug>/log.md`: `<UTC ISO timestamp> | brief-created`
5. **Interview loop.** Use the `quality-attribute-scenarios` skill to elicit scenarios and weights. Score the brief against `${CLAUDE_PLUGIN_ROOT}/templates/brief-rubric.md` and show the verdict. For every FAIL, ask the architect one batch of questions (all at once, not one per turn). Suggest a concrete answer where you can (e.g. a candidate threshold with its source) but mark it as a suggestion. Update `brief.md` with the answers and re-score. Repeat until every **must** check passes or the architect says stop.
6. When it passes, append `<UTC ISO timestamp> | brief-passed` to `log.md` and tell the architect to run `/arch:run <slug>`.
