---
name: quality-attribute-scenarios
description: Writing and scoring SEI six-part quality-attribute scenarios with weights. Use when writing a brief, interviewing the architect for non-functional requirements, or scoring design options against quality attributes.
---

# Quality-attribute scenarios

Based on the six-part scenario form in Bass, Clements and Kazman, *Software Architecture in Practice* (SEI).

## Six parts
| part | question | example |
|------|----------|---------|
| Source | who or what generates the stimulus | order service |
| Stimulus | the event | 3× peak burst for 10 min |
| Environment | system state when it happens | normal operation / degraded / upgrade |
| Artifact | what is stimulated | backbone cluster |
| Response | what the system does | accepts and delivers every event |
| Response measure | how we test it, with a threshold | p99 < 50 ms, zero loss |

A scenario without a measurable response measure is not a scenario.

## Attributes to cover (ISO/IEC 25010 names)
Performance efficiency, reliability (availability, fault tolerance, recoverability), security, maintainability (modifiability, testability), portability, compatibility (interoperability), usability for operators. Add cost as a business attribute.

## Utility tree and weights
Group scenarios by attribute. The architect assigns each a weight: **H** (business-critical), **M**, **L**. At least one must be H. Weights belong to the architect; agents never change them.

## Scoring options
Per cell (scenario × option): expected response vs response measure, score **0** misses / **1** borderline / **2** meets, the finding ids it rests on, and an evidence label.
Weighted total = Σ score × weight (H=3, M=2, L=1). Always show the arithmetic.

## Sensitivity
Re-weight each H scenario to M, one at a time. If the leading option changes, the ranking is weight-sensitive: tell the architect which weight decides the outcome.
