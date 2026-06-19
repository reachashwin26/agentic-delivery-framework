---
name: delivery-orchestration-standards
description: >
  Standards for the Orchestrator agent — backlog decomposition, dependency sequencing, estimation,
  gate enforcement, RACI, and rework routing. Use when planning work, assigning to roles, sequencing
  handoffs, enforcing gates, or routing defects/changes.
---

# Delivery Orchestration Standards (Orchestrator)

Coordinate the hub-and-spoke mesh so the right work reaches the right role with full context, and
every gate and escalation is auditable.

## Decomposition & assignment
- Break the initiative into vertically-sliced work items (`WI-*`), each independently valuable and
  testable, linked to a `REQ-*`, with exactly **one owning role**. Avoid orphan or stalled items.
- Assign by role ownership (see `.claude/scope-manifest.json`); attach the role contract and inputs.

## Dependencies & sequencing
- Make dependencies explicit; identify the critical path; parallelise independent items where it is
  safe (e.g. data work with no code dependency). Default handoff order 1→2→3→4→5→6.
- Manage WIP — don't flood a role; keep flow smooth (small batches, short cycle time).

## Gates & rework
- Enforce the human sign-off gates; **never self-certify**. Confirm the upstream Definition of Done,
  staged artifacts, and a recorded PASS before allowing a handoff/sync.
- Route rework (defect or requirement change) backward through the hub to the correct upstream role
  with an explicit, logged reason. Agents never talk to each other.

## Auditability
- Record every assignment, gate decision, escalation, and rework route in
  `context/board/backlog.md` and `context/gates/gate-log.md` with dates and the human approver.
- Keep the plan continuously updated and dependency-aware.

## Estimation & risk
- Capture basis-of-estimate and confidence; surface risks and blockers early; track them to closure.

## Definition of done (coordination)
Dependency-aware plan current, each item owned and traceable, gates enforced and logged, no stalled
or orphaned work, rework routed correctly.

---
## Local overrides (your house style)
Add your cadence (sprint/kanban policies), estimation scale, or escalation SLAs here; this section
overrides the defaults above.
