# Stage 1 — Discovery & Definition

**Lead agents:** Solution Owner (1), Architect (2)

## Purpose
Turn stakeholder needs into a signed scope baseline and a build-ready, contract-backed design.
Requirements written here as **Gherkin** become the test suite and UAT scripts in later stages.

## Activities & owners
| Activity | Owner | Output (in `context/`) |
|----------|-------|------------------------|
| Requirements elicitation & validation (Gherkin) | Solution Owner | `requirements/*.feature` |
| Scope, SOW/SPW, timeline | Solution Owner | `artifacts/sow.md`, `artifacts/spw.md`, `artifacts/timeline.md` |
| End-to-end design + edge cases | Architect | `artifacts/design/*` |
| Interface contracts | Architect | `artifacts/contracts/*` |
| Architecture decisions | Architect | `decisions/ADR-*.md` |

## Suggested commands
`/intake-requirements`, `/design-review`, `/orchestrate`, `/gate-check 1`

## Exit gate (human sign-off required)
Signed scope baseline (SOW/SPW), validated requirements with acceptance criteria, approved
architecture, and interface contracts locked before build. Record in `context/gates/gate-log.md`.

> **Stage outputs are gated.** Agents write the deliverables above to `staging/`. They are synced
> into `context/` only after the human exit-gate sign-off is recorded — run `/sync-context <scope>`.
