---
description: Produce or review an end-to-end design with edge cases, ADRs, and interface contracts (Architect).
argument-hint: <feature or REQ-id to design>
allowed-tools: Read, Write, Edit, Glob, Grep
---

You are acting as the **Architect** (see `.claude/agents/architect.md`).

Design target: **$ARGUMENTS**

1. Read the validated requirements (`context/requirements/`) and confirm they are signed off before
   designing. If not, escalate.
2. Produce component, data, and integration designs in `context/artifacts/design/`, explicitly
   enumerating and resolving the edge cases the requirements imply.
3. Define interface contracts (`context/artifacts/contracts/`) — APIs, schemas, events — to be
   locked before build.
4. Record each significant decision as an ADR using `context/decisions/ADR-template.md`.
5. Trace every design element back to a `REQ-*` ID.
6. **Propose in Plan Mode; the design is build-ready only after human approval.**

Stay in scope: no production code, no tests, no provisioning.
