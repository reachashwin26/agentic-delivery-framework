#!/usr/bin/env bash
# Data-credibility verifier — re-hash every artifact recorded in the integrity ledger and compare to
# the signed value. Detects any change to context data made AFTER sign-off (tamper-evidence).
# Exit 0 = all match; exit 1 = mismatch/missing (credibility broken).
set -uo pipefail
ROOT="${CLAUDE_PROJECT_DIR:-$(pwd)}"
LEDGER="$ROOT/context/audit/integrity-ledger.csv"
[ -f "$LEDGER" ] || { echo "No integrity ledger yet ($LEDGER) — nothing synced."; exit 0; }

sha() { if command -v sha256sum >/dev/null 2>&1; then sha256sum "$1" | awk '{print $1}';
        else python3 -c "import hashlib,sys;print(hashlib.sha256(open(sys.argv[1],'rb').read()).hexdigest())" "$1"; fi; }

FAIL=0; OK=0
# Verify the LATEST recorded hash per path (a re-sync supersedes earlier rows).
declare -A LATEST
while IFS=, read -r ts scope approver gate path hash; do
  [ "$ts" = "timestamp" ] && continue
  [ -z "${path:-}" ] && continue
  LATEST["$path"]="$hash"
done < "$LEDGER"

for path in "${!LATEST[@]}"; do
  want="${LATEST[$path]}"
  f="$ROOT/$path"
  if [ ! -f "$f" ]; then
    echo "MISSING: $path (in ledger, not on disk)"; FAIL=$((FAIL+1)); continue
  fi
  got="$(sha "$f")"
  if [ "$got" != "$want" ]; then
    echo "TAMPERED: $path"; echo "   expected ${want:0:16}…  got ${got:0:16}…"; FAIL=$((FAIL+1))
  else
    OK=$((OK+1))
  fi
done

echo "---"
if [ "$FAIL" -eq 0 ]; then
  echo "INTEGRITY OK: $OK artifact(s) match their signed SHA-256. Context data is credible."
  exit 0
else
  echo "INTEGRITY FAILED: $FAIL artifact(s) changed or missing since sign-off; $OK OK." >&2
  echo "Investigate before trusting the context layer. Re-gate and re-sync any legitimate change." >&2
  exit 1
fi
