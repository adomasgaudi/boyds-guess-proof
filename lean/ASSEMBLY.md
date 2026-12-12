# ASSEMBLY: from the two proved legs to the frozen `house_ge_doubled`

> **Status (2026-12-09 01:30 Vilnius): STOPPED FOR HANDOFF — NOT assembled. `house_ge_doubled` is NOT proved.** Stage 0 done. Stage 1: most of the 76 files build (table); the rest need the driver rerun. Stage 2c: conditional assembly `Assembly.lean` written, not yet compiled; Theorem R numerics proved [Lean]. Stages 2a and 2b not started. The statement referee (`STATEMENT-REFEREE.md`) found no flaw in `house_ge_doubled`.
> Session "Lean - Assemble Doubled SZ" (senior under "Orchestrator - Two"), 2026-12-08 23:15 → . Brief: assemble He's leg and `theorem_J` into the frozen `house_ge_doubled`.
> **Labels:** [Lean] compiled, no `sorry` · [Hand] argued here, not checked · [Not done].

## Handoff (read first if you continue this)

Written 2026-12-09 ~01:30 Vilnius by "Lean - Assemble Doubled SZ" (context nearly full).

**Done:** Stage 0 (comparator binds the 3 He names; 31 meta entries + 9 docstrings; re-frozen, only the `comparator.json` hash changed). All 76 remaining vendored files copied with headers; fixes applied (port table below). `TheoremRNumerics.lean` [Lean, compiles with `lake env lean`, imported in `GodelMonodromy.lean`, meta entries added]. `Assembly.lean` written: `house_ge_doubled_of_recip`, `two_mul_natDegree_sq_le`, `natDegree_eq_card` (NOT compiled yet, NOT imported in `GodelMonodromy.lean`).

**Left, in order:**
1. Finish the port. A sequential driver `scripts/port_all.sh port-notes/run1` was still running at handoff (it marks dependents of a FAIL as BLOCKED; SymmetricIntegrality, AnalyticFormal, Faber, Hedgehog were fixed by hand after run1 recorded them, so their dependents need a rerun). Rerun from `lean/`: `bash scripts/port_all.sh port-notes/run3` (make sure no other `port_all.sh` is running first), fix each FAIL, then `node scripts/port_table.js` refreshes the table here. When all pass, add the 76 imports to `Vendor.lean`.
2. Compile `Assembly.lean` (`lake env lean GodelMonodromy/SchinzelZassenhaus/Assembly.lean`), fix, import it in `GodelMonodromy.lean`, add meta entries.
3. Stages 2a, 2b and the rest of 2c, as specified in "Stage 2" below: prove `∀ β, RecipDubininFor β`; then `house_ge_doubled` is a wrapper of `house_ge_doubled_of_recip`. Only then add `GodelMonodromy.SchinzelZassenhaus.house_ge_doubled` to `comparator.json` (+ `freeze.sh`, RUNLOG freeze row).
4. The brief's check loop: `check_all.sh`, comparator NO-SANDBOX, negative control (frozen copy with 2 → 3 rejected), `#print axioms house_ge_doubled`, RUNLOG and FINDINGS rows.

**Learned, not elsewhere:**
- Never run a parallel `lake build` of many vendored modules: 16 parallel Lean processes ran the PC out of memory ("failed to read file …olean.private"). 1–3 at a time is fine.
- `lake build <one module>` costs 10–60 s even when nothing changed; up to 6 min when other sessions build.
- Lean 4.36 / Mathlib breakages seen: `Finset.prod_le_prod` with a nonnegativity argument → `prod_le_prod₀`; `finset_sum`/`finset_prod` → `finsetSum`/`finsetProd`; `Matrix.mul_apply`, `Matrix.one_apply` now protected (a bare name under `open Matrix` silently picks another lemma); `Polynomial.coeff` is no longer a constant (write `q.coeff j`); `DifferentiableOn.div` / `ContinuousOn.div` conclude about `f / g` (use `DifferentiableOn.fun_div` / `ContinuousOn.div₀`; more heartbeats do NOT help there: Faber timed out at 1.6M); a `def` of a `Set ℂ` may need `noncomputable`; genuinely slow elaboration needs `set_option maxHeartbeats 1600000 in` (`scripts/port_heartbeats.js <Module> <log>` inserts it before each timing-out declaration).
- Juniors could not be started: after the first turn this session's turns were started by background events, and the app refuses `start_session` then.
- Shell trap: never put Markdown backticks inside a double-quoted `node -e "…"`; bash runs them as commands (this happened once here: it started a second port driver, stopped at once; no file was harmed).
- 2a: take Theorem J's real `n` = the degree, not the number of directions. 2c: choose `s = max(0.95, (1 + x/4)/2)`.

