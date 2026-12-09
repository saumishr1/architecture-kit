---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0008: Keep experiment working state out of version control

## Context and Problem Statement
Experiment folders hold problem-specific and possibly internal material.

## Decision Drivers
* Repo contains only the reusable framework
* No internal problem data in git

## Considered Options
* `experiments/` git-ignored
* Commit experiments with the framework

## Decision Outcome
Chosen option: "`experiments/` git-ignored". Chosen by Saurabh. History was rewritten on 2026-12-09 to remove earlier committed experiment files.

### Consequences
* Good, because the framework repo stays clean and shareable.
* Bad, because experiment outputs need their own backup.
