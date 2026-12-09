---
status: accepted
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0014: Package the framework as a Claude Code plugin named `arch`

## Context and Problem Statement
Everything lived in `.claude/` of this repo, so the framework only worked when this repo was open, and the team would have to copy it into each product repo. Saurabh also wanted shorter commands than `/architecture-kit:arch-run`.

## Decision Drivers
* Usable in any repo, installed once per person, updated as one versioned unit
* Short commands
* Teammates install from the private git repo with their own credentials

## Considered Options
* Plugin named `arch`, repo is also its own marketplace
* Keep `.claude/` and copy it into each product repo
* Plugin named `architecture-kit`

## Decision Outcome
Chosen option: "Plugin named `arch`", because the command prefix is the plugin name, which gives `/arch:new`, `/arch:run`, `/arch:decide`, `/arch:adr`, `/arch:eval` and agents `arch:research` etc. The prefix itself cannot be removed.

Changes made:
* `.claude/agents` → `agents/`; `.claude/commands` → command skills in `skills/` (commands are the older format).
* Rules → `skills/ground-rules`, preloaded into every agent, because plugins do not load `CLAUDE.md` and have no rules component.
* The `.claude/settings.json` deny on `expected.md` → a `PreToolUse` guard hook, because plugins do not ship permission settings.
* Template and eval paths use `${CLAUDE_PLUGIN_ROOT}`.

### Consequences
* Good, because teammates install with two commands and get updates.
* Good, because building blocks are top-level folders, visible on GitHub.
* Bad, because the guard hook is a speed bump: an agent that ignores its rules could create the scoring marker.
* Bad, because preloading plugin skills by namespaced name (`arch:ground-rules`) is not confirmed in the docs we read (None); verify on first run.

### Confirmation
`claude plugin validate .` passes (2026-12-09; warnings only for missing LICENSE and icon, which matter for public directory submission). First install by a teammate and a first `/arch:eval` run confirm agents load their skills.

## More Information
- Supersedes ADR-0013's rules part; its skills decision stands.
- Plugin components, naming and hooks: https://code.claude.com/docs/en/plugins/components.md (Direct).
- Marketplace hosting and private-repo access: https://code.claude.com/docs/en/plugins/host-marketplace.md (Direct).
