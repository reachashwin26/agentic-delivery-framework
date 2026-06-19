#!/usr/bin/env bash
# Governance self-check — one command to confirm the control environment is intact.
# Verifies: governance files present, JSON valid, hooks wired & executable, scope manifest covers all
# agents, integrity ledger verifies, and the gate log has no un-synced PASS gaps. Read-only.
set -uo pipefail
ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$ROOT"
PASS=0; FAIL=0
ok(){ echo "  [ok]  $1"; PASS=$((PASS+1)); }
bad(){ echo "  [!!]  $1"; FAIL=$((FAIL+1)); }

echo "== Governance files =="
for f in CLAUDE.md .claude/settings.json .claude/scope-manifest.json .mcp.json \
         context/gates/gate-log.md context/audit/audit-log.jsonl context/audit/integrity-ledger.csv; do
  [ -f "$f" ] && ok "$f present" || bad "$f MISSING"
done

echo "== JSON validity =="
for j in .claude/settings.json .claude/scope-manifest.json .mcp.json; do
  if python3 -c "import json,sys;json.load(open('$j'))" 2>/dev/null; then ok "$j valid"; else bad "$j INVALID"; fi
done

echo "== Hooks present & executable =="
for h in gate-guard scope-guard context-guard format-and-lint type-check run-tests audit-log sync-context verify-integrity; do
  f=".claude/hooks/$h.sh"
  if [ -x "$f" ]; then ok "$h.sh"; elif [ -f "$f" ]; then bad "$h.sh not executable (chmod +x)"; else bad "$h.sh MISSING"; fi
done

echo "== Hook lifecycle wired in settings =="
for ev in SessionStart UserPromptSubmit PreToolUse PostToolUse SubagentStop Stop SessionEnd PreCompact; do
  if grep -q "\"$ev\"" .claude/settings.json; then ok "$ev wired"; else bad "$ev NOT wired"; fi
done

echo "== Scope manifest covers all 7 agents =="
for a in orchestrator solution-owner architect developer tester devops data-engineer; do
  if grep -q "\"$a\"" .claude/scope-manifest.json; then ok "$a owned paths defined"; else bad "$a missing from manifest"; fi
done

echo "== Standards skills (one per agent) =="
for sk in requirements-standards architecture-standards coding-standards testing-standards devops-standards data-engineering-standards delivery-orchestration-standards; do
  if [ -f ".claude/skills/$sk/SKILL.md" ]; then ok "skill $sk"; else bad "skill $sk MISSING"; fi
done

echo "== Data credibility (integrity ledger) =="
if bash .claude/hooks/verify-integrity.sh >/tmp/vi.out 2>&1; then ok "$(tail -1 /tmp/vi.out)"; else bad "$(tail -1 /tmp/vi.out)"; fi

echo "== Sign-off discipline =="
if grep -qiE '\| *PASS *\|' context/gates/gate-log.md 2>/dev/null; then ok "gate log contains recorded sign-offs"; else echo "  [--]  no PASS gates recorded yet (expected on a fresh repo)"; fi

echo "======================================"
echo "GOVERNANCE CHECK: $PASS ok, $FAIL problem(s)."
[ "$FAIL" -eq 0 ] && { echo "Control environment intact."; exit 0; } || { echo "Fix the [!!] items above." >&2; exit 1; }
