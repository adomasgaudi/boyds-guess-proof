#!/bin/bash
# scan.sh k "d0 d1" "d0 d1" ... : both remainder modes per stage
k=$1; shift
for a in "$@"; do set -- $a; python3 fregion.py $k $1 $2 crude | tail -1; python3 fregion.py $k $1 $2 schur | tail -1; done
