#!/bin/bash
# K45 (AI-only): memory-capped `lake build <module>` (adapted from T2's capcheck.sh).
# usage: capbuild.sh <module path relative to lean/, e.g. GodelMonodromy/BoydTeam/K45/K4S44/Chk0.lean> [capGB] [minfreeGB]
# Waits for >= minfree GB free (default 7), logs start/end to HEAVY.txt, kills ONLY the lean.exe whose command line
# contains this module's path when its working set exceeds capGB or free memory drops below 1.5 GB.
LEAN="/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"; HV="$LEAN/../boyd-cowork/explore/f345_code/lean-team/HEAVY.txt"
F="$1"; CAP="${2:-9}"; MINFREE="${3:-7}"; B=$(echo "${F%.lean}" | tr '/' '_')
LOGD="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/K45_gen/logs"; mkdir -p "$LOGD"
LOG="$LOGD/$B.exit"; OUT="$LOGD/$B.out"
PAT=$(echo "${F%.lean}" | tr '/' '\\'); MOD=$(echo "${F%.lean}" | tr '/' '.')
q() { powershell -NoProfile -Command "\$f=[math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB,2); Get-CimInstance Win32_Process -Filter \"Name='lean.exe'\" | Where-Object { \$_.CommandLine -like '*$PAT.*' } | ForEach-Object { Write-Output (\"P \" + \$_.ProcessId + \" \" + [math]::Round((Get-Process -Id \$_.ProcessId).WorkingSet64/1GB,2)) }; Write-Output (\"FREE \" + \$f)"; }
while python -c "import sys; sys.exit(0 if $(q | awk '/FREE/{print $2}') < $MINFREE else 1)"; do sleep 30; done
T0=$(date +%s)
echo "K45 $(date +%H:%M) build $MOD (cap ${CAP} GB)" >> "$HV"
rm -f "$LOG"; cd "$LEAN"
( LEAN_NUM_THREADS=1 lake build "$MOD" > "$OUT" 2>&1; echo "EXIT $?" > "$LOG" ) &
peak=0
while [ ! -s "$LOG" ]; do
  sleep 10
  out=$(q); fr=$(echo "$out" | awk '/FREE/{print $2}')
  while read tag pid ws; do
    [ "$tag" = "P" ] || continue
    peak=$(python -c "print(max($peak,$ws))")
    if python -c "import sys; sys.exit(0 if ($ws > $CAP or $fr < 1.5) else 1)"; then
      powershell -NoProfile -Command "Stop-Process -Id $pid -Force"; echo "KILLED $pid ws=$ws free=$fr" >> "$OUT"
    fi
  done <<< "$out"
done
T1=$(date +%s)
echo "K45 done $(date +%H:%M) $MOD peak $peak GB $(cat "$LOG") $((T1-T0)) s" >> "$HV"
echo "$(cat "$LOG") PEAK $peak SECS $((T1-T0))"
