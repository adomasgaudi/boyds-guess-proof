> AI-only, unrefereed. Archive part 4 (Lean). Sources: `boyd-cowork/explore/f345_code/lean-team/K45CERTS.md`, `lean-team/K45_gen/` (gen_*.py, capbuild.sh, run_k45w.sh, plan_all.sh, queue.txt, est.py, logs/run.log, logs/plan.log, logs/*.out|*.exit, plans/), `lean-team/HEAVY.txt` (K45 lines), `lean-team/T10b.md` (K45 note), `lean/GodelMonodromy/BoydTeam/K45/*.lean`, `lean/GodelMonodromy/BoydAssembly2.lean`, transcript of the K45 agent `a7402415c594c5ed2`.

**Summary.** The certificate bounds (`obound`, and `annValid` for the annulus certificates) of rows k = 4 (d ≥ 44) and k = 5 (d ≥ 75) are trusted fields in BoydAssembly2. From 08:29 local on 13 Dec, agent `a7402415c594c5ed2` built the glue to check them in the Lean kernel with T6's interval pipeline: side conditions for all 77 (d0, n) pairs, a two-circle (Lemma B) variant for the 10 annulus certificates (`raw_valid_annP`), and stage templates in the shape of T6's `S31.obound`. On the way it found a fixed-point **underflow** in T6's per-q product (large q, running product down to 1e-15…1e-33 with 50 fractional bits) that made one annulus certificate fail every cell to depth 23; it fixed it with a kernel-checked permutation of the root order (`ProgP`, `SoundP.raw_validP`), which the coordinator forwarded to T2. Measured cost: about 850–860 h of kernel time in total (row k = 4 ≈ 250 h, row k = 5 ≈ 610 h, extrapolated); three detached workers were approved and started at 10:14–10:15. At read time (10:49 local) **no stage has landed**: K4Ann Chk0 and Chk1 passed, Chk2 failed twice with Lean exit code 4294967295 and is parked as `CHK FAIL` (needs a manual retry), Chk3 failed once and is being retried, Chk4 and Chk5 are running.

## Sources

| Kind | Path / id |
|---|---|
| Report | [`lean-team/K45CERTS.md`](../../../boyd-cowork/explore/f345_code/lean-team/K45CERTS.md) (Status IN PROGRESS, mtime 10:17; "Landed stages" section empty) |
| Scripts | [`lean-team/K45_gen/`](../../../boyd-cowork/explore/f345_code/lean-team/K45_gen/): `gen_consts.py`, `gen_annlight.py`, `gen_perm.py`, `gen_progp.py`, `gen_soundp.py`, `gen_k45.py`, `gen_done.py`, `gentab_perm.lean`, `capbuild.sh`, `run_k45w.sh`, `launch_w0..2.sh`, `plan_all.sh`, `launch_plan.sh`, `queue.txt`, `est.py`, `ann_radii.json` (`gen_plan.py` and `run_k45.sh` were written and later removed or superseded per transcript) |
| Logs | `K45_gen/logs/run.log`, `plan.log`, `GodelMonodromy_BoydTeam_K45_K4Ann_Chk<i>.out/.exit`, lock directories `K4Ann_<i>.lock`, `K4Ann_<i>.ok` |
| Lean | [`lean/GodelMonodromy/BoydTeam/K45/`](../../../lean/GodelMonodromy/BoydTeam/K45/): `Consts`, `Side<d0>` (17 files), `PermLit`, `ProgP`, `SoundP`, `AnnLight`, `AnnSide`, `AnnGlue`, `K4Ann/Chk0..5.lean` |
| Transcript | subagent `a7402415c594c5ed2` (06:29Z–08:17Z = 08:29–10:17 local) |

## Context

- T6 had built the kernel pipeline for k = 2 (cell program `qAcc … cellOK`, `bisect`, `rangeOK`; soundness `raw_valid`; root tables `cisPi`/`RootTabOK`; side conditions `SideOK`) and T2 was doing k = 3 the same way. Rows k = 4 and k = 5 had their certificate bounds as hypotheses: in BoydAssembly2 `fc4448 : CellsEPT …` (fields `annValid`, `obound`), `F4 : CellsKPT …`, `F5 : CellsKP …`.
- Brief (08:29 local, coordinator, owner goal "every partial-Lean row becomes fully Lean"): (1) side conditions for n up to 4 and 5 and every (d0, n) of the k = 4, 5 stages; (2) the two-circle (Lemma B) variant for the annulus certificates of k = 4, d = 44–48, target T4's `cert_lemma_ann` / clean `cert_lemma_annulus`; (3) stage theorems in the shape of T6's `S31.obound`, smallest certificate count first; announce in K45CERTS.md and tell T10b. Start a heavy job only with ≥ 7 GB free, one at a time, log in HEAVY.txt; report the estimate early.

## Chronology (local time = UTC+2, 13 Dec 2026)

| Time | Step | Result | Why next |
|---|---|---|---|
| 08:29–08:31 | Read T6.md, T2.md, STATUS.md, T10b.md, T4's annulus validity notion; wrote `gen_consts.py`. | `K45/Consts`: `R1_<d0>`, `kap_<d0>_<n>` with T6/T2's rounding rule (reproduces T2's `R1_35`, `kap_35_n`). | Cost first. |
| 08:32 | Cost probe on k4_44 #0 (238 roots; root counts per certificate 156–450). | Planner output for one certificate in 51 s. | Large q (> 130) had no literal root table. |
| 08:35–08:42 | Generated literal root tables for q > 130, `K45/Tab.lean` (several build fixes: `List.lookup` lemmas). | Built (89 s). Later superseded by `PermLit`/`ProgP` and removed (not in the tree now). | Plan cells with an interpreter. |
| 08:43–08:48 | `gen_plan.py` (interpreter run of T6's own program records which leaves pass), `gen_annlight.py` → `AnnLight` (10 radii verbatim from `fc_k4_d44_t.json`, e.g. `711454/733121`) and `AnnSide` (`annLog_j : log(1/ρ_j) ≤ annL_j`, via `Real.exp_bound`). | Built. Decision: **leaf-level checks**: the kernel checks only the passing leaves found by the interpreter (1.8× fewer kernel tests than T6's start grid: k4_44 #0 327 leaves vs 598; T6's tuning K barely matters, 556–616 leaves over 7 settings). | Templates. |
| 08:56–08:58 | Read `CellsEP.obound`, stage specs; added `range_cons`/`range_nil`; wrote `gen_k45.py` and `capbuild.sh` (adapted from T2's capcheck: wait ≥ 7 GB free, HEAVY log, kill only own lean.exe above cap 9 GB or below 1.5 GB free). | Test `K4S44/Chk0` generated (327 leaves). | Measure kernel cost. |
| 09:00–09:10 | First kernel run `K4S44.Chk0` (T6 table order). | EXIT 0, peak 1.64 GB, 612 s wall (K45CERTS: 592 s; 0.0076 s per root × leaf). Build later discarded when the program changed. | — |
| 09:01–09:04 | `AnnGlue.lean`: `raw_valid_ann` (several type-mismatch fixes). | Axioms standard. | Launch. |
| 09:05–09:12 | `plan_all.sh` (2 light planners), `run_k45.sh` (one heavy job at a time), stage templates type-checked with **stubbed** checks (`sorryAx` appears only in the stubs, e.g. `K4Ann.annValid44`, `K5S81.obound`); `gen_done.py` → `K45Done` bridge tested on stubs (`K4S44`, `K4S49`, `K5S81`); detached launch (PATH problems, relaunch with explicit PATH). K45CERTS.md created 09:12. | Stubs then deleted with their build artefacts. | — |
| 09:12 | Planner: `K4Ann_1.fail` (annulus certificate #1, sig −1): (C1) fails in every cell down to depth 23. | Float check: true margin max(W + Ext − T) = −3.0e-4 / −3.6e-4, so the certificate is fine in exact arithmetic. | Diagnose. |
| 09:17–09:25 | Probed bound components at the failing cells; per-q log sums program vs float: for q = 168 the program gives log Πf = −1.1033 instead of −1.1287 (3.0e-4 too high in W = the whole margin). Root-table enclosures are exact; the culprit is `qAcc` multiplying |ρe^{iθ} − ζ_j|² in increasing j into a fixed-point number with 50 fractional bits (`mulUp` rounds by an absolute 2^-50); the running product drops to ~1e-15 (q = 168), ~1e-33 (q = 290). Simulation with bit-reversed order of j/q: minimum partial product 1e-4 (q = 168), 1e-8 (q = 290), 5e-5 (q = 120). | **Finding: fixed-point underflow** (sound but too loose). | Fix by permuting roots, keeping T6's soundness. |
| 09:26 | Stopped own planner and runner (logged). | — | — |
| 09:27–09:34 | `gen_perm.py` → `PermLit` (spread-out orders for 130 q, max q 290); `gen_progp.py` → `ProgP`: copies `qAccP … cellOKP, bisectP, rangeOKP` reading the permuted tables; kernel checks that each order is a permutation of `coprimes q` and the literal table equals T6's `cisPi` (`bigP_ok`, 13 `decide +kernel` chunks, 252 s). ProgP built first try (4 m 34 s). | Decision: copy the program rather than edit T6's files (rule: never edit others' files). | Soundness. |
| 09:32–09:36 | `gen_soundp.py` → `SoundP`: T6's proofs copied verbatim by line ranges with names renamed; one new step in `qAccP_sound` (root loop over `permP q`, a permutation, so the bounded sum `Wq` is unchanged). **`raw_validP`**, axioms [propext, Classical.choice, Quot.sound]. AnnGlue switched to the P program: **`raw_valid_annP`**. | — | Re-plan the failing certificate. |
| 09:37 | Re-plan of K4Ann #1 under ProgP: c0 56 leaves, **c1 568**, c2 56, c3 48. | The certificate now plans normally. | Relaunch. |
| 09:38–09:45 | Plans and logs reset; planner and runner relaunched; all 10 K4Ann plans done 09:36–09:45, K4S44 from 09:44. | — | Estimate. |
| 09:40–10:12 | `K4Ann.Chk0` under ProgP (728 leaves). | **EXIT 0, peak 1.68 GB, 1946 s** (HEAVY 10:12). Rate on the loaded machine 0.0113 s per root × leaf. | Report estimate. |
| 09:52 | Note appended to T10b.md: theorem names to use when stages land (`k4_4448_obound`, `k4DoneO`/`k4_doneO`, `k5DoneO`/`k5_doneO`). | — | — |
| 10:13 | Report to coordinator: ≈ 850 h serial (row k = 4 ≈ 250 h: K4Ann 5, 44 9, 49 11, 54 14, 56 16, 60 18, 66 21, 76 28, 95 46, 130 78 h; row k = 5 ≈ 610 h: 81 40, 85 45, 75 58, 76 59, 78 64, 91 86, 121 59, 101 104, 161 96 h; total ≈ 860 h by `est.py`). Two decisions asked: order (row k = 4 first, cheapest first, instead of "smallest certificate count first", because the 20-certificate k = 5 stages are the most expensive per certificate and finishing k = 4 completes a whole row sooner) and 2–3 parallel jobs (peak 1.7 GB, not 5–6 GB). | — | — |
| 10:13 | Coordinator: order approved; up to 3 parallel jobs approved (each ≥ 7 GB free, HEAVY); ProgP fix forwarded to T2 (k = 3). | HEAVY 10:17 "T2 planner k3_35 #1 on K45 ProgP"; 10:31 "T2 … switching them to K45's program". | Switch runner. |
| 10:14–10:15 | Killed own single runner (discarding the in-progress K4Ann Chk1, logged "killed (own)"); wrote `run_k45w.sh` (atomic lock dirs per Chk, two tries, `CHK FAIL` keeps the lock, last worker builds the stage file, rebuilds `K45Done`, appends to "Landed stages"); started workers w0–w2. Free memory 2.8 GB at 10:16, so the third waited. | Agent's last message 10:17. | Runs continue detached. |
| 10:17 | w1 K4Ann Chk2 try 1: **EXIT 1** after 78 s, peak 1.61 GB. | `.out`: "Lean exited with code 4294967295"; no "KILLED" line from capbuild, so not the cap kill. | — |
| 10:27–10:28 | w2 Chk3 try 1 EXIT 1 (596 s); w1 Chk2 try 2 EXIT 1 (601 s) → **`CHK FAIL K4Ann 2`** (lock kept, not retried automatically). Chk3 try 2 and Chk4 started 10:28. | Cause unclear in the sources (see open questions). | — |
| 10:49 | w0 K4Ann **Chk1 try 1 EXIT 0**, peak 1.64 GB, 2055 s; Chk5 started (724 leaves). Planners at K4S56 (plans for K4S54 done 10:36). | Read at 10:49 local. Running lean: K4Ann Chk3, Chk4 (since 10:28), Chk5; free memory 8.94 GB. | — |

## Lean content (verified in the tree)

| Module | Names (grep-verified) |
|---|---|
| `K45/Consts` | `R1_44 := (10096327, 10000000)`, `kap_44_1`, … |
| `K45/Side<d0>` (17 files: 44, 49, 54, 56, 60, 66, 75, 76, 78, 81, 85, 91, 95, 101, 121, 130, 161) | 77 theorems `side_<d0>_<n> : SideOK L0R d0 n R1_<d0> kap_<d0>_<n>` |
| `K45/PermLit`, `K45/ProgP` | `bigP_ok : bigP.all entOK = true`; program copies `qAccP … rangeOKP` |
| `K45/SoundP` | `raw_validP` (line 355) |
| `K45/AnnLight`, `K45/AnnSide` | radii `annR_j`, `annLog_0 … annLog_9` |
| `K45/AnnGlue` | `raw_valid_annP` (line 49): four accepted checks (C0′ at radius 1 with threshold a, C1 unchanged, C2′ on both circles with threshold w0 + w1·Λ, Λ ≥ log(1/ρ), w1 ≤ 0) give T4's `CertValidAnn L0 (toCD r R1 kap) ρ_o ρ_i` = clean `BoydClean.AnnulusValid` |
| `K45/K4Ann/Chk0..5` | generated per-leaf `decide +kernel` files; only Chk0, Chk1 built OK so far |
| Not yet in the tree (names from report, not found in tree) | `K45.K4Ann.k4_4448_annValid`, `K45.K4Ann.annValid44`, `K45.K4S44.obound`, `k4_4448_obound`, `K45Done`, `k4DoneO`, `k4_doneO`, `k5DoneO`, `k5_doneO` — generated only when a stage lands |

Stage tags (K45CERTS.md): K4Ann (k4_44 #24–33, 10 annulus certs), K4S44 (k4_44 #0–23 = k4_45 … k4_48 by rfl), K4S49 … K4S130 (24 each), K5S75/76/78/91/101 (50 each), K5S81/85 (30 each), K5S121/161 (20 each).

## Final state (at 10:49 local)

- **Proved in Lean:** all glue (side conditions, ProgP + soundness `raw_validP`, two-circle variant `raw_valid_annP`), axioms standard, no sorry. Kernel checks passed: K4Ann Chk0 (728 leaves, 1946 s) and Chk1 (2055 s).
- **Not yet proved:** every stage's `obound`/`annValid`. In BoydAssembly2 the fields `fc4448` (annValid, obound), `F4` and `F5` still carry the certificate bounds as hypotheses; in the clean tree they are `TrustedInputs.standardCertificates` and `annulusCertificates`.
- **Blockers:** (1) kernel time ≈ 850–860 h (2–3 weeks wall with 3 workers if memory allows; each job waits for 7 GB free); (2) `CHK FAIL K4Ann 2` (exit −1 twice) blocks the K4Ann stage until someone deletes `K45_gen/logs/K4Ann_2.lock`; (3) shared machine memory (free 2.8 GB at 10:16).
- **Lessons:** fixed-point products of many small factors need an ordering that keeps partial products large (bit reversal of j/q); a permutation of the loop is cheap to justify in the kernel. Interpreter-planned leaf checks cut kernel work ~1.8×. Peak memory per Chk (~1.7 GB) was far below the team's 5–6 GB assumption, which justified parallel workers.

## Open questions / unclear points

- Why K4Ann Chk2 (twice) and Chk3 (once) exited with code 4294967295: capbuild logged no kill, peak was ≈ 1.6 GB; the sources do not say (possibly a crash under low free memory; not established).
- K45CERTS.md header still says "queued and running (one heavy job at a time)", while the Runner section says 3 workers since 10:15: stale header.
- The k = 5 estimate is extrapolated from k = 4; n = 5 certificates "may add more" (K45CERTS.md).
- K45CERTS.md says Chk0 under T6 order took 592 s; the transcript's capbuild line says 612 s (wall time including polling); not a contradiction of substance.
