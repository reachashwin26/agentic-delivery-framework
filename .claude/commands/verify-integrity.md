---
description: Verify synced context data still matches its signed SHA-256 (tamper-evidence).
argument-hint: (no args)
allowed-tools: Read, Bash
---

Verify the credibility of the shared context layer.

Run the verifier, which re-hashes every artifact in `context/audit/integrity-ledger.csv` and compares
it to the value recorded at sign-off:

```bash
bash "$CLAUDE_PROJECT_DIR/.claude/hooks/verify-integrity.sh"
```

Report the result. If anything is `TAMPERED` or `MISSING`, the context layer is no longer
trustworthy: do not build on it. Identify what changed, and route any legitimate change back through
the gate (`/gate-check`) and a fresh `/sync-context` so it is re-signed and re-hashed.
