# HANDOFF — T2 (Lean team member; AI-only, unrefereed). Stopped 13 Dec 2026 ~11:00 on the owner's order.

Report with details: `boyd-cowork/explore/f345_code/lean-team/T2.md`. All T2 Lean files are in `lean/GodelMonodromy/BoydTeam/T2/`; generators and scripts are in `boyd-cowork/explore/f345_code/lean-team/T2_gen/`. All built modules have no `sorry` and no `native_decide`; `#print axioms` gives [propext, Classical.choice, Quot.sound] or fewer.

## 1. Done (built)

| # | What | Modules (`GodelMonodromy.BoydTeam.T2.*`) |
|---|---|---|
| 1 | Affine Schur formula and slope wired into the reduction data (m ≤ 4); interface `AffineUpTo` that T3 used for m = 5; choosers for T10 (`chooserRD`, `k2schur_toRD4`) | `SchurInterface`, `Affine4`, `Choosers` |
| 2 | `StageNumerics` proved for program-built stages (L0, p2, exp bound, per-cell sinh) | `Numerics` |
| 3 | Adaptive (split) x-cell model: cover lemma, chain over any cell family, `boyd_of_AFRow` | `Adaptive` |
| 4 | Stage lists as Lean data, `numerics`/`cover` by `decide`; search start-up `hy1`/`hyc` for d ≤ 31 | `StageData`, `SearchStart` |
| 5 | Certificate data (neutral exact-rational format, `certsKk_ok` by `decide`) | `CertFormat`, `CertDataK2..K5` (gen: `T2_gen/gen_certdata.py`) |
| 6 | Row k = 2 acceptance kernel-checked on stages 31–41 and 41–∞ (`k2_doneA`; wired by T10b into BoydAssembly2 as `F2`'s `doneA`) | `K2Bridge`, `K2A/*`, `K2Accept` (gen: `T2_gen/gen_k2acc.py`) |
| 7 (partial) | k = 3 certificates: constants and side conditions for d0 = 35..41, n = 1..3 PROVED; stage k3_35 certificates #0, #2, #3, #4, #5, #6, #7 VALID in the kernel (T6's program), and the kernel checks for #1 on K45's spread-out program (`K3P/S35/Chk1`) built | `K3C/Consts`, `K3C/Consts2`, `K3C/Side`, `K3C/S35/Chk{0,2..7}`, `K3C/S35/Cert{0,2..7}`, `K3P/S35/Chk1` |

## 2. Running when stopped (all killed; kills logged in lean-team/HEAVY.txt)

The task was to check the k = 3 certificates in the kernel for T10b's `doneO` list of row k = 3, starting with d = 35..40.
- `T2_gen/plan_s35.sh` was in its build phase. `K3P/S35/Chk1` was built (10:58, peak 1.7 GB). Next would have been `K3C/S35/Cert1`, then K3P Chk/Cert for #8–#11, then `K3C/Stage35`, then `K3Done`. Plans for #8–#11 are done (`T2_gen/plans3/S35_{8..11}.out`), and `K3P/S35/Chk{8..11}.lean` are generated but not built.
- `T2_gen/plan_k3.sh S36 S37 S38 S39 S40` (planner, light). S36 and S37 were fully planned, so their `K3P/S36/`, `K3P/S37/` Chk files and the stage files `K3P/S36.lean` and `K3P/S37.lean` are generated. S38 got as far as #3. S39 and S40 were not started.
- A launcher waiting for `Stage35:` in `run_k3_35.log` before it would start `T2_gen/run_k3p.sh S36 … S40`. It was killed before starting.

## 3. Resume (from the repo root; one heavy job at a time, ≥ 7 GB free; every script logs to HEAVY.txt)

```
cd boyd-cowork/explore/f345_code/lean-team/T2_gen
nohup bash plan_s35.sh >> run_k3_35.log 2>&1 &   # it re-plans #8-11 (~2 min each; the plans are deterministic), then builds Chk1 (up to date), Cert1, #8-11, Stage35, K3Done
nohup bash plan_k3.sh S38 S39 S40 > plan_k3.log 2>&1 &   # skips the plans that are already done
nohup bash run_k3p.sh S36 S37 S38 S39 S40 > run_k3p.log 2>&1 &   # start after Stage35 builds; it regenerates and builds K3Done after each stage
```
Single module: `bash capcheck.sh GodelMonodromy/BoydTeam/T2/K3C/S35/Cert1.lean 9 build` (run from `lean/`; arguments are file, cap in GB, mode).
Estimated cost per certificate on K45's program is about 15–25 min, peak under 2 GB. That is about 1.5 h for the rest of S35 and about 15–20 h for S36–S40.
When a stage lands, T10b wires it like this: `F3 : CellsKB θ 3 (specsK3.drop 1) (certsK3.drop 1) k3Done BoydTeam.T2.k3DoneO` with `BoydTeam.T2.k3_doneO hθ` (shape of T10b's `k2_doneO`).

## 4. Files made or changed by T2 (all new, nothing else edited)

- Lean: `lean/GodelMonodromy/BoydTeam/T2/`: SchurInterface, Affine4, Choosers, Numerics, Adaptive, StageData, SearchStart, CertFormat, CertDataK2..K5, K2Bridge, K2A/(S31,S31Row0..2,S41,S41Row0..5), K2Accept, K3C/(Consts, Consts2, Side, Halves, Cost [diagnostics only, `#eval`], S35/Chk{0,2..7}, S35/Cert{0..11}, Stage35), K3P/(S35/Chk{1,8..11}, S36/*, S36.lean, S37/*, S37.lean), K3Done.
  - `K3C/Halves.lean` is unused (a split plan that is no longer needed). `K3C/Cost.lean` holds `#eval` diagnostics only and is not part of any proof.
  - `K3Done.lean` is currently the hand-written version for d = 35. Regenerate it with `T2_gen/gen_k3done.py`; it includes the stages whose oleans exist.
- Scripts: `lean-team/T2_gen/`: gen_certdata.py, gen_k2acc.py, gen_k3cert.py (T6 pipeline), gen_k3p.py (copy of K45's gen_k45.py: plan/chk/stage), gen_k3done.py, capcheck.sh, run_k3stage.sh, run_k3p.sh, plan_k3.sh, plan_s35.sh; logs run_k3_35.log, plan_k3.log, run_k3p.log; plans3/*.lean/.out.
- Notes: `lean-team/T2.md` (report), `lean-team/T2-for-T6.md` (data format note + precision finding), lines in HEAVY.txt.

## 5. Open problems

- **Precision finding (reported to T6, confirmed by K45):** T6's natural-order cell program loses precision through fixed-point underflow of the running per-q product. As a result (C1) of k3_35 #1 fails even on cells of width π/2^20: the program's bound is 0.46550, while a Float evaluation of the certificate gives 0.46462 against T1 = 0.46498. K45's spread-out program (`K45/ProgP`, `raw_validP`) passes the same cells. Under T6's program, certificates #8–#11 also exceeded memory at times (the guard killed them at 7–9 GB). Recommendation: use K45's program for all remaining certificates.
- `K3C/Stage35` and `K3Done` are written but not yet built (they need Cert1 and #8–#11).
- k = 3 stages 41–44 and up, 32–34 and 31 are not started. 32–34 also need the adaptive model (`Adaptive.lean`) for their `cells` field.
- Nothing here is refereed.
