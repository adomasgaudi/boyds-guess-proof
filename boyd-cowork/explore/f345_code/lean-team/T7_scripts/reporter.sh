# Appends each finished k = 3 stage (stage_ok axioms line) to T7.md; on ALLDONE writes a final line and stops the watchdog.
L="/c/Users/fresh prince/AppData/Local/Temp/claude/s/594052356161/scratchpad/loop3.log"
R="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/T7.md"
seen=""
while true; do
  for st in $(grep -o "BoydTeam.T7.K3S[0-9]*.stage_ok' depends on axioms: \[propext, Classical.choice, Quot.sound\]" "$L" | grep -o "K3S[0-9]*" | sort -u); do
    case " $seen " in *" $st "*) ;; *) seen="$seen $st"; echo "- (auto, $(date +%H:%M)) **\`BoydTeam.T7.$st.stage_ok\` built**, axioms [propext, Classical.choice, Quot.sound] (lake build GodelMonodromy.BoydTeam.T7.$st.Acc)." >> "$R";; esac
  done
  if grep -q "error" "$L"; then
    if [ ! -f /tmp/t7_err_reported ]; then echo "- (auto, $(date +%H:%M)) build loop reported an error; see scratchpad loop3.log; the loop continues with the next module." >> "$R"; touch /tmp/t7_err_reported; fi
  fi
  if grep -q ALLDONE "$L"; then
    echo "- (auto, $(date +%H:%M)) k = 3 stage build loop FINISHED." >> "$R"
    for p in $(ps -ef | grep "wd.sh" | grep -v grep | awk '{print $2}'); do kill $p; done
    exit 0
  fi
  sleep 60
done