**Next concrete step:** `cd lean; bash scripts/port_all.sh port-notes/run3`, then fix the first FAIL.

## Stage table

| Stage | What | Status |
|---|---|---|
| 0 | He names in `comparator.json`; `statements-meta.json` + docstrings; `freeze.sh` | **DONE**: 3 names added (`he_product_ineq`, `house_ge_of_not_reciprocal`, `house_ge_of_not_unit`); `freeze.sh` changed only the `comparator.json` hash (`325bff13…`); 31 meta entries + 9 docstrings (`He.lean`, comments only). Logged in `RUNLOG.md` freezes. `check_all.sh` end-to-end not yet rerun (needs the full build). |
| 1 | port remaining 76 vendored files | IN PROGRESS, port table below |
| 2a | weighted equalisation `MaxConfig`…`ArmsGe` ending in `theorem_J` | NOT STARTED; exact target statement written below (`WeightedArmsGe`) |
| 2b | unequal-arm containment (`ArmBridge`, `StarContainment`) | NOT STARTED; target statement below |
| 2c | Theorem R at λ = 4, reciprocal leg, `house_ge_doubled` | PARTLY: numerics [Lean]; degree descent + He split + main chain written as `house_ge_doubled_of_recip` (not yet compiled: needs port) |

## Port table (Stage 1)

Conventions as in `THEOREM-J-LEG.md` Part A: LICENSE kept, 3-line header per file, imports `Submission.*` → `Vendor.MlgrahamDimitrov.*`, namespaces unchanged, every edit marked `-- PORT`. All 76 files were copied at 23:25 by script. Build driver: `scripts/port_all.sh` (one module at a time, dependency order; **a parallel `lake build` of ~16 Mathlib-importing modules ran this PC out of memory**: "failed to read file …olean.private", so never build many at once).

Fix kinds found so far (applied by script to all 76 files where they occur):
- `Finset.prod_le_prod` with a nonnegativity argument → `Finset.prod_le_prod₀` (Mathlib split the lemma; 4 files).
- `*finset_sum*` / `*finset_prod*` → `*finsetSum*` / `*finsetProd*` (renames; 7 files).
- `Matrix.mul_apply`, `Matrix.one_apply` are now `protected`: bare `mul_apply` under `open Matrix` silently means another lemma → qualify (Kronecker, Hadamard).
- `set_option maxHeartbeats 1600000 in` for whnf timeouts (Starlike `hasDerivAt_logSum`).

<!--PT-->
**44 of 76 build** (the 10 earlier files also build).

