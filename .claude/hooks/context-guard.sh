#!/usr/bin/env bash
# PreToolUse hook (Edit|Write|MultiEdit) — enforces the gated context layer.
# Agents may NOT write deliverables straight into the canonical context/ folders. They must write
# to staging/, and promotion happens only via /sync-context after a recorded human gate sign-off.
# The board and gate-log are the Orchestrator control plane and remain writable.
# Exit 2 blocks the write and returns the message to Claude.
set -uo pipefail

INPUT="$(cat 2>/dev/null || true)"
FILE="$(printf '%s' "$INPUT" | python3 -c 'import sys,json
try:
    d=json.load(sys.stdin); print(d.get("tool_input",{}).get("file_path",""))
except Exception:
    print("")' 2>/dev/null)"

[ -z "${FILE:-}" ] && exit 0

# Normalise to a repo-relative-ish form for matching.
case "$FILE" in
  *"/context/requirements/"*|*"/context/decisions/"*|*"/context/artifacts/"*|*"/context/telemetry/"* \
  | context/requirements/*|context/decisions/*|context/artifacts/*|context/telemetry/*)
    echo "CONTEXT-GUARD BLOCKED: '$FILE' is in the gated context layer." >&2
    echo "Write the artifact to the matching staging/ folder instead." >&2
    echo "It is synced to context/ only after a human signs off the gate (run /sync-context)." >&2
    echo "Per CLAUDE.md: human sign-off is mandatory before data is synced to the context layer." >&2
    exit 2
    ;;
esac
exit 0
