#!/usr/bin/env bash
# Stop hook — the quality gate. Runs the test suites before a session is allowed to "finish".
# A red suite means the work is NOT done: exit 2 tells Claude to keep going and fix it.
set -uo pipefail

ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
have() { command -v "$1" >/dev/null 2>&1; }
STATUS=0

# --- Node / TypeScript ---------------------------------------------------------------------
if [ -f "$ROOT/package.json" ]; then
  if grep -q '"test"' "$ROOT/package.json" 2>/dev/null && have npm; then
    echo "Running Node test suite (npm test)..." >&2
    if ! (cd "$ROOT" && npm test --silent 2>&1); then
      echo "QUALITY GATE FAILED: Node tests are red." >&2
      STATUS=2
    fi
  fi
fi

# --- Python --------------------------------------------------------------------------------
if [ -f "$ROOT/pyproject.toml" ] || [ -f "$ROOT/pytest.ini" ] || [ -d "$ROOT/tests" ]; then
  if have pytest; then
    echo "Running Python test suite (pytest)..." >&2
    if ! (cd "$ROOT" && pytest -q 2>&1); then
      echo "QUALITY GATE FAILED: Python tests are red." >&2
      STATUS=2
    fi
  fi
fi

if [ "$STATUS" -ne 0 ]; then
  echo "Do not declare the work done while the quality gate is red. Fix the failures." >&2
fi
exit $STATUS
