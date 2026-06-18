#!/usr/bin/env bash
# Accountability hook — append one structured line to context/audit/audit-log.jsonl per event.
# Wired to SessionStart, UserPromptSubmit, PostToolUse, SubagentStop, Stop, SessionEnd, PreCompact.
# Never blocks: always exits 0. Records who (active role), when (UTC), and what (event/tool/target).
set -uo pipefail
ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
LOG="$ROOT/context/audit/audit-log.jsonl"
AGENT="${ADM_AGENT:-}"
if [ -z "$AGENT" ] && [ -f "$ROOT/.claude/.active-agent" ]; then
  AGENT="$(tr -d '[:space:]' < "$ROOT/.claude/.active-agent")"
fi
[ -z "$AGENT" ] && AGENT="orchestrator/human"
AUDIT_LOG="$LOG" AGENT="$AGENT" FALLBACK="${1:-event}" python3 "$ROOT/.claude/hooks/_audit_write.py" 2>/dev/null || true
exit 0
