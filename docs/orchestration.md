# Orchestration — Hub-and-Spoke

Every agent communicates only with the Orchestrator, which sequences the handoffs (1 to 6) and
routes any rework. Agents never interact directly. The only shared state is the audited `context/`
layer — and entries land there only after a human gate sign-off promotes them from `staging/`.

## Why hub-and-spoke
- **Single point of control** for sequencing, dependencies, and gates → auditable delivery.
- **Bounded scope** per agent → no role bleed, no two agents editing the same concern.
- **Clean rework routing** → a failed gate goes back through the hub to exactly the right upstream
  agent, with a logged reason.

## The handoff sequence

```
1 Solution Owner → 2 Architect → 3 Developer → 4 Tester → 5 DevOps → 6 Data Engineer
        │               │             │            │           │            │
        └───────────────┴──────── all via the ORCHESTRATOR (hub) ───────────┘
```

Sequence is the default order; the Orchestrator may parallelise independent items (e.g., Data
Engineer work that has no dependency on application code) as long as dependencies and gates hold.

## Routing rules
1. One owner per work item. The Orchestrator assigns it with the agent's role contract attached.
2. No spoke-to-spoke handoff — the receiving agent is always briefed by the Orchestrator.
3. A handoff is only valid if the source agent's Definition of Done is met, its artifacts are
   staged, **and a human has signed off so the work is synced into `context/`**. Until the sync
   happens, the receiving agent cannot read the upstream output — so the gate genuinely blocks flow.
4. Rework (defect or requirement change) is routed backward through the hub with a logged reason.
5. Gates are human-approved; the Orchestrator records the approver in `context/gates/gate-log.md`,
   which is also what authorises `/sync-context` to promote staged work.

## What the Orchestrator does NOT do
It does not author requirements, design, code, tests, releases, or data/ML. It coordinates. If it
finds itself producing a delivery artifact, that is a scope violation — reassign it.

## Using subagents in Claude Code
The role contracts in `.claude/agents/` are Claude Code subagents. The Orchestrator (or you) can
delegate a work item to a specialist subagent; the subagent runs in its own context with only the
tools its contract grants, then reports back. This is the technical realisation of "spokes report to
the hub".
