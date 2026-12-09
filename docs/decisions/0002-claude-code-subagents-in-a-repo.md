---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0002: Build the framework as Claude Code subagents in a git repo

## Context and Problem Statement
The deck's engine needs four roles (Research, Design, Experiment, Validate) with the architect approving. It needs a runtime.

## Decision Drivers
* No new runtime or dependency
* Versioned, reviewable prompts
* Each role with its own tools and context

## Considered Options
* Claude Code subagents and commands in a repo
* Prompt and template documents only
* Custom orchestration code (agent SDK or workflow engine)

## Decision Outcome
Chosen option: "Claude Code subagents and commands in a repo". Chosen by Saurabh. Subagents give per-role tools and isolated context with zero code; the repo gives versioning.

### Consequences
* Good, because the framework is plain Markdown and runs wherever Claude Code runs.
* Bad, because it is tied to Claude Code's agent and command formats; a format change needs a framework change.

### Confirmation
Agents and commands load in a Claude Code session (verified 2026-12-09: all four `arch-*` agents and the commands appeared).
