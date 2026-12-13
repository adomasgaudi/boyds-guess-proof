Status: STOPPED 13 Dec 2026 on the owner's order. Exact search proves Boyd's bound for every degree d <= 32 (all k at once). d = 33 partial, d = 34 not started. AI-only, unrefereed.

# Handoff: exact search (role: search)

## Done (all PROVED: exact BigInt Toeplitz pruning, exact factorisation + Arb classification, in-disc set = independently generated cyclotomic/family set; no float fallback, no negative Q)

| d | nodes | survivors | in disc | other factors (all certified outside) | split |
|---|---|---|---|---|---|
| 28 | 816,951,691 | 219,283 | 219,281 | 2 | W = 3 |
| 29 | 1,330,616,071 | 282,273 | 282,265 | 2 | W = 3 |
| 30 | 2,154,928,969 | 395,010 | 395,010 (incl. family x^30 + x^20 - 1) | 0 | W = 3 |
| 31 | 3,471,022,927 | 505,364 | 505,362 | 2 | W = 3 |
| 32 | 5,562,043,708 | 699,728 | 699,720 | 2 | W = 6 |

d <= 27 were proved earlier (BOYD-SEARCH-RIGOR.md). Certify outputs: search/runs/certify-<d>.txt. Node growth per degree: 1.629, 1.619, 1.611, 1.602.

## What was running when stopped

- Detached drivers `drive6.sh` (d = 32, 33) and `drive6n.sh 34` (waits for "DRIVER6 FINISHED" in drive6.log). At stop time no driver or worker process was alive any more (last chunk logged 13 Dec 08:39); I stopped my own watcher task.
- d = 33 (W = 6): w0 296,042,496 nodes, w1 288,509,952, w2 192,262,144 (all not done); w3, w4, w5 not started. Checkpoints consistent (output lines = leafPass). Expected total about 9e9 nodes, so about 9% done.
- d = 34: not started (expected about 1.5e10 nodes).

## Resume (in boyd-cowork/explore/f345_code/search)

1. Check nothing runs: `tasklist //FI "IMAGENAME eq node.exe"`; check at least 5 GB free; log the start in lean-team/HEAVY.txt.
2. `bash drive6.sh` (finishes 33: certifies with `SPLITW=6 python rigor_certify6.py boyd 33`; it skips 32 because runs/boyd-32.W6.cert.done exists). Stale runs/lock6.* dirs are removed by run_chunk6.sh.
3. Then `bash drive6n.sh 34` (or start both at once; drive6n waits for drive6).
4. Detached start that survives an app restart (PowerShell): `Invoke-CimMethod -ClassName Win32_Process -MethodName Create -Arguments @{ CommandLine = '"C:\Program Files\Git\usr\bin\bash.exe" -l -c "cd ''<search dir in /c/... form>'' && bash drive6.sh >> drive6.out 2>&1"' }`.
5. After each degree: `python logdeg6.py <d>` appends the row to SEARCH-LOG.md; update its Status line.
6. Optional, only if approved: `prio_watch.ps1` raises only these workers to AboveNormal.

## Files made or changed (all under boyd-cowork/explore/f345_code/)

- search/: drive.sh, drive6.sh, drive6n.sh, run_chunk6.sh (W = 6 on 3 slots, degrees queued), rigor_certify6.py (W-split reader, SPLITW env), logdeg.py, logdeg6.py, prio_watch.ps1, SEARCH-LOG.md, drive.log, drive6.log, drive6.out, drive6n.out, prio_watch.log, runs/ (boyd-28..31.w*.jsonl + state, boyd-32.W6.*, boyd-33.W6.w0..2.*, certify-28..32.txt, *.cert.done markers, chunk logs, test_W6/ = validation runs d = 12, 13).
  Note: runs/boyd-32.cert.done and runs/boyd-33.cert.done are SKIP markers for the old drive.sh (text inside says so), not completion markers; the real ones are runs/boyd-<d>.W6.cert.done.
- handoff/search-28-33.md (earlier handoff), handoff/agents/HANDOFF-search.md (this file).
- explain/SEARCH.md, explain/SEARCH-cost.svg (cost vs d; gaps k = 4: 32..43, k = 5: 32..74, k = 3 none, as corrected by the coordinator).
- lean-team/HEAVY.txt (log lines only).

## Open problems

- Cost grows about 1.6x per degree: d = 33 about 16 CPU h, d = 34 about 26 CPU h, d = 43 about 3 core-months. The search cannot close the k = 5 gap (32..74) and the k = 4 gap (32..43) only at a cost of months; explain/SEARCH.md lists smarter-search ideas (irreducible-only arithmetic pruning; enumerating via the asymmetric part P - eps P*), all untried.
- The W = 6 split was validated only at d = 12, 13 against W = 3 (identical survivor sets).
- The "CPU s" column in SEARCH-LOG.md is summed wall time per worker; under CPU contention it overstates CPU. Node counts are the reliable measure.
- Background drivers die if their parent dies unless started detached (WMI method above); the 12 Dec app restart cost 15 min.
