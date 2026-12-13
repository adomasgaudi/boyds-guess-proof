#!/bin/bash
# T2 (AI-only): run the K45-style planner (interpreter, light, < 2 GB) for k = 3 stages, then write the Chk files.
# usage: plan_k3.sh S36 S37 ...
G="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/T2_gen"
cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
for T in "$@"; do
  N=$(cd "$G" && python gen_k3p.py count $T)
  for ((i=0; i<N; i++)); do
    [ -s "$G/plans3/${T}_$i.out" ] && grep -q "PLAN $i c2" "$G/plans3/${T}_$i.out" && continue
    (cd "$G" && python gen_k3p.py plan $T $i)
    LEAN_NUM_THREADS=1 lake env lean "$G/plans3/${T}_$i.lean" > "$G/plans3/${T}_$i.out" 2>&1
    echo "$(date +%H:%M) plan $T $i: $(grep -c 'some' "$G/plans3/${T}_$i.out") ok"
  done
  (cd "$G" && python gen_k3p.py chk $T && python gen_k3p.py stage $T)
done
