#!/bin/bash
# Fork 3, worker 2: per degree D (descending): precision design, float margin profile, rigorous probe at nx = 480 ('all').
# Stops at the first degree whose probe reports a stuck cell (NOT PROVED) or whose zero-remainder sum is >= 0.995.
cd "$(dirname "$0")"
for D in "$@"; do
  for i in 1 2 3 4 5 6 7 8; do F1NT=6000 timeout 590 python f3_design.py 5 $D f3P 5e-6 520 1.0 0.98 0.96 0.94 0.91 0.87 0.8 0.7 | tail -1 | grep -q DONE && break; done
  timeout 300 python f3_where.py certs/k5_d${D}_${D}_f3P.json 5 $D 0.35 $(python -c "print(0.4218070*(1-5/$D))") 5 > f3_m$D.log
  echo "D=$D margin:"; cat f3_m$D.log
  if awk '{print $NF}' f3_m$D.log | awk '$1 >= 0.995 {f=1} END {exit !f}'; then echo "D=$D zero-remainder >= 0.995: stop"; break; fi
  for i in $(seq 1 14); do
    timeout 560 python -u f3_region.py certs/k5_d${D}_${D}_f3P.json 5 $D $D 480 1 all 2>&1 | grep -v "^ *\(return\|\^\|File\|Process\|Trace\)" | tail -4 > f3_p${D}_last.log
    cat f3_p${D}_last.log; grep -q "PROOF OK\|NOT PROVED" f3_p${D}_last.log && break
  done
  grep -q "NOT PROVED" f3_p${D}_last.log && { echo "D=$D probe failed: stop"; break; }
done
