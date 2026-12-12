#!/usr/bin/env bash
# Fail if any frozen statement/definition file changed, or a new one appeared, since
# scripts/freeze.sh was last run. A proving session must leave these files untouched.
set -euo pipefail
cd "$(dirname "$0")/.."
sha256sum --quiet -c FROZEN.sha256 || { echo "FROZEN: CHANGED (see lines above)"; exit 1; }
now=$(find Challenge.lean Challenge GodelMonodromy/Defs comparator.json -type f \( -name '*.lean' -o -name '*.json' \) | LC_ALL=C sort)
listed=$(sed 's/^[0-9a-f]* [ *]//' FROZEN.sha256 | LC_ALL=C sort)
if [ "$now" != "$listed" ]; then echo "FROZEN: file set differs:"; diff <(echo "$listed") <(echo "$now") || true; exit 1; fi
echo "FROZEN: OK ($(wc -l < FROZEN.sha256) files unchanged)"
