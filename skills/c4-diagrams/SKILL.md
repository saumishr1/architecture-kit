---
name: c4-diagrams
description: Conventions for C4 model diagrams in Mermaid. Use when drawing system context or container diagrams for architecture options.
---

# C4 diagrams in Mermaid

Follow the C4 model (c4model.com): Context → Container → Component. Design uses **container** level by default.

## Conventions
- One diagram per option, same layout across options so they can be compared.
- Use Mermaid `flowchart LR` (renders everywhere GitHub renders Markdown).
- Node label: `Name<br/>[Type: technology]<br/>one-line responsibility`.
- Types: Person, Software System (external), Container (app, service, database, queue).
- Edge label: what flows and how, e.g. `order events<br/>[Kafka, async]`.
- Group the system boundary with `subgraph`.
- Mark new or changed containers with `:::new` and define `classDef new stroke-width:3px`.

## Example
```mermaid
flowchart LR
  user[Customer<br/>Person]
  subgraph sys [Order platform]
    api[Order API<br/>Container: Java]
    bus[(Event backbone<br/>Container: Kafka)]:::new
    bill[Billing<br/>Container: Go]
  end
  user -->|places order<br/>HTTPS| api
  api -->|order events<br/>async| bus
  bus -->|order events<br/>async| bill
  classDef new stroke-width:3px
```
