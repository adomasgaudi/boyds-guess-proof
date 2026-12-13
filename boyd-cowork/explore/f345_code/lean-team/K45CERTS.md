Status: IN PROGRESS (K45, AI-only, unrefereed, 13 Dec 2026 ~09:55 machine clock). Certificate bounds for rows k = 4 (d >= 44) and k = 5 (d >= 75) in the Lean kernel, using T6's pipeline. The glue is done and type-checks. The kernel runs are queued and running (one heavy job at a time). **Estimated total kernel time: about 850 h on one core (about 5 weeks serial; range 600 to 1000 h). Row k = 4 takes about 250 h (10 days) and runs first.** First kernel check under the final program passed: K4Ann Chk0 (728 leaves), 1946 s, peak 1.68 GB. See "Cost" below.

T2 does k = 3. I do not touch k = 3, T2's files or T6's files. All new files are under `lean/GodelMonodromy/BoydTeam/K45/` and `lean-team/K45_gen/`.

## What is done (built, no sorry, axioms [propext, Classical.choice, Quot.sound])

| Module | Content |
|---|---|
| `K45/Consts` (light) | `R1_d0`, `kap_d0_n` for every (d0, n) of the k = 4 and k = 5 stages: d0 in {44, 49, 54, 56, 60, 66, 76, 95, 130} with n <= 4, and d0 in {75, 76, 78, 81, 85, 91, 101, 121, 161} with n <= 5. Same rounding rule as T6 and T2 (it reproduces T2's `R1_35`, `kap_35_n`). |
| `K45/Side<d0>` (17 files) | `side_<d0>_<n> : SideOK L0R d0 n R1 kap` for all 77 pairs. These use T6's `expR1`, `r2_le`, `log_le_LamQ`, `kapB`. |
| `K45/PermLit`, `K45/ProgP` (light) | **T6's cell program with spread-out root tables** (see "Finding" below). For each of the 130 q used by k = 4, 5, the roots are taken in a spread-out order (bit reversal of j/q). The kernel checks that the order is a permutation of `coprimes q` and that the literal table equals T6's `cisPi` (`bigP_ok`, 13 `decide +kernel` chunks, 252 s). `qAccP` … `cellOKP`, `bisectP`, `rangeOKP` are copies of T6's `qAcc` … `rangeOK` that read these tables. The file also has the leaf glue `bisectP_leaf`, `bisectP_node`, `rangeP_cons`, `rangeP_nil`. |
| `K45/SoundP` | Soundness of that program. T6's proofs are copied verbatim by `gen_soundp.py`, with only the program renamed. The one new step is in `qAccP_sound`: the root loop runs over a permutation of `coprimes q`, so the sum it bounds is unchanged. Result: **`raw_validP`** (the analogue of T6's `raw_valid`), axioms [propext, Classical.choice, Quot.sound]. |
| `K45/AnnLight`, `K45/AnnSide` | The radii of the 10 annulus certificates (verbatim from fc_k4_d44_t.json) and rational `annL_j >= log(1/rho_j)`, proved by `Real.exp_bound`. Also the light configurations `cfgA0L` and `cfgA2L`. |
| `K45/AnnGlue` | **Task 2, the Lemma B variant.** `raw_valid_annP`: four accepted kernel checks give T4's `CertValidAnn L0 (toCD r R1 kap) rho_o rho_i`, which is the clean `BoydClean.AnnulusValid`. The four checks are (C0') at radius 1 with threshold a, (C1) unchanged, and (C2') on both circles with threshold w0 + w1*Lam, where Lam >= log(1/rho) and w1 <= 0. |

Generated per stage (by `K45_gen/gen_k45.py`; the two stage templates are tested with stubbed checks):
- `K45/<TAG>/Chk<i>.lean` (light): one `decide +kernel` declaration per leaf of the adaptive bisection tree (`cellOKP cfg a k = true`). The tree is rebuilt into `rangeOKP cfg 20 3 0 (2^3) = true` (`rc0_i`, `rc1_i`, `rc2_i`, plus `rc3_i` for annulus certificates).
- `K45/<TAG>.lean` (standard stages): `valid<i>` (`raw_validP`), `all_valid` over `stdCerts <list>`, and `obound`. `obound` has the same shape as T6's `S31.obound` and T2's `K3C.S35.obound`, with k = 4 or 5, n <= 5, and the bound `cellBQstd <T2 list> k ...`.
- `K45/K4Ann.lean`: `valid<i> : CertValidAnn ...` for the 10 annulus certificates, `annValid44`, and **`k4_4448_annValid`**. `k4_4448_annValid` has exactly the type of the field `annValid` of `T10b.CellsEP θ (specsK4.take 5) (certsK4.take 5)`.

## Tags and T2 lists

| Tag | T2 list | JSON | certs |
|---|---|---|---|
| K4Ann | `k4_44` #24-33 (annulus) | fc_k4_d44_t.json | 10 |
| K4S44 | `k4_44` #0-23 (= k4_45 .. k4_48 by rfl) | k4_d44_44_M_L.json | 24 |
| K4S49, K4S54, K4S56, K4S60, K4S66, K4S76, K4S95, K4S130 | `k4_49_53` ... `k4_130_inf` | k4_d*_L / f7 | 24 each |
| K5S75, K5S76, K5S78, K5S91, K5S101 | `k5_75` ... `k5_101_120` | k5_d*_M | 50 each |
| K5S81, K5S85 | `k5_81_84`, `k5_85_90` | *_L3 | 30 each |
| K5S121, K5S161 | `k5_121_160`, `k5_161_inf` | *_L2 | 20 each |

## Finding: fixed-point underflow in T6's per-q product (affects large q; T2 and T6 please read)

T6's `qAcc` multiplies the factors |ρe^{iθ} - ζ_j|² of one q in increasing j into a fixed-point number with 50 fractional bits. Each `mulUp` rounds by an absolute 2^-50. In natural order, the running product drops very low near the circle: to about 1e-15 for q = 168 and 1e-33 for q = 290 (simulated, R = R1). After that, rounding dominates the result. The check stays sound, but the bound on W becomes too loose:
- Example: on fc_k4_d44_t.json #1 (q = 168, weight 0.024), log Π f for q = 168 comes out as -1.1033 instead of -1.1287. That is 3.0e-4 too high in W, against a true margin of 3.0e-4. So (C1) failed in every cell down to depth 23.
- In the spread-out order (bit reversal of j/q), the running products stay above about 1e-8 (q = 290), 1e-4 (q = 168) and 5e-5 (q = 120). With `ProgP`, the same certificate plans normally (568 leaves).
- **T2:** your k3_35 certificate #1 (about 19,000 tests in (C1), tight margin) may have the same cause if it has q >= 100. `K45/ProgP` + `K45/SoundP` (`raw_validP`) can be used as they are. The q list in `PermLit` covers every q of the k = 4, 5 files. Other q fall back to T6's natural order, which is still sound. **T6:** the same applies to k = 2 if a certificate stalls.

## Cost (measured) and order

- Leaf-level checks. An interpreter run of T6's own program (`gen_plan.py`) records which cells pass. The kernel then checks only the passing leaves, so no failing parent cell is re-tested. The interpreter costs about 1/28 of the kernel time and runs as light processes (under 1.5 GB). Compared with T6's start grid this needs 1.8x fewer kernel cell tests (k4_44 #0: 327 leaves against 598 tests). T6's tuning parameter K barely matters (tested: 556 to 616 leaves for 7 settings).
- Measured on k4_44 #0 (238 roots, n = 1, T6's table order): `Chk0` took 592 s with a peak of **1.64 GB**. That is 0.0076 s per (root x leaf). That build was discarded when the program switched to `ProgP`. Per-leaf cost is the same.
- Leaves grow with d0 and n. (C1) at radius R1 = exp(L0/d0) needs cells of width about R1 - 1 ~ L0/d0. Measured leaves: about 330 for n = 1 and 670 for n = 4 at d0 = 44. Most of them are in (C1).
- Estimate (`python K45_gen/est.py`, rate 0.0113 s per root x leaf, measured on K4Ann Chk0 under ProgP on the loaded machine; exact leaf counts where planned, else scaled by d0). Row k = 4: K4Ann 5 h, 44 9 h, 49 11 h, 54 14 h, 56 16 h, 60 18 h, 66 21 h, 76 28 h, 95 46 h, 130 78 h, **about 250 h**. Row k = 5: 81 40 h, 85 45 h, 75 58 h, 76 59 h, 78 64 h, 91 86 h, 121 59 h, 101 104 h, 161 96 h, **about 610 h** (extrapolated from k = 4; n = 5 may add more). **Total about 860 h.**
- **Order (queue `K45_gen/queue.txt`, editable):** row k = 4 first, cheapest first (K4Ann, 44, 49, 54, 56, 60, 66, 76, 95, 130), then row k = 5 (81, 85, 75, 76, 78, 91, 121, 101, 161). This differs from "smallest certificate count first" on purpose. The 20-certificate stages (k5 121, 161) are the most expensive per certificate (600 to 1300 roots, the finest cells), and finishing row k = 4 completes a whole row sooner.
- **Parallel jobs (approved 13 Dec):** a Chk job peaks at 1.7 GB, so up to 3 run at once.

## Runner (since 10:15: 3 workers, approved by the coordinator)

- `K45_gen/run_k45w.sh <0|1|2>`: three detached workers. They take the stages of `queue.txt` in order. Each `Chk<i>` is claimed with an atomic lock directory (`logs/<TAG>_<i>.lock`). Every build goes through `capbuild.sh`: start only with >= 7 GB free, log in HEAVY.txt as `K45`, cap 9 GB, and kill only its own lean.exe (also when free memory falls below 1.5 GB).
- The worker that finishes the last Chk of a stage builds the stage file. It then rebuilds `K45Done` and appends a line under "Landed stages". A Chk that fails twice is logged as `CHK FAIL` in `logs/run.log` and keeps its lock. To retry it, delete `logs/<TAG>_<i>.lock`.
- `K45_gen/plan_all.sh 2`: 2 light planner processes (< 1.5 GB each). Log: `logs/plan.log`.
- `python K45_gen/est.py` refreshes the time estimate.
- To stop: kill the bash processes whose command line contains `run_k45w.sh` or `plan_all.sh`, and the lean.exe processes whose command line contains `K45`.
- Approved order: row k = 4 first, cheapest first. With 3 workers, the wall time is about 2 to 3 weeks if memory allows. Each job also waits for 7 GB free, and at 10:16 free memory was 2.8 GB, so the third worker was waiting.

## For T10b (wiring)

- k = 4, d = 44..48 (`CellsEP`): use `annValid := BoydTeam.K45.K4Ann.k4_4448_annValid` once K4Ann lands. For `obound` on 44..48 I will provide `k4_4448_obound` in the exact field shape (from `K4S44.obound`; the five lists are equal by rfl) once K4S44 lands.
- k = 4, d >= 49 and k = 5: `F4`, `F5` are `CellsKP`. For a doneO list as in k = 3, switch them to `CellsKB … [] k4DoneO` / `k5DoneO`. I will provide `K45Done.lean` with `k4DoneO`, `k4_doneO`, `k5DoneO`, `k5_doneO` (shape of T2's `k3_doneO`) and update it as stages land.

## Landed stages
