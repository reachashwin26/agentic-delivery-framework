# Delivery Lifecycle & Traceability

Three stages, each with lead agents, automated quality gates, and a human exit gate. The thread
that runs through all three is **Gherkin**: requirements authored in discovery become the test
suite and UAT scripts in build and validation, giving end-to-end traceability from the board to CI.

```
 Stage 1                     Stage 2                          Stage 3
 Discovery & Definition  →   Build & Implementation       →   Validation, Release & Closeout
 Solution Owner, Architect   Developer, Tester,               Tester, DevOps,
                             DevOps, Data Engineer            Solution Owner, Orchestrator

 Gherkin requirements ───────► automated test suites ─────────► UAT scripts (same Gherkin)
 design + contracts  ───────► code to contract     ─────────► release notes + runbooks
 scope baseline (gate) ─────► quality gate (green)  ─────────► release readiness (gate)
```

## Traceability chain

```
context/board/backlog.md (WI-*)
   └─ context/requirements/*.feature (REQ-*)          ← Solution Owner
        └─ context/decisions/ADR-*.md + design + contract   ← Architect
             └─ source code (repo)                          ← Developer / Data Engineer
                  └─ tests + context/artifacts/coverage-matrix.md   ← Tester
                       └─ context/artifacts/release-notes-*.md      ← DevOps
                            └─ context/gates/gate-log.md (sign-off)  ← Orchestrator + human
```

Each link is required. An artifact with no upstream `REQ-*`, or a requirement with no downstream
test, is a traceability gap the Orchestrator must close.

## Gated sync (sign-off before the context layer)

Every link in that chain that lives under `context/` gets there the same way: the owning agent
writes a proposal into `staging/`, a human signs off the gate, and `/sync-context` promotes it.

```
staging/<area>/...  --(human PASS sign-off in gate-log.md)-->  /sync-context  -->  context/<area>/...
```

This makes the gate a real control on flow, not just a note: a downstream agent cannot read an
upstream deliverable until it has been signed and synced. Enforced by the `context-guard` hook
(blocks direct writes to gated `context/` folders) and `sync-context.sh` (refuses to promote
without a named human approver). The `board/` and `gates/` control plane is exempt.

## Gates

| Gate | When | Automated checks | Human sign-off |
|------|------|------------------|----------------|
| Stage 1 exit | end of Discovery | — | scope baseline, requirements, architecture, contracts |
| Per-edit | continuous (Stage 2) | format, lint, type-check (hooks) | — |
| Stage 2 exit | end of Build | full test suite green (hook), coverage matrix | design conformance, quality gate |
| Stage 3 exit | release/closeout | UAT suite green | release readiness, AI-usage summary |

Automated checks are necessary but not sufficient — a green build still needs the human gate.
Conversely, a red hook means the work is not done regardless of human opinion.
