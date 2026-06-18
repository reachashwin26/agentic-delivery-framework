#!/usr/bin/env bash
# PreToolUse hook (Bash matcher) — the safety rail.
# Blocks destructive/irreversible commands that should never run without explicit human action,
# as a defense-in-depth layer behind .claude/settings.json deny rules.
# Exit 2 blocks the tool call and returns the message to Claude.
set -uo pipefail

INPUT="$(cat 2>/dev/null || true)"
CMD="$(printf '%s' "$INPUT" | python3 -c 'import sys,json;
try:
    d=json.load(sys.stdin); print(d.get("tool_input",{}).get("command",""))
except Exception:
    print("")' 2>/dev/null)"

[ -z "${CMD:-}" ] && exit 0

block() {
  echo "GATE-GUARD BLOCKED: $1" >&2
  echo "This action is destructive/irreversible and requires explicit human execution per CLAUDE.md." >&2
  exit 2
}

shopt -s nocasematch
case "$CMD" in
  *"rm -rf "*)                                   block "recursive force delete" ;;
  *"git push --force"*|*"git push -f"*)          block "force push" ;;
  *"git reset --hard"*)                          block "hard reset (history/work loss)" ;;
  *"git clean -fd"*)                             block "git clean (untracked file wipe)" ;;
  *"terraform destroy"*)                         block "infrastructure teardown" ;;
  *"terraform apply -auto-approve"*)             block "unattended infra apply" ;;
  *"kubectl delete"*)                            block "kubernetes resource deletion" ;;
  *"docker system prune"*)                       block "docker prune" ;;
  *"drop database"*|*"drop table"*)              block "destructive SQL" ;;
  *delete*|*terminate*)
    case "$CMD" in *aws*) block "AWS delete/terminate" ;; esac ;;
  *" | bash"*|*" | sh"*)
    case "$CMD" in *curl*|*wget*) block "pipe-to-shell from network" ;; esac ;;
esac

exit 0
