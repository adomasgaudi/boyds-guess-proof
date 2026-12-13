Status: DONE (Lean agent B, 12 Dec 2026, AI-only, unrefereed). Both generic machines have Lean soundness theorems with no sorry and only the standard axioms [propext, Classical.choice, Quot.sound] (checked with #print axioms on every main theorem). No mismatch with the code was found that could affect a PROOF OK line or a search result.

Files (new, not imported into GodelMonodromy.lean, not frozen), checked from `lean/` with `lake env lean <file>`, each 15-60 s on this machine:
- `lean/GodelMonodromy/BoydEngine/Engine.lean` (253 lines): the box branch-and-bound engine of `unified/engine.py` and the adaptive cell cover.
- `lean/GodelMonodromy/BoydEngine/MeanValue.lean` (79 lines): the mean-value form used by `engine.mean_value_up` and `schur_rig3.enclose`.
- `lean/GodelMonodromy/BoydEngine/Toeplitz.lean` (283 lines): the pruning lemma and node/leaf test of the rigorous search (`rigor_code/rigor_search.js`, BOYD-SEARCH-RIGOR.md §2), and the start-up check on rho.

## 1. Proved (no sorry)

| Lean name | Statement | Backs |
|---|---|---|
| `run` | the control flow of `engine.prove`: pop, contract, enc on the contracted box, else split and push both halves; fuel 0 = `maxboxes` exhausted = "not proved"; split `none` (`minw`, no splittable coordinate) = "not proved" | engine.py `prove` |
| `run_sound`, `prove_sound` | if `run` answers true, the goal holds at every feasible point of every box on the initial stack (invariant (I) of unified/README.md §1) | engine.py |
| `contract_id_sound` | `contract=None` (no constraints) is sound | engine.py |
| `bisect_cover`, `engine_split_sound` | the engine's bisection (coordinate i at ANY rational mid, so `limit_denominator` rounding is harmless) covers the closed box; whatever the coordinate/priority choice | engine.py split |
| `engine_sound` | for rational boxes: run = true ⇒ goal on all feasible points, with only ContractSound and EncSound as hypotheses | the whole engine |
| `adaptive`, `adaptive_sound` | the recursive x-cell split of f7_region.py / unified/spec_region.py: accepted ⇒ the statement holds on the whole closed cell | adaptive region cells |
| `grid_cover` | the cells [xtop·j/N, xtop·(j+1)/N], j < N, cover [0, xtop] | uniform x-grid |
| `mean_value_up` | f differentiable on a convex box, ∣∂ᵢf∣ ≤ Gᵢ on the box ⇒ f(v) ≤ f(mid) + ∑ Gᵢ ∣vᵢ − midᵢ∣ | `mean_value_up` (engine), `enclose` (schur_rig3) |
| `Gf_pow` | sum-of-squares identity, one root w: ∑_{i,j} Uᵢ Uⱼ Re w^{∣i−j∣} = ‖B‖² + (1 − ‖w‖²) K, K ≥ 0 (an AR(1) / Kac–Murdock–Szegő type identity) | search Lemma |
| `toeplitz_psd` | if every ‖ρ zᵣ‖ ≤ 1 then ∑_{i,j<M} xᵢ xⱼ c_{∣i−j∣} ≥ 0 for every real x, c_k = Re ∑ᵣ (ρ zᵣ)^k | search Lemma (BOYD-SEARCH-RIGOR §2) |
| `tf_cauchy` | PSD form ⇒ ∣x'Ty∣ ≤ (x'Tx + y'Ty)/2 | search (*) |
| `TF_xv`, `TF_yv`, `leaf_test` | x = (U, 0), y = (0, rev U): x'Tx = y'Ty = Q_U, so ∣x'Ty∣ ≤ Q_U | search (*) |
| `TF_xy` | x'Ty equals the program's Delta = ∑_{i,j<m} Uᵢ Uⱼ c_{∣m−i−j∣} | `sRange` in rigor_search.js |
| `corner_entry` | the (0, m) entry of x'Ty is U₀² c_m | "Delta = U₀² c_m + REST" |
| `c_eq` | c_k = ρ^k · Re s_k | c_k = s_k ρ^k in the code |
| `ge_theta`, `rho_ok` | the start-up check (y = (1/ρ)^{2d} − 1, y ≥ 1, y³ − y − 1 ≥ 0) ⇒ every z with ‖z‖^{2d} ≤ θ³ has ‖ρz‖ ≤ 1 | `checkRho` |
| `search_prune` | assembly: roots in the Boyd disc, start-up check passed ⇒ for every real U and every m, Q ≥ 0 and ∣Delta∣ ≤ Q. So the search discards only candidates no admissible root set can produce | the search's pruning, nodes and leaves |

## 2. Named hypotheses (not axioms; not formalised)

| Name | Content | Where it is justified |
|---|---|---|
| `EncSound` | the spec's `enc(B)` = true ⇒ goal at every feasible point of B. For the specs this reduces, via `mean_value_up`, to **ArbEnclosure**: the ball value at mid contains f(mid), and the forward-mode gradient balls over B contain every partial derivative ∂ᵢf(p), p ∈ B (f differentiable on B; a division by a ball containing 0 gives a non-finite ball, which the code treats as "not proved") | Arb / python-flint correctness; engine.py `Jet` |
| `ContractSound` | `contract(B)` = None ⇒ no feasible point in B; = B' ⇒ every feasible point of B is in B' | each spec's contraction (interval division of the constraints) |
| each spec's goal | e.g. (C0)-(C2) of a certificate, the Schur remainder inequality | spec files; BOYD-F345.md §2 |
| Newton's identities | the program's s_k (exact integers from the coefficients, overflow checked) are the power sums of the roots | rigor_search.js `newtonT` |
| reductions | a₁ ≥ 0 by P(x) ↦ (−1)^d P(−x); a_d = ±1 since 0 < ∣a_d∣ ≤ θ^{3/2} < 2 | BOYD-SEARCH-RIGOR §2 |
| integer scaling | (*) multiplied by 2^{30m} > 0, evaluated in BigInt; floor/ceil of the admissible interval for the integer s_m | `sRange` |

## 3. Checks against the code (mismatches)

None that affects a result. Details:

1. engine.py `prove` matches `run` step for step (pop → contract → enc on the contracted box → split; `maxboxes` and `minw` give "not proved"). The while-else returns True only when the stack is empty, as `run` does.
2. The adaptive split in `f7_region.check` and `unified/spec_region.check` is `cellOK || (left && right)` with depth counted to `maxd`, exactly `adaptive`.
3. rigor_search.js `sRange`: Q = A₀ s₀ + ∑_{l≥1} 2 A_l s_l ρ^l equals ∑_{i,j<m} Uᵢ Uⱼ c_{∣i−j∣} (A_l = autocorrelation); REST = B_m s₀ + ∑_{e=1}^{m−1}(B_{m−e} + B_{m+e}) s_e ρ^e equals Delta − U₀² c_m (B_q = ∑_{i+j=q} Uᵢ Uⱼ; checked by hand, not in Lean); Delta is `TF_xy`. c₀ = s₀ = n: Lean's c₀ is the number of indexed roots, so the root family must list all n roots with multiplicity (it does: s is the full root multiset).
4. The Lean statements need no conjugation symmetry of the roots: they use Re s_k, which equals the code's integer s_k.
5. `checkRho` is exactly the hypothesis of `rho_ok` (y ≥ 1 and y³ − y − 1 ≥ 0 in BigInt); `ge_theta` proves the "x³ − x − 1 increasing on x ≥ 1" step that the code's comment relies on.
6. `main = U₀² p^m` requires U₀ ≠ 0: the code uses U₀ = sc ≥ 1, or U₀ = 1 in the fallback. Fine.

## 4. Lessons for the numerical proofs

1. The engine's soundness needs nothing but "contract keeps every feasible point" and "enc is a valid upper bound". Any new shortcut (monotonicity, faces, vertex cases) must live INSIDE enc as a way to compute an upper bound over the whole box, never as a change to the stack. This is exactly where the face-pruning bug was.
2. The mean-value form needs the gradient enclosure over the WHOLE box (not the contracted box of a different iteration) and differentiability on the box: keep `Jet` evaluated on the same box as the bound.
3. The search's pruning is a pure PSD + Cauchy–Schwarz fact; the integer predictor U only affects strength. Any change of U (or rounding, or the fallback) cannot make the search wrong, as long as the test is the inequality ∣Delta∣ ≤ Q evaluated exactly.
4. For a Lean leg of a whole row, the remaining work is now spec-shaped: one EncSound per spec plus ArbEnclosure, and the paper lemmas (certificate lemma, Schur facts) already listed by L1/L2.
