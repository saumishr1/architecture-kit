---
status: proposed
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0015: Add current-state, security and cost specialist agents

## Context and Problem Statement
Validate carried security (STRIDE), cost and the brownfield analysis inside one prompt, so each got shallow treatment and none could run in parallel. The deck's engine asks for evidence on security, cost and reliability before a decision.

## Decision Drivers
* Depth per concern
* Parallel execution to cut time to decision
* Validate stays an independent synthesiser, not the author of every review

## Considered Options
* Three specialist agents (current-state, security-reviewer, cost-analyst) feeding Validate
* Keep everything inside Validate
* More specialists (performance, data, operations)

## Decision Outcome
Chosen option: "Three specialist agents", because security and cost are the two reviews every architecture decision needs, and current-state analysis is the main gap for brownfield decisions. Security and cost run in parallel after Design; current-state runs before Research only when the brief has a Current state section. Validate reads both reviews and carries their findings into the risk register.

### Consequences
* Good, because each review has its own template, tools and context.
* Bad, because a run launches up to three more subagents, adding tokens.

### Confirmation
A run produces `validation/security.md` and `validation/cost.md`, and the risk register contains their SR and CR findings.

## More Information
Further specialists (performance, data) can be added the same way when a run shows the need.
