#!/bin/bash
# Fork 3: keep exactly one verify process on the 75/76-77 files until all certificates have a proved flag (no pool time limit).
cd "$(dirname "$0")"
running() { powershell -NoProfile -Command "@(Get-CimInstance Win32_Process -Filter \"name='python.exe'\" | Where-Object { \$_.CommandLine -match 'verify certs/k5_d7[56]' }).Count"; }
done_() { python -c "import json,sys; r=json.load(open('certs/$1.json')); sys.exit(0 if all('proved' in c for c in r) else 1)"; }
for f in k5_d76_77_M k5_d75_75_M; do
  while ! done_ $f; do
    if [ "$(running | tr -d '\r')" != "0" ]; then sleep 30; continue; fi
    python -u pipe.py verify certs/$f.json 1 1000000000 2>&1 | grep -E "PROVED|FAILED|^proved"
  done
done
echo ALL VERIFIED
