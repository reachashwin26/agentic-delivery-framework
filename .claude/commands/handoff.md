---
description: Execute a governed handoff of a work item from one agent to the next via the Orchestrator.
argument-hint: <WI-id> from <agent> to <agent>
allowed-tools: Read, Write, Edit, Glob, Grep
---

Perform a governed handoff for: **$ARGUMENTS**

Acting as the **Orchestrator**, verify and record the handoff:
1. Confirm the source agent's Definition of Done (per its `.claude/agents/*.md` contract) is met
   and its artifacts are persisted under `context/`.
2. Confirm the handoff follows the allowed sequence and is hub-routed (never spoke-to-spoke).
3. Check that all required context is present for the receiving agent (requirements, design,
   contracts, prior artifacts) — the handoff must carry full context.
4. If a human sign-off gate sits between these steps, confirm it is recorded in
   `context/gates/gate-log.md`; if not, **stop and request the sign-off**.
5. Append a handoff entry to `context/board/backlog.md` (owner change, timestamp) and brief the
   receiving agent with the `WI-*`, `REQ-*`, and links to the inputs it needs.

If the source DoD is incomplete or context is missing, **do not hand off** — route it back as
rework with the specific reason.
