---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0006: Make paper-study the default mode and defer POC execution

## Context and Problem Statement
Saurabh decided to mature the non-execution parts first and choose where to run POCs later.

## Decision Drivers
* Usable before any experiment environment exists
* Honest scoring when nothing was measured

## Considered Options
* Paper-study default, experiment mode opt-in
* Experiment mode only

## Decision Outcome
Chosen option: "Paper-study default, experiment mode opt-in". The pipeline must produce a decision pack without infrastructure. Criteria that need measurement stay Unproven with a proposed experiment.

### Consequences
* Good, because the framework is usable now.
* Bad, because paper-study recommendations carry lower confidence on performance criteria.

### Confirmation
Validate never scores a criterion Met in paper-study mode without Direct evidence (`/arch:eval` metric M6).
