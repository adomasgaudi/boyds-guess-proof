#!/bin/bash
# run pending search jobs (queue.txt, in order) on 2 cores for at most $1 seconds (default 500), then exit.
cd "$(dirname "$0")" || exit 1
[ -x szsearch ] || gcc -O3 -march=native -o szsearch szsearch.c -lm || exit 1
[ -x szsearch_big ] || gcc -O3 -march=native -DBIG -o szsearch_big szsearch.c -lm || exit 1
exec python3 driver.py "${1:-500}"
