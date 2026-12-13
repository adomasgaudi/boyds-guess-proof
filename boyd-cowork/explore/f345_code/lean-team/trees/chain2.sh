#!/bin/bash
# C5 follow-up: no-cache tree re-runs of k4 d>=54 and all k5 stages. usage: chain2.sh spec|pipe
cd "$(dirname "$0")/../.."
H=lean-team/HEAVY.txt
waitmem() { while [ "$(powershell -NoProfile -c '[int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB*10)')" -lt 50 ]; do echo "waiting for 5 GB free $(date +%H:%M)"; sleep 60; done; }
if [ "$1" = spec ]; then
  for s in "k4_d54_55_L 4 54 55" "k4_d56_60_L 4 56 60" "k4_d60_66_L 4 60 66" "k4_d66_76_L 4 66 76" "k4_d76_95_L 4 76 95" "k4_d95_130_L 4 95 130" \
           "k4_d130_inf_L 4 130 inf" "k5_d85_90_L3 5 85 90" "k5_d81_84_L3 5 81 84" "k5_d78_80_M 5 78 80" "k5_d121_160_L2 5 121 160" "k5_d91_100_M 5 91 100"; do
    set -- $s; waitmem; python -u tree_region.py spec certs/$1.json $2 $3 $4
  done
else
  for s in "k5_d75_75_M 5 75 75 480 1" "k5_d76_77_M 5 76 77 480 1" "k5_d101_120_M 5 101 120 160 3" "k5_d161_inf_L2 5 161 inf 160 6"; do
    set -- $s; waitmem; python -u tree_region.py pipe certs/$1.json $2 $3 $4 $5 $6
  done
fi
