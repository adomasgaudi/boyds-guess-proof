#!/usr/bin/env bash
# Build vendored modules ONE AT A TIME (a parallel `lake build` of many Mathlib-importing files
# exhausts memory on this PC: "failed to read file ... .olean.private").
# Usage (from lean/): bash scripts/port_build.sh LOGDIR Mod1 Mod2 ...   (Mod = file stem in Vendor/MlgrahamDimitrov)
# Writes LOGDIR/<Mod>.log and prints one line per module: PASS/FAIL, seconds, error count.
set -u
cd "$(dirname "$0")/.."
export PATH="$HOME/.elan/bin:$PATH"
logdir=$1; shift; mkdir -p "$logdir"
for m in "$@"; do
  t0=$(date +%s)
  lake build "Vendor.MlgrahamDimitrov.$m" > "$logdir/$m.log" 2>&1; st=$?
  t1=$(date +%s)
  ne=$(grep -c "^error" "$logdir/$m.log")
  if [ $st -eq 0 ]; then echo "PASS $m $((t1-t0))s"; else echo "FAIL $m $((t1-t0))s errors=$ne"; fi
done
