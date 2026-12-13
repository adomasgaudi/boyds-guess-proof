Status: v2.4 (insight agent, 13 Dec 2026, about 03:55; §v2.13 = inertia promotion step 1; §v2.12 = curiosity round 6: Krein wording, Explore/MassGap with the sharp q = 3 gap and the n_q table). v1 written about 00:40; v2 applies the coordinator's follow-ups and CURIOSITY.md "For insight" items 1–6, and adds N11 (§v2 at the end). AI-only, unrefereed. No numerical programs. Exploratory Lean sketches: `lean/GodelMonodromy/BoydClean/Explore/{Echo,Covering,Counts,Window,Cayley}.lean` (mine; Induced.lean was mine, now another agent's proved version) and `Transfer.lean` (mine, since adapted by R1, who added `TransferLink.lean` with proofs). The five files of mine BUILD, one at a time with LEAN_NUM_THREADS=1 after a free-memory check (14.5 GB free). They contain no comments and no `sorry`. Unproved statements are `def claim_… : Prop`. The only theorems in them are `toeplitzPSD_powerSumRe` and `isSchur_cayley_of_points` (Cayley.lean; the second is conditional on a claim) and `kIn_induced_k4`, `kIn_induced_k5` (Window.lean). All four have axioms [propext, Classical.choice, Quot.sound]. Explanations: `lean-team/phase2/explain/Explore.*.md`.

