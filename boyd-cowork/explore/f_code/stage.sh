#!/bin/bash
# stage.sh k d0 d1 : design a small certificate set at d0 aimed at the far end d1 of the stage, float region check
k=$1; d0=$2; d1=$3; f=certs/k${k}_d${d0}.json; rm -f $f; specs=""
for n in $(seq 1 $k); do for sg in 1 -1; do for xf in 1.0 0.93 0.85 0.7; do specs="$specs $n:$sg:$d1:$xf"; done; done; done
python3 flp.py $k $d0 $f $specs > /dev/null
python3 fverify.py $f region $k $d0 $d1 all
