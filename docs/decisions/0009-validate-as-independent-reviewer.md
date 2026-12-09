---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0009: Make Validate an independent reviewer of the whole evidence chain

## Context and Problem Statement
In paper-study mode there are no measurements to reproduce, so Validate needs a review role.

## Decision Drivers
* Catch fabricated or overstated citations
* Expose untraced claims
* Challenge the leading option

## Considered Options
* Reviewer: traceability, citation spot-check, red team, ATAM-style risks, bias red flags
* Reproduction only

## Decision Outcome
Chosen option: "Reviewer role in both modes; reproduction added in experiment mode". Separation of producer and checker is the main defence against confident but wrong evidence.

### Consequences
* Good, because confidence is capped when load-bearing citations fail.
* Bad, because review adds agent time and web fetches.

### Confirmation
`/arch:eval` metrics M5 (citation accuracy) and M7 (traceability gaps).

## More Information
ATAM: SEI technical report CMU/SEI-2000-TR-004 (Indirect, not re-checked).
