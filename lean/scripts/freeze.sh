#!/usr/bin/env bash
# Record the hashes of everything that defines WHAT is proved: statement files, shared
# definitions and the comparator config. Run ONLY when the statements are deliberately
# changed by their author (never by a proving session), and log it in RUNLOG.md.
set -euo pipefail
cd "$(dirname "$0")/.."
find Challenge.lean Challenge GodelMonodromy/Defs comparator.json -type f \( -name '*.lean' -o -name '*.json' \) \
  | LC_ALL=C sort | xargs sha256sum > FROZEN.sha256
echo "froze $(wc -l < FROZEN.sha256) files into FROZEN.sha256"
