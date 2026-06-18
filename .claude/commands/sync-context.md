---
description: Promote staged artifacts into the canonical context layer AFTER a human gate sign-off.
argument-hint: <scope token, e.g. REQ-AUTH-1 or "Stage 1">
allowed-tools: Read, Grep, Bash
---

Sync staged work into the shared context layer for scope: **$ARGUMENTS**

This is the **only** sanctioned path for data to enter `context/`. Human sign-off is mandatory
before any sync — agents accelerate the work, they do not replace accountability.

Steps:
1. Confirm the agent's Definition of Done is met and the proposed artifacts are present under
   `staging/`.
2. Verify a human gate sign-off exists for this scope: a PASS row in `context/gates/gate-log.md`
   with a real human approver. If it is missing, **stop and request the sign-off** — do not sync.
3. Run the gated promotion (it independently re-checks the gate-log and refuses otherwise):

   ```bash
   bash "$CLAUDE_PROJECT_DIR/.claude/hooks/sync-context.sh" "$ARGUMENTS"
   ```

4. Report what was promoted. The script appends a SYNCED record to `context/gates/gate-log.md`
   for the audit trail.

Reminder: writing deliverables directly into context/requirements|decisions|artifacts|telemetry
is blocked by the context-guard hook. Always stage first, gate, then sync.
