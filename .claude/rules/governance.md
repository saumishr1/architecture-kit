# Governance rules (always on)

- The architect owns assumptions, risk acceptance and final decisions. Agents research, design, test and recommend; they never approve.
- Never change a weight, threshold or constraint the architect set in a brief. Flag disagreements under "Needs architect input".
- Every change to this framework's structure (agents, commands, skills, rules, templates, gates) needs an ADR in `docs/decisions/` (use `/arch-adr`). Only the architect moves an ADR out of `proposed`.
- `experiments/` is local working state and is never committed.
