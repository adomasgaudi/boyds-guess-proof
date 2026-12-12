#!/usr/bin/env bash
# One-command verification (Git Bash on Windows, or Linux/WSL). Run from anywhere.
#   1. frozen statements unchanged      (scripts/check_frozen.sh)
#   2. lake build (default targets)     (GodelMonodromy + Smoke)
#   3. axioms of every declaration      (scripts/check_axioms.lean)
#   4. statement graph -> STATEMENTS.md (scripts/statements.lean + statements.mjs)
#   5. lake comparator                  (Challenge vs GodelMonodromy, comparator.json)
# Sandbox: on Linux with bubblewrap the comparator runs sandboxed; elsewhere it falls back to
# --inadvisably-no-sandbox, and the script says so (record it in RUNLOG.md as the weaker mode).
# `lake check --paranoid` is not run here (slow); see RUNLOG.md for how to run it.
set -euo pipefail
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"
tmp=$(mktemp)
echo "== 1 frozen";      bash scripts/check_frozen.sh
echo "== 2 build"
lake build > "$tmp" 2>&1 || { grep -E "error" "$tmp"; echo "BUILD FAILED"; exit 1; }
grep -E "Build completed" "$tmp"
echo "== 3 axioms"
lake env lean scripts/check_axioms.lean > "$tmp" 2>&1 || { grep -E "BAD|error" "$tmp"; echo "AXIOM CHECK FAILED"; exit 1; }
grep -E "AXIOMS" "$tmp"
echo "== 4 statements";  lake env lean scripts/statements.lean > "$tmp"; node scripts/statements.mjs "$tmp"
echo "== 5 comparator"
if command -v bwrap >/dev/null 2>&1; then mode=sandboxed; flag=""; else mode=NO-SANDBOX; flag="--inadvisably-no-sandbox"; fi
status=0; lake comparator $flag > "$tmp" 2>&1 || status=$?
grep -E "^error|okay|accepts|Sandbox" "$tmp" || true
rm -f "$tmp"
echo "comparator mode: $mode, exit $status"
exit "$status"
