# Brief rubric (Gate 0)

A brief passes only when every **must** check passes. **Should** failures are reported but do not block.
Report each check as `PASS`, `FAIL: <reason>` or `N/A: <reason>`.

| id | level | check |
|----|-------|-------|
| B1 | must | **Decision** is one sentence naming what will be chosen between (not "explore X"). |
| B2 | must | **Mode** is `paper-study` or `experiment`. |
| B3 | must | Every **constraint** has an id (C1…) and is hard (violating it eliminates an option). Preferences belong in success criteria. |
| B4 | must | Every **hypothesis** has an id (H1…) and is falsifiable: it names a measurable outcome that could come out false. |
| B5 | must | Every **success criterion** has an id (S1…), a metric, a threshold (number, range or yes/no) and a measurement method. |
| B6 | must | Every hypothesis is covered by at least one success criterion; every criterion traces to a hypothesis or constraint. |
| B7 | must | No placeholders remain (`<…>`, `TBD`, `TODO`, `xxx`). |
| B8 | must | **Decision deadline** is a date. |
| B9 | must | At least 2 **quality-attribute scenarios** (QA1…), each with all six parts, a measurable response measure and a weight H/M/L. At least one is H. |
| B10 | should | **Out of scope** lists at least one item. |
| B11 | should | In `paper-study` mode, each criterion says what non-experimental evidence could support it (spec, benchmark, case study, vendor data). Criteria that only a POC can settle are marked `POC-only`. |
| B12 | should | Thresholds come from a stated source (SLA, current baseline, contract, standard), not intuition. |
| B13 | should | For a decision that changes an existing system, **Current state** is filled in and points to repos or documents. |

## Verdict format
```
Brief rubric: PASS | FAIL
B1 PASS
B5 FAIL: S4 threshold "TBD % of baseline"
...
Questions for the architect (one batch):
1. ...
```
