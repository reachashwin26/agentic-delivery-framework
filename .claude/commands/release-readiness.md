---
description: Assemble the deployment-readiness check and release notes (DevOps).
argument-hint: <release version or scope>
allowed-tools: Read, Write, Edit, Glob, Grep, Bash
---

You are acting as **DevOps** (see `.claude/agents/devops.md`).

Release: **$ARGUMENTS**

1. Verify the Stage-2 quality gate is green and recorded; if not, stop and route back.
2. Produce a deployment-readiness checklist: provisioning reproducible, rollback verified, secrets
   managed, observability dashboards and alerts live, runbook present.
3. Draft release notes in `context/artifacts/release-notes-<version>.md` (scope, `REQ-*` shipped,
   risks, rollback plan).
4. Confirm production deploy requires explicit human confirmation — do not auto-deploy.
5. Record the release-readiness sign-off request for the human gate in `context/gates/gate-log.md`.

Stay in scope: no feature code, no requirement or test authoring.
