# Fork 6 handoff: k = 5, stages 121-160 and 161-inf (AI-only, unrefereed), 12 Dec 2026, about 15:45

## Proved
- **121-160: DONE.** The certificate set is `certs/k5_d121_160_L2.json`: 20 certificates, design point d = 160, x0/top in {1, 0.7}, and all 20 are Arb-proved by fverify.verify_cert (log `f6_verify121.log`). Final check, from region.log:
  `2026-12-12 13:23 k5_d121_160_L2.json | k 5 degrees 121..160 certs used 20 of 20 (Arb-proved only) : PROOF OK  199s`
  (The 13:11 and 13:20 "NOT proved" lines for the same file are time-limit stops (tmax 500 s, INCOMPLETE). The run was resumed from the cache; they are not failures.)

## Running (do NOT kill; started by fork 6)
- **161-inf.** The certificate set is `certs/k5_d161_inf_L2.json`: 20 certificates, all 20 Arb-proved (log `f6_verify161.log`, last line "proved 20 failed 0 of 20").
- The rigorous region check (proved certificates only) is running: PID 14164, `python -u pipe.py region certs/k5_d161_inf_L2.json 5 161 inf 1`. It is the inner command of a bash loop that resumes after each time-limit stop, up to 8 runs. Log: `f6_region161.log`. Cache: `certs/k5_d161_inf_L2.bbcache.json`, 117 of 288 chunks proved at about 15:45.
- The probe with the same 20 certificates passed: `2026-12-12 13:58 k5_d161_inf_L2.json | ... (ALL, incl. unproved) : PROOF OK  65s`. So the final check is expected to pass. It needs about 3 more runs of about 500 s.
- To resume if the run dies, from f345_code (one core; repeat until a line without INCOMPLETE appears):
  `python -u pipe.py region certs/k5_d161_inf_L2.json 5 161 inf 1`
  The 15:33 "NOT proved 502s" line in region.log is a time-limit stop of this run, not a failure.

## Left
- Wait for the PROOF OK line for 161-inf (Arb-proved only), then report it. Nothing else is left in this scope.

## Problems hit
- The app restart killed the verification at 19 of 20 certificates. The resume worked from the "proved" flags. The B&B cache of the first region run was also lost, because the cache file holds only chunks proved before the kill.
- region's tmax of 500 s prints "NOT proved" when it stops on the time limit. This is easy to misread as a failure. The real signal is "INCOMPLETE" on the B&B line of the log.
- With 1 core, the 161-inf check needs about 288 chunks and several 500 s runs.

## What I would do differently
- Write "TIME LIMIT" instead of "NOT proved" to region.log when a run stops on the time limit (pipe.py change; that is for the owner of pipe.py).
- Run the float margin check (zero-remainder sum at x_top) before anything else. Here it was at most 0.973 for both stages, so the 20-certificate L2 sets were enough, and the 50-certificate _M sets were never needed.
- Start verification and the region probe at the same time when 2 cores are allowed: the probe does not need proved certificates.
