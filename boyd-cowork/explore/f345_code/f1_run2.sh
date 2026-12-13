#!/bin/bash
# fork 1 driver: Arb verification (1 worker, no pool time limit) + rigorous adaptive check (f7_region.py, Arb-proved only)
cd "$(dirname "$0")"
for D in "$@"; do
  f=certs/k3_d${D}_${D}_M_S2.json
  python pipe.py verify $f 1 1000000000 | tail -1
  python -u f7_region.py $f 3 $D $D proved 160 3 | tail -1
done
