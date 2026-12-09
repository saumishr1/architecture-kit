# ArchitectureKit — Architecture by Experimentation

Claude Code subagents that turn an architecture question into measured evidence and a recommendation. The architect frames the problem and makes the decision; agents do the discovery.

```
ARCHITECT: problem + constraints + measurable success criteria   (/arch-new)
        │  Gate 0: brief passes templates/brief-rubric.md
        ▼
  Research ──► Design ──► [Experiment ×N, experiment mode only] ──► Validate (review)   (/arch-run)
                  │  Gate 1: architect approves shortlist
                  ▼
EVIDENCE: measurements + risks + recommendation
        │  Gate 2
        ▼
ARCHITECT: approve / reject / refine → ADR                         (/arch-decide)
```

## Layout
```
.claude/agents/     arch-research, arch-design, arch-experiment, arch-validate
.claude/commands/   arch-new, arch-run, arch-decide, arch-eval, arch-adr
.claude/skills/     evidence-grading, quality-attribute-scenarios, atam-review, system-design-checklist,
                    architecture-red-flags, c4-diagrams, architecture-decision-records
.claude/rules/      evidence, governance (always on); experiments (scoped to experiments/**)
templates/          brief.md, brief-rubric.md, evidence.md, adr.md (MADR 4.0), adr-index.md, risk-register.md, traceability.md
experiments/<NNN-name>/        (local only, git-ignored)
    brief.md  log.md  research.md  design.md
    runs/<experiment-id>/{run.sh, raw/, result.md}
    validation/review.md  evidence.md  adr.md
docs/decisions/     ADRs for the framework itself (MADR 4.0)
examples/           sample brief (Kafka event backbone)
evals/cases/<case>/ brief.md + hidden expected.md (test set for the framework)
scripts/check.sh    structural check
```

## Usage
1. Open the repo in Claude Code.
2. `/arch-new event-backbone Choose the event backbone for order and billing events: Kafka, RabbitMQ or SQS/SNS` — creates `experiments/001-event-backbone/` and interviews you until the brief passes the rubric. A finished sample brief is in [examples/event-backbone/brief.md](examples/event-backbone/brief.md).
3. `/arch-run 001-event-backbone` → review the shortlist → `/arch-run 001-event-backbone` again.
4. `/arch-decide 001-event-backbone approve "Kafka in KRaft mode; confirm S1/S2 with a POC later"` → writes `adr.md` and reports time to decision.

## Building blocks
| block | where | role |
|-------|-------|------|
| Agents | `.claude/agents/` | one role and process per stage; preload the skills they need |
| Commands | `.claude/commands/` | orchestration and architect gates |
| Skills | `.claude/skills/` | reusable architecture knowledge, one practice each |
| Rules | `.claude/rules/` | always-on constraints |
| Templates | `templates/` | artefact formats |

## Modes
- **paper-study** (default): no experiments. Validate reviews the evidence chain; criteria that need a POC stay `Unproven` and come with a proposed experiment.
- **experiment**: Experiment agents run bounded POCs; Validate also reproduces them.

## Framework decisions
Every call that shapes this framework is an ADR in [docs/decisions/](docs/decisions/README.md). Record new ones with `/arch-adr "<title>"`.

## Evaluating the framework
`/arch-eval <case>` runs the pipeline on a case with a known outcome and scores it (option recall, risk recall, citation accuracy, overclaiming, traceability gaps, time vs baseline). Subagents are denied Read on `expected.md`. Results stay local in `experiments/`.

## Rules
- Every claim carries an evidence label: **Direct**, **Indirect** or **None**.
- Experiments run only in isolated environments named in the brief.
- Validate traces every claim (C/H/S/F/O/X ids), spot-checks cited sources and red-teams the recommendation; in experiment mode it also re-runs every `run.sh`.
- Pilot metric is time to validated decision (`log.md`), not number of POCs.

`experiments/` is local working state and is git-ignored. Only the framework is versioned.

## Acknowledgements
Some agent guidance is adapted from [ECC](https://github.com/affaan-m/ECC) (MIT licence, © 2026 Affaan Mustafa): untrusted-content handling, current-state analysis, the system design completeness checklist, growth horizons, architecture red flags, the ADR lifecycle and index, iteration-to-iteration feedback, and the five-axis output rubric. Wording is our own.
