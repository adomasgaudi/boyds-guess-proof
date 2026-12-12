# THEOREM-J-LEG: our Theorem J in Lean, on top of the public Dimitrov proof

> 2026-12-08, from 20:29 Vilnius time. Session "Lean - Theorem J Leg" (`local_49a7996f`). Brief: `board/BRIEFS-WAITING-MATH.md`, section "Lean - Theorem J Leg"; plan `explore/NEXT-TARGET.md` Move 1 / Task 3.
> **Labels:** [Lean] compiled, no `sorry`, axioms checked · [Hand] argued here · [Not done].
> **Status (22:06 Vilnius): DONE.** Part A ported (10 files, 27 min, 8 lines changed). Part B: `total_bound_m` (per-arc caps) and `theorem_J` proved, no `sorry`, standard axioms, comparator PASS (no-sandbox). Out-of-scope plan at the end. Freezer = prover (same session).

## Part A: port of the public proof's files

Source: [mlgraham/lean-eval-dimitrov-submission](https://github.com/mlgraham/lean-eval-dimitrov-submission), commit `661e66a9` (2026-08-27), Apache-2.0, cloned to `C:\Users\fresh prince\Desktop\coding\ext\` (outside the project; logged in `tooling/INSTALLS.md`).
Their toolchain: Lean v4.33.0, Mathlib `6f1ef4e5`. Ours: Lean v4.36.0, Mathlib via Foundation `1a233b4f`.

The transitive `Submission.*` imports of `KonyaginLev` and `TruncProfile` are **10 files, 3,063 lines** (not ~25 as guessed in NEXT-TARGET): `ArgBound`, `LayerCake`, `Transplant`, `BoundaryProfile`, `CircleBoundary`, `CircleProduct`, `TruncProfile`, `BoundaryLink`, `ArcPartition`, `KonyaginLev`. Copied to `lean/Vendor/MlgrahamDimitrov/` with the LICENSE and a 3-line attribution header per file; imports renamed `Submission.*` → `Vendor.MlgrahamDimitrov.*`; namespaces (`LeanEval.*`) unchanged. New lib `Vendor` in `lakefile.toml`. Every port edit is marked `-- PORT` in the source.

### Port errors and fixes

| File | Error on 4.36 | Kind | Fix |
|---|---|---|---|
| CircleProduct | `continuous_finset_prod` unknown | lemma renamed | `continuous_finsetProd` |
| CircleProduct | `tendsto_finset_sum` unknown | lemma renamed | `tendsto_finsetSum` |
| CircleBoundary | `continuous_finset_prod` unknown | lemma renamed | `continuous_finsetProd` |
| CircleBoundary | `periodic_bMod`: whnf timeout (`congr 2`) | elaboration got slower | dropped `congr 2`, rewrite in place |
| ArgBound | `hasDerivAt_arg`, `hasDerivAt_logNorm`: whnf timeout at 200k heartbeats | elaboration got slower | `set_option maxHeartbeats 1600000 in` |
| LayerCake | `continuousOn_D_s`, `continuous_D_t`: whnf timeout, `fun_prop` fails on `Real.ofCauchy` | API change: `Continuous.div` / `ContinuousOn.div` now conclude `Continuous (f / g)` (Pi division), so unifying with a lambda unfolds `ℝ` to Cauchy sequences | `.div₀` (concludes `fun x => f x / g x`) |

**Totals.** 7 errors in 4 of the 10 files (CircleProduct 2, CircleBoundary 2, ArgBound 2, LayerCake 2 counted as one each in the table); 6 files compiled unchanged (Transplant, BoundaryProfile, TruncProfile, BoundaryLink, ArcPartition, KonyaginLev). Kinds: 3 renamed lemmas, 1 changed lemma conclusion, 3 elaboration timeouts. 8 lines changed in all. Time from clone (20:31) to `lake build Vendor` green (≈20:58): **about 27 minutes**, most of it waiting for Lean (each file compile 20–60 s; a cold `lake build` of a file ~4–7 min while other sessions were building). Deprecation warnings (`push_neg`, `if_pos`, `Set.mem_setOf_eq`) were left alone. **Verdict: porting to 4.36 is cheap; no separate v4.33 toolchain was installed.**

## Part B: Theorem J

### The frozen statement

`lean/Challenge/TheoremJ.lean`, `GodelMonodromy.TheoremJ.theorem_J`, frozen 21:07 Vilnius (sha256 `5fe91bbd…`; `FROZEN.sha256` now 8 files; `comparator.json` lists the name). **Freezer and prover were the same session** (this one); the statement was frozen before any proof line was written. In words:

> Points w₀…w_{N−1} on the unit circle, weights qⱼ > 0 with Σqⱼ = 2n (n any positive real); H(θ) = ∏ⱼ |e^{iθ} − wⱼ|^{qⱼ}. Arcs [τₖ, τₖ₊₁], k < m, with τ₀ < τ₁ < … < τₘ = τ₀ + 2π, H(τₖ) = 0 at every endpoint and H ≠ 0 inside every arc; caps Mₖ ≥ H on arc k; λ > Mₖ for all k. Then
> **2π·log(λ/(λ−1)) ≤ (1/n)·Σₖ m(Mₖ/λ)**, with m(ρ) = ∫₀^ρ (2/s)·arcsin s ds.

That is SN-ATTEMPT §3.2's (J) in its own chart (§1.1), with "arc maxima hₖ" generalised to any caps Mₖ ≥ hₖ (equivalent, since m increases) and n allowed to be real (the proof never uses integrality; it is needed only by the Konyagin–Lev count "at most 2n arcs", which J does not use).

**Silly-case hunt** (`lean/theorem-j-sanity.js`, Node, exact form of the frozen statement, caps = true arc maxima, λ = max·(1+ε)):

| Case | Result |
|---|---|
| one point, q = 1 (n = ½), max H = 2 | equality up to quadrature (slack 1.4·10⁻⁶ at ε = 10⁻⁶): the statement is sharp, so a factor error would show |
| two antipodal points, q = 1, 1 (n = 1) | equality, same slack |
| three equal points, Σq = 2 (more points than 2n, so Konyagin–Lev does not apply; max H = 1.587 < 2) | holds, slack 0.29; shows λ can be < 2, so the proof must not use Konyagin–Lev to get λ > 1 |
| 200 random configurations, N ≤ 6, real weights | holds, min slack 1.2·10⁻³ |
| control: 1/(2n) in place of 1/n | fails at the n = ½ equality case, as it should |

### The proof

Files: `lean/GodelMonodromy/TheoremJ/PerArc.lean` (181 lines) and `lean/GodelMonodromy/TheoremJ/Main.lean` (226 lines), imported from `GodelMonodromy.lean`. Both compiled at the first or second attempt (two small fixes in Main: a `Finset.Nonempty` argument and a `field_simp` that needed `(λ : ℂ) ≠ 0`).

| Lemma | What it is |
|---|---|
| `arc_estimate_m`, `arc_estimate_theta_m`, `arc_bound_m`, `arc_bound_global_m` | the vendored arc lemmas with a cap per arc: each arc is charged m(M/2) through `LayerCake.observation` (Lemma L) instead of π log 2 through `observation_sharp` |
| `total_bound_m` | **the brief's generalisation of `TruncProfile.total_bound`**: one cap `M k` per arc, slope `c > 0` real, no bound on the number of arcs; conclusion Σₖ c⁻¹(c·lenₖ·log 2 − m(Mₖ/2)) ≤ ∫ gInt |
| `exists_arc_of_turn` | every real θ is, mod 2π, on some arc |
| `integral_gInt_turn` | (J0) as an equality: ∫ over a turn of log‖2 − κ·F‖ = 2π·log‖2 − κ‖ (the vendored `log_norm_nonneg` kept only the sign) |
| `theorem_J` | the frozen statement: κ = 2/λ; the arcs give a global cap max Mₖ < λ, hence zero-freeness (`KonyaginLev.zero_free`); λ ≠ 1 from zero-freeness at 0; then (J0) + `total_bound_m` + log algebra. Works for every λ > max Mₖ, including λ < 2 |

### Check loop

| # | Check | Result |
|---|---|---|
| 1 | each ported file builds | **PASS** [Lean]: `lake build Vendor` "Build completed successfully" (all 10 files) |
| 2 | no `sorry` | **PASS**: no `sorry` in `Vendor/` or `GodelMonodromy/TheoremJ/` (grep and compiler output) |
| 3 | `#print axioms` | **PASS** [Lean]: `theorem_J` and `total_bound_m` depend on `[propext, Classical.choice, Quot.sound]` |
| 4 | frozen hashes unchanged | **PASS**: `check_frozen.sh` "FROZEN: OK (8 files unchanged)" after the proofs were written (22:06) |
| 5 | comparator, no-sandbox | **PASS** (NO-SANDBOX): `lake comparator --inadvisably-no-sandbox` exit 0, 1,705 s, 14 theorems incl. `GodelMonodromy.TheoremJ.theorem_J`: "Lean default kernel accepts the solution. Your solution is okay!" |
| 6 | `lean/RUNLOG.md` entry | **PASS**: freeze row (21:07) and verification row (22:06) in `RUNLOG.md` |
| 7 | `FINDINGS.md` rows (Kind `lean`) | **PASS**: F342 (Theorem J in Lean), F343 (per-arc `total_bound_m`), F344 (port cost) |

## Plan for what is out of scope: weighted equalisation and Theorem R

What the port taught (from reading the vendored files' docstrings and statements, not every proof line) [Opinion where marked]:

1. **Where Theorem J enters.** The public proof uses Konyagin–Lev exactly once on the capacity side: `ArmsGe.exists_config_arms_ge` takes the max–min configuration, equalises its arms (`Equalize.all_active`), and uses the Konyagin–Lev point to show the common arm is ≥ (2/n)·log 2. `ArmBridge.armMatchingInput` turns that into "the equilateral star of arm 4^{1/N} sits in an omitted set", and `StarContainment` / `EquilateralReduction` put every hedgehog with spikes ≤ R inside it. Everything downstream (`MainChain`, `DescentInduction`: Faber, Pólya, arithmetic) is length-agnostic and needs no change.
2. **Weighted equalisation** (the main risk, NEXT-TARGET K3). Replace the objective `min_k L_k` (`MaxConfig.obj`) by `min_k (L_k − w_k)` with fixed offsets w_k. Then:
   - `MaxConfig.exists_max` (compactness on the margin set): unchanged argument; the offsets are constants. [Opinion]
   - `MaxMin.no_improving_direction`, `exists_mulVec_eq`: unchanged; they are about the active set and the derivative rows, which constants do not affect. [Source: their statements are generic in the functions]
   - `CotIndep`, `CotRows`, `Equalize.all_active`: unchanged rows, so "all arms active" becomes "all L_k − w_k equal". [Opinion]
   - `MaxInterior`: the margin δ is chosen against a reference value; with offsets the reference shifts by at most max |w_k|, so δ must be recomputed. About 50 lines of change. [Opinion]
   - `ArmsGe`: its last step (Konyagin–Lev point ⇒ common value ≥ (2/n)·log 2) becomes a call to `theorem_J` with caps exp(n·(L + w_k)) per arc. This needs the bridge between the potential chart of `ArmsGe` (`pot`, `Config.tip`) and the boundary-product chart of `theorem_J`; the vendored proof already makes this bridge for Konyagin–Lev (`ArmsGe` uses `KonyaginLev`), so it can be copied. [Source for the existence of the bridge; size Opinion]
3. **Containment with unequal arms.** `EquilateralReduction` uses one radius R in all directions. Theorem R's hedgehog has spikes R⁴ (fourth powers), R² (squares) and 1 (circle conjugates) in different directions. A per-direction radius R_k makes `hedgehog_subset_star` a one-line change; `ArmBridge.armMatchingInput` must take prescribed arm ratios (the weighted equalisation above supplies them).
4. **Theorem R itself** (SN-ATTEMPT §3.5, KAPPA-BOUND §2 with κ = ½ and κ = 0): the numerics at the target (log 2)/2 need λ = 4 and the crude bounds m(½) ≤ π/3 and m(ρ) ≤ πρ (NEXT-TARGET §1, checked there numerically). In Lean: m(ρ) ≤ πρ follows from the vendored `LayerCake.arcsin_le_half_pi_mul`; m(½) ≤ π/3 needs arcsin s ≤ (π/3)·2s on [0, ½] (convexity of arcsin), about 30 lines. The descent step (κ unchanged under α ↦ α²) reuses `DescentInduction` with the degree instead of the arg-count.
5. **Order and size** [Guess]: (a) weighted `MaxConfig`…`ArmsGe` with `theorem_J`, 600–1,500 lines, 2–4 sessions; (b) per-direction `EquilateralReduction` + `ArmBridge`, 300–800 lines, 1–2 sessions; (c) Theorem R numerics and assembly with `house_ge_doubled`, 300–600 lines, 1 session. Port the remaining 76 vendored files first (cheap, judging by this port: 7 errors in 10 files).

**`scripts/check_all.sh` (22:06):** steps 1 frozen, 2 build (`Build completed`), 3 axioms of every `GodelMonodromy.*` declaration: PASS. Step 4 (`STATEMENTS.md`) **FAILS, not because of this leg**: `statements-meta.json` lacks entries (and some docstrings) for the He leg's declarations in `GodelMonodromy/SchinzelZassenhaus/He.lean` (`GodelMonodromy.He.*` and three `SchinzelZassenhaus` names), which belong to the He session. Every Theorem J declaration has an entry and a docstring. The script stops at step 4 (`set -e`), so step 5 was run by hand (row 5 above). The He leg's frozen names are still not in `comparator.json` (also the He session's job).
