Status: DONE (cap reached) for items 3 and 4, PARTLY DONE for items 1 and 2 (Lean agent A, 12 Dec 2026, AI-only, unrefereed). Proved in Lean (no sorry, axioms only propext / Classical.choice / Quot.sound): tanh y ≤ y and the two Taylor upper bounds used by the region check; Lemma S0 assembled from the Schur parametrisation; the index lemma (algebraic part plus root count); the maximum-principle steps (i) outside and (ii) inside of the certificate lemma, via a new strip maximum principle built on Mathlib's Phragmén–Lindelöf; the summation step (iii). C_5: the certificate step "C_5 data ⇔ J_5" is Lean-checked; the recursion step "Schur steps ⇒ γ0^5 I_5 = J_5" is NOT Lean-checked (every attempt exceeded the 9.5-minute limit on the loaded machine; n ≤ 4 is checked by L1), so C_5 still rests on sympy for that step. No finding affects any PROOF OK line.

Files (new, lean/GodelMonodromy/BoydF345A/; not imported into GodelMonodromy.lean, not frozen, not in comparator.json). Generators: boyd-cowork/explore/f345_code/lean_gen_A/. Check single files with `lake env lean GodelMonodromy/BoydF345A/<f>.lean`; files that import siblings with `lake build GodelMonodromy.BoydF345A.<f>` (from lean/).

