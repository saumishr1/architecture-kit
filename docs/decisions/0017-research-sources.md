---
status: proposed
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0017: Research from the architect's references, the web and repository metadata

## Context and Problem Statement
The first experiment runs on the architect's laptop with Claude Code and internet access. Research needs the best available sources, and the architect often holds internal material the web does not have.

## Decision Drivers
* Most trusted sources first
* Evidence that can be checked later
* No new dependencies

## Considered Options
* `references/` folder per experiment, then web, then read-only repository metadata via `gh`/`git`, then labelled model knowledge
* Web only
* Add external MCP servers (documentation or search connectors)

## Decision Outcome
Chosen option: "references/, web, repository metadata, labelled model knowledge, in that order". `/arch:new` creates `references/`; Research reads it first. For open-source options Research checks release cadence, last release, licence and open issues read-only. Model knowledge is always labelled None and its numbers flagged "verify".

### Consequences
* Good, because internal documents outrank vendor marketing and every source is checkable.
* Bad, because repository metadata needs `gh` signed in for higher API limits.

### Confirmation
research.md lists sources by type; Validate's citation spot-check can open every one.

## More Information
MCP documentation connectors can be added later as an option without changing the agents.
