#!/usr/bin/env bash
# Promotion script — the ONLY sanctioned way to move data into the canonical context layer.
# Enforces: "Human sign-off is mandatory before data is synced to the context layer."
# For DATA CREDIBILITY it also records provenance + a SHA-256 in context/audit/integrity-ledger.csv,
# making every synced artifact tamper-evident and traceable to its approver and gate.
#
# Usage:  sync-context.sh "<scope-token>"   e.g.  sync-context.sh "REQ-AUTH-1"  or  "Stage 1"
set -uo pipefail

ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
SCOPE="${1:-}"
GATE="$ROOT/context/gates/gate-log.md"
STAGING="$ROOT/staging"
CONTEXT="$ROOT/context"
LEDGER="$ROOT/context/audit/integrity-ledger.csv"

if [ -z "$SCOPE" ]; then
  echo "REFUSED: provide a scope token, e.g. sync-context.sh \"REQ-AUTH-1\"." >&2; exit 1
fi
[ -f "$GATE" ] || { echo "REFUSED: $GATE not found." >&2; exit 1; }

APPROVAL="$(awk -F'|' -v scope="$SCOPE" '
  index($0, scope) && (index($0,"PASS") || index($0,"Pass") || index($0,"pass")) {
    appr=$7; gsub(/^[ \t]+|[ \t]+$/,"",appr);
    if (appr != "" && appr !~ /^</ && appr !~ /^-+$/ && tolower(appr) != "human approver") {
      print appr; exit
    }
  }' "$GATE")"

if [ -z "$APPROVAL" ]; then
  echo "REFUSED: no signed PASS gate found for scope \"$SCOPE\" in gate-log.md." >&2
  echo "A human owner must record a PASS row with their name before context can be synced." >&2
  exit 1
fi

echo "Signed gate found for \"$SCOPE\" — approver: $APPROVAL"
echo "Promoting staging/ -> context/ (with integrity ledger) ..."

sha() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | awk '{print $1}';
        else python3 -c "import hashlib,sys;print(hashlib.sha256(open(sys.argv[1],'rb').read()).hexdigest())" "$1"; fi; }
mkdir -p "$(dirname "$LEDGER")"
[ -f "$LEDGER" ] || echo "timestamp,scope,approver,gate_ref,path,sha256" > "$LEDGER"
STAMP="$(date -u +%Y-%m-%dT%H:%M:%SZ)"

PROMOTED=0
for area in requirements decisions artifacts telemetry; do
  src="$STAGING/$area"; dst="$CONTEXT/$area"
  [ -d "$src" ] || continue
  mkdir -p "$dst"
  while IFS= read -r -d '' f; do
    rel="${f#"$src"/}"
    case "$rel" in .gitkeep|README.md) continue;; esac
    mkdir -p "$dst/$(dirname "$rel")"
    cp -f "$f" "$dst/$rel"
    H="$(sha "$dst/$rel")"
    printf '%s,%s,%s,%s,%s,%s\n' "$STAMP" "$SCOPE" "$APPROVAL" "GATE:$SCOPE" "context/$area/$rel" "$H" >> "$LEDGER"
    echo "  synced: context/$area/$rel  (sha256 ${H:0:12}…)"
    PROMOTED=$((PROMOTED+1))
  done < <(find "$src" -type f -print0)
done

if [ "$PROMOTED" -eq 0 ]; then
  echo "Nothing to promote (staging is empty for the deliverable folders)."
else
  printf '\n| %s | sync | %s | promoted %s file(s), hashed to ledger | SYNCED | %s | via /sync-context |\n' \
    "$STAMP" "$SCOPE" "$PROMOTED" "$APPROVAL" >> "$GATE"
  echo "Done. $PROMOTED file(s) synced; provenance + SHA-256 recorded in integrity-ledger.csv."
fi
