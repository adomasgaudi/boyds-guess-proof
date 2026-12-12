#!/bin/bash
# fork 5 driver: k = 5 stage $1..$2 with certificate file $3.  One python worker at a time; each call < 9 min.
cd "$(dirname "$0")"; a=$1; b=$2; f=$3; tag=$(basename $f .json); log=f5_${tag}.log
clean() { grep -v "^ *\(return\|\^\|File\|Process\|Trace\|PermissionError\|raise\|self\.\|_winapi\|Exception\)" ; }
# 1. probe with all certificates
for i in $(seq 1 30); do
  timeout 530 python -u pipe.py region $f 5 $a $b 1 all 2>&1 | clean >> $log
  grep -q "NOT PROVED" $log && { echo "PROBE FAILED $f"; exit 1; }
  tail -1 $log | grep -q "PROOF OK" && break
done
tail -1 $log | grep -q "PROOF OK" || { echo "PROBE UNFINISHED $f"; exit 2; }
echo "probe ok $f"
# 2. verify every certificate in Arb (one worker), resumable
for i in $(seq 1 40); do
  timeout 530 python -u pipe.py verify $f 1 480 2>&1 | clean >> $log
  tail -1 $log | grep -q "proved [0-9]* failed 0 of" && python -c "import json,sys;r=json.load(open('$f'));sys.exit(0 if all(c.get('proved') for c in r) else 1)" && break
  tail -1 $log | grep -q "failed [1-9]" && { echo "VERIFY FAILED $f"; exit 3; }
done
echo "verify done $f"; [ -f certs/${tag}.bbcache.json ] || cp certs/${tag}.bbcache_all.json certs/${tag}.bbcache.json
# 3. final region check (Arb-proved certificates only); the probe cache is reused only if the task data are identical
for i in $(seq 1 30); do
  timeout 530 python -u pipe.py region $f 5 $a $b 1 2>&1 | clean >> $log
  grep "Arb-proved only" $log | tail -1 | grep -q "PROOF OK" && { echo "FINAL OK $f"; grep "$tag" region.log | tail -1; exit 0; }
  tail -3 $log | grep -q "NOT PROVED:" && { echo "FINAL FAILED $f"; exit 4; }
done
echo "FINAL UNFINISHED $f"
