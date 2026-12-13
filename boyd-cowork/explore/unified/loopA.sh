#!/bin/bash
# worker 1: re-prove k = 2 certificates (all 112) and a sample of 20 others, then k = 3, 4 stages, then k = 2 stages
cd "$(dirname "$0")"
for f in k2_d41 k2_d31 k2_d27 k2_d24 k2_d22; do
  for i in $(seq 1 30); do timeout 560 python -u verify.py ../f_code/certs/$f.json 500 >> verifyA.log 2>&1; tail -1 verifyA.log | grep -q "^COMPLETE" && break; done
done
for i in $(seq 1 40); do timeout 560 python -u run.py A 500 >> runA.log 2>&1; grep -q "ALL DONE A\|DISAGREEMENT" runA.log && break; done
for i in $(seq 1 20); do timeout 560 python -u run.py K2 500 >> runK2.log 2>&1; grep -q "ALL DONE K2\|DISAGREEMENT" runK2.log && break; done
python sample.py >> verifyA.log 2>&1
echo LOOP-A-END >> runA.log