| File | Builds | Note | Lines changed (`-- PORT`) | Fix |
|---|---|---|---|---|
| ArmWeights | PASS | 57s | 0 | — |
| CotIndep | PASS | 9s | 0 | — |
| Descent | PASS | 8s | 0 | — |
| DetLimit | PASS | 12s | 0 | — |
| FaberSum | PASS | 9s | 0 | — |
| Hadamard | PASS | 4s | 4 | prod_le_prod -> prod_le_prod₀ (Mathlib rename); Matrix.mul_apply is now protected |
| HankelTransform | PASS | 9s | 0 | — |
| Helpers | PASS | 3s | 0 | — |
| HoloInverse | PASS | 9s | 0 | — |
| HoloLog | PASS | 9s | 0 | — |
| Kronecker | PASS | 4s | 4 | Matrix.mul_apply is now protected; Matrix.*_apply lemmas are now protected; finset_sum/prod -> finsetSum/Prod (Mathlib rename) |
| MaxMin | PASS | 72s | 0 | — |
| NegClosed | PASS | 54s | 0 | — |
| P2Irreducible | PASS | 23s | 0 | — |
| RationalSquare | PASS | 27s | 0 | — |
| RootOfUnity | PASS | 22s | 0 | — |
| SegmentImage | PASS | 23s | 0 | — |
| SpikeCount | PASS | 22s | 0 | — |
| SqrtIntegrality | PASS | 3s | 0 | — |
| SquaringLemma | PASS | 4s | 0 | — |
| Starlike | PASS | 8s | 1 | timed out at 200000 on Lean 4.36 |
| SymmetricIntegrality | PASS | (rebuilt after fix) | 1 | `Polynomial.coeff` is no longer a constant (now dot notation |
| TaylorRemainder | PASS | 8s | 0 | — |
| TransfiniteDiameter | PASS | 8s | 1 | prod_le_prod -> prod_le_prod₀ (Mathlib rename) |
| AlphaSeries | PASS | 96s | 0 | — |
| AnalyticFormal | PASS | (rebuilt after fix) | 1 | timed out at 200000 on Lean 4.36 |
| ArgHalving | PASS | 28s | 0 | — |
| CotRows | PASS | 44s | 0 | — |
| DetDecay | PASS | 24s | 1 | prod_le_prod -> prod_le_prod₀ (Mathlib rename) |
| DiscInverse | PASS | 21s | 0 | — |
| Endgame | PASS | 22s | 0 | — |
| ExtBoundary | PASS | 23s | 0 | — |
| Faber | PASS | (rebuilt after fix) | 3 | .div now concludes about c / d (Pi division); fun_div is the; .div now concludes about f / g (Pi division); div₀ is the la; finset_sum/prod -> finsetSum/Prod (Mathlib rename) |
| Hedgehog | PASS | (rebuilt after fix) | 1 | needs noncomputable on 4.36 (Complex.instRCLike) |
| HoloRoot | PASS | 513s | 0 | — |
| IntegerHankel | PASS | 155s | 0 | — |
| ModFourCongruence | PASS | (rebuilt after fix) | 2 | `Polynomial.coeff` is no longer a constant (now dot notation |
| Pairing | PASS | 382s | 1 | finset_sum/prod -> finsetSum/Prod (Mathlib rename) |
| ResidueTransfer | PASS | 120s | 1 | finset_sum/prod -> finsetSum/Prod (Mathlib rename) |
| Univalent | PASS | 64s | 1 | marked noncomputable pre-emptively (Hedgehog.hedgehog needed |
| AlphaPolys | BLOCKED | by SymmetricIntegrality ModFourCongruence | 0 | — |
| CoeffResidue | PASS | 23s | 0 | — |
| DescentBranch | PASS | 27s | 0 | — |
| Equalize | PASS | 76s | 0 | — |
| ExtImage | PASS | 56s | 0 | — |
| FaberGeneral | BLOCKED | by Faber | 1 | marked noncomputable pre-emptively (Hedgehog.hedgehog needed |
| FaberPole | BLOCKED | by Faber | 0 | — |
| HedgehogOf | BLOCKED | by Hedgehog | 0 | — |
| InvertedComplement | BLOCKED | by Hedgehog | 1 | marked noncomputable pre-emptively (Hedgehog.hedgehog needed |
| PolyaEndgame | not built |  | 0 | — |
| ArithContradiction | not built |  | 0 | — |
| EquilateralReduction | not built |  | 0 | — |
| ExtProper | not built |  | 1 | prod_le_prod -> prod_le_prod₀ (Mathlib rename) |
| FaberBound | not built |  | 0 | — |
| LogPotential | not built |  | 0 | — |
| PairingDecay | not built |  | 0 | — |
| PolyaSeries | not built |  | 0 | — |
| ReversedPoly | not built |  | 0 | — |
| ExtSurj | not built |  | 0 | — |
| PolyaInstance | not built |  | 0 | — |
| PotBound | not built |  | 0 | — |
| ExtRiemann | not built |  | 1 | marked noncomputable pre-emptively (Hedgehog.hedgehog needed |
| KLPotential | not built |  | 0 | — |
| MainChain | not built |  | 0 | — |
| DescentInduction | not built |  | 0 | — |
| PotCont | not built |  | 0 | — |
| Scaling | not built |  | 1 | marked noncomputable pre-emptively (Hedgehog.hedgehog needed |
| StarArms | not built |  | 1 | finset_sum/prod -> finsetSum/Prod (Mathlib rename) |
| Config | not built |  | 0 | — |
| MaxConfig | not built |  | 0 | — |
| MaxInterior | not built |  | 0 | — |
| Realize | not built |  | 0 | — |
| ArmsGe | not built |  | 0 | — |
| ArmBridge | not built |  | 0 | — |
| StarContainment | not built |  | 0 | — |
| DubininReduction | not built |  | 0 | — |
<!--/PT-->

## Stage 2: the exact remaining mathematics

### 2c, done in this session (conditional)

`Assembly.lean` proves, for every number field `K`,

```lean
theorem house_ge_doubled_of_recip (hrec : ∀ β : K, RecipDubininFor β) :
    ∀ (n : ℕ) (α : K), (minpoly ℤ α).natDegree = n → α ≠ 0 → IsIntegral ℤ α → ¬ IsOfFinOrder α →
      (2 : ℝ) ^ ((1 : ℝ) / (2 * ((minpoly ℤ α).natDegree : ℝ))) ≤ house α
```

by strong induction on the degree: non-reciprocal `P` → He's leg (`house_ge_of_not_reciprocal`); reciprocal with distinct squared conjugates → the vendored `MainChain.isOfFinOrder_of_conformal` fed by `RecipDubininFor`; squared conjugates colliding → new lemma `two_mul_natDegree_sq_le` (degree of `α²` ≤ half the degree of `α`, from `DescentBranch.exists_neg_embedding`) and `Descent.rpow_le_house_of_sq`. `RecipDubininFor α` is the vendored `DubininFor` with (i) the threshold `house α < 2^(1/(2n))`, `n` the degree, (ii) `P` reciprocal up to sign, (iii) squared conjugates distinct. Once `∀ β, RecipDubininFor β` is proved, `house_ge_doubled` is a three-line wrapper (frozen type: `(1 : ℝ) / (2 * natDegree)` elaborates as above; same cast as He's wrapper).

### 2a, target statement (not started) [Hand]

Weighted version of `ArmsGe.exists_config_arms_ge`. For `N > 0` directions with weights `p` (`p j > 0`, `Σ p = 2`), targets `T k > 0`, a real `n > 0` and a level `λ` with `λ > T k ^ n` for all `k` and the **J-feasibility** `(1/n)·Σ_k m(T k ^ n / λ) < 2π·log(λ/(λ−1))`: there is a configuration `g, s` (as in `ArmsGe`) with `log (T k) ≤ pot p (Config.pos g) (Config.tip g s k)` for every `k`.
Proof plan: maximise `min_k (pot(tip k) − log T k)` (`MaxConfig.obj` with constant offsets); `MaxInterior`'s margin δ must be recomputed against the shifted reference value; `Equalize.all_active` then makes all `pot(tip k) − log T k` equal to the optimum `c`. If `c < 0`, the arc maxima of `H = exp(n·pot)` are `< T k ^ n`, and `theorem_J` (weights `q = n·p`, caps `M k = exp(n(c + log T k))`, the same `λ`) contradicts J-feasibility. The bridge from `pot` (weights summing to 2) to `theorem_J`'s product chart (weights summing to `2n`) is `PotBound.exp_pot_eq_prod` plus `q = n·p`. **Note:** `n` here is free (Theorem J allows real `n`), so take `n` = the degree, not the number of directions; then `M k < T k ^ n` matches SN-ATTEMPT's `h = (spike length)^n`.

### 2b, target statement (not started) [Hand]

Weighted `ArmBridge.armMatchingInput`: same hypotheses on `θ` as `ArmMatchingInput`, plus targets `T` as in 2a ⇒ `∃ zs p, … ∧ hedgehog (fun k => T k * unitStar θ k) ⊆ omitted zs p`. Then the weighted `StarContainment`: a hedgehog whose spike in direction `θ k` has length `≤ t·T k` lies in `dil t (omitted zs p)`; `EquilateralReduction.hedgehog_subset_star` with a per-direction radius is a one-line change.

### 2c, what is left after 2a and 2b [Hand]

`RecipDubininFor α` from 2b with `t` chosen by `t ^ n = s`, `s = max(0.95, (1 + x/4)/2)`, `x = house(α)^{4n} < 4`, `λ = 4`, targets `T = ℓ/t` (`ℓ` = longest spike per direction). Accounting (reciprocal `P`, `n = 2k + j`, `k` conjugates outside the circle, `j` on it): directions map injectively to (conjugate with `|x_i| ≥ 1`, power 2 or 4) — an inside conjugate `1/conj(x_o)` has its spikes on the rays of `x_o`'s and shorter. Costs: long spike `m(x/(4s)) ≤ π log 2` (`mfun_le_pi_log_two`, needs `x/(4s) < 1`); medium `m(√x/(4s)) ≤ π/3 + 0.0264π` (`mfun_half_le` + integrand ≤ π on `[½, 0.5264]`); circle `m(1/(4s)) ≤ π/(4·0.95)`. Budgets: pair `3.308 < 4π log(4/3) = 3.615`, circle `2·0.827 = 1.654 < 2π log(4/3) = 1.808`. The two `budget_*` lemmas in `TheoremRNumerics.lean` are the `s = 1` versions; the `s ≥ 0.95` versions need the same proofs with these constants. Then `t = s^{1/n} < 1` is the conformal radius, as in `DubininReduction.dubininFor`.
