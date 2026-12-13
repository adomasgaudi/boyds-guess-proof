#!/bin/bash
# T2 memory-capped `lake env lean <file>` (AI-only).  usage: capcheck.sh <file relative to lean/> <capGB>
# Waits for >= 5 GB free, logs to HEAVY.txt, kills ONLY the lean.exe whose command line contains <file> when its
# working set exceeds capGB or free memory drops below 1.5 GB.
LEAN="/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"; HV="$LEAN/../boyd-cowork/explore/f345_code/lean-team/HEAVY.txt"
F="$1"; CAP="${2:-7}"; MODE="${3:-env}"; B=$(basename "$F" .lean); LOG="/tmp/t2cap_$B.log"
# build mode: F is a file path; lake build runs lean with ...\ir\<path>.setup.json, so match the backslash form
PAT="$F"; MOD=$(echo "${F%.lean}" | tr '/' '.'); [ "$MODE" = build ] && PAT=$(echo "${F%.lean}" | tr '/' '\\')
q() { powershell -NoProfile -Command "\$f=[math]::Round((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB,2); Get-CimInstance Win32_Process -Filter \"Name='lean.exe'\" | Where-Object { \$_.CommandLine -like '*$PAT*' } | ForEach-Object { Write-Output (\"P \" + \$_.ProcessId + \" \" + [math]::Round((Get-Process -Id \$_.ProcessId).WorkingSet64/1GB,2)) }; Write-Output (\"FREE \" + \$f)"; }
while python -c "import sys; sys.exit(0 if $(q | awk '/FREE/{print $2}') < ${MINFREE:-7} else 1)"; do sleep 20; done
echo "T2 $(date +%H:%M) $MODE $F (cap ${CAP} GB)" >> "$HV"
rm -f "$LOG"; cd "$LEAN"; if [ "$MODE" = build ]; then
  ( LEAN_NUM_THREADS=1 lake build "$MOD" > "$LOG.out" 2>&1; echo "EXIT $?" > "$LOG" ) &
else
  ( LEAN_NUM_THREADS=1 lake env lean "$F" > "$LOG.out" 2>&1; echo "EXIT $?" > "$LOG" ) &
fi
peak=0
while [ ! -s "$LOG" ]; do
  sleep 5
  out=$(q); fr=$(echo "$out" | awk '/FREE/{print $2}')
  while read tag pid ws; do
    [ "$tag" = "P" ] || continue
    peak=$(python -c "print(max($peak,$ws))")
    if python -c "import sys; sys.exit(0 if ($ws > $CAP or $fr < 1.5) else 1)"; then
      powershell -NoProfile -Command "Stop-Process -Id $pid -Force"; echo "KILLED $pid ws=$ws free=$fr" >> "$LOG.out"
    fi
  done <<< "$out"
done
echo "T2 done $(date +%H:%M) $F peak $peak GB $(cat $LOG)" >> "$HV"
cat "$LOG.out" "$LOG"; echo "PEAK $peak"
