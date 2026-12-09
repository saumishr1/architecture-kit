# Brief: <title>

- **Slug:** <NNN-short-name>
- **Architect:** <name>
- **Decision deadline:** <YYYY-MM-DD>
- **Mode:** paper-study | experiment

## Decision
<One sentence: what will be chosen between, e.g. "Choose the message broker for order events: Kafka, RabbitMQ or SQS.">

## Problem
<Why this decision is needed now. One paragraph.>

## Constraints (hard)
- C1: <e.g. must run on existing on-prem clusters>
- C2: <e.g. no new vendor licences>

## Hypotheses
- H1: <falsifiable statement, e.g. "Kafka with 3 brokers sustains 50,000 msg/s at p99 publish latency < 50 ms">
- H2:

## Success criteria (measurable)
| id | traces to | metric | threshold | how measured | threshold source |
|----|-----------|--------|-----------|--------------|------------------|
| S1 | H1 | | | <experiment, or in paper-study: spec / published benchmark / case study; or POC-only> | <SLA, baseline, standard> |
| S2 | | | | | |

## Out of scope
- 

## Environment available for experiments
<Experiment mode only. Sandboxes the Experiment agent may use. "None" means harness-only.>

## Time box
<Total budget for the run, e.g. 2 days of agent time.>
