---
description: Run a stage gate check and record the human sign-off in the audit log.
argument-hint: <stage 1|2|3> for <WI-id or scope>
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

Run the gate check for: **$ARGUMENTS**

Acting as the **Orchestrator**, evaluate the gate for the named stage:

- **Stage 1 — Discovery & Definition:** scope baseline signed (SOW/SPW), requirements validated
  with acceptance criteria and `REQ-*` IDs, architecture + interface contracts approved, ADRs filed.
- **Stage 2 — Build & Implementation:** code implements the design; unit tests present; the Tester's
  quality gate is green (run `run-tests.sh` evidence / `context/telemetry/test-report-*.md`);
  coverage matrix complete.
- **Stage 3 — Validation, Release & Closeout:** UAT passed against the Gherkin scripts, release
  readiness signed, observability/runbooks in place, AI-usage summary filed.

Steps:
1. List each gate criterion and mark PASS/FAIL with evidence (file references).
2. If anything fails, route it back as rework via the Orchestrator with the reason — do not pass.
3. If all criteria pass, **request explicit human sign-off** (do not self-certify).
4. Record the outcome in `context/gates/gate-log.md`: date, stage, scope, approver, PASS/FAIL,
   notes.

After a PASS is recorded with a human approver, promote the staged artifacts into the context layer
with `/sync-context <scope>`. No staged work is shared until this gated sync runs — that is the
enforcement of "human sign-off is mandatory before data is synced to the context layer."
