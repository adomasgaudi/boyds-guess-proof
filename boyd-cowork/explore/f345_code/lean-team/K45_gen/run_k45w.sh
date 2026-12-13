#!/bin/bash
# K45 (AI-only): kernel-check WORKER.  Run up to 3 copies at once (coordinator, 13 Dec: jobs peak ~1.7 GB; each
# starts only with >= 7 GB free and is logged in HEAVY.txt by capbuild.sh).  Workers take the stages of queue.txt in
# order; each Chk<i> is claimed with an atomic lock directory (logs/<TAG>_<i>.lock), so no module is built twice.
# The worker that sees all Chk of a stage done claims logs/<TAG>.stagelock and builds the stage file, then
# regenerates and rebuilds K45Done (lock logs/K45Done.lock) and records the landing in lean-team/K45CERTS.md.
# usage: run_k45w.sh <worker id>
W=${1:-0}
G="/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/K45_gen"
MD="$G/../K45CERTS.md"
cd "$G"; mkdir -p logs
log() { echo "$(date '+%d %H:%M') w$W $*" >> logs/run.log; }
sleep $((W * 45))   # stagger the start of the workers
stage_build() {
  local tag=$1
  mkdir "logs/$tag.stagelock" 2>/dev/null || return
  if [ "$tag" = K4Ann ]; then python gen_k45.py annstage $tag; else python gen_k45.py stage $tag; fi
  r=$(bash capbuild.sh GodelMonodromy/BoydTeam/K45/$tag.lean 9 7)
  log "$tag stage: $r"
  if echo "$r" | grep -q "EXIT 0"; then
    touch "logs/$tag.stage_ok"
    ax=$(grep -h "depends on axioms" "logs/GodelMonodromy_BoydTeam_K45_$tag.out" | sed 's/.*info: //' | tr '\n' ' ')
    echo "- $(date '+%d Dec %H:%M') **$tag landed**: module \`GodelMonodromy.BoydTeam.K45.$tag\` built. $ax" >> "$MD"
    if [ "$tag" != K4Ann ]; then
      until mkdir logs/K45Done.lock 2>/dev/null; do sleep 30; done
      python gen_done.py >> logs/run.log
      r2=$(bash capbuild.sh GodelMonodromy/BoydTeam/K45/K45Done.lean 9 7)
      log "K45Done ($tag): $r2"
      if echo "$r2" | grep -q "EXIT 0"; then
        echo "  - \`GodelMonodromy.BoydTeam.K45.K45Done\` rebuilt with $tag: \`k4DoneO\`/\`k4_doneO\`, \`k5DoneO\`/\`k5_doneO\`$( [ -f logs/K4S44.stage_ok ] && echo ', \`k4_4448_obound\`')." >> "$MD"
      else
        echo "  - K45Done rebuild with $tag FAILED (see K45_gen/logs/run.log)." >> "$MD"
      fi
      rmdir logs/K45Done.lock
    fi
  else
    log "STAGE FAIL $tag"; rmdir "logs/$tag.stagelock"; touch "logs/$tag.stage_fail"
  fi
}
while true; do
  worked=0; pending=0
  while read -u 3 tag; do
    [ -z "$tag" ] && continue; case "$tag" in \#*) continue;; esac
    [ -f "logs/$tag.stage_ok" ] && continue
    [ -f "logs/$tag.stage_fail" ] && continue
    pending=1
    n=$(python gen_k45.py count $tag)
    for ((i=0; i<n; i++)); do
      [ -f "logs/${tag}_$i.ok" ] && continue
      [ -f "plans/${tag}_$i.out" ] || continue          # plan not ready yet: come back later
      mkdir "logs/${tag}_$i.lock" 2>/dev/null || continue
      python gen_k45.py chk $tag $i >> logs/run.log
      for try in 1 2; do
        r=$(bash capbuild.sh GodelMonodromy/BoydTeam/K45/$tag/Chk$i.lean 9 7)
        log "$tag Chk$i try $try: $r"
        echo "$r" | grep -q "EXIT 0" && { touch "logs/${tag}_$i.ok"; break; }
      done
      [ -f "logs/${tag}_$i.ok" ] || log "CHK FAIL $tag $i"   # lock stays: not retried automatically
      worked=1
      break 2                                            # restart from the top of the queue (keeps the order)
    done
    all=1; for ((i=0; i<n; i++)); do [ -f "logs/${tag}_$i.ok" ] || all=0; done
    if [ $all = 1 ]; then stage_build $tag; worked=1; break; fi
  done 3< queue.txt
  [ $pending = 0 ] && break
  [ $worked = 0 ] && sleep 120
done
log "worker finished"
