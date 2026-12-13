cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
SC="C:/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad"
LOG="$SC/loop3.log"; HV="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/HEAVY.txt"
: > "$LOG"
freegb() { powershell.exe -NoProfile -Command "[int][math]::Floor((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB)" | tr -d '\r'; }
gate() { while [ "$(freegb)" -lt 5 ]; do echo "wait mem $(freegb)GB $(date +%H:%M)" >> "$LOG"; sleep 600; done; }
bld() { # $1 module, $2 file pattern
  gate; echo "T7 $(date +%H:%M) build $1 (watchdog 6 GB)" >> "$HV"
  powershell.exe -NoProfile -File "$SC/gen/watch.ps1" -pattern "$2" -limitGB 6 -log "$SC/peak.txt" &
  W=$!
  s=$(date +%s); LEAN_NUM_THREADS=1 lake build "$1" 2>&1 | grep -v "module system" | grep -E "error|T7.*(stage_ok|all_ok|inst_q4p).*axioms" -A3 >> "$LOG"
  kill $W 2>/dev/null; sleep 1
  echo "$1 done $(( $(date +%s) - s ))s $(date +%H:%M) $(cat "$SC/peak.txt" 2>/dev/null)" >> "$LOG"; rm -f "$SC/peak.txt"
  echo "T7 done $(date +%H:%M)" >> "$HV"
}
# Inst4 done earlier
for st in 04 05 06 07 08 09 11 12 13 14 15; do
  d="GodelMonodromy/BoydTeam/T7/K3S$st"
  for f in $(ls $d | grep Part | sed 's/.lean//'); do bld GodelMonodromy.BoydTeam.T7.K3S$st.$f "*K3S$st\$f.setup*"; done
  bld GodelMonodromy.BoydTeam.T7.K3S$st.All "*K3S$st\All.setup*"
  bld GodelMonodromy.BoydTeam.T7.K3S$st.Acc "*K3S$st\Acc.setup*"
done
echo ALLDONE >> "$LOG"
