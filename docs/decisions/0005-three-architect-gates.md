---
status: proposed
date: 2026-12-09
decision-makers: Saurabh (to confirm)
---

# ADR-0005: Keep three architect gates: brief, shortlist, decision

## Context and Problem Statement
The deck states that architects own assumptions, risk acceptance and final decisions; agents accelerate discovery.

## Decision Drivers
* Architect accountability
* Avoid spending agent effort on a bad brief or wrong shortlist

## Considered Options
* Gates at brief, shortlist and decision
* Decision gate only
* Fully autonomous

## Decision Outcome
Chosen option: "Gates at brief, shortlist and decision (`--auto` skips only the shortlist gate)". Brief and decision gates are where accountability sits; the shortlist gate stops wasted experiments.

### Consequences
* Good, because no decision is made without the architect.
* Bad, because each gate adds waiting time to time-to-decision.

### Confirmation
`log.md` shows gate waiting time separately from agent time.

## More Information
Source: ESDS deck, slide 02 (Direct).
