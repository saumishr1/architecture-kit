# Framework decisions

Every call that shapes this framework is recorded here as a [MADR 4.0](https://adr.github.io/madr) ADR. Decisions the framework produces for a problem go in that problem's `experiments/<slug>/adr.md` instead.

## How to record a decision
1. Run `/arch:adr "<title>"`, or copy `templates/adr.md` to `docs/decisions/NNNN-short-title.md` with the next number.
2. Status starts as `proposed`. The architect sets `accepted` or `rejected`.
3. Never delete an ADR. To change a decision, write a new one and set the old one to `superseded by ADR-NNNN`, or set it to `deprecated`.
4. Add or update the row below in the same commit.

Lifecycle: proposed → accepted | rejected; accepted → superseded | deprecated.

| ADR | title | status | date |
|-----|-------|--------|------|
| [ADR-0001](0001-record-framework-decisions-as-madr.md) | Record framework decisions as MADR ADRs | accepted | 2026-12-09 |
| [ADR-0002](0002-claude-code-subagents-in-a-repo.md) | Build the framework as Claude Code subagents in a git repo | accepted | 2026-12-09 |
| [ADR-0003](0003-orchestrate-from-main-session-commands.md) | Orchestrate stages from slash commands in the main session | proposed | 2026-12-09 |
| [ADR-0004](0004-file-based-handoffs.md) | Hand off between stages through files in the experiment folder | proposed | 2026-12-09 |
| [ADR-0005](0005-three-architect-gates.md) | Keep three architect gates: brief, shortlist, decision | proposed | 2026-12-09 |
| [ADR-0006](0006-paper-study-default.md) | Make paper-study the default mode and defer POC execution | accepted | 2026-12-09 |
| [ADR-0007](0007-pluggable-experiment-environments.md) | Run experiments through pluggable environment adapters | proposed | 2026-12-09 |
| [ADR-0008](0008-experiments-local-only.md) | Keep experiment working state out of version control | accepted | 2026-12-09 |
| [ADR-0009](0009-validate-as-independent-reviewer.md) | Make Validate an independent reviewer of the whole evidence chain | accepted | 2026-12-09 |
| [ADR-0010](0010-brief-rubric-and-qa-scenarios.md) | Gate briefs with a rubric and six-part quality-attribute scenarios | accepted | 2026-12-09 |
| [ADR-0011](0011-hidden-answer-evaluation.md) | Evaluate the framework with hidden-answer test cases | accepted | 2026-12-09 |
| [ADR-0012](0012-adapt-ecc-architecture-practices.md) | Adapt architecture practices from ECC | accepted | 2026-12-09 |
| [ADR-0013](0013-skills-and-rules-as-building-blocks.md) | Package architecture knowledge as skills and rules, not inside agent prompts | superseded by ADR-0014 | 2026-12-09 |
| [ADR-0014](0014-package-as-claude-code-plugin.md) | Package the framework as a Claude Code plugin named `arch` | accepted | 2026-12-09 |
| [ADR-0015](0015-specialist-agents.md) | Add current-state, security and cost specialist agents | proposed | 2026-12-09 |
| [ADR-0016](0016-stage-templates-and-lint-hook.md) | One template per artefact, checked by a lint hook | proposed | 2026-12-09 |
| [ADR-0017](0017-research-sources.md) | Research from the architect's references, the web and repository metadata | proposed | 2026-12-09 |
