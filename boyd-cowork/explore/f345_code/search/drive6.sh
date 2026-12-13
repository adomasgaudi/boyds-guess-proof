#!/bin/bash
# drive6.sh -- detached driver for d = 32, 33 with W = 6 workers on 3 slots.  Waits until d = 31 is certified by drive.sh
# (marker runs/boyd-31.cert.done), then repeats run_chunk6.sh until ALL DONE, certifying each degree as soon as all six
# of its workers are done.  Log: drive6.log.  Markers: runs/boyd-<d>.W6.cert.done.  Resumable: just start it again.
cd "$(dirname "$0")"
export PATH="/c/Program Files/nodejs:/c/Users/fresh prince/AppData/Local/Programs/Python/Python312:$PATH"
log() { echo "$(date '+%m-%d %H:%M') $*" >> drive6.log; }
log "drive6 start pid $$"
until [ -f runs/boyd-31.cert.done ]; do sleep 30; done
DEGS="32 33"
certify_ready() {
  for d in $DEGS; do
    [ -f runs/boyd-$d.W6.cert.done ] && continue
    n=0; for w in 0 1 2 3 4 5; do grep -q '"done":true' runs/boyd-$d.W6.w$w.jsonl.state.json 2>/dev/null && n=$((n+1)); done
    if [ $n -eq 6 ]; then
      log "d=$d search ALL DONE; certifying"
      SPLITW=6 python rigor_certify6.py boyd $d > runs/certify-$d.txt 2>&1; log "d=$d certify exit $?"
      touch runs/boyd-$d.W6.cert.done
    fi
  done
}
while true; do
  certify_ready
  todo=""; for d in $DEGS; do [ -f runs/boyd-$d.W6.cert.done ] || todo="$todo $d"; done
  [ -z "$todo" ] && break
  bash run_chunk6.sh 550 $todo > runs/chunk6.last 2>&1
  log "chunk:$todo -> $(tail -1 runs/chunk6.last)"
done
log "DRIVER6 FINISHED"
