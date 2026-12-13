#!/bin/bash
# Fork 3, worker 1: verification queue (no pool time limit), then the final Arb-only region check, per degree, in order.
cd "$(dirname "$0")"
for D in "$@"; do
  f=certs/k5_d${D}_${D}_f3P.json
  while [ ! -f $f ] || ! grep -q "k5_d${D}_${D}_f3P.json.*ALL, incl. unproved.*PROOF OK" region.log; do sleep 60; done
  for i in $(seq 1 60); do
    python -c "import json,sys; r=json.load(open('$f')); sys.exit(0 if all('proved' in c for c in r) else 1)" && break
    python -u pipe.py verify $f 1 1000000000 2>&1 | grep -E "PROVED|FAILED|^proved"
  done
  for i in $(seq 1 14); do
    timeout 560 python -u f3_region.py $f 5 $D $D 480 1 2>&1 | grep -v "^ *\(return\|\^\|File\|Process\|Trace\)" | tail -2
    grep -q "k5_d${D}_${D}_f3P.json.*Arb-proved only.*PROOF OK" region.log && break
  done
done
