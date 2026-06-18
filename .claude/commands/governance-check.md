---
description: Run a read-only health check of the whole governance control environment.
argument-hint: (no args)
allowed-tools: Read, Bash
---

Audit that the control environment is intact and report the result:

```bash
bash "$CLAUDE_PROJECT_DIR/.claude/hooks/governance-check.sh"
```

It verifies governance files exist and parse, all hooks are present/executable and the full hook
lifecycle is wired, the scope manifest covers all seven agents, the integrity ledger verifies
(data credibility), and the gate log shows recorded sign-offs (accountability). Summarise PASS/FAIL
and call out any `[!!]` item that needs fixing.
