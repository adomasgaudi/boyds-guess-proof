# Waits for loop4 (k = 4, d = 54..55) to finish, then kernel-checks the adaptive k = 3 stages d = 32, 33, 34.
cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/lean"
SC="C:/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad"
LOG="$SC/loop5.log"; HV="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/HEAVY.txt"
R="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/T7.md"
: > "$LOG"
until grep -q ALLDONE "$SC/loop4.log"; do sleep 120; done
freegb() { powershell.exe -NoProfile -Command "[int][math]::Floor((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB)" | tr -d '\r'; }
gate() { while [ "$(freegb)" -lt 5 ]; do echo "wait mem $(freegb)GB $(date +%H:%M)" >> "$LOG"; sleep 600; done; }
bld() { gate; echo "T7 $(date +%H:%M) build $1" >> "$HV"
  s=$(date +%s); LEAN_NUM_THREADS=1 lake build "$1" 2>&1 | grep -v "module system" | grep -E "^error|stage_ok.*axioms|all_ok.*axioms" -A3 >> "$LOG"
  echo "$1 done $(( $(date +%s) - s ))s $(date +%H:%M)" >> "$LOG"; echo "T7 done $(date +%H:%M)" >> "$HV"; }
bld GodelMonodromy.BoydTeam.T7.AccTree
for st in K3T32 K3T33 K3T34; do
  d="GodelMonodromy/BoydTeam/T7/$st"
  for f in $(ls $d | grep -E "^Part" | sed 's/.lean//'); do bld GodelMonodromy.BoydTeam.T7.$st.$f; done
  bld GodelMonodromy.BoydTeam.T7.$st.All
  bld GodelMonodromy.BoydTeam.T7.$st.Acc
  if grep -q "$st.stage_ok' depends on axioms: \[propext, Classical.choice, Quot.sound\]" "$LOG"; then
    echo "- (auto, $(date +%H:%M)) **\`BoydTeam.T7.$st.stage_ok\` built** (adaptive k = 3 stage: unsplit grid cells + T10b's split-tree leaves), axioms [propext, Classical.choice, Quot.sound]." >> "$R"
  else
    echo "- (auto, $(date +%H:%M)) adaptive stage $st: build finished WITHOUT a clean stage_ok; see scratchpad loop5.log." >> "$R"
  fi
done
echo ALLDONE >> "$LOG"
