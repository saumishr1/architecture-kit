---
name: architecture-red-flags
description: Architecture anti-patterns and decision biases to check for when reviewing designs and recommendations. Use when red-teaming a recommendation or reviewing a design sketch.
---

# Architecture red flags

Report each flag found with the evidence that shows it. Absence of a flag needs no comment.

## Decision-process biases
| flag | signal |
|------|--------|
| **Golden hammer** | the leading option is the team's familiar tool and alternatives got thinner research |
| **Not invented here** | a mature product was dropped in favour of building, without a cost comparison |
| **Premature optimisation** | an option wins on an L-weighted scenario or on load beyond the 10× horizon |
| **Analysis paralysis** | "refine" recommended without naming the one fact that would settle it |
| **Anchoring** | the first option researched gets the deepest coverage and wins |
| **Confirmation bias** | sources found only for the leading option; no search for counter-evidence |
| **Sunk cost** | current state favoured because of past investment, not scenarios |

## Structural anti-patterns
| flag | signal |
|------|--------|
| **Big ball of mud** | no clear component boundaries in the sketch |
| **God component** | one component owns most responsibilities or data |
| **Tight coupling** | components share databases or call each other synchronously in chains |
| **Distributed monolith** | services that must deploy together |
| **Magic** | a critical behaviour is assumed but not explained or sourced |
| **Single point of failure** | an H-weighted availability scenario depends on one instance |
