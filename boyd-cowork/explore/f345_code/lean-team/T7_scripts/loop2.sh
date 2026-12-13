cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
LOG="/c/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad/loop2.log"
: > "$LOG"
freegb() { powershell.exe -NoProfile -Command "[int][math]::Floor((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB)" | tr -d '\r'; }
gate() { while [ "$(freegb)" -lt 4 ]; do echo "wait mem $(freegb)GB $(date +%H:%M)" >> "$LOG"; sleep 600; done; }
bld() { gate; s=$(date +%s); LEAN_NUM_THREADS=1 lake build "$@" 2>&1 | grep -v "module system" | grep -E "error|T7.*(stage_ok|all_ok|inst_q4p).*axioms" -A3 >> "$LOG"; echo "$* done $(( $(date +%s) - s ))s $(date +%H:%M)" >> "$LOG"; }
bld GodelMonodromy.BoydTeam.T7.Inst4
for st in 04 05 06 07 08 09 11 12 13 14 15; do
  d="GodelMonodromy/BoydTeam/T7/K3S$st"
  for f in $(ls $d | grep Part | sed 's/.lean//'); do bld GodelMonodromy.BoydTeam.T7.K3S$st.$f; done
  bld GodelMonodromy.BoydTeam.T7.K3S$st.All
  bld GodelMonodromy.BoydTeam.T7.K3S$st.Acc
done
echo ALLDONE >> "$LOG"
