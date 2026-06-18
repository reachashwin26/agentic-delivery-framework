#!/usr/bin/env bash
# PostToolUse hook — format + lint the file that was just edited/written.
# Polyglot: runs the Node toolchain for JS/TS files and the Python toolchain for .py files.
# Designed to be safe to run anywhere: if a tool isn't installed, it is skipped, not failed.
set -uo pipefail

# Claude Code passes the tool call as JSON on stdin. Pull out the edited file path.
INPUT="$(cat 2>/dev/null || true)"
FILE="$(printf '%s' "$INPUT" | python3 -c 'import sys,json;
try:
    d=json.load(sys.stdin); print(d.get("tool_input",{}).get("file_path",""))
except Exception:
    print("")' 2>/dev/null)"

[ -z "${FILE:-}" ] && exit 0
[ ! -f "$FILE" ] && exit 0

have() { command -v "$1" >/dev/null 2>&1; }

case "$FILE" in
  *.js|*.jsx|*.ts|*.tsx|*.mjs|*.cjs|*.json|*.css|*.md)
    if have npx; then
      npx --no-install prettier --write "$FILE" >/dev/null 2>&1 || true
      npx --no-install eslint --fix "$FILE" >/dev/null 2>&1 || true
    fi
    ;;
esac

case "$FILE" in
  *.py)
    if have ruff;  then ruff check --fix "$FILE" >/dev/null 2>&1 || true; ruff format "$FILE" >/dev/null 2>&1 || true; fi
    if have black; then black -q "$FILE" >/dev/null 2>&1 || true; fi
    ;;
esac

exit 0
