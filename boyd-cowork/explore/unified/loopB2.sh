#!/bin/bash
# worker 2: k = 5 stages, resumable chunks of at most 560 s
cd "$(dirname "$0")"
for i in $(seq 1 60); do
  timeout 560 python -u run.py B2 500 >> runB2.log 2>&1
  grep -q "ALL DONE\|DISAGREEMENT" runB2.log && break
done
echo LOOP-B2-END >> runB2.log
