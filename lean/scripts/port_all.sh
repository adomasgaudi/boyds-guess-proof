#!/usr/bin/env bash
# Build every newly vendored module in dependency order, one at a time; a module whose vendored
# import failed is reported BLOCKED and skipped. Usage (from lean/): bash scripts/port_all.sh LOGDIR
set -u
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"
logdir=$1; mkdir -p "$logdir"; : > "$logdir/summary.txt"
declare -A bad
for m in $(cat port-notes/order.txt); do
  blk=""
  for d in $(grep -oE '^import Vendor\.MlgrahamDimitrov\.[A-Za-z]+' "Vendor/MlgrahamDimitrov/$m.lean" | sed 's/.*\.//'); do
    [ -n "${bad[$d]:-}" ] && blk="$blk $d"
  done
  if [ -n "$blk" ]; then bad[$m]=1; echo "BLOCKED $m by$blk" >> "$logdir/summary.txt"; continue; fi
  t0=$(date +%s); lake build "Vendor.MlgrahamDimitrov.$m" > "$logdir/$m.log" 2>&1; st=$?; t1=$(date +%s)
  if [ $st -eq 0 ]; then echo "PASS $m $((t1-t0))s" >> "$logdir/summary.txt"
  else bad[$m]=1; echo "FAIL $m $((t1-t0))s errors=$(grep -c '^error: Vendor' "$logdir/$m.log")" >> "$logdir/summary.txt"; fi
done
echo done >> "$logdir/summary.txt"
