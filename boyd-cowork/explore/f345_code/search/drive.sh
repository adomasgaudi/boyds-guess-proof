#!/bin/bash
# drive.sh -- runs run_chunk.sh repeatedly for each degree until ALL DONE, then certifies; appends to drive.log
cd "$(dirname "$0")"
for d in "$@"; do
  if [ -f runs/boyd-$d.cert.done ]; then continue; fi
  until bash run_chunk.sh 550 $d > runs/chunk-$d.last 2>&1; grep -q 'ALL DONE' runs/chunk-$d.last; do
    echo "$(date '+%H:%M') d=$d $(tail -1 runs/chunk-$d.last)" >> drive.log
  done
  echo "$(date '+%H:%M') d=$d search ALL DONE" >> drive.log
  python rigor_certify.py boyd $d > runs/certify-$d.txt 2>&1
  echo "$(date '+%H:%M') d=$d certify exit $?" >> drive.log
  touch runs/boyd-$d.cert.done
done
echo "$(date '+%H:%M') DRIVER FINISHED $*" >> drive.log
