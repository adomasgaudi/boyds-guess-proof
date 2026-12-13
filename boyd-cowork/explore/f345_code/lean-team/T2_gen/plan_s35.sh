#!/bin/bash
G="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/T2_gen"
cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
for i in 8 9 10 11; do
  (cd "$G" && python gen_k3p.py plan S35 $i)
  LEAN_NUM_THREADS=1 lake env lean "$G/plans3/S35_$i.lean" > "$G/plans3/S35_$i.out" 2>&1
  echo "$(date +%H:%M) plan S35 $i: $(grep -c 'some' "$G/plans3/S35_$i.out") ok"
  (cd "$G" && python gen_k3p.py chk S35 $i)
done
for i in 1 8 9 10 11; do
  for try in 1 2 3; do
    out=$(MINFREE=7 bash "$G/capcheck.sh" GodelMonodromy/BoydTeam/T2/K3P/S35/Chk$i.lean 9 build)
    echo "$(date +%H:%M) S35P Chk$i try $try: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error:' | tr '\n' ' ' | cut -c1-300)"
    echo "$out" | grep -q "EXIT 0" && break
  done
  out=$(MINFREE=5 bash "$G/capcheck.sh" GodelMonodromy/BoydTeam/T2/K3C/S35/Cert$i.lean 9 build)
  echo "$(date +%H:%M) S35 Cert$i: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error:' | tr '\n' ' ' | cut -c1-300)"
done
out=$(MINFREE=5 bash "$G/capcheck.sh" GodelMonodromy/BoydTeam/T2/K3C/Stage35.lean 9 build)
echo "$(date +%H:%M) Stage35: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error|axioms' | tr '\n' ' ' | cut -c1-600)"
out=$(MINFREE=5 bash "$G/capcheck.sh" GodelMonodromy/BoydTeam/T2/K3Done.lean 9 build)
echo "$(date +%H:%M) K3Done: $(echo "$out" | grep -E 'EXIT|PEAK|KILLED|error|axioms' | tr '\n' ' ' | cut -c1-600)"
