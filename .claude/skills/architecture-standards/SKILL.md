---
name: architecture-standards
description: >
  Standards for the Architect agent — system design, edge-case enumeration, ADRs, interface
  contracts, and diagrams. Use when designing components/data/integration, writing ADRs, or
  defining API/schema/event contracts.
---

# Architecture Standards (Architect)

Produce a buildable blueprint with contracts locked before build, and capture the reasoning.

## Design approach
- Drive design from the validated `REQ-*` and their edge cases; **enumerate edge cases explicitly**
  (failure modes, partial failure, retries/idempotency, concurrency, scale/peak, security, data
  lifecycle) and resolve each in the design.
- Apply sound principles: clear module boundaries and high cohesion / low coupling, SOLID,
  separation of concerns, statelessness where possible (12-Factor), and design for testability and
  observability.
- Prefer simple, evolvable designs (YAGNI); justify any added complexity against a requirement.
- Address the quality attributes of **ISO/IEC 25010** that matter for the use case (performance,
  security, reliability, maintainability, scalability) with explicit targets.

## Diagrams
- Use the **C4 model** (Context → Container → Component) for structure; sequence diagrams for key
  flows. Keep diagrams in version control (e.g. Mermaid) alongside the design.

## Interface contracts (lock before build)
- APIs: OpenAPI; events: a schema (e.g. JSON Schema/Avro) with explicit versioning. Define error
  shapes, status codes, idempotency, pagination, auth, and backward-compatibility rules.
- Contracts are the agreement the Developer builds to — a change after lock is an escalation, not an
  edit.

## ADRs (Architecture Decision Records)
- One ADR per significant decision using the template (`context/decisions/ADR-template.md`,
  Michael Nygard format): context, decision, alternatives considered, consequences, traceability.
- Record the rationale and the rejected options — credibility comes from showing the trade-off.

## Definition of done
Approved design with edge cases resolved, C4 diagrams, locked interface contracts, ADRs for every
significant decision, and full trace to `REQ-*`.

---
## Local overrides (your house style)
Add reference architectures, approved tech radar, or mandatory patterns here; this section overrides
the defaults above.
