# ArchitectureKit — Architecture by Experimentation

A Claude Code plugin (`arch`) that turns an architecture question into cited evidence, risks and a recommendation. The architect frames the problem and makes the decision; agents do the discovery. Built on SEI quality-attribute scenarios, ATAM-style analysis, the C4 model, ISO/IEC 25010 attribute names and MADR decision records.

```
ARCHITECT: problem + constraints + weighted quality scenarios            /arch:new
        │  Gate 0: brief passes the rubric
        ▼
 [Current state] ─► Research ─► Design                                    /arch:run
        │  Gate 1: architect approves the shortlist
        ▼
 [Experiment ×N] ─► Security review ∥ Cost model ─► Validate
        │  Gate 2: evidence, risks, recommendation
        ▼
ARCHITECT: approve / reject / refine → ADR                              /arch:decide
```

## Quick start (first experiment, on your laptop)
Needs Claude Code with internet access. No cloud or POC environment is used in the default paper-study mode.

1. **Install** (once):
   ```
   /plugin marketplace add saumishr1/architecture-kit
   /plugin install arch@architecture-kit
   ```
   Restart Claude Code or run `/reload-plugins`. `/arch:` should now autocomplete.
2. **Open the repo the decision is about** (or any empty folder for a greenfield question) and run:
   ```
   /arch:new event-backbone Choose the event backbone for order and billing events: Kafka, RabbitMQ or SQS/SNS
   ```
   It creates `experiments/001-event-backbone/`, adds `experiments/` to `.gitignore`, and interviews you until the brief passes the rubric (measurable criteria, weighted scenarios, deadline). Drop any specs or internal designs into `experiments/001-event-backbone/references/`. A finished example brief: [examples/event-backbone/brief.md](examples/event-backbone/brief.md).
3. **Run**:
   ```
   /arch:run 001-event-backbone
   ```
   It stops after Design to show you the shortlist. Approve or edit `design.md`, then run the same command again to continue through security, cost and validation.
4. **Decide**:
   ```
   /arch:decide 001-event-backbone approve "Kafka in KRaft mode; confirm throughput with a POC later"
   ```
   Writes `adr.md` and reports time to decision.

What you get in `experiments/001-event-backbone/`: `research.md`, `design.md` (C4 diagrams, weighted matrix), `validation/security.md`, `validation/cost.md`, `validation/review.md`, `validation/risk-register.md`, `validation/traceability.md`, `evidence.md`, `adr.md`, and `log.md` with timings.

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
agents/             current-state, research, design, experiment,
                    security-reviewer, cost-analyst, validate       → arch:research, …
skills/             commands: new, run, decide, adr, eval          → /arch:new, …
                    knowledge: ground-rules, evidence-grading, quality-attribute-scenarios, atam-review,
                    system-design-checklist, architecture-red-flags, c4-diagrams, architecture-decision-records
hooks/hooks.json    SessionStart check · guard on eval answers · lint of experiment artefacts
templates/          brief, brief-rubric, current-state, research, design, result, security, cost, review,
                    evidence, risk-register, traceability, adr (MADR 4.0), adr-index
docs/decisions/     ADRs for this framework
examples/           sample brief (Kafka event backbone)
evals/cases/<case>/ brief.md + hidden expected.md
scripts/            check.sh, guard-expected.sh, lint-artifact.sh, session-check.sh
experiments/<NNN-name>/   created in the project you run it in; local only, git-ignored
```

## Building blocks
| block | where | role |
|-------|-------|------|
| Agents | `agents/` | one role per stage plus security and cost specialists; each preloads the skills it needs |
| Command skills | `skills/{new,run,decide,adr,eval}` | orchestration and architect gates; run only when you type them |
| Knowledge skills | `skills/<practice>/` | reusable architecture knowledge, one practice each; `ground-rules` is preloaded into every agent |
| Hooks | `hooks/hooks.json` | checks that must always run: artefact lint, eval-answer guard, session check |
| Templates | `templates/` | one format per artefact |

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
