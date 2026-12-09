---
name: architecture-decision-records
description: Writing and maintaining ADRs in MADR 4.0 format with lifecycle and index. Use when recording a decision, for the current repo in docs/decisions/ or for an experiment in experiments/<slug>/adr.md.
---

# Architecture decision records

Format: MADR 4.0 (https://adr.github.io/madr). Template: `${CLAUDE_PLUGIN_ROOT}/templates/adr.md`.

## Where
- Decisions about the repo you are in (`/arch:adr`): `docs/decisions/NNNN-kebab-title.md`, index in `docs/decisions/README.md`.
- Decisions from an experiment (`/arch:decide`): `experiments/<slug>/adr.md`, index in `experiments/adr-index.md`.

## Sections
Context and Problem Statement · Decision Drivers · Considered Options (at least two) · Decision Outcome (chosen option + "because") · Consequences (Good / Bad) · Confirmation (how we will know it holds) · Pros and Cons of the Options · More Information.

## Lifecycle
`proposed` → `accepted` | `rejected`; `accepted` → `superseded by ADR-NNNN` | `deprecated`. Never delete or rewrite an accepted ADR's decision: write a new ADR and supersede. Fix typos only.

## Good ADRs
- One decision per ADR.
- Drivers name ids (C, QA, S) when they come from a brief.
- Every factual claim carries an evidence label (see the evidence-grading skill).
- Only the architect moves an ADR out of `proposed`.

## Index row
`| [ADR-NNNN](file.md) | title | status | date |` — update it in the same commit as the ADR.
