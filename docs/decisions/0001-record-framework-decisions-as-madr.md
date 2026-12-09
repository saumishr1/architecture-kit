---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0001: Record framework decisions as MADR ADRs

## Context and Problem Statement
The framework is being built from scratch, one call at a time. Decisions made in chat are lost, and later contributors cannot see why the framework has its shape.

## Decision Drivers
* Traceable rationale for every structural choice
* Industry-standard format
* Plain Markdown in git, no tooling

## Considered Options
* MADR 4.0 files in `docs/decisions/`
* Nygard-style ADRs (Context / Decision / Consequences)
* Wiki or Confluence pages
* No formal record

## Decision Outcome
Chosen option: "MADR 4.0 files in `docs/decisions/`". MADR extends Nygard's format with decision drivers, considered options and confirmation, which match how this framework already reasons. It is the same template `/arch:decide` uses for decisions the framework produces.

### Consequences
* Good, because every framework change has a reviewable rationale in the same PR/commit.
* Bad, because each call costs a few minutes of writing.

### Confirmation
Each new framework call adds an ADR before or with the change. `scripts/check.sh` verifies the index lists every ADR file.

## More Information
MADR: https://adr.github.io/madr (Direct). Nygard, *Documenting Architecture Decisions*, 2011 (Indirect, not re-checked). ISO/IEC/IEEE 42010 treats decisions and rationale as part of an architecture description (Indirect, not re-checked).
