# ArchitectureKit — Architecture by Experimentation

A Claude Code plugin (`arch`) whose subagents turn an architecture question into measured evidence and a recommendation. The architect frames the problem and makes the decision; agents do the discovery.

```
ARCHITECT: problem + constraints + measurable success criteria   (/arch:new)
        │  Gate 0: brief passes the brief rubric
        ▼
  Research ──► Design ──► [Experiment ×N, experiment mode only] ──► Validate (review)   (/arch:run)
                  │  Gate 1: architect approves shortlist
                  ▼
EVIDENCE: measurements + risks + recommendation
        │  Gate 2
        ▼
ARCHITECT: approve / reject / refine → ADR                         (/arch:decide)
```

## Install
Each teammate, once (needs read access to this private repo: an SSH key for GitHub, or `gh auth login && gh auth setup-git`):
```
/plugin marketplace add saumishr1/architecture-kit
/plugin install arch@architecture-kit
```
On Claude Code 2.1.275 or later this is one step: `/plugin install arch --marketplace saumishr1/architecture-kit`.

To register it for everyone working in a product repo, run `claude plugin marketplace add saumishr1/architecture-kit --scope project` there once and commit the `.claude/settings.json` it writes. Add `experiments/` to that repo's `.gitignore`.

Updates: `/plugin marketplace update architecture-kit`, or turn on auto-update for the marketplace in `/plugin`.

Developing the plugin itself: `claude --plugin-dir .` from this repo, then `/reload-plugins` after edits. Check with `claude plugin validate .` and `scripts/check.sh`.

## Commands
| command | does |
|---------|------|
| `/arch:new <name> <problem>` | create a brief and interview you until it passes the rubric |
| `/arch:run <slug> [--auto]` | Research → Design → (Experiment) → Validate, with gates |
| `/arch:decide <slug> approve\|reject\|refine\|deprecate "<note>"` | record the decision as an ADR |
| `/arch:adr "<title>"` | record a decision about the repo you are in, in `docs/decisions/` |
| `/arch:eval <case>` | run the framework on a test case with a hidden answer and score it |

## Layout
```
.claude-plugin/     plugin.json (name: arch), marketplace.json
agents/             research, design, experiment, validate        → arch:research, …
skills/             commands: new, run, decide, adr, eval          → /arch:new, …
                    knowledge: ground-rules, evidence-grading, quality-attribute-scenarios, atam-review,
                    system-design-checklist, architecture-red-flags, c4-diagrams, architecture-decision-records
hooks/hooks.json    guard: blocks reads of eval answers (expected.md) outside /arch:eval scoring
templates/          brief, brief-rubric, evidence, adr (MADR 4.0), adr-index, risk-register, traceability
docs/decisions/     ADRs for this framework
examples/           sample brief (Kafka event backbone)
evals/cases/<case>/ brief.md + hidden expected.md
scripts/            check.sh, guard-expected.sh
experiments/<NNN-name>/   created in the project you run it in; local only, git-ignored
```

## Usage
1. `/arch:new event-backbone Choose the event backbone for order and billing events: Kafka, RabbitMQ or SQS/SNS` creates `experiments/001-event-backbone/` and interviews you until the brief passes the rubric. A finished sample brief is in [examples/event-backbone/brief.md](examples/event-backbone/brief.md).
2. `/arch:run 001-event-backbone` → review the shortlist → `/arch:run 001-event-backbone` again.
3. `/arch:decide 001-event-backbone approve "Kafka in KRaft mode; confirm S1/S2 with a POC later"` writes `adr.md` and reports time to decision.

## Building blocks
| block | where | role |
|-------|-------|------|
| Agents | `agents/` | one role and process per stage; preload the skills they need |
| Command skills | `skills/{new,run,decide,adr,eval}` | orchestration and architect gates; run only when you type them |
| Knowledge skills | `skills/<practice>/` | reusable architecture knowledge, one practice each; `ground-rules` is preloaded into every agent |
| Hooks | `hooks/hooks.json` | rules that must always hold |
| Templates | `templates/` | artefact formats |

## Modes
- **paper-study** (default): no experiments. Validate reviews the evidence chain; criteria that need a POC stay `Unproven` and come with a proposed experiment.
- **experiment**: Experiment agents run bounded POCs; Validate also reproduces them.

## Framework decisions
Every call that shapes this framework is an ADR in [docs/decisions/](docs/decisions/README.md). Record new ones with `/arch:adr "<title>"`.

## Evaluating the framework
`/arch:eval <case>` runs the pipeline on a case with a known outcome and scores it (option recall, risk recall, citation accuracy, overclaiming, traceability gaps, time vs baseline). A hook blocks any read of `expected.md` outside the scoring step. Results stay local in `experiments/`.

## Rules
- Every claim carries an evidence label: **Direct**, **Indirect** or **None**.
- Experiments run only in isolated environments named in the brief.
- Validate traces every claim (C/H/S/F/O/X ids), spot-checks cited sources and red-teams the recommendation; in experiment mode it also re-runs every `run.sh`.
- Pilot metric is time to validated decision (`log.md`), not number of POCs.

`experiments/` is local working state and is git-ignored. Only the framework is versioned.

## Acknowledgements
Some agent guidance is adapted from [ECC](https://github.com/affaan-m/ECC) (MIT licence, © 2026 Affaan Mustafa): untrusted-content handling, current-state analysis, the system design completeness checklist, growth horizons, architecture red flags, the ADR lifecycle and index, iteration-to-iteration feedback, and the five-axis output rubric. Wording is our own.
