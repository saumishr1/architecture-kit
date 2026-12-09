---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0012: Adapt architecture practices from ECC

## Context and Problem Statement
Saurabh asked to take inspiration from ECC's architecture parts only.

## Decision Drivers
* Reuse proven practice
* Respect licence

## Considered Options
* Adapt five ideas with credit
* Copy ECC agents
* Ignore ECC

## Decision Outcome
Chosen option: "Adapt five ideas with credit". Untrusted-content handling, current-state analysis, completeness checklist and growth horizons, decision red flags, ADR lifecycle and index, iteration diff and five-axis rubric. Wording is our own.

### Consequences
* Good, because known gaps are closed without new dependencies.
* Bad, because none of it is validated by a real run yet.

## More Information
ECC: https://github.com/affaan-m/ECC, MIT licence (Direct).
