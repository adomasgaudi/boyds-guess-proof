#!/bin/bash
# f4_loop.sh file k d0 d1 [all] : resume the region check until PROOF OK or a NOT PROVED group appears (single worker)
cd "$(dirname "$0")"
f=$1; k=$2; d0=$3; d1=$4; extra=$5; log=f4_loop_$(basename $f .json)${extra:+_all}.log
for i in $(seq 1 40); do
  timeout 560 python -u pipe.py region $f $k $d0 $d1 1 $extra > $log.run 2>&1
  grep -v "^ *\(return\|\^\|File\|Process\|Trace\)" $log.run >> $log
  if grep -q "PROOF OK" $log.run; then echo DONE-OK >> $log; exit 0; fi
  if grep -q "NOT PROVED:" $log.run; then echo DONE-FAIL >> $log; exit 1; fi
done
echo DONE-TIMEOUT >> $log
