#!/bin/bash
# fork 1 driver: Arb verification (1 worker) + rigorous region check, k = 3, single degrees
cd "$(dirname "$0")"
for D in "$@"; do
  f=certs/k3_d${D}_${D}_M_S2.json
  for i in 1 2 3 4; do python pipe.py verify $f 1 480 | tail -1; done
  python -u pipe.py region $f 3 $D $D 1 2>&1 | tail -1
done
