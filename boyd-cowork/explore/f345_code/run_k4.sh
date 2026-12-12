#!/bin/bash
# verify (Arb) + rigorous region check for the k = 4 stages; resumable
cd "$(dirname "$0")"
for st in "54 55" "56 60" "60 66" "66 76" "76 95" "95 130" "130 inf"; do set -- $st
  f=certs/k4_d$1_$2_L.json
  python pipe.py verify $f 4 100000 | tail -1
  python pipe.py region $f 4 $1 $2 4 | tail -1
  python pipe.py region $f 4 $1 $2 4 | tail -1
done
