---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0010: Gate briefs with a rubric and six-part quality-attribute scenarios

## Context and Problem Statement
A vague brief produces a vague recommendation; the old gate was one prompt line.

## Decision Drivers
* Measurable success criteria
* Weighted quality attributes the architect owns

## Considered Options
* Written rubric (B1–B13) plus SEI six-part scenarios with H/M/L weights
* Free-form brief

## Decision Outcome
Chosen option: "Written rubric plus weighted six-part scenarios". Design scores options against the architect's weighted scenarios, so the architect's priorities, not the agent's, drive the ranking.

### Consequences
* Good, because every run starts from a falsifiable, weighted brief.
* Bad, because writing a passing brief takes longer.

### Confirmation
`/arch:new` interview ends only when all must checks pass.

## More Information
Quality-attribute scenarios: Bass, Clements, Kazman, *Software Architecture in Practice* (Indirect, not re-checked).