| File | Content | Time (loaded machine) |
|---|---|---|
| Elementary.lean | `tanh_le_self` (y ≥ 0), `sinh_le_up` (0 ≤ x ≤ 1: sinh x ≤ x + x³/6 + x⁵/120 + x⁷/5040 + 2x⁹/9!), `sinh_div_le_up` (0 < y ≤ 1: sinh y / y ≤ 1 + y²/6 + y⁴/120 + 2y⁶/5040), from Mathlib's `Real.exp_bound` and a monotonicity argument | 26 s |
| S0Index.lean | `lemma_S0` (shared centre and slope, |γ|, |γ'| ≤ 1 ⟹ |S_m| ≤ 4 m sinh(x) ∏(1-γj²) ≤ 4 m sinh x); `index_lemma` (q_(d-j) = -ε q_j, q_j = 0 for j < m, Q ≠ 0, Q has ≥ |d - 2k| distinct nonzero roots ⟹ m ≤ k and m ≤ d - k) | 23 s |
| StripMax.lean | `strip_bound`: entire H with 2πi-periodic ‖H‖, ‖H‖ ≤ 1 on Re w = a and Re w = b ⟹ ‖H‖ ≤ 1 on the strip (boundedness by periodicity + compactness, then `PhragmenLindelof.vertical_strip`) | 15 s |
| CertOutside.lean | `outside_max`: step (i) of the certificate lemma in strip form, for any entire F with N·W = log‖F‖ | 12 s |
| CertInside.lean | `inside_max`: step (ii); `cert_sum`: step (iii) | 12 s |
| SchurAlgebra3.lean | m ≤ 3 Schur-interval formula, new proof without field_simp on large terms (15 s; L1's took 34 s) | 15 s |
| Sch5Defs, Sch5K1..K5 | C_1..C_5 as in schur_poly.py; `cert_n`: γ0^n (C_n + Sl_n γn) = J_n whenever 2γ0S = 1 - γ0², 2γ0K = 1 + γ0² (explicit linear_combination certificates computed by sympy) | K5: 266 s |
| Sch5Step4 | `jstep_4`: γ0^4 I_4 = J_4 from the log-derivative recursion | 119 s |
| Sch5Q5_1..4 | `prodq_5_j`: c_(5-j)·J_j expanded, c an atom (pieces of step 5) | 118-132 s each |
| Sch5StepA5 | `jstepA_5`: γ0^5 I_5 = J_5 with the c_j as atoms | NOT BUILT: > 9.5 min twice |
| Sch5Step1..3, Sch5Coeff, Sch5I1..I5, SchurAlgebra5 | remaining pieces and the assembly `schur_I_formula` (same statement as L1's) | NOT BUILT (depend on Sch5StepA5 or not attempted); do not cite |

## Hypotheses of Chain.lean (BoydF345Chain) and their status now

| Hypothesis (Chain.lean / LEAN-LESSONS-L2 sec. 2) | Status |
|---|---|
| `htanh` tanh y ≤ y | PROVED (Elementary.tanh_le_self) |
| `hshv` sinh(x2) ≤ sh (Taylor part) | PROVED for 0 ≤ x ≤ 1 (Elementary.sinh_le_up); the rounding R is L2's `round_up_gt` |
| `htriv` trivial bound, its Taylor part sinh(y)/y ≤ shc_up(y) | Taylor part PROVED (Elementary.sinh_div_le_up, 0 < y ≤ 1). The bound |O_n| ≤ Σ 2 sinh(n t_j) ≤ 2 x sinh(nτ)/τ (monotonicity of sinh(nt)/t) still a hypothesis |
| `hS0` SchurS0 |S_m| ≤ 4 m sinh x | PROVED given the Schur parametrisation (S0Index.lemma_S0). Still hypotheses: that c_in, c_out have Schur parameters in [-1,1] sharing γ0..γ(m-1) (Schur's theorem, not in Mathlib), and the affine formula: Lean-checked for m ≤ 4 (L1); for m = 5 only its second half (C_5 ⇔ J_5, Sch5K5) |
| `Config.hm1`, index m ≤ min(k, d-k) | Algebraic part PROVED (S0Index.index_lemma). Still a hypothesis: Q = εP - P* has ≥ |d - 2k| distinct unimodular zeros (intermediate value theorem on arg P(e^{it}) = winding number; Mathlib has no argument principle for this) |
| `CertBound` certificate lemma | Steps (i), (ii), (iii) PROVED in strip form (CertOutside, CertInside). Still hypotheses: (a) the passage from the code's (C1) at radius R1 ≥ e^τ with factor kap ≥ sinh(nτ)/(nτ) to `h1` of outside_max (elementary: |r e^{iθ} - ζ| increasing in r ≥ 1, sinh(nτ)/(nτ) ∈ [1, kap]); (b) W = (1/N) log‖F‖ with F = ∏ Φ_q^{N c_q} (definition); (c) Σ over all roots of W ≥ 0, i.e. |Res(P, Φ_q)| ≥ 1 (P irreducible non-cyclotomic, product over roots = resultant; needs Mathlib's resultant + splitting over ℂ) |
| `hM2` m = 2 closed form, `hvalid` m = 1, crude remainder | algebra PROVED by L1 (Logic.m2_closed_forms); analytic input (Schur parameters in [-1,1]) hypothesis |
| `hbb` what prove_box proves | hypothesis (code; fork 8's review) |

## Mismatches with paper or code

None that affects a PROOF OK line.
- A1 (Taylor bounds): the code's `sinh_up` is stated for 0 ≤ x < 1; Lean proves it for 0 ≤ x ≤ 1. `shc_up` needs y > 0 (y = n L0 s2 with s2 > 0 always in `region`; y ≤ 1 holds because n L0 s2 ≤ 5 · 0.4218 / 41 < 1). OK.
- A2 (index lemma): Lean needs Q ≠ 0 (P non-reciprocal) and the roots counted to be NONZERO and distinct; the paper's IVT gives distinct points of the circle, so nonzero. OK. The conclusion needs k ≤ d (true).
- A3 (certificate lemma, strip form): Lean needs the weights to be put over a common denominator N so that N·W = log‖F‖ with F entire; the code's weights are rationals, so this holds. The maximum principle is applied to H(w) = F(e^w)·exp(N sig (e^{nw} - e^{-nw})/τ - N a - N lam w/τ), whose norm is 2πi-periodic: this is exactly why the annulus argument is valid although z^{lam/τ} is multivalued. τ > 0 is needed (true: τ = L/d > 0).
- A4 (C_5): what failed for L1 is the ring normalisation in the recursion step γ0^5 I_5 = J_5 (> 9.5 min here in three formulations: one linear_combination; products pre-expanded; coefficients as atoms with pre-expanded products). n = 4 takes 119 s. The other half, cert_5 (C_5 data ⇔ J_5 under 2γ0S = 1 - γ0², 2γ0K = 1 + γ0²), builds in 266 s. Next try: an unloaded machine, or splitting J_5 by powers of γ5 into separate identities.

## Process lessons

1. `ring`/`linear_combination` cost grows steeply with the size of the products it must expand; pre-expand large products in separate lemmas (or modules) and leave only sums for the final check.
2. Never put expressions like (1/γ0 - γ0)/2 to a power into `field_simp; ring`; keep S, K abstract with the relations 2γ0S = 1 - γ0², 2γ0K = 1 + γ0² and give `linear_combination` an explicit certificate.
3. Split long generated proofs into modules and use `lake build <module>`: each module is cached, and each fits the 9.5-minute limit. Note: `lake build` of several modules runs them in parallel (several lean.exe).
4. Track your own lean.exe by PID: other sessions build Lean in other folders at the same time; "wait until no lean.exe" waits on them too.
5. The maximum principle on an annulus for log‖F‖ + harmonic + β log|z| is the Phragmén–Lindelöf principle on a strip with a periodic norm; Mathlib has all of it.
