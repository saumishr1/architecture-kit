---
name: system-design-checklist
description: Completeness checklist and growth-horizon analysis for a candidate architecture. Use when sketching design options or reviewing whether a design is complete enough to decide on.
---

# System design checklist

Mark each item ✓ (covered in the sketch), ✗ (gap) or n/a, with one line of evidence. A ✗ must become a risk or be justified.

## Non-functional
- Performance target and how the design meets it
- Scalability approach (horizontal / vertical / partitioning)
- Availability target and redundancy
- Security controls: authentication, authorisation, data protection in transit and at rest, least privilege, secrets handling
- Compliance and data-residency constraints

## Technical
- Component responsibilities and boundaries
- Data flow and data ownership
- Integration points and contracts (APIs, events, schemas, versioning)
- Consistency model (strong / eventual) and where it matters
- Error handling, retries, idempotency, failure isolation
- Testing approach

## Operations
- Deployment and rollback
- Monitoring, alerting and SLOs
- Backup, recovery, RPO/RTO
- Upgrade path and version skew
- Capacity planning
- Ownership and on-call

## Growth horizons
For each option, at **1×, 10×, 100×** of the brief's load or scale: what holds, what must change, and the evolution path. Flag any option that needs a rewrite rather than an incremental step to reach 10×.