Sources read: PHASE2-BRIEF.md (with both owner sections), phase2/ARCHITECT-1.md, INSIGHT-A.md, INSIGHT-B.md, explain/*.md (BRIEF, CONFINEMENT, EQUI, GAP-PATTERN, GAS, K5, OPUC-PICK-KEYS, SEARCH), BOYD-F.md §§0–2 and 10, T8.md, BoydTeam/T8/SmythCore.lean (header and statement list), and the R1 files already in `BoydClean/Schur/`.

Labels: [P] proved here on paper (short, checkable by hand); [P-ref] proved elsewhere in the project; [N] number taken from an existing log or md (no new runs); [C] conjecture or unchecked claim; [A] analogy only.

Notation as in ARCHITECT-1: d = deg P, k = number of roots inside, x = log M(P), f = εP/P* = 1 + a_m z^m + … ∈ ℤ⟦z⟧, c_in and c_out = the inside and outside Blaschke products, both with c(0) = γ_0 = e^{−x}, c_in = f·c_out, γ_j and γ'_j = their Schur parameters, θ = the real root of t³ = t + 1, L_B = (3/2) log θ.

---

## 0. The one-paragraph story (proposed for the paper's introduction)

**A non-reciprocal unit gives two layered media that cannot be told apart for a while.** The inside roots of P form one medium (c_in, k layers), the reflected outside roots form another (c_out, d − k layers). Their reflection responses agree for the first m − 1 time steps, because their ratio f is an integer series 1 + a_m z^m + …. At time m the two echoes must differ by the integer a_m times the surface reflection γ_0 = 1/M. But a small Mahler measure means the surface is an almost perfect mirror: γ_0 = 1/M is close to 1, and only the fraction 1 − γ_0² of the signal ever gets below the surface. An echo difference of a whole integer cannot come back through so little transmission. Every row of the proof is this sentence with a different estimate of how much the outside medium can echo:

| row | bound on the "contrast" K = ∏_{1≤j<m}(1 − γ_j²)·\|γ_m − γ'_m\| | consequence of 1 ≤ 2 sinh x · K |
|---|---|---|
| Lemma S0 (any P) | K ≤ 2 (both echoes at most a perfect mirror) | M ≥ (1 + √17)/4 |
| Smyth (row 4) | effectively K ≤ 1 + 1/M, using the next integer coefficients | M ≥ θ, sharp at Boyd's family |
| Certificate rows (row 6) | inside echo ≤ perfect mirror, outside echo ≤ certificate (resultants) | house^d ≥ θ^{3/2} on each cell |
| d → ∞ (ideal limit) | outside medium transparent at depth m: K → 1 | 2 sinh x ≥ 1, margin 1 − θ^{−1/2} at x = L_B |

All four lines use one identity, proved by hand in §1:

  **a_m · γ_0 = [z^m] c_in − [z^m] c_out = ∏_{j<m}(1 − γ_j²) · (γ_m − γ'_m).**

The left equality is the integer: c_in − c_out = (f − 1)·c_out. The right equality is the primary echo from layer m: transmission down and up through the m shared layers, times the difference of the m-th reflection coefficients. All multiple echoes between the shared layers arrive identically in both media, so they cancel.

[P] for the identity and the first, second and fourth rows of the table; the third row is the existing certificate argument read in these words. Section A3 checks the Smyth row algebraically.

---

## Ranking

Ranked by (1) how much the idea changes or shortens the Lean, (2) how much it explains, (3) whether it predicts something checkable. Verdicts: ADOPT (hand to the rewriters now), PAPER (explanation only, connected to the code by a theorem where possible), EXPLORE (sketch in `Explore/`, unfinished), DEAD (tried, no gain; what it taught is recorded).

| # | Idea | Lean effect | Verdict |
|---|---|---|---|
| A1 | Echo identity: quantisation, affine law and Lemma S0 are one "first difference of logarithms" lemma; S0 needs no affine law | decouples L4 from the hardest new proof; one lemma in three places | ADOPT |
| A2 | Transfer matrices (layer peeling): affine law for every m from det Θ_m = z^m ∏(1 − γ_j²) | replaces the induction of ARCHITECT §4.2; gives sharing and locality of the centre for free | ADOPT (R1) |
| A3 | Smyth's row uses the same triple (f, c_in, c_out) as the certificate rows; Smyth = Lemma S0 with a better contrast | the complex factorisation of Rows/Smyth duplicates Reduction/InsideOutside | ADOPT (R2 + R4) |
| A4 | The phase triangle: Smyth's line x = log θ cuts the certificate region; its apex is Boyd's family, at k/d = 1/3 | Region lemma gains x ≥ log θ; low cells vacuous; explains d/k = 3 in one line | ADOPT (paper figure + optional R5 lemma) |
| A5 | k = 1 is a certificate row (m = 1, remainder 0), not a separate cited theorem | could remove `TrustedInputs.pisot` (Dufresnoy–Pisot) | PROPOSE (needs one new certificate stage; owner decides) |
| B1 | Three faces of one integer: degree = number of Schur layers = winding number = rank of the Pick matrix (a discrete Levinson theorem) | explains why the old winding/IVT proof and the new layer proof of the index bound are the same theorem | PAPER + EXPLORE |
| B2 | Covering map z ↦ z^k: exact equivariance of every object in the proof; Boyd's family is the lift of the cubic; the factor m in \|S_m\| ≥ m is a covering degree | none in STRICT; Explore sketch | PAPER + EXPLORE (reopened, kept) |
| B3 | Algebraic dynamics: P is a toral automorphism A; log M = entropy; \|Res(P, z^q − 1)\| = number of fixed points of A^q; reciprocal = time-reversible; f = ζ_A / ζ_{A^{−1}} | none; gives the arithmetic side a precise, standard dictionary | PAPER |
| B4 | The "aliasing identity" \|Res(P, z^q − 1)\| = M^q ∏_ρ \|1 − ρ^q\| over the zeros ρ of c_in·c_out | certificate lemma on the same pair; may merge the two maximum principles | PAPER; Lean optional (R3) |
| B5 | Local–global: the factor m in quantisation is p-adic information at p \| m (necklace congruence), turned into size by the product formula | none | PAPER (Langlands reopened, partly kept) |
| B6 | The remainder is multiple scattering, created by splitting S_m into I_m and O_m; it cancels in the difference | explains why the coupled LP (OPUC) removes it | PAPER |
| B7 | Norm-preserving evolution = flux conservation (the layer identity is J-unitarity of a transfer matrix) | names `layer_identity`; links A2 and B1 | PAPER (reopened, kept) |
| B8 | Inside roots = eigenvalues of a k × k truncated CMV matrix | explains confinement (Lemma A) as spectral localisation | PAPER [C] |
| B9 | LP dual = ground state of a one-body Hamiltonian; crystallisation; spontaneous breaking of the z ↦ iz symmetry | explanatory; known from GAS/INSIGHT-B | PAPER |
| B10 | L-function reading: f measures the failure of a functional equation; ε = P(0) is a root number | none | PAPER, one sentence [A] |
| D1 | Quantisation as Bohr–Sommerfeld / ħ | misleading | DEAD (recorded) |
| D2 | Jost function picture (P = Jost function, f = S-matrix on the energy circle) | conflicts with the layered-medium words | DEAD as a second dictionary (recorded) |
| D3 | Repulsion (Coulomb gas) should smooth the extremal measure | false at d ≈ 40 | DEAD (recorded, known) |

---

## A1. One lemma for quantisation, the affine law and Lemma S0 [P] — ADOPT

**What it explains.** Three facts in ARCHITECT §1 look different but are one fact about logarithms:
- L1: S_m = m·a_m;
- L4: S_m = 2m sinh x ∏_{1≤j<m}(1 − γ_j²)(γ_m − γ'_m);
- the log form of the affine law: ℓ_m(g) = centre + m(1/γ_0 − γ_0)∏(1 − γ_j²)γ_m.

The single fact: **if g ≡ h mod z^m, then the m-th log-coefficients differ by m times the m-th coefficient difference, divided by g(0).** Proof: log g − log h = log(1 + (g − h)/h) ≡ (g − h)/h ≡ δ z^m / h(0) mod z^{m+1}, with δ = [z^m](g − h). In the recursion form used in the Lean (ℓ_n defined by n·g_n = Σ_{i=1}^{n} ℓ_i·g_{n−i}), it is an induction of a few lines: the ℓ_i for i < m agree, and at n = m the only differing terms are m·g_m and ℓ_m·g_0.

Lean statement (the clean `logCoeff` from ARCHITECT §2.2):
```lean
theorem logCoeff_first_difference (hg0 : coeff 0 g ≠ 0) (hm : 1 ≤ m)
    (hgh : ∀ j < m, coeff j g = coeff j h) :
    logCoeff g m - logCoeff h m = m * (coeff m g - coeff m h) / coeff 0 g
theorem logCoeff_eq_of_lt (hgh : ∀ j < m, coeff j g = coeff j h) (hn : n < m) : logCoeff g n = logCoeff h n
```
Uses:
1. **Quantisation.** g = f, h = 1: S_n = 0 for n < m and S_m = m·a_m. Define the first index as **m := the order of f − 1** (`PowerSeries.order`, or the least n ≥ 1 with a_n ≠ 0), not as the first nonzero S_n. Then a_m ≠ 0 holds by definition, and `firstIndex_spec` becomes a corollary instead of a recursion argument.
2. **The echo identity.** g = c_in, h = c_out: they agree mod z^m, because c_in − c_out = (f − 1)c_out. Then S_m = I_m + O_m = ℓ_m(c_in) − ℓ_m(c_out) = m·a_m·γ_0/γ_0. This is the same identity, and it needs no Schur parameter at all.
3. **Log-affine law.** g = the Schur function and h = its "centre" (the same first m layers, γ_m := 0). This turns the coefficient-affine law of A2 into `logCoeff_affine`.

**What it shortens.** The decisive point for the build order: **Lemma S0 does not need the affine law.**
- [z^m](c_in − c_out) = a_m·γ_0 (coefficient of (f − 1)c_out, since f − 1 has order m and c_out(0) = γ_0);
- |[z^m]c_in| ≤ 1 − γ_0² and |[z^m]c_out| ≤ 1 − γ_0², by `IsSchur.coeff_le`, which R1 has already written (`BoydClean/Schur/Contraction.lean`);
- so |a_m|·γ_0 ≤ 2(1 − γ_0²), i.e. |a_m| ≤ 2(1/γ_0 − γ_0) = 4 sinh x, i.e. |S_m| = m|a_m| ≤ 4m sinh x.

That is `lemma_S0` in about ten lines, and it is the only form `cell_contradiction` consumes (`hS0 : |Sm| ≤ 4*m*Real.sinh x`). Proposed R2 statements:
```lean
theorem echo_coeff : coeff m (cIn P) - coeff m (cOut P) = (coeff m (fser P) : ℝ) * Real.exp (-logMahler P)
theorem lemma_S0 : |(S P m : ℝ)| ≤ 4 * m * Real.sinh (logMahler P)      -- from echo_coeff + IsSchur.coeff_le
theorem S_eq_layer_difference : …                                        -- from echo_coeff + coeff_affine (A2); paper statement
```
So R2 can finish L4 without waiting for R1's affine law. The affine law is then needed only by the remainder for m ≥ 3 (box mode) and by the centres table.

**Predicts.** Nothing new numerically; it predicts that `S_eq_layer_difference` and `quantisation` will be one-liners once `logCoeff_first_difference` exists. A grader can check this.

**Owner's duplicate test.** Keep both forms of L4: the coefficient form `echo_coeff` (the proof) and the parameter form `S_eq_layer_difference` (the picture: "primary echo from layer m"). Each explains something the other hides. They are connected by A2.

---

## A2. The affine law by transfer matrices (layer peeling) [P] — ADOPT for R1

**The current plan** (ARCHITECT §4.2) proves `coeff_affine` by induction on layers, with a "truncation commutes with the inverse step" lemma. Estimated 150–250 lines.

**The cleaner route.** R1's `layer γ f = (γ + z f)/(1 + γ z f)` is the Möbius action of the 2×2 matrix

  L(γ) = [[z, γ], [γz, 1]],   det L(γ) = z(1 − γ²).

Peeling m layers is the action of the product Θ_m = L(γ_0)L(γ_1)⋯L(γ_{m−1}) = [[A, B], [C, D]] on the m-th Schur tail g_m:

  g = (A·g_m + B)/(C·g_m + D),   det Θ_m = AD − BC = z^m ∏_{j<m}(1 − γ_j²).

At z = 0, L(γ) = [[0, γ], [0, 1]]; so Θ_m(0) = [[0, γ_0], [0, 1]]: C(0) = 0 and D(0) = 1, and every denominator is invertible. Then one line of algebra:

  g − B/D = (AD − BC)·g_m / (D·(C g_m + D)) = z^m ∏_{j<m}(1 − γ_j²) · g_m / (D(C g_m + D)).

Reading off coefficients:
- [z^n] g = [z^n](B/D) for n < m: the first m coefficients depend only on γ_0..γ_{m−1}. This gives **sharing**: two Schur functions with the same first m layers agree mod z^m. Together with R1's `schurParam_eq_of_dvd` (the converse) this is the two-way dictionary "same layers ⇔ same Taylor head".
- [z^m] g = [z^m](B/D) + ∏_{j<m}(1 − γ_j²)·γ_m: **the affine law for every m**. The centre is [z^m](B/D), visibly a function of γ_<m only (`centre_local` is definitional), and B/D is ARCHITECT's `fromLayers (update γ m 0) m`.

**Physical reading** (Goupillaud layered medium; Bruckstein–Kailath layer peeling, recalled [C?]): z is a delay of one round trip. The m-th coefficient of the reflection response is the signal arriving at time m. The only path that reaches layer m and returns at time m is the primary reflection. Its amplitude is the transmission down and up through the first m interfaces, ∏(1 − γ_j²), times γ_m. Every other path arriving at time m bounces only between interfaces 0..m−1; those paths form the centre. The slope of the affine law is a **transmission probability**, and det Θ_m is the transmission of the stack.

**Lean statements** (sketch in `Explore/Transfer.lean`, as hypotheses):
```lean
structure Quad where (a b c d : ℝ⟦X⟧)
def Quad.mul (p q : Quad) : Quad
def Quad.det (q : Quad) : ℝ⟦X⟧ := q.a * q.d - q.b * q.c
def Quad.act (q : Quad) (f : ℝ⟦X⟧) : ℝ⟦X⟧ := (q.a * f + q.b) * (q.c * f + q.d)⁻¹
def layerQuad (γ : ℝ) : Quad := ⟨X, C γ, C γ * X, 1⟩
def transfer (γ : ℕ → ℝ) : ℕ → Quad      -- Θ_0 = 1, Θ_{n+1} = Θ_n * L(γ n)
theorem act_layerQuad : (layerQuad γ).act f = layer γ f                      -- unfold, ring_nf
theorem det_transfer : (transfer γ m).det = X ^ m * C (∏ j ∈ range m, (1 - γ j ^ 2))   -- induction, det_mul, ring
theorem act_mul (hden …) : (p.mul q).act f = p.act (q.act f)              -- field algebra with two invertible denominators
theorem act_sub_act_zero (hden …) : q.act f - q.act 0 = q.det * f * (q.d * (q.c * f + q.d))⁻¹
theorem schur_unfold (hγ : ∀ j < m, schurParam g j ^ 2 < 1) : g = (transfer (schurParam g) m).act (schurSeq g m)   -- from R1's layer_schurStep
theorem coeff_affine : coeff m g = coeff m ((transfer (schurParam g) m).act 0) + (∏ j ∈ range m, (1 - schurParam g j ^ 2)) * schurParam g m
```
Advice to R1: use a 4-field structure, not Mathlib `Matrix`, to avoid `det` and `Fin 2` friction. The determinant is multiplicative by `ring` on the four fields.

**What it shortens.** I estimate 80–130 lines in place of 150–250, with no truncation lemma. `centre_local` and one direction of sharing become free. The same matrices appear in B1 (Pick rank) and B8 (CMV). [C: line estimate.]

**Predicts (checkable by hand).** m = 1: Θ_1 = L(γ_0), B/D = γ_0, so [z]g = (1 − γ_0²)γ_1 ✓ (ARCHITECT hand check). m = 2: Θ_2 = [[z² + γ_0γ_1 z, γ_1 z + γ_0], [γ_0 z² + γ_1 z, γ_0γ_1 z + 1]], B/D = (γ_0 + γ_1 z)/(1 + γ_0γ_1 z), [z](B/D) = (1 − γ_0²)γ_1 ✓, and [z²](B/D) = −γ_0γ_1²(1 − γ_0²) ✓. The log-centre −4SKγ_1²-type term of C2 follows by A1.

---

## A3. Smyth's row and the certificate rows use one triple [P] — ADOPT (R2 + R4)

**Observation.** T8's `smyth_core` is a statement about exactly the triple of the certificate rows: A ∈ ℤ⟦z⟧ with A(0) = 1, A ≠ 1; g, h Schur; h = A·g; g(0) = c > 0; conclusion c³ + c² ≤ 1. In the clean tree:
- A = `fser P` (`fser_eq_one_iff` gives A ≠ 1);
- g = `cOut P`, h = `cIn P` (`cIn_eq_mul`);
- c = e^{−x} (`cIn_zero`);
- Schur-ness from `blaschke_isSchur`.

So `Rows/Smyth/Factorisation` (T8's complex F·G = H, the rotation, |G(0)|·M = 1, real parts) re-derives what `Reduction/InsideOutside` already provides.

Proposed:
```lean
theorem smyth_row_core (hP : Admissible P) (hu) (hr : ¬Reciprocal P) :
    Real.exp (-3 * logMahler P) + Real.exp (-2 * logMahler P) ≤ 1 :=
  smyth_core (fser P) (fser_coeff_zero …) (fser_ne_one …) (isSchur_cOut …) (isSchur_cIn …) (cIn_eq_mul …) (cOut_zero_pos …)
```
The row then needs logMahler ≤ (d − k) log house (Basic/Roots) and nothing else. The Jensen bridge to Mathlib's `mahlerMeasure` survives only as the standalone corollary "Smyth's theorem in Mathlib's language" (a nice Mathlib-ready statement, not on the main path).

**Owner's duplicate test.** Does the complex factorisation explain something the real pair hides? It shows Smyth's original setting (complex Blaschke factors, rotation to a positive constant term). I judge that this is historical, not a second view: MERGE, and keep one paragraph in the explain md. Build-order consequence: R4's Smyth row now needs R2's `Reduction/InsideOutside`, so R2 should deliver `InsideOutside` in its first hour, together with `Statement` and `Basic`.

**Smyth as an echo inequality** (explains the constant).
- c³ + c² ≤ 1 ⇔ (1 − c²)(1 + c) ≥ c ⇔ 2 sinh x·(1 + e^{−x}) ≥ 1. Proof: (1 − c²)(1 + c) − c = 1 − c² − c³.
- Lemma S0 says 2 sinh x · 2 ≥ 1 (contrast ≤ 2).
- Smyth says 2 sinh x·(1 + 1/M) ≥ 1: the contrast is effectively at most 1 + 1/M, "a perfect mirror inside, and an outside echo no stronger than its own surface reflection".
- At equality, (M − 1/M)(1 + 1/M) = 1 ⇔ M³ = M + 1 (INSIGHT-A §2).

**Corollary of the reading (shortening candidate, [C]).** If |a_m| ≥ 2, the first-order bound already gives 2c ≤ 2(1 − c²), so c² + c ≤ 1, M ≥ φ > θ. Only a_m = ±1 needs the second-order analysis. T8's split is regular/irregular (a_i = 0 for m < i < 2m or not) with a normalisation to a_k = 1 (`core_one`). A rewriter could test whether putting "|a_m| ≥ 2 ⇒ done by `IsSchur.coeff_le`" first simplifies `core_one`'s normalisation. Unverified; low priority.

---

## A4. The phase triangle: why d/k = 3 [P] — ADOPT (paper figure; optional Lean) — v2: draw both cut lines, see §v2.5

In the plane (κ, x) with κ = k/d and x = log M:
- a counterexample to Boyd must satisfy x ≤ (d − k) log house < L_B(1 − κ) (the house constraint);
- Smyth (proved in Lean, no hypothesis) gives x ≥ log θ.

So the region a counterexample can occupy is the triangle

  T = { log θ ≤ x < L_B(1 − κ) }.

It is non-empty exactly when L_B(1 − κ) > log θ, i.e. κ < 1 − (log θ)/L_B = 1 − 2/3 = **1/3**. Its apex (κ, x) = (1/3, log θ) is **Boyd's family** x^{3k} + x^{2k} − 1: k/d = 1/3, M = θ, house^d = θ^{3/2}.

Every row of the proof is a statement about T:
- row 4 (Smyth): T is empty for κ ≥ 1/3;
- rows 3, 5, 6: T is empty at the given (d, k);
- tightness: the triangle closes at a point, and the extremal polynomials sit on that point.

The GAP-PATTERN observation ("the true problem is tight only at d/k = 3; at d/k ≥ 6 small examples have a lot of room") is the statement that the triangle is thin only near its apex. That is a qualitative prediction already confirmed [N, gp_true_14.log].

**Lean (optional, R5).** Strengthen `CertRow/Region` with the lower edge:
```lean
theorem region (hP hu hr) (hnot : ¬ BoydIneq θ P) : Real.log θ ≤ logMahler P ∧ logMahler P ≤ L0 * (1 - kIn P / d) ∧ d * Real.log house < L0
```
Then every program cell with x_hi < log θ is accepted vacuously. This subsumes the skip test (4 sinh x < 1 ⇔ x < asinh(1/4) ≈ 0.2475 < log θ ≈ 0.2812). It does not move any border, since the binding cells sit at the top x. Keep the skip test for faithfulness to the logs (as ARCHITECT §4.6 says).

**Paper figure.** One triangle with the rows coloured. This one figure explains Boyd's exponent 3/2 and ratio 3 together: 3/2 = L_B/log θ and 1/3 = 1 − log θ/L_B. The sentence: "θ^{3/2} is the smallest house^d for which Smyth's bound and the house bound meet at an integer ratio of inside roots."

---

## A5. k = 1 as a certificate row (trust reduction) — PROPOSE

**Now.** Row 5 rests on a cited theorem (Dufresnoy–Pisot) or on T8's `DPTree`.

**Observation.** For k = 1 the index bound forces m = 1, and `rem_one` gives remainder 0. So the k = 1 cell test is g_1 = 2 sinh x + B_1 < 1: the simplest certificate row (no box checker, no centres). BOYD-F §10.2 found [N] the k = 1 method valid from d ≈ 9. The search covers d ≤ 31, so only d ≥ 32 is needed, at D = d/k ≥ 32, far above the k = 1 front (D* ≈ 6.9, GAP-PATTERN). The margin there is large, so few certificates should suffice [C].

**Effect.**
- `TrustedInputs.pisot` disappears;
- `row_certificate` takes k ∈ {1, …, 5};
- Rows/Pisot becomes a remark ("the classical route").

The trust base then has one cited theorem (Theorem T, reciprocal) instead of two.

**Cost.** One certificate stage (k = 1, d ≥ 32, n = 1, both signs), designed and Arb-verified by the existing pipeline, plus a T6 kernel check. That is a computation, outside this agent's remit. Owner decision.

**Duplicate test.** Keep Dufresnoy–Pisot as a second view (it is the historical and P-free statement) if T8's `DPTree` lands, and connect the two by the main theorem. The row itself should not depend on a citation when a mechanical check is this cheap.

---

## B1. Three (four) faces of one integer: a discrete Levinson theorem [P sketch] — PAPER + EXPLORE — CORRECTED in §v2.1 (the invariant is the signature (k, d − k), not the winding; fifth face added)

For a real Blaschke product B of degree n, four integers coincide:
1. **algebra:** n = the degree;
2. **scattering:** n = the number of Schur layers (|γ_j| < 1 for j < n, |γ_n| = 1; R1 has `polyParam_chain_top`);
3. **homotopy:** n = the winding number of B on the unit circle, i.e. the class of B|_{S¹} in π_1(S¹). B is unimodular there, and each factor (z − a)/(1 − āz) winds once;
4. **linear algebra / operator theory:** n = the rank of the Pick matrix I − T_N T_N^* for every N ≥ n, where T_N is the N × N lower-triangular Toeplitz matrix of B's first N coefficients. Equivalently, n = dim of the model space H² ⊖ B·H², i.e. minus the Fredholm index of the Toeplitz operator T_B.

In physics this is Levinson's theorem: the winding of the S-matrix phase counts the bound states.

**What it explains.** The index bound m ≤ min(k, d − k) has had two proofs:
- the working one (T1/T4: winding number plus IVT on the circle, about 700 lines);
- the proposed one (ARCHITECT §4.3: layers, 80–120 lines).

They are the same theorem read through faces 3 and 2. A third proof uses face 4:
- c_in and c_out share their first m coefficients, so they share T_m;
- rank(I − T_m T_m^*) is min(k, m) from c_in and min(d − k, m) from c_out;
- if m > k and d − k > k, these differ, a contradiction;
- if k = d − k, rigidity applies.

This makes the index bound a rank count. It is pleasant for the paper, but harder in Lean than the layer proof. Recommendation: STRICT uses layers; `Explore/Counts.lean` states the four-way equality as claims, so the paper can say "the index bound is Levinson's theorem for two media that agree for m steps".

**What it predicts.** Old-style winding arguments elsewhere in the project (e.g. "k is the winding number of P(e^{it})", BOYD-F Lemma 0) can all be replaced by layer counts. A grader can grep for `ivt`, `winding` and `qco` after R2.

**Why keep the homotopy face (owner's rule).** It is the only face that explains why k is stable under deformation: moving a root across the circle changes the winding. SEARCH.md's dead end "k is invisible to prefix tests" is the same fact. The winding is global on the circle, while Toeplitz prefixes are local at z = 0. Layers bridge the two: they are computed at z = 0 but count winding.

---

## B2. The covering map z ↦ z^k — reopened, kept (PAPER + EXPLORE) — wording CORRECTED in §v2.2 (covering = induction; push-forward = base change)

ARCHITECT §4.10 dropped this because "no step uses a pull-back". A real attempt finds a complete, exact equivariance [P, each line is a one-line check]. Let P = Q(z^k), with deg Q = e, so d = ke:
1. roots of P = k-th roots of the roots of Q; house(P)^d = house(Q)^e; M(P) = M(Q); x is invariant; k_in(P) = k·k_in(Q), so κ is invariant;
2. f_P(z) = f_Q(z^k) (since P* = Q*(z^k) and P(0) = Q(0)); so a_{kn}(P) = a_n(Q), m_P = k·m_Q, S_{kn}(P) = k·S_n(Q), and **|S_m|/m is invariant**;
3. c_in(P) = c_in(Q)∘z^k, because ∏_{w^k = a}(z − w)/(1 − w̄z) = (z^k − a)/(1 − āz^k); the same holds for c_out;
4. the Schur parameters interleave with zeros: γ_{kj}(g∘z^k) = γ_j(g), and γ_i(g∘z^k) = 0 for k ∤ i (each zero step is plain division by z);
5. certificates: W∘z^k is a valid certificate for frequency kn at degree kd' when W is valid for n at d' (BOYD-F §10.3(c), [P-ref]), so B_{kn}(kd)/k ≤ B_n(d).

Hence the triangle T of A4, the echo identity of A1, Lemma S0 and the index bound are all invariant. The "symmetry sector" of frequency m is the coordinate subspace {γ_i = 0 for m ∤ i} of the Schur cube.

**What it explains.**
- Boyd's family is the orbit of x³ + x² − 1 under the covering.
- **The factor m in |S_m| ≥ m is the covering degree**: in the symmetric sector, S_m = m·S_1(Q) and |S_1(Q)| ≥ 1. Quantisation is "|S_1| ≥ 1, lifted".
- The k = 1 floor d0 ≥ 7k–9k of the certificate method (GAP-PATTERN, INSIGHT-A §4).

**What it predicted, and was confirmed [N].**
- R(z^4) keys (pull-backs of k = 1 keys) help at k = 4 (K4-KEYS: 0.9862 vs 0.9971).
- The extremal LP measure at k = 4 is a z^4 pull-back of a k = 1 configuration (GAS §2: atoms pair up under rotation by π/2).

**Symmetry breaking [N, PICK].** The relaxation's maximum over the Schur cube is not exactly on the symmetric sector. A ridge g_3 ≈ ±g_1 gives +0.0006. So the "pull-back principle" fails for the relaxation by a small, explicit amount: a spontaneous breaking of the Z/k symmetry in the relaxed problem. Whether the TRUE problem breaks it is open; that is the pull-back principle PB of INSIGHT-A §5.

**Lean.** STRICT: nothing. `Explore/Covering.lean` states items 2–4 as claims on `expandSeries k g` (coefficients spread to multiples of k). If they are proved, a paper remark "all lemmas are covering-equivariant" becomes a theorem. That is also a strong sanity test of the clean statements: every clean lemma should survive the covering with the same constants, and a statement that does not is suspicious.

---

## B3. Algebraic dynamics: the arithmetic side as a toral automorphism [P-standard] — PAPER

Let A ∈ GL_d(ℤ) be the companion matrix of P, acting on the torus ℝ^d/ℤ^d (a unit, so invertible over ℤ). Standard facts (Lind; Everest–Ward, *Heights of polynomials and entropy in algebraic dynamics*, recalled):
- log M(P) = x = the **topological entropy** of A;
- |det(A^q − I)| = |Res(P, z^q − 1)| = the **number of fixed points of A^q**; it is ≥ 1 because the origin is fixed (this is the arithmetic input A2, with keys z^q − 1 instead of Φ_q);
- P reciprocal ⇔ A conjugate to A^{−1} over ℚ ⇔ **time-reversible** spectrum;
- f = εP/P* = det(1 − zA^{−1})/det(1 − zA) = **ζ_A / ζ_{A^{−1}}**, the ratio of the Artin–Mazur zeta functions of forward and backward time;
- S_n = tr A^n − tr A^{−n}: the **time-odd part of the trace**.

Smyth's theorem becomes: "a toral automorphism that is not time-reversible has entropy at least log θ". Lehmer's problem is the time-reversible case. This matches the "symmetry breaking" words the brief asks for. The broken symmetry is time reversal (equivalently the inversion β ↦ 1/β of the roots), and its order parameter is the integer a_m, which is quantised. **The gap exists because the order parameter is quantised** (A1: |a_m| ≥ 1 ⇒ sinh x ≥ 1/4). In the symmetric sector the order parameter vanishes identically. That explains, at the level of mechanism, why Lehmer's problem is harder than Smyth's.

**Predicts (checked against existing findings).**
- Periodic-orbit congruences (the number of points of least period q is divisible by q) add arithmetic beyond |Res| ≥ 1.
- At the binding pattern "every active resultant = 1" (GAS §3), the fixed-point counts are all 1, so the points of least period q > 1 number 0, and the congruences are satisfied.
- Prediction: congruence information gains nothing at the extremum. This agrees with GAS's p-adic dead end (r_{p^a q'} ≡ r_{q'}^{φ(p^a)} mod p) [consistent, not new].

**Does it shorten the Lean?** No. It gives the paper the cleanest possible names for x, the resultants and f, all with precise standard meanings. Recommended for the introduction and for the docstring-free naming of `Statement` (e.g. `fser` could be named `zetaRatio`; the owner decides).

---

## B4. The aliasing identity: resultants live on the same pair (c_in, c_out) [P] — PAPER, Lean optional

For any q, splitting the roots into inside a and outside α:

  |Res(P, z^q − 1)| = ∏_β |β^q − 1| = M^q · ∏_ρ |1 − ρ^q|,

where ρ runs over the d zeros of c_in·c_out: the inside roots a_i and the reflected outside roots 1/ᾱ_j, all in the open disc. (For outside α: |α^q − 1| = |α|^q |1 − α^{−q}|, and α^{−q} has the modulus of (1/ᾱ)^q.) So the integrality input reads

  Σ_ρ log(1/|1 − ρ^q|) ≤ q·x,

i.e. "the q-point Riemann sum of Jensen's integral for log M is ≥ 0". The error of that Riemann sum is the aliasing of frequencies that are multiples of q. With Φ_q in place of z^q − 1, Möbius inversion over divisors gives the same with φ(q).

**What it explains.**
- The certificate lemma, like the Schur chapter, is a statement about the zeros of c_in and c_out only. The whole row-6 problem is: "two real finite Blaschke products of degrees k and d − k, equal at 0 to e^{−x}, whose ratio is an integer series, whose second factor has its zeros in the annulus e^{−τ} ≤ |ρ| < 1, and whose zeros satisfy the aliasing inequalities". This is the P-free form of the problem.
- **Key saturation** (INSIGHT-B §2). For the reflected outside roots near the top, |ρ| ≈ e^{−τ} with τ ≈ L0/d. The aliased terms ρ^{qj} decay like e^{−qτ}. Key q becomes slack once qτ ≫ 1, i.e. q ≫ d/L0 ≈ 2.4d.

**Predicts [C, checkable from existing logs].** The largest active key grows linearly in d with a constant of order 1/L0 ≈ 2.4. Existing data [N]: at d = 41 the active keys stop at q = 84 (n = 2) or 120 (n = 4), i.e. 2.0d–2.9d; at d = 100–400 they reach the key cap (≈ d). Both are consistent. A finer check (cutoff/d against n) needs only the existing fB_active output.

**Lean (optional, R3).** The reflected form Σ_β log|F(β)| = deg F·x + Σ_ρ log|F(ρ)| (for F with all roots on the circle; R3 already has `norm_eval_mono`-type lemmas) would let `cert_lemma` use one maximum principle (inside the disc, on two annuli) instead of an "outside" and an "inside" specialisation. The saving is modest (maybe 50–100 lines) and the risk is the sign bookkeeping. Leave it to R3's judgement; record it as a second view in the explain md either way.

---

## B5. Local–global: what the factor m really is [P] — PAPER (Langlands reopened) — the "Kummer base change" sentence below is WRONG in direction; see §v2.2

A real attempt at the Langlands-style questions:
- **Automorphic vs Galois side.** The analytic objects (c_in, c_out, the Schur data, the certificate W) play the "automorphic" role: harmonic analysis on the circle. The roots and their Galois orbits, with the resultants, play the "Galois" role. The proof is a comparison of the two, in which only two facts cross over: (A1) f ∈ ℤ⟦z⟧ and (A2) Res(P, Φ_q) ∈ ℤ∖{0}. As in INSIGHT-A, everything else is one-sided.
- **Local–global, made precise.**
  - The size statement |S_m| ≥ m has two parts. **m | S_m is local information at the primes p | m**: S_m = tr A^m − tr A^{−m}, and the traces satisfy the necklace (Dold, "Fermat for matrices") congruences Σ_{e|n} μ(n/e) tr A^e ≡ 0 mod n; with S_e = 0 for e < m this gives S_m ≡ 0 mod m. **S_m ≠ 0 ⇒ |S_m| ≥ m is the product formula at the archimedean place**: a nonzero integer divisible by m has absolute value at least m.
  - Without the local part one only has |S_m| ≥ 1, and the whole method would lose a factor m. For m = k = 5 that means the difference between a theorem and nothing.
  - (A2) is the archimedean product formula alone (|Res|_p ≤ 1 for all p ⇒ |Res|_∞ ≥ 1).
  - So the project uses p-adic information exactly once, through the log-series integrality.
- **Functoriality.** The covering of B2 is Kummer base change Q(α^k) ⊂ Q(α). Boyd's quantity house^d, like d·h(α) = log M, is invariant under it. "The extremum is attained on the image of the lift" is the PB conjecture. The relaxation already breaks it by +0.0006.
- **L-functions.** f = ζ_A/ζ_{A^{−1}} measures the failure of the functional equation; ε = P(0) plays the root number. Kronecker's theorem reads "an integral self-dual zeta with all roots on the critical circle is cyclotomic". [A]: this gives no step, only an introduction sentence.

**Does it shorten the Lean?** No. The Lean proof via `logCoeff_first_difference` (A1) is shorter than via Dold. The congruence view is a second view worth one paragraph: it is the only explanation of why the constant is m and not 1, other than "the log has a factor 1/n".

**What it taught.** Local information at p | m is already fully used (f ∈ ℤ⟦z⟧ is equivalent to all Dold congruences). OPUC's test "integrality of S_5..S_12" (−0.005 at d = 41) is the rest of the local information, and it is small. So new arithmetic must be global and two-body (EQUI, GAS); more congruences will not help. This agrees with every dead end in GAS §3.

---

## B6. The remainder is multiple scattering created by a split [P] — PAPER

- In the difference S_m = ℓ_m(c_in) − ℓ_m(c_out) the centres cancel, because the media share their first m layers (A1). So Lemma S0 has no remainder.
- The certificate rows split S_m = I_m + O_m and bound each half separately: I_m by a perfect inside mirror, O_m by a certificate. The certificate for O_m knows nothing about the outside medium's first m − 1 layers. So the shared centre (all multiple echoes among layers 0..m−1) must be paid for once more: that is `rem`.

**Explains.** Why rem = 0 for m = 1 (no shared interior layers), and why the coupled Verblunsky LP of K4-OPUC removes the remainder: it imposes O_n = −I_n(γ) for n < m, i.e. it bounds the outside medium's echo jointly with its first layers. That is exactly OPUC's measured effect, from 1.0071 to 0.983 at d = 41 [N].

**Predicts.** Any O_m bound that is conditional on (O_1..O_{m−1}) has zero remainder by construction. The m < k staircase (OPUC §3(b)) is where c_in is not determined by the shared layers (γ_m..γ_{k−1} free). There the perfect-mirror bound on the inside echo is itself lossy, and the loss is the remainder's cousin.

**Lean.** None. Name the remainder lemma family `rem_*` and describe it in the explain md as "multiple-scattering correction".

---

## B7. Norm-preserving evolution, reopened — PAPER (kept)

Real attempt:
- T8 proves that Blaschke factors are truncation contractions by the telescoping identity |w − β̄v|² − |v − βw|² = (1 − |β|²)(|w|² − |v|²). R1's `layer_identity` (a − γb)² − (b − γa)² = (1 − γ²)(a² − b²) is the real form.
- Both say that the layer matrix [[1, −γ], [−γ, 1]] preserves the indefinite form a² − b² up to the factor 1 − γ². After normalisation by √(1 − γ²) it is a hyperbolic rotation (a Lorentz boost, SU(1,1) ≅ SL(2,ℝ)), and a² − b² is the conserved **flux** (incoming minus outgoing energy).
- The Schur algorithm is a discrete-time evolution whose step is a boost, and "Schur-ness is preserved" is "flux is conserved and truncation only loses energy".

**What it gives.**
- The name for `layer_identity` ("flux conservation across one layer").
- The determinant in A2 is the product of the boosts' normalisations (the transmission).
- The link to B1: the number of steps before the flux is fully reflected (|γ_n| = 1) is the degree.

**What it does not give.** No shorter proof (the Lean proof is one `ring`) and no new prediction. "Norm-preserving" is exact for inner functions on H², but the Lean uses truncations, where the norm only decreases. Say "contraction on truncations, isometry in the limit" in the paper, not "unitary evolution".

---

## B8. Inside roots as eigenvalues of a truncated CMV matrix [C] — PAPER

When m = k, c_in is a degree-k Blaschke product with parameters (e^{−x}, γ_1, …, γ_{k−1}, ±1). Its zeros (the inside roots of P) are the zeros of a degree-k Szegő-type polynomial built by the inverse recursion (CONFINEMENT §2). In OPUC theory the zeros of Φ_k are the eigenvalues of the k × k truncated CMV matrix, a contraction, and |∏ zeros| = |α_{k−1}|.

The recursion in CONFINEMENT runs from γ_{k−1} down to γ_0, so the dictionary seems to need the reversed sequence (±1, γ_{k−1}, …, γ_1, e^{−x}). That would make |det| = e^{−x} = ∏|a_i|, which is consistent. [C: the reversal and the convention must be checked before use.]

**Explains.** Confinement Lemma A (Schur–Cohn annulus) is spectral localisation of a small contraction from its Verblunsky data. "Angles carry nothing" (K4-OPUC: free angles on the radius-e^{−x/4} circle match the exact roots to 1e-5) says that only the spectral radius profile matters. At γ = 0 the matrix is a weighted cyclic shift whose eigenvalues are the k-th roots of ±e^{−x}: Boyd's pull-back circle.

**Lean.** None now. If an annulus lemma is ever wanted in Lean (`Certificate/Annulus` is bookkeeping today), a Gershgorin-type bound on the cut CMV matrix may be shorter than Schur–Cohn in intervals [C].

---

## B9. The LP dual as a ground state — PAPER (known; refined)

From INSIGHT-B §1 and GAS §2 [P-ref, N]:
- the certificate is an external field (one-body potential Σ c_q log|Φ_q|);
- the dual measure is the ground state of non-interacting charges in that field;
- one-body physics gives crystallisation: the optimal measure is atomic, supported on the contact set of the optimal W (complementary slackness), at most #active keys + #mass constraints atoms.

The crystal has the z ↦ e^{2πi/k} symmetry (B2), slightly broken (PICK's ridge). For the paper this vocabulary is accurate and short. A grader can check it against the existing logs: atom count ≤ active keys + 4 (GAS: 28 ≤ 30).

**Where it misleads (D3).** Physical intuition says repulsion (the discriminant, Res(P, P*)) should melt the crystal. At d ≈ 40 it does not: the two-body energy budget is of order N² log R1 + N ≈ d log d, which absorbs the clusters (GAS §3, EQUI §3(d)). The physical "temperature" is effectively infinite at these sizes. Do not use the word "repulsion" in the paper without this caveat.

---

## Where the physics picture misleads (consolidated)

1. **The S-matrix variable.** f, c_in and c_out are unimodular on the circle, and physics trains one to look there (energy axis, resonances, phase shifts). The proof looks only at z = 0: Taylor coefficients, i.e. the **time domain** of the layered medium. The circle enters only through the winding number (B1) and the certificate's maximum principle. Use "echo at time m", not "phase shift at energy E".
2. **Two dictionaries that contradict each other.** In the layered-medium (Schur) dictionary, a small Mahler measure means a **nearly perfect mirror** at the surface (γ_0 = 1/M ≈ 1). In the Jost-function dictionary (P as a Jost function, |P| on the circle as inverse transmission), small M means a **nearly transparent** medium (mean log|P| = x ≈ 0). Both are internally consistent, but they attach opposite words to the same fact. The proof uses the Schur one. Use only that one in the paper (D2).
3. **Quantisation is not ħ** (D1). The integer is arithmetic, with no semiclassical limit and no action. The factor m is a covering degree (B2) or a necklace congruence (B5), not a Maslov index. "Quantisation" is fine as a word; "Bohr–Sommerfeld" would mislead.
4. **Unitary evolution vs contraction** (B7). In Lean everything is a contraction on truncations. "Unitary" holds only in the H² limit.
5. **Repulsion** (B9/D3): irrelevant at the degrees that matter.
6. **Symmetry of the ground state** (B2). The physicist's default "the minimiser is symmetric" fails for the relaxation (+0.0006). It is open for the true problem (PB).
7. **Thermodynamic limit.** d → ∞ intuition (Bilu equidistribution) correctly gives the margin 1 − θ^{−1/2} (row 4 of the table in §0). But its rate √(log d/d) is far too slow at d ≈ 40 (EQUI). The limit explains the theorem's shape, not its proof at small d.

---

## What I hand to the rewriters (concrete, in priority order)

1. **R1:** add `logCoeff_first_difference` and `logCoeff_eq_of_lt` to `Schur/LogCoeff`. Prove `coeff_affine` by transfer matrices (A2), with the four-field `Quad` structure; `centre_local` becomes definitional.
2. **R2:** define `firstIndex` as the order of `fser P − 1`. Prove `echo_coeff` and then `lemma_S0` from `IsSchur.coeff_le` without the affine law (A1). Deliver `Reduction/InsideOutside` (`cIn`, `cOut`, `cIn_eq_mul`, `cIn_zero`, Schur-ness) in the first hour, because R4 needs it.
3. **R4:** prove the Smyth row by applying `smyth_core` to (`fser P`, `cOut P`, `cIn P`) (A3). Drop the complex factorisation from the main path; keep Smyth-in-Mathlib-language as a side corollary.
4. **R5 (optional):** add the lower edge x ≥ log θ to `CertRow/Region` (A4).
5. **Owner decision:** a k = 1 certificate stage for d ≥ 32 would remove the Dufresnoy–Pisot citation (A5).
6. **Paper:** the echo paragraph (§0), the phase triangle figure (A4), the four faces of k (B1), the covering equivariance (B2), and the dynamics dictionary (B3), with the "misleads" list as a referee-proof caveat section.

## Exploratory sketches (Explore/) — v1 table; v2 status in §v2.7

| File | Content | Explain md |
|---|---|---|
| `Explore/Transfer.lean` | `Quad`, `layerQuad`, `transfer`; claims `det_transfer`, `act_layerQuad`, `act_mul`, `act_sub_act_zero`, `schur_unfold`, `coeff_affine` | explain/Explore.Transfer.md |
| `Explore/Echo.lean` | log-coefficient recursion as a predicate; claims for the first-difference lemma, the echo bound (S0 from coefficient bounds), Smyth as an echo inequality, the triangle apex | explain/Explore.Echo.md |
| `Explore/Covering.lean` | `expandSeries`; claims for the Schur property, interleaved parameters, f and S under the covering | explain/Explore.Covering.md |
| `Explore/Counts.lean` | Pick-matrix rank and the four-faces claim, stated for truncations | explain/Explore.Counts.md |

None of these has been built. A rewriter who wants to turn a claim into a theorem should build the file first (`LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.Explore.<File>`) and fix syntax; the statements are the content, the syntax is a best effort.

## Honest risks

- A1–A4 are hand proofs. A2's m = 2 check and A3's algebra were done by hand twice. I am confident in all four, but none is machine-checked.
- A5 rests on a float observation (k = 1 works from d ≈ 9) and on the pipeline. Its cost and margin are [C].
- B4's key-cutoff prediction is a scaling argument checked against three data points.
- B8's reversal convention is unchecked.
- The literature attributions (Bruckstein–Kailath, Lind, Everest–Ward, Dold) are recalled from memory, not re-read.
- The Explore Lean files are unbuilt. They may contain syntax errors. They contain no `sorry` and no proofs, so nothing in them claims to be proved.


---

## v2 (13 Dec 2026, about 01:30): corrections and additions after CURIOSITY.md round 1–2

### v2.1 B1 corrected: the invariant behind the index bound is the signature (k, d − k) [P sketch] — CURIOSITY item 1, N9

The curiosity agent is right, and v1 was half wrong. f = c_in/c_out is unimodular on the circle, and its winding number is k − (d − k) = 2k − d. The index bound m ≤ min(k, d − k) is **not** a function of 2k − d. Example: (k, d) = (1, 4) and (2, 6) both have winding −2, but min(k, d − k) is 1 and 2. So "Levinson's theorem for f" cannot prove it. What the proof uses is the pair:
- c_in has k layers, c_out has d − k layers;
- each separately is a winding number (of c_in and of c_out), so two winding numbers, not one.

Packaged as one invariant, the pair is the **inertia (signature)** of the Schur–Cohn / Pick Hermitian form of P: k zeros inside, d − k outside. It changes only when a root crosses the circle, which is the honest homotopy statement. In the generalised (Krein–Langer) Schur algorithm for P*/(εP), the number of negative squares is k. **k = 1 is the Dufresnoy–Pisot setting** (Pontryagin index 1), which explains why that row is classical, and the rows k = 2..5 are "index k".

