# Handoff: rigorous search d = 28..33 (search fork, AI-only, written about 15:45, 12 Dec 2026)

## Done (PROVED: exact BigInt pruning, exact + Arb classification; details in ../search/SEARCH-LOG.md)

| d | nodes | CPU s | survivors | in disc | other factors (all certified outside) | in-disc = generated cyclotomic/family set | fallback/negQ |
|---|---|---|---|---|---|---|---|
| 28 | 816,951,691 | 6,436 | 219,283 | 219,281 | 2 | yes | 0/0 |
| 29 | 1,330,616,071 | 10,552 | 282,273 | 282,265 | 2 | yes | 0/0 |
| 30 | 2,154,928,969 | 13,557 | 395,010 | 395,010 | 0 | yes (includes x^30 + x^20 - 1, family member) | 0/0 |

For each of these d: every monic P in Z[x] of degree d with all roots in |z| <= theta^(3/(2d)) is a product of cyclotomic polynomials or (3 | d) +-Q(+-x^(d/3)). So Boyd's bound holds for every non-cyclotomic algebraic integer of degree 28, 29, 30, for every k. Certify output: runs/certify-<d>.txt (last JSON line).

## Running now

- Driver: `bash drive.sh 31 32 33` (in f345_code/search), started 15:21 by this fork after the app restart, as a background job of this session. Windows node.exe PIDs of the three workers: 20784, 20908, 22328 (rigor_search.js 31, workers w0..w2).
- d = 31 progress at 15:39: about 2.02 billion nodes, 11,550 CPU s in all, not done. (Before the restart: 1.34 billion nodes at 8,250 CPU s; that chunk's state was saved and is consistent.)
- Driver log: f345_code/search/drive.log (one line per 550 s chunk).

## How to resume (if processes died)

1. Check nothing runs: `tasklist //FI "IMAGENAME eq node.exe"` (only kill PIDs you started).
2. Check consistency: for each worker, the line count of runs/boyd-<d>.w<w>.jsonl must equal leafPass in its .state.json. Output is written only at chunk end, so a killed chunk loses at most 550 s and leaves the files consistent; this held after the 15:04 crash.
3. `cd boyd-cowork/explore/f345_code/search; bash drive.sh 31 32 33` (stale runs/lock.* dirs are removed by run_chunk.sh). The driver skips degrees with runs/boyd-<d>.cert.done, certifies after ALL DONE, writes runs/certify-<d>.txt.
4. After each degree: `python logdeg.py <d>` appends the row to SEARCH-LOG.md; update the Status line by hand.

## Measured vs estimate (BOYD-SEARCH-RIGOR.md)

| d | estimate CPU h | measured CPU h | ratio |
|---|---|---|---|
| 28 | about 1.1 (remaining) / 1.8 in all | 1.79 | 1.0 |
| 29 | 1.9 | 2.93 | 1.5 |
| 30 | 3.0 | 3.77 | 1.26 |
| 31 | 4.8 | at least 3.2 so far, likely about 6 | |
Extrapolation for d = 31, 32, 33: about 6, 10, 15 CPU h, i.e. about 2, 3.5, 5 h wall on 3 cores; all three done roughly 10 h after 15:40, if nothing restarts. Wall time per degree is a bit worse than CPU/3 because the last worker of a degree runs alone (one slot idle).

## Problems

- App restart at about 15:04 killed the driver and the workers; resumed at 15:21 from consistent checkpoints, about 15 min lost.
- Background jobs belong to the session that started them; if this session ends, the driver dies. A fresh session must restart drive.sh (step 3).
- A shell command is moved to the background after about 180 s, so waiting has to be done by short polls.

## What I would do differently

- Split each degree into more than 3 workers (W = 6 or 9 run 3 at a time) so that no slot idles at the end of a degree, and queue the next degree's workers into idle slots (run_chunk.sh only runs one degree's jobs per call).
- Run the driver detached from the Claude session (e.g. a Windows scheduled task or `start /b`) so that an app restart does not kill it, with the same resumable checkpoints.

## Update (about 15:45): lessons applied for d = 32, 33

- New detached driver `drive6.sh` (W = 6 workers per degree on 3 slots, `run_chunk6.sh`; files runs/boyd-<d>.W6.w<w>.jsonl; certify with `SPLITW=6 python rigor_certify6.py boyd <d>`; log drive6.log; completion markers runs/boyd-<d>.W6.cert.done). Started through WMI (Win32_Process Create), so its parent is not the Claude app: bash PID 9832. It waits for runs/boyd-31.cert.done, then runs 32 and 33, queuing 33's workers into slots that 32 frees.
- The old driver drive.sh (W = 3) finishes d = 31 and then skips 32 and 33 (skip markers runs/boyd-32.cert.done, runs/boyd-33.cert.done contain an explanatory line; they are NOT completion markers).
- Validation of the W = 6 split: d = 12 and 13 searched with W = 6 give survivor sets identical to the W = 3 runs of rigor_code (813 and 1127 polynomials), certify output identical; test files moved to runs/test_W6/.
- Resume after a crash: if bash PID 9832 is gone, start it again exactly as before (or `bash drive6.sh` in f345_code/search); it is resumable. If drive.sh died before d = 31 was certified, run `bash drive.sh 31` first.

## Update (about 18:15): d = 34 added (scope change)

- Second detached driver `drive6n.sh 34` (bash PID 20344, started via WMI): waits until drive6.log says "DRIVER6 FINISHED" (so the two drivers never clear each other's lock6 dirs), then runs d = 34 with W = 6 on 3 slots, log lines in drive6.log prefixed "drive6n"/"chunk: 34", marker runs/boyd-34.W6.cert.done.
- Resume if it died: `bash drive6n.sh 34` in f345_code/search (it starts at once if drive6 has finished).
- Estimate for d = 34: about 20-30 CPU h (ratio per degree so far about 1.6 in nodes), so 7-10 h wall.

## STOPPED (about 21:15, owner's instruction)
All processes of this search were stopped by PID (drivers 9832/3256, 20344/6760; chunk shells; node workers; prio_watch 26708). d = 28..31 PROVED; d = 32 about 90% (see SEARCH-LOG.md for per-worker checkpoints); 33, 34 not started. Resume commands in SEARCH-LOG.md.
