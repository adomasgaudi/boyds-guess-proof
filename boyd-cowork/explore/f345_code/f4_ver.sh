#!/bin/bash
# f4_ver.sh file : Arb-verify all certificates (single worker), resumable
cd "$(dirname "$0")"
for i in $(seq 1 30); do
  timeout 560 python -u pipe.py verify $1 1 480 > f4_ver.run 2>&1
  tail -1 f4_ver.run >> f4_ver_$(basename $1 .json).log
  if python -c "import json,sys;r=json.load(open('$1'));sys.exit(0 if all('proved' in c for c in r) else 1)"; then echo DONE >> f4_ver_$(basename $1 .json).log; exit 0; fi
done
