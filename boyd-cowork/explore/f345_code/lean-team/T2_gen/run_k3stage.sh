#!/bin/bash
# T2 (AI-only): build one k = 3 certificate stage, one module at a time, memory-capped (capcheck.sh).
# usage: run_k3stage.sh <d0> <ncert> [first]
D=$1; N=$2; F=${3:-0}
cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
C=../boyd-cowork/explore/f345_code/lean-team/T2_gen/capcheck.sh
for ((i=F; i<N; i++)); do
  for kind in Chk Cert; do
    for try in 1 2 3; do
      out=$(MINFREE=$([ $kind = Chk ] && echo 7 || echo 5) bash $C GodelMonodromy/BoydTeam/T2/K3C/S$D/$kind$i.lean ${CAP:-9} build)
      echo "$(date +%H:%M) S$D $kind$i try $try: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error' | tr '\n' ' ' | cut -c1-300)"
      echo "$out" | grep -q "EXIT 0" && break
    done
  done
done
out=$(MINFREE=5 bash $C GodelMonodromy/BoydTeam/T2/K3C/Stage$D.lean 7 build)
echo "$(date +%H:%M) Stage$D: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error|axioms' | tr '\n' ' ' | cut -c1-600)"
