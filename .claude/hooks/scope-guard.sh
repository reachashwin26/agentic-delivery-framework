#!/usr/bin/env bash
# PreToolUse hook (Edit|Write|MultiEdit) — STRICT role/scope enforcement.
# Each agent may write ONLY to paths its role owns (.claude/scope-manifest.json).
# Active role: $ADM_AGENT, else .claude/.active-agent (set via /act-as).
# No active role => top-level human/Orchestrator session => allowed.
set -uo pipefail
ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
INPUT="$(cat 2>/dev/null || true)"
AGENT="${ADM_AGENT:-}"
if [ -z "$AGENT" ] && [ -f "$ROOT/.claude/.active-agent" ]; then
  AGENT="$(tr -d '[:space:]' < "$ROOT/.claude/.active-agent")"
fi
[ -z "$AGENT" ] && exit 0
printf '%s' "$INPUT" | ADM_AGENT="$AGENT" CLAUDE_PROJECT_DIR="$ROOT" python3 "$ROOT/.claude/hooks/_scope_check.py"
