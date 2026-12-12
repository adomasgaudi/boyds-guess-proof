#!/bin/bash
# usage: TSPLIT=19/20 JJ=2 bash boyd-n2-run-chunks.sh N1 CASE PER_CHUNK_SECONDS TOTAL_SECONDS
# runs boyd-n2-certify.py on each chunk prefix listed in boyd-n2-chunks-N1-CASE.txt that is not yet in the result log
N1=$1; CASE=$2; PER=$3; TOTAL=$4
PY="$HOME/.claude/math-venv/Scripts/python.exe"
LIST=boyd-n2-chunks-$N1-$CASE-j${JJ:-2}.list; LOG=boyd-n2-chunks-$N1-$CASE-j${JJ:-2}.log
[ -f "$LIST" ] || { LISTD=${LISTD:-10} "$PY" boyd-n2-certify.py $N1 $CASE 80 >/dev/null 2>&1; mv boyd-n2-chunks-$N1-$CASE.txt "$LIST"; }
touch "$LOG"; start=$(date +%s)
while read -r pre; do
  grep -q "^\[$pre\] CLOSED" "$LOG" && continue
  now=$(date +%s); [ $((now-start)) -gt $TOTAL ] && break
  out=$(PREFIX=$pre timeout $PER "$PY" boyd-n2-certify.py $N1 $CASE 80 2>&1)
  if echo "$out" | grep -q "^CLOSED (certified)"; then
    echo "[$pre] CLOSED $(echo "$out" | grep '^nodes' | sed 's/pruned.*survivors/survivors/')" >> "$LOG"
  elif echo "$out" | grep -q "NOT CLOSED"; then
    echo "[$pre] NOT_CLOSED $(echo "$out" | grep 'survivor:' | head -2 | tr '\n' ' ')" >> "$LOG"
  else
    echo "[$pre] TIMEOUT" >> "$LOG"
  fi
done < "$LIST"
echo "chunks: $(wc -l < "$LIST")  closed: $(grep -c CLOSED\ nodes "$LOG")  not_closed: $(grep -c NOT_CLOSED "$LOG")  timeouts(latest runs): $(grep -c TIMEOUT "$LOG")"
