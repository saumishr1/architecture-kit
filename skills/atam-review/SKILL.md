---
name: atam-review
description: ATAM-style analysis of candidate architectures - risks, non-risks, sensitivity points and trade-off points, plus a STRIDE pass. Use when reviewing design options or assembling evidence for an architecture decision.
---

# ATAM-style review

Adapted from SEI's Architecture Tradeoff Analysis Method (CMU/SEI-2000-TR-004). We use its outputs, not its full multi-day workshop.

## Outputs
| term | definition | example |
|------|------------|---------|
| **Risk** | an architectural decision that may cause a quality-attribute scenario to miss its response measure | single partition key per customer → hot partition at 10× |
| **Non-risk** | a decision judged safe, with the reason | RF=3 meets availability scenario QA2 |
| **Sensitivity point** | a parameter one attribute depends on heavily | batch size → publish latency |
| **Trade-off point** | a parameter that pushes two or more attributes in opposite directions | acks=all: durability ↑, latency ↑ |
| **Risk theme** | risks that share a cause | "capacity assumptions untested" |

## Procedure
1. For each H and M scenario, walk the leading options' design sketches and find the decisions that drive the response.
2. Classify each decision as risk, non-risk, sensitivity point or trade-off point. Cite finding ids.
3. Group risks into themes and link each theme to the business goal it threatens.
4. Every risk goes into the risk register with likelihood, impact and mitigation.

## STRIDE pass (per option, high level)
Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege. For each: the trust boundary involved, the control the option provides, and the gap.
