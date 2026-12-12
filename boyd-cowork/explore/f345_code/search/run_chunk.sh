#!/bin/bash
# run_chunk.sh -- AI-only. Runs the pending (degree, worker) jobs of the W=3 split on 3 slots for about $1 seconds, then exits.
# usage: bash run_chunk.sh <seconds> <d1> <d2> ...     (resumable; repeat until it prints ALL DONE)
cd "$(dirname "$0")"; SEC=$1; shift; T0=$(date +%s); rm -rf runs/lock.*
slot() {
  for d in "$@"; do for w in 0 1 2; do
    f=runs/boyd-$d.w$w.jsonl
    grep -q '"done":true' $f.state.json 2>/dev/null && continue
    rem=$((SEC - $(date +%s) + T0)); [ $rem -lt 15 ] && return
    mkdir runs/lock.$d.$w 2>/dev/null || continue
    node rigor_search.js $d $f $rem 3 $w | cut -c1-330
    rmdir runs/lock.$d.$w
  done; done
}
slot "$@" & slot "$@" & slot "$@" & wait
pend=0; for d in "$@"; do for w in 0 1 2; do grep -q '"done":true' runs/boyd-$d.w$w.jsonl.state.json 2>/dev/null || pend=$((pend+1)); done; done
[ $pend -eq 0 ] && echo ALL DONE || echo "pending jobs: $pend"
