---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0011: Evaluate the framework with hidden-answer test cases

## Context and Problem Statement
Maturing the framework needs a way to tell better from worse. Saurabh chose to build from scratch rather than seed from past ESDS decisions.

## Decision Drivers
* Measure quality, not activity
* Prevent answer leakage to agents

## Considered Options
* `/arch-eval` cases with hidden `expected.md` and metrics M1–M9
* Manual review of runs

## Decision Outcome
Chosen option: "`/arch-eval` with hidden answers". Repeatable scoring shows whether a framework change helps. Cases are added case by case as decisions are made; the current Kafka case is synthetic.

### Consequences
* Good, because regressions between runs are visible.
* Bad, because synthetic cases can reward the author's own bias.

### Confirmation
Scoreboard comparison with the previous run of each case.

## More Information
Supersedes the local `000-framework` brief as the way to measure the framework.
