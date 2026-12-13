cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
SC="C:/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad"
LOG="$SC/loop4.log"; HV="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/HEAVY.txt"
R="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/T7.md"
freegb() { powershell.exe -NoProfile -Command "[int][math]::Floor((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB)" | tr -d '\r'; }
gate() { while [ "$(freegb)" -lt 5 ]; do echo "wait mem $(freegb)GB $(date +%H:%M)" >> "$LOG"; sleep 600; done; }
bld() { gate; echo "T7 $(date +%H:%M) build $1" >> "$HV"
  s=$(date +%s); LEAN_NUM_THREADS=1 lake build "$1" 2>&1 | grep -v "module system" | grep -E "^error|stage_ok.*axioms|all[34].*axioms" -A3 >> "$LOG"
  echo "$1 done $(( $(date +%s) - s ))s $(date +%H:%M)" >> "$LOG"; echo "T7 done $(date +%H:%M)" >> "$HV"; }
for st in "$@"; do
  d="GodelMonodromy/BoydTeam/T7/$st"
  for f in $(ls $d | grep -E "^P[34]_" | sed 's/.lean//'); do bld GodelMonodromy.BoydTeam.T7.$st.$f; done
  bld GodelMonodromy.BoydTeam.T7.$st.All
  bld GodelMonodromy.BoydTeam.T7.$st.Acc
  if grep -q "$st.stage_ok' depends on axioms: \[propext, Classical.choice, Quot.sound\]" "$LOG"; then
    echo "- (auto, $(date +%H:%M)) **\`BoydTeam.T7.$st.stage_ok\` built** (k = 4, closed-form m = 4 checker), axioms [propext, Classical.choice, Quot.sound]." >> "$R"
  else
    echo "- (auto, $(date +%H:%M)) k = 4 stage $st: build finished WITHOUT a clean stage_ok; see scratchpad loop4.log." >> "$R"
  fi
done
echo ALLDONE >> "$LOG"
