#!/bin/bash
cd "$(dirname "$0")"
for st in "75 75" "76 77" "78 80" "81 84" "85 90" "91 100" "101 120" "121 160" "161 inf"; do set -- $st
  python pipe.py design 5 $1 $2 mid | tail -1
done
