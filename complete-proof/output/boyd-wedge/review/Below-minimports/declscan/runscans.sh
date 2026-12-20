#!/bin/bash
# Run the per-module declaration scans one at a time through the guard.
cd "$(dirname "$0")/.."
for f in declscan/scans/*.lean; do
  n=$(basename "$f" .lean)
  [ -s "declscan/parts/$n.jsonl" ] && continue
  python -B stage.py --probe "$f" --original --retry > "declscan/logs-$n.txt" 2>&1
  echo "$n: $(grep -v 'Lean not started' declscan/logs-$n.txt | grep 'DECLSCAN\|exit\|peak\|MISSING\|error' | tr '\n' ' ')"
done
