---
status: proposed
date: 2026-12-09
decision-makers: Saurabh (to confirm)
---

# ADR-0004: Hand off between stages through files in the experiment folder

## Context and Problem Statement
Each stage needs the previous stage's output, and Validate must check it independently.

## Decision Drivers
* Reviewable and diffable outputs
* Survive context limits
* Resumable runs

## Considered Options
* Files in `experiments/<slug>/`
* Pass results through the main conversation

## Decision Outcome
Chosen option: "Files in `experiments/<slug>/`". Files let Validate re-read sources instead of trusting a summary, and let `/arch:run` skip completed stages.

### Consequences
* Good, because every artefact can be inspected and re-run.
* Bad, because file naming is a contract that every agent must follow.
