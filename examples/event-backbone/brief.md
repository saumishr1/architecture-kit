# Brief: Event backbone for order and billing services

> Illustrative sample. It shows a brief that passes the brief rubric (`templates/brief-rubric.md`). The numbers are examples, not ESDS requirements.

- **Slug:** 001-event-backbone
- **Architect:** Saurabh
- **Decision deadline:** 2027-01-15
- **Mode:** paper-study

## Decision
Choose the event backbone for order and billing events: Apache Kafka, RabbitMQ or Amazon SQS/SNS.

## Problem
Order and billing services exchange events over point-to-point REST calls. Peak traffic causes cascading timeouts, and new consumers (analytics, notifications) need the same events without new integrations.

## Constraints (hard)
- C1: Must run in our own data centres; no dependency on a single public cloud's managed service for production.
- C2: Events must be retained for at least 7 days and be replayable by new consumers.
- C3: Team of 4 platform engineers operates it; no new vendor licence spend.

## Hypotheses
- H1: Kafka with 3 brokers and replication factor 3 sustains 50,000 msg/s (1 KB) at p99 publish latency < 50 ms.
- H2: Kafka's per-partition ordering is enough to keep each order's events in order without application-level sequencing.
- H3: Running Kafka in KRaft mode (no ZooKeeper) is within the operating capacity of a 4-person team.

## Success criteria (measurable)
| id | traces to | metric | threshold | how measured | threshold source |
|----|-----------|--------|-----------|--------------|------------------|
| S1 | H1 | sustained throughput, 1 KB messages | ≥ 50,000 msg/s | published benchmark on comparable hardware; POC-only for confirmation | 3× current peak (16,000 msg/s) |
| S2 | H1 | p99 publish latency at S1 load | < 50 ms | published benchmark; POC-only for confirmation | order-service SLA budget |
| S3 | C2 | retention and replay | ≥ 7 days, consumer can replay from offset/time | product documentation | audit requirement |
| S4 | H2 | per-key ordering guarantee | yes/no | product documentation and semantics | business rule: order events in order |
| S5 | H3, C3 | routine operations (upgrade, broker replacement, rebalancing) | each documented and doable without vendor support | documentation plus case studies | team size |
| S6 | C1 | runs self-hosted | yes/no | product documentation | data-centre policy |

## Quality-attribute scenarios
| id | attribute | source → stimulus | environment | artifact | response | response measure | weight |
|----|-----------|-------------------|-------------|----------|----------|------------------|--------|
| QA1 | performance | order service → 3× peak burst (48,000 msg/s) for 10 min | normal operation | backbone | accepts and delivers all events | p99 publish < 50 ms, zero loss | H |
| QA2 | availability | infrastructure → one broker node fails | peak load | backbone cluster | fails over without manual action | no acknowledged message lost; producers recover < 30 s | H |
| QA3 | modifiability | product team → adds a new consumer (analytics) | development | event topics | consumes history without producer changes | new consumer live in < 1 day, replays 7 days | M |
| QA4 | operability | platform team → rolling version upgrade | business hours | cluster | upgrades without downtime | zero consumer-visible outage; < 4 engineer-hours | M |
| QA5 | cost | finance → annual review | steady state | infrastructure + people | stays within budget | ≤ current REST integration run cost + 20% | L |

## Out of scope
- Schema registry and event schema governance.
- Migrating existing REST integrations.

## Environment available for experiments
None (paper study). S1 and S2 need a POC to confirm.

## Time box
2 days of agent time.
