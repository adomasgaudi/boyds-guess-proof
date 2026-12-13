#!/bin/bash
# run_chunk6.sh -- like run_chunk.sh but W = 6 workers per degree, 3 slots; jobs of all listed degrees are queued in
# order, so a slot that finishes the last job of one degree moves on to the next degree.  Files runs/boyd-<d>.W6.w<w>.jsonl
# usage: bash run_chunk6.sh <seconds> <d1> <d2> ...     (resumable; repeat until it prints ALL DONE)
cd "$(dirname "$0")"; SEC=$1; shift; T0=$(date +%s); WW=6; rm -rf runs/lock6.*
slot() {
  for d in "$@"; do for ((w=0; w<WW; w++)); do
    f=runs/boyd-$d.W$WW.w$w.jsonl
    grep -q '"done":true' $f.state.json 2>/dev/null && continue
    rem=$((SEC - $(date +%s) + T0)); [ $rem -lt 15 ] && return
    mkdir runs/lock6.$d.$w 2>/dev/null || continue
    node rigor_search.js $d $f $rem $WW $w | cut -c1-330
    rmdir runs/lock6.$d.$w
  done; done
}
slot "$@" & slot "$@" & slot "$@" & wait
pend=0; for d in "$@"; do for ((w=0; w<WW; w++)); do grep -q '"done":true' runs/boyd-$d.W$WW.w$w.jsonl.state.json 2>/dev/null || pend=$((pend+1)); done; done
[ $pend -eq 0 ] && echo ALL DONE || echo "pending jobs: $pend"
