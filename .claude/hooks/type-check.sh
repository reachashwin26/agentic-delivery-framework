#!/usr/bin/env bash
# PostToolUse hook — type-check after an edit.
# Exit 2 surfaces the error back to Claude so it fixes the type break before moving on.
set -uo pipefail

INPUT="$(cat 2>/dev/null || true)"
FILE="$(printf '%s' "$INPUT" | python3 -c 'import sys,json;
try:
    d=json.load(sys.stdin); print(d.get("tool_input",{}).get("file_path",""))
except Exception:
    print("")' 2>/dev/null)"

[ -z "${FILE:-}" ] && exit 0
have() { command -v "$1" >/dev/null 2>&1; }
ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
STATUS=0

case "$FILE" in
  *.ts|*.tsx)
    if [ -f "$ROOT/tsconfig.json" ] && have npx; then
      if ! npx --no-install tsc --noEmit -p "$ROOT/tsconfig.json" 2>&1; then
        echo "TYPE CHECK FAILED (tsc). Fix type errors before continuing." >&2
        STATUS=2
      fi
    fi
    ;;
  *.py)
    if have mypy; then
      if ! mypy "$FILE" 2>&1; then
        echo "TYPE CHECK FAILED (mypy). Fix type errors before continuing." >&2
        STATUS=2
      fi
    fi
    ;;
esac

exit $STATUS
