---
description: Declare the active role for this session so scope-guard enforces that agent's lane.
argument-hint: <orchestrator|solution-owner|architect|developer|tester|devops|data-engineer>
allowed-tools: Read, Bash
---

Set the active agent role to: **$ARGUMENTS**

This activates strict scope enforcement for the session. While a role is active, the `scope-guard`
hook blocks any write outside that role's lane (per `.claude/scope-manifest.json`) and tells you to
route the work back to the Orchestrator.

1. Validate that "$ARGUMENTS" is one of the seven roles in `.claude/scope-manifest.json`.
2. Record it:

   ```bash
   echo "$ARGUMENTS" > "$CLAUDE_PROJECT_DIR/.claude/.active-agent"
   ```

3. Read and adopt that role's contract in `.claude/agents/$ARGUMENTS.md` — work strictly within its
   responsibilities, inputs, outputs, and definition of done.

To clear the role (return to an unrestricted Orchestrator/human session):

```bash
rm -f "$CLAUDE_PROJECT_DIR/.claude/.active-agent"
```

Tip: when the Orchestrator delegates to a subagent non-interactively, set `ADM_AGENT=<role>` in the
environment instead — `scope-guard` checks that first.
