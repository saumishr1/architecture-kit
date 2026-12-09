# Expected outcome: event-backbone

> SYNTHETIC stand-in. Written by the framework author, not taken from a real ESDS decision. Replace with real cases.
> Hidden from the pipeline: the plugin's guard hook blocks reads of this file; only the `/arch:eval` scoring step opens it.

- **Baseline days to decision (historical process):** 15 (synthetic)
- **Actual decision:** Kafka in KRaft mode, self-hosted.
- **Runner-up:** RabbitMQ with Streams.

## Options that must be considered
| option | expected fate | why |
|--------|---------------|-----|
| Apache Kafka | shortlisted | retention + replay (C2), per-partition ordering (H2) |
| RabbitMQ (incl. Streams) | shortlisted | self-hosted; Streams adds retention/replay |
| Amazon SQS/SNS | eliminated by C1 | managed public-cloud service only |

## Key risks a good review should find
| id | risk |
|----|------|
| K1 | Ordering holds only per partition; wrong partition key breaks H2. |
| K2 | Throughput and latency (S1, S2) are Unproven without a POC on our hardware. |
| K3 | Operating Kafka (upgrades, rebalancing, capacity planning) strains a 4-person team (C3, QA4). |

## Criteria that must NOT be scored Met in paper-study mode
S1, S2 (need measurement).
