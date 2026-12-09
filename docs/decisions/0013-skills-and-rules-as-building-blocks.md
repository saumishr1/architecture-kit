---
status: superseded by ADR-0014
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0013: Package architecture knowledge as skills and rules, not inside agent prompts

## Context and Problem Statement
Architecture knowledge (evidence grading, QA scenarios, ATAM, checklists, red flags, ADR practice) was embedded in the four agent prompts and partly duplicated. It could not be reused by commands or new agents, and changing one practice meant editing several prompts. ECC separates such knowledge into skills, rules and agents.

## Decision Drivers
* One source of truth per practice
* Reuse across agents, commands and future specialist agents
* Agent prompts limited to role and process
* Native Claude Code mechanisms, no new dependencies

## Considered Options
* Skills in `.claude/skills/` preloaded via the subagent `skills` field, plus rules in `.claude/rules/`
* Keep knowledge inside agent prompts
* One large CLAUDE.md with all practices

## Decision Outcome
Chosen option: "Skills plus rules", because it gives one file per practice that any agent or command can load, and always-on constraints apply without being repeated. Seven skills: evidence-grading, quality-attribute-scenarios, atam-review, system-design-checklist, architecture-red-flags, c4-diagrams, architecture-decision-records. Three rules: evidence and governance (always on), experiments (scoped to `experiments/**`).

### Consequences
* Good, because practices are edited in one place and agent prompts shrank to role and process.
* Good, because the next batch (specialist agents, hooks) can reuse the skills directly.
* Bad, because behaviour now depends on skill preloading and rule loading working as documented.

### Confirmation
`scripts/check.sh` fails if an agent preloads a skill that does not exist. A first `/arch:eval` run should show skill content applied (e.g. ATAM terms in review.md).

## More Information
- Subagent `skills` field injects full skill content at startup: https://code.claude.com/docs/en/sub-agents.md (Direct).
- `.claude/rules/` with `paths` scoping: https://claude.com/blog/steering-claude-code-skills-hooks-rules-subagents-and-more (Direct). Whether rules reach subagents is not documented in what we read (None); each agent therefore points to `.claude/rules/` explicitly.
- Follows ADR-0012. Specialist agents and hooks are the next batch.