Corrected sentence for the paper: "The index bound is a signature statement. Two media with k and d − k layers can agree for at most min(k, d − k) steps, because the shorter one ends in a perfect mirror there. The winding number of their quotient, 2k − d, does not see this."

**Fifth face (N10, one sentence).** When m = k, the Clark measure of z·c_in is the (k + 1)-node Szegő quadrature of that of z·c_out (K4-PICK §2). So the index bound says that a (k+1)-node quadrature cannot match more than k moments of a different measure, and the echo identity (A1) is the classical first quadrature error, ∏(1 − γ_j²) × (parameter difference). This face explains the bound to a numerical analyst.

The five faces of k, as a table:

| face | statement for a degree-n Blaschke product | used in |
|---|---|---|
| algebra | degree n | definitions |
| scattering | n Schur layers, the last one a perfect mirror | STRICT index bound (R2's `Reduction/IndexBound`) |
| homotopy | winding number n of the product itself; for the pair (c_in, c_out): the signature (k, d − k) | old T1/T4 proof; paper |
| operator theory | rank of the Pick matrix = dim of the model space | `Explore/Counts.lean` |
| quadrature | (n+1)-node Szegő quadrature exact on n moments | paper sentence (PICK §2) |

### v2.2 B2/B5 corrected: covering = induction, push-forward = base change [P] — CURIOSITY items 2, N1

v1 called the covering z ↦ z^k "Kummer base change". The direction is backwards. In the Witt-vector dictionary of CURIOSITY N1 (f ∈ 1 + zℤ⟦z⟧ = W(ℤ), ghost components S_n):
- **Q ↦ Q(z^k) is induction** (Verschiebung V_k): S_n(Q(z^k)) = k·S_{n/k}(Q) if k | n, else 0. Boyd's family is **induced** from x³ + x² − 1.
- **P ↦ P_m = ∏(w − β^m) is base change / restriction** (Frobenius F_m, β ↦ β^m, like Frobenius over F_q becoming Frobenius^m over F_{q^m}): S_n(P_m) = S_{nm}(P). PICK 3(i) proves B_m(d)/m ≤ B_1(d/m) through this operation.
- **F_k V_k = k**: pushing forward an induced polynomial gives k copies, (Q(z^k))_k = Q^k (Mackey: Res ∘ Ind = sum of conjugates).

Paper sentence (CURIOSITY's, adopted): "The inequality B_m(d)/m ≤ B_1(d/m) is proved by base change; Boyd's family is induced; the pull-back principle asks whether extremals are always induced."

In B5, read "functoriality = Kummer base change Q(α^k) ⊂ Q(α)" as follows: the field inclusion is right, but passing from Q to Q(z^k) is induction in the automorphic sense. Everything else in B5 (the factor m is local information at p | m; the product formula) stands. In Witt language, quantisation is "the first nonzero ghost component of a Witt vector is divisible by its index", and a_m is the first Witt coordinate.

Lean: `Explore/Covering.lean` now states the honest ghost-component form, `claim_skewTrace_expand` (skewTrace of expand = k·skewTrace(n/k) or 0), in place of v1's `claim_quantum_is_covering_degree`. That v1 claim had a ℤ/ℕ type error and was also the wrong shape. Base change is stated on roots: `pushRoots`, `claim_skewPowerSum_pushRoots` (S_n(P_m) = S_{nm}(P)) and `claim_pushRoots_expand` (F_k V_k = k, as `pushRoots k (rts (expand k Q)) = k • rts Q`). The file also states the invariance claims in the clean names: `claim_recipRatio_expand`, `claim_firstIndex_expand`, `claim_kIn_expand`, `claim_logMahler_expand`, `claim_boydIneq_expand`.

### v2.3 N2: induced polynomials are already proved; the open windows contain only primitive P [P] — CURIOSITY item 4

Suppose P = Q(z^q) with q ≥ 2 is admissible, non-reciprocal, a unit, with k(P) ∈ {4, 5}. Then:
- Q is admissible (expand of a reducible polynomial is reducible), non-reciprocal and a unit;
- k(P) = q·k(Q) and house(P)^{d(P)} = house(Q)^{deg Q}.

So k = 4 forces (q, k(Q)) ∈ {(2, 2), (4, 1)}, and k = 5 forces (5, 1). Rows k = 1 and k = 2 are proved for every degree, so Boyd's guess holds for every induced P in the windows k = 4, d = 32–43 and k = 5, d = 32–74, by functoriality. **The open windows contain only primitive P.**

This gives the Langlands analogy a real job. The rotated self-resultant Res(P(z), P(ωz)) ≠ 0 of K4-GAS §2.6 is the **twist test** for primitivity: the roots of P are invariant under rotation by a primitive q-th root of unity iff P is induced from z^q (P(0) ≠ 0 needed). That is the GL_1 shadow of "π is automorphically induced iff π ≅ π ⊗ χ". So GAS's best new input attacks exactly the z ↦ iz symmetry of the fake LP measure: the LP's worst case is nearly induced, while the true remaining P are primitive.

Lean, in two files:
- `Explore/Induced.lean`: I first wrote it as claims only. At 01:03 another agent replaced it with PROVED theorems: `rts_expand`, `kIn_expand`, `logMahler_expand` and `boydIneq_expand_iff` (house^d is invariant under induction, in both directions). I left that version as it is.
- `Explore/Window.lean` (mine, new, builds): it imports Induced. It defines `InducedFrom`, `IsPrimitivePoly`, `rotationRoot`, `TwistInvariant` and `RowsOneTwo θ` (rows k = 1, 2 as a hypothesis). It PROVES `kIn_induced_k4` ((q, k(Q)) ∈ {(2, 2), (4, 1)}) and `kIn_induced_k5` ((5, 1)), from `kIn_expand`; axioms [propext, Classical.choice, Quot.sound]. It states as claims `claim_induced_iff_twistInvariant`, `claim_admissible_of_expand`, `claim_not_reciprocal_of_expand`, `claim_isUnit_of_expand`, `claim_induced_window_proved` and `claim_window_only_primitive`.

What remains for "the windows contain only primitive P" to be a theorem: the three `_of_expand` descent claims (irreducibility, non-reciprocity and unit constant term pass from Q(z^q) to Q). After that, the window theorem is glue between `boydIneq_expand_iff`, `kIn_induced_k4/k5` and the proved rows k = 1, 2.

### v2.4 N6 (a): sign of the γ1γ3 coefficient of C4 — read off; the resonance reading SURVIVES, with a correction [P, by reading]

Source: `lean/GodelMonodromy/BoydF345A/Sch5Defs.lean`, `def C4` (a verbatim copy of schur_poly.py), with S = sinh x and K = cosh x (C2 = −4SKγ1² fixes the convention). The terms of C4 of total degree 2 in (γ1, γ2, γ3) are exactly

  **−16·S·K·γ1·γ3** and **−8·S·K·γ2²**.

There is no γ1², γ3² or γ1γ2 term at degree 2.

- **(a) passes.** Along g3 = −sig·g1 = −sig·t, sig·C4 gains sig·(−16SK)·t·(−sig·t) = +16SK t² > 0. PICK's ridge is g3 = −g1 for sig = + and g3 = +g1 for sig = −, i.e. g3 = −sig·g1. Agreement.
- **Why the symmetry breaking is so small (new, by hand).** The ridge also lowers the perfect-mirror term. At m = k = 4, sig·I_4 = sig·C4 + 8S·(1 − γ1²)(1 − γ2²)(1 − γ3²) (γ4 = sig). To second order along the ridge:

    sig·I_4 ≈ 8S + 16SK t² − 16S t² = 8S + **16 S (cosh x − 1)** t².

  The resonance gain and the transmission loss cancel to leading order; the net coefficient carries the factor cosh x − 1 ≈ x²/2. At the d = 41 top (x ≈ 0.381; S ≈ 0.390; cosh x − 1 ≈ 0.073) this is ≈ 0.457 t² in sig·I_4, i.e. ≈ 0.114 t² per unit of m. That is a positive but weak curvature, which fits a symmetry breaking of only +0.0006 once the outside part V(g) (which also depends on g through the tilt) is added. [P for the expansion; the comparison with +0.0006 is qualitative, since V(g) was not read.]
- **Correction to CURIOSITY's reading of the g2 axis.** The (2,2) term −8SKγ2² enters sig·C4 with the sign of sig, so it is NOT sign-fixed. With the transmission loss, sig·I_4 ≈ 8S − 8S(K + 1)γ2² for sig = + (steep fall-off), but 8S + 8S(K − 1)γ2² for sig = − (a weak rise, half the ridge's rate). So for sig = − the observed fast fall-off along g2 cannot come from the inside part. It must come from V(g) or from the other constraints. Prediction [C]: in PICK's sig = − data, the g2-direction fall-off is carried by the outside term. Checkable by reading the existing logs.
- **(b) for k = 5** (from `def C5`, same file): the degree-2 terms of C5 are −20SK·γ1γ4 and −20SK·γ2γ3 (read off: `(-20) * S^1 * K^1 * γ1^1 * γ4^1` and `(-20) * S^1 * K^1 * γ2^1 * γ3^1`), and there is no square term. This supports CURIOSITY's prediction (b): the k = 5 ridges lie in the (g1, g4) and (g2, g3) planes, with the same cosh x − 1 cancellation (net 20S(K − 1) per plane, the slope factor being 2·5·S·∏(1 − γ_j²)).

### v2.5 A4 figure: both cut lines [P] — CURIOSITY item 5

Draw two horizontal cuts in the (κ, x) triangle:
- **Lemma S0** at x = asinh(1/4) ≈ 0.2475, which needs only the echo bound (A1);
- **Smyth** at x = log θ ≈ 0.2812.

Lemma S0's line meets the house line x = L_B(1 − κ) at κ = 1 − asinh(1/4)/L_B ≈ 0.413, beyond 1/3. Smyth's line meets it exactly at κ = 1/3, Boyd's apex. The strip between the two lines is what Smyth adds over one-layer Schur analysis: 3 % in M, and exactly the difference between "a triangle closing beyond 1/3" and "a triangle closing at Boyd's family". Explore/Echo.lean has `phaseTriangle` and the apex claims. A second triangle with the S0 line is left to the figure.

### v2.6 N11: the search's Toeplitz positivity IS the Schur property (Cayley transform) [P-standard] — new Explore module

For a real sequence c with c_0 > 0, put F = c_0 + 2Σ_{n≥1} c_n z^n (`carathSeries`) and g = (F − c_0)/(z(F + c_0)) (`cayleySchur`), so that F = c_0(1 + zg)/(1 − zg). Classical (Carathéodory–Toeplitz–Schur): **the Toeplitz forms of c are all positive semidefinite iff g is a Schur function.** For the search, c_n = Re Σ_r w_r^n over the candidate roots scaled into the disc. R1's `toeplitz_psd` gives the left side, so the search's pruning test is "the Cayley transform of the power-sum series is Schur".

This makes the architect's slogan "one Schur chapter, used three times" literal:
- **Smyth** (row 4): `IsSchur` of c_in, c_out;
- **certificate rows** (row 6): `IsSchur` of c_in, c_out, plus the echo identity;
- **search** (row 3): `IsSchur` of the Cayley transform of the root power sums.

In each case the integers (coefficients of f, or integer power sums) must fit inside the Schur ball.

Lean: `Explore/Cayley.lean` (builds). It states `claim_toeplitzPSD_iff_isSchur_cayley` and `claim_carath_eq_cayley`, and PROVES two small theorems:
- `toeplitzPSD_powerSumRe`, from R1's `toeplitz_psd`;
- `isSchur_cayley_of_points`, which says: given the claim, the Cayley transform of the power sums of any points in the closed disc is Schur. Axioms [propext, Classical.choice, Quot.sound].

What it predicts: the search's per-node test could be rephrased as a Schur-parameter test. A prefix is pruned iff some Schur parameter of the Cayley transform leaves [−1, 1]. That is the Dufresnoy–Pisot / Chamfy tree, in the setting where degree enters only through the radius. So the search is already a DP-type tree (CURIOSITY R2.5), and N9's "index-k DP tree" is its natural extension [C]. It does not shorten the STRICT search, whose integer-vector test is cheaper than computing parameters.

### v2.7 Exploratory sketches: status after v2

| File | Owner | Builds | Proved theorems | Claims |
|---|---|---|---|---|
| `Explore/Transfer.lean` | insight v1, adapted by R1 | R1's responsibility (TransferLink proves several claims) | none in this file | det, act, unfold, affine |
| `Explore/Echo.lean` | insight | yes | none | first difference, quantisation, echo bound, Smyth as echo, phase triangle |
| `Explore/Covering.lean` | insight | yes (fixed) | none | Verschiebung/Frobenius forms (v2.2) |
| `Explore/Counts.lean` | insight | yes | none | Pick rank = layers; index bound by rank |
| `Explore/Induced.lean` | written by insight, replaced at 01:03 by another agent | yes | `rts_expand`, `kIn_expand`, `logMahler_expand`, `boydIneq_expand_iff` | none |
| `Explore/Window.lean` | insight (new) | yes | `kIn_induced_k4`, `kIn_induced_k5` | N2 descent, twist test, window (v2.3) |
| `Explore/Cayley.lean` | insight (new) | yes | `toeplitzPSD_powerSumRe`, `isSchur_cayley_of_points` | N11 (v2.6) |

Open coordination point (CURIOSITY R2.6 item 1): Explore's `transmission` duplicates R1's `schurRadius` (`transmission_eq_schurRadius` is `rfl` in TransferLink). Explore's `centreSeries` is now also a name in `BoydClean` (Schur/Affine). Merging means editing Transfer.lean and TransferLink.lean together. R1 already owns TransferLink, so I leave the merge to R1 and do not touch Transfer.lean.

Build method: `LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydClean.Explore.<File>`, one module at a time, after checking free memory (14.5 GB free at 01:10). Each module took under 10 s once its dependencies were built.


### v2.8 N13 answered from the logs, and the ridge figure (curiosity round 3) [N read from logs + P]

**Question (CURIOSITY N13).** Is the PB-breaking ridge an OUTSIDE phenomenon, with V's ridge curvature stiffer at x = top than at 0.96 top?

**Sources read** (no run): k4pick_ridge_41.log, k4pick_cpl_41p.log (x = top = 0.3807), k4pick_cpl_41_096.log (x = 0.96 top = 0.3654), k4pick_rand_b.log (Nelder–Mead optima), K4-PICK.md table, and the definition in k4pick_cpl.py: **V(g) = (σ·I_4(g) + LP_out(g))/4**, where the LP part is the coupled outside bound. So V contains the inside part, and the outside part is V − σI_4/4. I subtracted the inside part from the v2.4 expansion. To second order in g:

  σ·I_4/4 − 2 sinh x = −σ·4SK·γ1γ3 − σ·2SK·γ2² − 2S(γ1² + γ2² + γ3²),  S = sinh x, K = cosh x.

Numerical values: top S ≈ 0.3899, K ≈ 1.0733; 0.96 top S ≈ 0.3736, K ≈ 1.0675.

**Result 1: at all four logged optima, the inside part alone accounts for the excess.**

| x, σ | optimum g (logged) | inside part (hand) | logged max V − V(0) | outside part (difference) |
|---|---|---|---|---|
| top, + | (−0.034, 0.003, 0.036) | +0.00012 | +0.00014 | +0.00002 |
| top, − | (−0.042, −0.016, −0.042) | +0.00022 | +0.00022 | ≈ 0 |
| 0.96 top, + | (0.054, 0.003, −0.058) | +0.00029 | +0.00033 | +0.00004 |
| 0.96 top, − | (0.077, 0.017, 0.084) | +0.00068 | +0.00059 | −0.00009 |

So the breaking is driven by the INSIDE resonance surplus 4S(cosh x − 1)t² per unit of m (v2.4). The outside contribution at the optimum is within ±0.0001, the size of the grid and NM error.

**Result 2: along the ridge the outside part is flat, then a wall.** k4pick_ridge_41.log (0.96 top, σ = +, g = (t, 0, −t)) gives:

| t | inside (hand) | logged V − V(0) | outside |
|---|---|---|---|
| 0.02 | +0.00004 | +0.00004 | ≈ 0 |
| 0.04 | +0.00016 | +0.00017 | ≈ 0 |
| 0.06 | +0.00036 | +0.00001 | −0.0004 |
| 0.08 | +0.00065 | −0.00637 | −0.0070 |
| 0.12 | | −0.0573 | wall |

There is no quadratic stiffness to compare. The outside does nothing until t ≈ 0.05, then falls like a cliff, which is the edge of feasibility of the outer measure. The optimum sits where the rising inside parabola meets that wall: excess ≈ 4S(cosh x − 1)·t*².

**Result 3: what is "stiffer at the top" is the wall, not the curvature.** There is no ridge scan at x = top in the logs, so this comes from the optima, the axes and the feasibility counts:
- The optima move in from t* ≈ 0.055–0.08 (0.96 top) to t* ≈ 0.035–0.042 (top).
- The random scans find 13–18 of 75 sampled g infeasible at the top, against 1–3 at 0.96 top.
- The outside part on the γ1 axis at t = 0.05 (axis logs minus the inside −2S t²) is −0.0056 at the top against −0.0003 at 0.96 top. On the γ3 axis it is −0.0002 and −0.0001. On the γ2 axis it is −0.011 and −0.009.

So the outside does stiffen at the top, strongly along γ1, and its feasibility wall comes closer.

**Verdict on N13.** Half right. The excess is set by an outside effect: where the wall cuts the ridge, and the wall comes closer at the top. This fits CURIOSITY's mechanism ([C]): at the top all outer roots sit on one circle, with no radial freedom. But the force that breaks the symmetry is the inside second-order resonance, 4 sinh x (cosh x − 1) t² per unit of m. N13's specific prediction, "the second derivative of V along the ridge is more negative at the top by (difference of excesses)/t²", is not supported: the outside second derivative along the ridge is ≈ 0 at 0.96 top, and nothing in the logs measures it at the top.

**Consequences.**
- Corrected prediction [C]: max V − V(0) ≈ 4 sinh x (cosh x − 1)·t*(x)², where t*(x) is the distance from g = 0 to the outside feasibility wall along the ridge. It grows below the top because the wall recedes. The logged numbers fit this within 0.0001.
- For the coupled k = 4/5 covers, refine g-boxes along the ridge near the wall, at x slightly below the top. This is CURIOSITY's advice with a sharper location.
- For k = 5 the same formula with 20 sinh x (cosh x − 1)/5 per unit of m in the (g1, g4) and (g2, g3) planes (v2.4(b)) predicts ridge excesses of the same order [C].
- The breaking is small because cosh x − 1 ≈ x²/2 ≈ 0.07 at the top, and the wall keeps t* below ≈ 0.08. A real integer polynomial needs |γ_j| = O(t*) to use it.

**Figure.** `explain/INSIGHT-ridge-parabolas.svg`:
- left: the resonance gain 16 sinh x cosh x·t² and the transmission loss 16 sinh x·t² along the ridge (x = top, d = 41), two parabolas that almost coincide;
- right: their difference 16 sinh x (cosh x − 1)·t² at the top and at 0.96 top, with the four logged optima (4 × excess) in red. They lie on the inside curves.

It is hand-written SVG. The only computation behind it is evaluating these parabolas for plotting; no new data was produced.

Risks: the inside formula is second order only. By hand, the higher-order terms of C4 and of the transmission product are below about 2e-5 at three of the optima, and about 1e-4 at the 0.96 top, σ = − optimum (|γ| ≈ 0.08). So that row's outside value −0.00009 is not significant; V's normalisation was read from k4pick_cpl.py line 56; the logged optima are Nelder–Mead lower bounds [N].

### v2.9 Build re-check after R1's renames (13 Dec, about 02:15)

R1 renamed `logCoeff` to `logDerivCoeff` (file `Schur/LogDerivCoeff`). The ℤ/ℕ mismatch R1 reported was in v1 of Covering.lean (the old `claim_quantum_is_covering_degree`), which v2 replaced at 01:01. The current Covering.lean imports only `Arith.LogSeries`, `Arith.RootSums` and `Schur.Algorithm`, and does not name `logCoeff`.

I rebuilt each file alone (LEAN_NUM_THREADS=1, 12.6 GB free) against the renamed tree: Covering, Echo, Counts, Cayley, Induced and Window. All build, with no `sorry` and no comments.

In this file, read `logCoeff` (A1, A2 and the v1 Lean statements) as R1's `logDerivCoeff`; the mathematics is unchanged. Echo.lean uses its own predicate `IsLogCoeffOf`, so it is unaffected by the rename.

### v2.10 The ridge wall t*(x): what the logs can and cannot say (curiosity round 4) [N read from logs; no runs]

**Question.** The wall t* is about 0.035–0.042 at x = top and 0.055–0.08 at 0.96 top, a ratio of about 1.7 where naive slack scaling gives 1.17. Fit t*(x) against L0 − x and against the key slacks, and say which constraint makes the wall.

**What the logs contain.** Feasibility as a function of t is sampled only coarsely:
- axis scans at t ∈ {0.05, 0.1, 0.2} for d = 41, at top and 0.96 top, σ = + only (k4pick_cpl_41p.log, k4pick_cpl_41_096.log);
- one ridge scan at 0.96 top, σ = +, t = 0.02–0.12 (k4pick_ridge_41.log);
- random scans at G = 0.1 with infeasible counts and Nelder–Mead optima for d = 41 and d = 32, at top and 0.96 top (k4pick_rand_b.log).

The logs print the tilt multipliers μ (O_1, O_2, O_3) at the ridge optima, but **no key slacks** (no Res(P, Φ_q) slack is printed). So the requested fit against key slacks cannot be done from logs. What follows is what can.

What "infeasible" means (read from k4pick_cpl.py): V is computed in certificate (dual) form, and `−inf` is LP status 3, "dual unbounded". That is, no outer measure with the required lower moments O_n = −I_n(g), n < 4, satisfies the key constraints. The wall is a primal-infeasibility (or near-infeasibility) edge.

**Finding 1: the wall is a first-moment (O_1) wall.**
- At x = top, the γ1 axis is the stiff one. Outside part at γ1 = 0.05 is −0.0056 (v2.8), and γ1 = 0.1 is infeasible. The γ3 axis is soft (−0.0002 at 0.05, feasible at 0.1). The γ2 axis is stiff but feasible at 0.1.
- At 0.96 top all three axes are feasible at 0.1, and the γ1 axis is soft (−0.0003 at 0.05).
- At the ridge optima the printed tilt multipliers are μ ≈ (∓0.066, −0.007, ±0.001) and (0.078, −0.018, 0.001). The O_1 constraint carries 5–60 times the dual weight of O_2 and O_3.

So the binding constraint is O_1 = −I_1(g) ≈ −2 sinh x·γ1: shifting the first Fourier moment of the outer roots. With all outer roots on the circle |z| = e^τ at the top, a first-moment shift means moving roots toward angle 0 or π, where the q = 1, 2 cyclotomic keys sit. INSIGHT-B §2 names those as the heaviest keys for σ = +. This last step is [C]: it is the natural reading, but the logs do not print which key is tight.

**Finding 2: t* follows x/top, not L0 − x and not d.** Matched points from k4pick_rand_b.log (t* = |γ1| at the NM optimum):

| d | x/top | x | L0 − x | free outer roots (top − x)·d/L0 | σ | t* |
|---|---|---|---|---|---|---|
| 41 | 1 | 0.3807 | 0.0411 | 0 | + | 0.034 |
| 41 | 1 | 0.3807 | 0.0411 | 0 | − | 0.042 |
| 32 | 1 | 0.3691 | 0.0527 | 0 | − | 0.043 |
| 41 | 0.96 | 0.3654 | 0.0564 | 1.47 | + | 0.054 |
| 41 | 0.96 | 0.3654 | 0.0564 | 1.47 | − | 0.077 |
| 32 | 0.96 | 0.3543 | 0.0675 | 1.12 | + | 0.061 |

- **Against L0 − x: rejected.** Going from d = 41 to d = 32 at the same x/top raises L0 − x by 20–28 %, but t* changes by only +2 % (σ −, top) and +13 % (σ +, 0.96 top). Going from top to 0.96 top at fixed d = 41 raises L0 − x by 37 % and t* by 59 % (σ +) and 83 % (σ −). No power law in L0 − x fits both directions: the d-direction needs exponent ≈ 0.1–0.7, the x-direction ≈ 1.5–1.9.
- **Against the mass slack top − x (number of free outer roots): rejected as the sole variable.** t* is far from 0 at zero slack. And d = 32 at 0.96 top has fewer free roots (1.12) than d = 41 (1.47), yet the larger t*.
- **Against x/top: consistent with every row.** Within a sign, t* agrees across d = 41 and 32 to within the NM noise (+2 % at the top, +13 % at 0.96 top). The infeasible counts at G = 0.1 show the same grouping: 13–18 of 75 at x = top (both d), 1–3 of 75 or 125 at 0.96 top (both d).
- A two-point fit of the form t* = t0(σ)·(1 + c·(1 − x/top)) gives t0 ≈ 0.034 (σ +) and 0.042 (σ −), with c ≈ 15 (σ +) and 21 (σ −). Two points per sign determine two parameters, so this is a description, not a test [N].

**Why naive slack scaling gives 1.17 and the data give 1.7 [C, mechanism].**
- Any model in which the wall is proportional to a slack that vanishes at the top (top − x), or that grows only mildly (L0 − x, ratio 1.37; its square root 1.17), cannot produce a nonzero t* at the top together with a steep rise just below it.
- The data say two things:
  - there is a residual angular freedom at the top (t0 > 0: the outer roots on one circle can still rearrange their angles to absorb a small first-moment shift);
  - releasing a few percent of x below the top opens a radial degree of freedom. Some outer mass leaves the outer circle, and the LP can place it where it pays for the q = 1, 2 key deficits. That freedom is worth much more per unit than the angular one (c ≈ 15–21 per unit of 1 − x/top).
- This is CURIOSITY N13's "radial freedom" mechanism, now located in the first moment and in the q = 1, 2 keys. Also [C]: radial freedom is measured by x/top rather than by the number of free roots, presumably because the LP's outer measure is continuous (mass per root τ = L0/d also scales with d, so the d-dependence cancels to first order).

**Prediction [C, checkable from a run that prints duals].** At the ridge optimum, the tight key constraints are q = 1 and/or q = 2 (σ = +), and their dual weights jump between x = top and 0.96 top. A single LP solve per point with the key duals printed would confirm or kill this. I ran nothing.

**Consequence for the covers.** Box refinement along the ridge should be placed by x/top, not by degree: near t ≈ 0.035–0.045 at x = top and t ≈ 0.055–0.08 at 0.96 top, for d = 32–41 alike. Since the excess is ≈ 4 sinh x (cosh x − 1)·t*² (v2.8), the largest PB excess sits just below the top, roughly where the k = 5 binding x lies (0.93–0.97 top).


### v2.11 Explore/Inertia.lean: the Schur–Cohn inertia theorem (CURIOSITY R5.3, N9) [builds; P conditional on two named claims]

File: `lean/GodelMonodromy/BoydClean/Explore/Inertia.lean` (332 lines). It builds alone with LEAN_NUM_THREADS=1, has no comments and no `sorry`, and its theorems' axioms are [propext, Classical.choice, Quot.sound]. Explanation: `explain/Explore.Inertia.md`.

- **Correction to the requested statement.** "#roots outside = #{j : |γ_j| > 1}" is false. Counterexample: (z − 2)(z − 3) has γ = (6, −5/7), i.e. one parameter above 1 but two roots outside. The correct Schur–Cohn–Jury form, proved here conditionally, is #inside = #{j : ∏_{i≤j}(1 − γ_i²) > 0} and #outside = #{j : ∏_{i≤j}(1 − γ_i²) < 0}. #{|γ_j| > 1} counts the sign changes, i.e. how often the medium is reflected.
- **Proved.**
  - The algebraic swap: γ(u*) = 1/γ(u), and step(u) = −γ·step(u*). So a |γ| > 1 step is a |γ| < 1 step on the reversed polynomial.
  - The full inertia theorem from ONE analytic claim (`RoucheStep`, the |γ| < 1 step) plus one elementary claim (`ReverseSwapsCounts`).
  - Unconditional link theorems to R1's endpoint results: the signature (n, 0) case, "all roots inside ⟺ all partial products positive", the n-layer count, and the outer-radius confinement in chain form.
- **Corollaries, honest status.**
  - The n-layer count and the all-in confinement are proved.
  - Counted confinement (`claim_annulus_count`) and the index bound (`claim_index_bound_from_inertia`) are conditional. The index bound also needs R1's bridge between the series Schur algorithm and the polynomial chain.
  - The search's Toeplitz test is **not** a corollary: Cayley concerns a different function. CURIOSITY's list overstated this.
- **Prediction.** Counted confinement at two radii is exactly the two-annulus input that the k = 4 m = 3 staircase needs (OPUC §3(b)). Inertia turns that into one theorem plus finite chains.
- **Promotion path.** First `ReverseSwapsCounts` (a multiset identity, mostly present in Basic/Reverse). Then `RoucheStep`, which needs a zero-count (argument principle) result not in Mathlib today.


### v2.12 Curiosity round 6: the Krein wording, and the sharp mass gap (Explore/MassGap.lean) [P for q = 3, standard facts for the table]

**1. The Krein reading, reworded.** Wherever this file says "negative squares" or "|γ| > 1" (§v2.1, §v2.11), read the following. A root outside the disc corresponds to a step j at which the **cumulative transmission ∏_{i≤j}(1 − γ_i²) is negative**: a negative-norm layer in Krein language. The parameters with |γ_j| > 1 do not count outside roots. They mark where the cumulative transmission **changes sign**. Example: (z − 2)(z − 3) has γ = (6, −5/7), one sign change, and two negative-norm layers, hence two roots outside. Explore/Inertia proves this bookkeeping (conditional on the Rouché step).

**2. The mass gap (CURIOSITY R6.3).** R3's Explore/GroundState proves that the cyclotomic "charge energy" Σ_β log|F(β)| = log|Res(P, F)| of an integer polynomial is 0 or at least log 2. The sharp gap for F = Φ_q is log n_q, where n_q is the least norm greater than 1 in ℤ[ζ_q].
- **New file `Explore/MassGap.lean` (builds; no comments, no `sorry`; axioms [propext, Classical.choice, Quot.sound]).** It proves the sharp case q = 3 completely: P(ω) = a + bω with a, b integers; |Res(P, Φ_3)| = a² − ab + b², via ∏_β Φ_3(β) = |P(ω)|²; a² − ab + b² ≠ 2; hence **E_3 = 0 or E_3 ≥ log 3** (`cyclotomic_three_energy_gap`, `minNormAboveOne_three`).
- The full table q ≤ 12 is one claim (`claim_minNormAboveOne_table`). It needs prime decomposition in cyclotomic fields, which is not feasible in an Explore module. The values n_q = 2, 2, 3, 2, 5, 3, 7, 2, 3, 5, 11, 4 for q = 1..12 are in `explain/Explore.MassGap.md`, with the reason for each entry. Rule: n_q = p for q = p^a (by 1 − ζ_q); n_q = q for q prime; for q with two prime factors, the least p^f over p | q (q = 12 gives 4).
- That md also lists the windows τ·log n_q at d = 41 (0.007 to 0.025), so readers can run N5's check against the fB_active slacks.
- Paper sentence, adopted: "Integrality gives each cyclotomic test a mass gap; the extremal fake configuration is a ground state of every test it feels, so the gap is invisible to it."


### v2.13 Inertia, promotion step 1: ReverseSwapsCounts proved; one analytic equation left [builds]

- **Proved in `Explore/Inertia.lean`** (now 455 lines; builds; no comments, no `sorry`; checked axioms [propext, Classical.choice, Quot.sound]):
  - `complexRoots_reverse` (the roots of u* are the inverses, with multiplicity) and `reverseSwapsCounts`;
  - `schurCohnStep_ne_zero` and `noRootOnCircle_schurCohnStep`;
  - `roucheStep_of_roucheCount`;
  - **`inertiaStatement_of_roucheCount`: the full Schur–Cohn inertia theorem follows from the single equation `RoucheCount`**, insideCount(step u) + 1 = insideCount u when |γ| < 1. That equation is Rouché's theorem on the circle.
- **Bonus: `insideCount_eq_of_factor`.** If u = p·q, where p passes the Schur–Cohn disc test and q* also passes it, then insideCount u = deg p. This counts roots by a certified factorisation, with no Rouché. It is enough for exact-data uses of counted confinement.
- **Assessment of RoucheCount vs Mathlib.** Mathlib has no Rouché theorem, no argument principle, no loop winding number in ℂ*, and no continuity of roots. But Mathlib's Jensen formula plus the annulus Cauchy theorem give a direct route for polynomials. Comparing circle averages of log|·| on two radii around the circle counts the roots inside, and the quotient 1 − γu*/u contributes nothing (Re of an analytic logarithm on a thin annulus). Estimate: 300–450 lines, medium risk (API churn around `circleAverage` and divisors). No new mathematics. Details and a four-step plan are in `explain/Explore.Inertia.md`. Recommended as one agent's self-contained task (`Explore/RoucheJensen.lean`); if it lands, inertia becomes unconditional.
