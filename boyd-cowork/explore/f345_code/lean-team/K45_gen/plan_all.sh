#!/bin/bash
# K45 (AI-only): planner loop (LIGHT: interpreter runs of T6's cell test, < 1.5 GB each; no kernel work).
# For every stage in queue.txt (in order) and every certificate without plans/<TAG>_<i>.out, run the planner.
# Runs up to P planners at once (default 2).  usage: plan_all.sh [P]
G="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/K45_gen"
LEAN="/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
P=${1:-2}
cd "$G"
run1() {
  local tag=$1 i=$2
  python gen_k45.py plan $tag $i
  ( cd "$LEAN" && LEAN_NUM_THREADS=1 lake env lean "$G/plans/${tag}_$i.lean" > "$G/plans/${tag}_$i.tmp" 2>&1 )
  local ns=$(grep -c "^PLAN $i c[0-9] (some" "$G/plans/${tag}_$i.tmp")
  if [ "$ns" -ge 3 ] && ! grep -q "error\| none\s*$" "$G/plans/${tag}_$i.tmp"; then
    mv "$G/plans/${tag}_$i.tmp" "$G/plans/${tag}_$i.out"
  else
    mv "$G/plans/${tag}_$i.tmp" "$G/plans/${tag}_$i.fail"
  fi
  echo "$(date +%H:%M) plan $tag $i $(ls "$G/plans/${tag}_$i".{out,fail} 2>/dev/null)" >> "$G/logs/plan.log"
}
mkdir -p logs plans
while read -u 3 tag; do
  [ -z "$tag" ] && continue; case "$tag" in \#*) continue;; esac
  n=$(python gen_k45.py count $tag)
  for ((i=0; i<n; i++)); do
    [ -f "plans/${tag}_$i.out" ] && continue
    [ -f "plans/${tag}_$i.fail" ] && continue
    while [ $(jobs -rp | wc -l) -ge $P ]; do sleep 5; done
    run1 $tag $i &
  done
done 3< queue.txt
wait
echo "$(date +%H:%M) plan_all finished" >> logs/plan.log
