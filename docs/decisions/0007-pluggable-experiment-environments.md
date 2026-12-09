---
status: proposed
date: 2026-12-09
decision-makers: Saurabh
---

# ADR-0007: Run experiments through pluggable environment adapters

## Context and Problem Statement
When POCs resume, experiments need isolated infrastructure. AWS is available first; Proxmox may follow.

## Decision Drivers
* Swap environments without changing agents
* Central spend and teardown controls

## Considered Options
* Adapter contract (provision, exec, collect, teardown) per environment
* Cloud calls inside each experiment's run.sh

## Decision Outcome
Chosen option: "Adapter contract per environment, AWS first". One contract keeps agents environment-agnostic and puts spend guards and teardown in one place. Built and parked on local branch `parked/env-adapters`; deferred by ADR-0006.

### Consequences
* Good, because adding Proxmox is one new adapter.
* Bad, because adapters need maintenance and real-cloud testing before use.

### Confirmation
Revisit when POC execution is un-deferred.

## More Information
AWS nested virtualization on C7i/C8i/M7i/M8i/R7i/R8i: https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/amazon-ec2-nested-virtualization.html (Direct).
