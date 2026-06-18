# Stage 3 — Validation, Release & Closeout

**Lead agents:** Tester (4), DevOps (5), Solution Owner (1), Orchestrator

## Purpose
Validate against the UAT scripts (the same Gherkin from discovery), release safely, and close out
with a complete audit trail and AI-usage summary.

## Activities & owners
| Activity | Owner | Output |
|----------|-------|--------|
| UAT execution against Gherkin scripts | Tester + Solution Owner | `telemetry/test-report-uat-*` |
| Deployment readiness & release notes | DevOps | `artifacts/release-notes-*.md`, `artifacts/runbooks/*` |
| Final gate enforcement & audit | Orchestrator | `gates/gate-log.md` |
| AI usage summary & prompt library | Solution Owner + Orchestrator | `artifacts/ai-usage-summary.md` |

## Suggested commands
`/release-readiness`, `/gate-check 3`, `/ai-usage-summary`

## Exit gate (human sign-off required)
UAT passed, release readiness signed (rollback verified, observability/runbooks live), and the
AI-usage summary filed with full board → CI traceability. Record in `context/gates/gate-log.md`.

> **Stage outputs are gated.** Agents write the deliverables above to `staging/`. They are synced
> into `context/` only after the human exit-gate sign-off is recorded — run `/sync-context <scope>`.
