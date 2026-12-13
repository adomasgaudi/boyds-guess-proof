#!/bin/bash
# T2 (AI-only): build k = 3 stages on K45's program (T2/K3P/<T>/Chk<i>, then T2/K3P/<T>.lean), one module at a time,
# memory-capped (capcheck.sh: >= 7 GB free to start, cap 9 GB, HEAVY.txt).  usage: run_k3p.sh S36 S37 ...
G="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/T2_gen"
cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
for T in "$@"; do
  until [ -f "GodelMonodromy/BoydTeam/T2/K3P/$T.lean" ]; do sleep 60; done     # wait for the planner
  N=$(cd "$G" && python gen_k3p.py count $T)
  for ((i=0; i<N; i++)); do
    for try in 1 2 3; do
      out=$(MINFREE=7 bash "$G/capcheck.sh" GodelMonodromy/BoydTeam/T2/K3P/$T/Chk$i.lean 9 build)
      echo "$(date +%H:%M) $T Chk$i try $try: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error:' | tr '\n' ' ' | cut -c1-300)"
      echo "$out" | grep -q "EXIT 0" && break
    done
  done
  out=$(MINFREE=5 bash "$G/capcheck.sh" GodelMonodromy/BoydTeam/T2/K3P/$T.lean 9 build)
  echo "$(date +%H:%M) $T stage: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error:|axioms' | tr '\n' ' ' | cut -c1-600)"
  (cd "$G" && python gen_k3done.py)
  out=$(MINFREE=5 bash "$G/capcheck.sh" GodelMonodromy/BoydTeam/T2/K3Done.lean 9 build)
  echo "$(date +%H:%M) K3Done after $T: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error|axioms' | tr '\n' ' ' | cut -c1-600)"
done
