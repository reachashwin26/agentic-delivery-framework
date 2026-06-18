# Stage 2 — Build & Implementation

**Lead agents:** Developer (3), Tester (4), DevOps (5), Data Engineer (6)

## Purpose
Implement to the approved design and contracts, prove quality with automated suites derived from
the Gherkin requirements, and stand up reproducible pipelines and the governed data/ML layer.

## Activities & owners
| Activity | Owner | Output |
|----------|-------|--------|
| Implement services to spec + unit tests | Developer | source code, `artifacts/api/*` |
| E2E/regression/load/security suites | Tester | tests, `artifacts/coverage-matrix.md`, `telemetry/test-report-*` |
| Pipelines, provisioning, observability | DevOps | IaC/CI, `artifacts/runbooks/*`, `telemetry/observability.md` |
| Data model, pipelines, analytics, ML | Data Engineer | `artifacts/data-model.md`, `artifacts/datasets.md`, `telemetry/data-quality.md` |

## Suggested commands
`/generate-tests`, `/orchestrate`, `/handoff`, `/gate-check 2`

## Quality gates (automated via hooks)
Format + lint and type-check run on every edit; the test suite runs on session stop. The work is
not done while any hook is red.

## Exit gate (human sign-off required)
Green quality gate (tests pass, coverage matrix complete) and design conformance. Defects route
back to the Developer via the Orchestrator. Record in `context/gates/gate-log.md`.

> **Stage outputs are gated.** Agents write the deliverables above to `staging/`. They are synced
> into `context/` only after the human exit-gate sign-off is recorded — run `/sync-context <scope>`.
