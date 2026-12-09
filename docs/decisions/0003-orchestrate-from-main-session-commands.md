---
status: proposed
date: 2026-12-09
decision-makers: Saurabh (to confirm)
---

# ADR-0003: Orchestrate stages from slash commands in the main session

## Context and Problem Statement
Stages must run in order with gates, and experiments in parallel.

## Decision Drivers
* Subagents cannot launch other subagents
* Architect must see gate output in the main conversation

## Considered Options
* Slash commands (`/arch-run` etc.) run by the main session
* An orchestrator subagent
* An external script driving Claude Code

## Decision Outcome
Chosen option: "Slash commands run by the main session". Only the main session can launch subagents, and gates need to stop and talk to the architect there.

### Consequences
* Good, because no extra code and gates are natural conversation stops.
* Bad, because orchestration logic is prose, so behaviour depends on the model following it.

### Confirmation
`/arch-eval` runs show every stage logged in order in `log.md`.

## More Information
Subagent nesting limit: Claude Code subagent docs (Indirect, not re-checked).
