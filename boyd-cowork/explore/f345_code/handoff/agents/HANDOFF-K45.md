# HANDOFF: K45 (certificate bounds for rows k = 4, d >= 44 and k = 5, d >= 75, in the Lean kernel)

AI-only, unrefereed. Stopped on the owner's order, 13 Dec 2026, about 10:55 machine clock. All of my processes were killed and logged in `lean-team/HEAVY.txt`. Full status notes: `boyd-cowork/explore/f345_code/lean-team/K45CERTS.md`.

## Done (built; no sorry; axioms [propext, Classical.choice, Quot.sound])
All Lean files are in `lean/GodelMonodromy/BoydTeam/K45/`.
- `Consts.lean` (light) and `Side<d0>.lean` (17 files) **[task 1]**. `R1_d0` and `kap_d0_n` for every (d0, n) of the k = 4 and k = 5 stages. `side_<d0>_<n> : SideOK L0R d0 n R1 kap` for 77 pairs: d0 in {44, 49, 54, 56, 60, 66, 76, 95, 130} with n <= 4, and d0 in {75, 76, 78, 81, 85, 91, 101, 121, 161} with n <= 5.
- `PermLit.lean` and `ProgP.lean` (light). This is T6's cell program with the root tables of each q in a spread-out order (bit reversal of j/q), for all 130 q of the k = 4, 5 files. It fixes a precision problem (see the open problems). The kernel checks that each order is a permutation of `coprimes q` and that each table equals `cisPi` (`bigP_ok`, 252 s). It provides `cellOKP`, `bisectP`, `rangeOKP` and the leaf glue `bisectP_leaf`, `bisectP_node`, `rangeP_cons`, `rangeP_nil`.
- `SoundP.lean`. T6's soundness proofs, copied verbatim with the program names changed (generator `gen_soundp.py`), plus one permutation step in `qAccP_sound`. Result: **`BoydTeam.T6.Raw.raw_validP`**, the analogue of T6's `raw_valid`.
- `AnnLight.lean`, `AnnSide.lean`, `AnnGlue.lean` **[task 2]**. `raw_valid_annP` turns four kernel checks into T4's `CertValidAnn L0 (toCD r R1 kap) ρo ρi` (= `BoydClean.AnnulusValid`). The checks are (C0') at radius 1 with threshold a, (C1), and (C2') on both annulus circles with `Λ >= log(1/ρ)`. The log bounds are proved in `AnnSide.lean`.
- **[task 3] Generators, in `lean-team/K45_gen/`:** `gen_k45.py` (`plan`, `chk`, `stage`, `annstage`, `count`) and `gen_done.py`. The stage templates (`all_valid`, `obound` in the shape of T6's `S31.obound` with k = 4/5, and `K4Ann.k4_4448_annValid` in the exact type of `CellsEP.annValid`) and the `K45Done` bridge (`k4_4448_obound` = `CellsEP.obound`, `k4DoneO`/`k4_doneO`, `k5DoneO`/`k5_doneO`, shape of T2's `k3_doneO`) were **type-checked against stub checks** (sorry stubs, deleted afterwards). No real stage file has been built yet.
- Kernel checks passed under ProgP: `K45/K4Ann/Chk0.lean` (728 leaves, 1946 s, peak 1.68 GB) and `K45/K4Ann/Chk1.lean` (2055 s). Each has its `.olean` and a marker `logs/K4Ann_<i>.ok`.

## Running when stopped
- 3 workers (`run_k45w.sh 0|1|2`) were building `K4Ann/Chk3`, `Chk4` and `Chk5`. They were killed and their builds discarded.
- `K4Ann/Chk2` FAILED twice and `Chk3` failed once, both with "Lean exited with code 4294967295". That is most likely a memory kill (free memory was about 2.8 GB with 3 jobs plus other teams' jobs; `capbuild.sh` kills its own lean when free memory falls below 1.5 GB). The log line that would confirm it was overwritten. Their lock directories remain in `logs/`.
- Planner (`plan_all.sh 2`): plans done for K4Ann (10/10), K4S44 (24/24), K4S49 (24/24), K4S54 (24/24) and K4S56 (18/24). These are in `K45_gen/plans/*.out`. The files `K4S56_18.tmp` and `K4S56_19.tmp` are incomplete; delete them before resuming.

## Resume (Git Bash)
```
cd "/c/Users/fresh prince/Desktop/coding/godel-monodromy/boyd-cowork/explore/f345_code/lean-team/K45_gen"
rm -f plans/*.tmp
rmdir logs/K4Ann_2.lock logs/K4Ann_3.lock logs/K4Ann_4.lock logs/K4Ann_5.lock logs/K4Ann_1.lock 2>/dev/null   # .ok files stay
# planner (light, < 1.5 GB each) and up to 3 kernel workers (coordinator-approved; each waits for >= 7 GB free):
nohup bash launch_plan.sh &      # or: bash plan_all.sh 2
nohup bash launch_w0.sh &  nohup bash launch_w1.sh &  nohup bash launch_w2.sh &   # or: bash run_k45w.sh <0|1|2>
python est.py                    # time estimate from the plans
```
- On Windows, start them detached with `Start-Process` of `launch_*.sh` via `C:\Program Files\Git\usr\bin\bash.exe`. The launchers set PATH explicitly, because a plain `bash` there resolves to WSL.
- Single module by hand: `bash capbuild.sh GodelMonodromy/BoydTeam/K45/<TAG>/Chk<i>.lean 9 7`, after `python gen_k45.py chk <TAG> <i>`.
- Stage by hand: `python gen_k45.py stage <TAG>` (or `annstage K4Ann`), then `lake build GodelMonodromy.BoydTeam.K45.<TAG>`.
- Bridge: `python gen_done.py`, then `lake build GodelMonodromy.BoydTeam.K45.K45Done`.
- Queue order (approved by the coordinator): `queue.txt`, row k = 4 first, cheapest stage first.

## Files made or changed
- New: `lean/GodelMonodromy/BoydTeam/K45/*`, which is Consts, Side*, PermLit, ProgP, SoundP, AnnLight, AnnSide, AnnGlue, and K4Ann/Chk0..5 (generated; Chk0 and Chk1 built).
- New: `lean-team/K45_gen/*`, which is the generators, `capbuild.sh`, `plan_all.sh`, `run_k45w.sh`, `launch_*.sh`, `queue.txt`, `est.py`, `ann_radii.json`, `gentab_perm.lean`, `plans/`, and `logs/`.
- New: `lean-team/K45CERTS.md`.
- Changed: `lean-team/T10b.md` (appended section "From K45"), `lean-team/HEAVY.txt` (my log lines).
- I did not edit T6's, T2's or any other member's Lean files.

## Open problems
1. **Cost.** About 860 h of single-core kernel time in total: row k = 4 about 250 h, row k = 5 about 610 h (the k = 5 figure is extrapolated). The rate is 0.0113 s per root x leaf. With 3 parallel jobs it is about 2 to 3 weeks of wall time, but only if memory allows; at 10:16 free memory was 2.8 GB.
2. **Memory kills.** Chk2 and Chk3 died, probably from low free memory. `run_k45w.sh` retries only once and then leaves the lock, so a failed Chk is never retried automatically. Consider: retry until success when the out file shows `KILLED`, and write each try's output to its own file.
3. **Precision finding (forwarded to T2).** T6's `qAcc` loses precision for large q, because the running product drops to 1e-15 .. 1e-33 against an absolute rounding of 2^-50. ProgP fixes this. T6's k = 2 runs may be affected too if a certificate stalls.
4. Stage files and `K45Done` have only been tested against stubs. The first real stage build is K4Ann (needs Chk0..9), then K4S44.
5. T10b still has to switch `F4`/`F5` to `CellsKB … k4DoneO/k5DoneO` and plug in `k4_4448_annValid`/`k4_4448_obound` once these land.
