# MATH-FACTS — source sheet for the board frame "Math record"

> Compiled 2026-12-08 (read-only pass). Times are file modification times in Vilnius time (Git Bash `ls -l`).
> Status words: proved here · checked in Lean (file) · computed only · cited (source) · restatement of prior work · conjecture · refuted · open · unclear. No status was upgraded; each one is the label the file itself uses.

## 0. Files and times

| file | modified | one-line verdict |
|---|---|---|
| explore/MANDELBROT-LIAR.md | 16:52 | The doubled liar's revision is the real quadratic family; fully checked in Lean, but the mathematics is classical (2/10 dynamicist, 3/10 logician). |
| explore/LEHMER-PARADOX.md | 16:54 | "Every affine paradox hides a liar and has no odd cycles" (half Lean). The Lehmer side is a relabelling of toral dynamics plus a cute 13-occurrence system. |
| explore/DIMITROV-CONSTANT.md | 17:35 | The kill test did not kill target 2: a two-length hedgehog bound (Conj A) would raise Dimitrov's (log 2)/4 = 0.1733 to 0.2228. Unproved. |
| explore/DIMITROV-CONSTANT-CHECK.md | 17:56 | Independent check: derivation right, Conj A survives an exact search (n ≤ 6), still unproved. Its result placeholders (`__WORST__`, `__TABLE__`, `__RUNTIME__`) are still unfilled. |
| explore/TWO-LENGTH-PROOF.md | 18:15 | Stuck. Conj A proved only for special families; dissymmetrization provably cannot reach configurations near the extremal one. |
| explore/SN-ATTEMPT-PRELIM.md | 18:24 | Stuck on (S_n) for n ≥ 2, but three new proved items, incl. all n-fold symmetric configurations. Says it is superseded by SN-ATTEMPT.md, which **does not exist yet**. |
| explore/WEYL-FEASIBILITY.md | 17:07 | Don't commit weeks: the hard step is already public (AIOvernight), news value gone; at most a days-long glue job for a leaderboard entry. |
| dimitrov/STATUS.md | 16:51 | The lean-eval `dimitrov` problem already has an accepted solution (2026-09-19); not a "first", drop as a headline. |
| review/REVIEW-1-response.md | 16:39 | Fixed 21, already fixed in P1 2, rejected 0 (F5 pt 3 and F10 partly rejected). |
| math/CORE.md, math/O4.md | 16:38 | Not modified after 16:38, so nothing changed after that point. |
| FINDINGS.md | 18:15 | 264 rows (F001–F264). |

**FINDINGS ratings (S = surprise, I = importance; log scales).**
- Highest overall: F130, S3 I5 (external: Alpöge's Lean proof of RH/GRH); then F131, S2 I3 (external: "Mathpocalypse").
- Highest own (non-external) rows: F227, S1 I2 (observed: 41 of 50 AnnalsChallenge statements have accepted proofs); F159, F160, F201, S1 I1. Every other own row is S0 with I ≤ 2.
- The latest rows (F262–F264, two-length attempt) are all S0 I0.

## 1. Numbered results, file by file

### explore/MANDELBROT-LIAR.md (16:52)
Verdict: the liar written twice in product semantics falls into the Mandelbrot period-2 bulb. True and machine-checked, but classical; the effect comes from dropping contraction, by choice.
- Theorem A(1) `even_converge`: even revision stages of f_p(x) = 1 − p x² converge monotonically, p, x₀ ∈ [0,1]. Checked in Lean (ProductLiar.lean).
- Theorem A(2) `below_threshold`: for p ≤ 3/4 every revision sequence converges to the unique consistent value. Checked in Lean (ProductLiar.lean).
- Theorem A(3) `above_threshold`: for 3/4 < p ≤ 1 it converges to a 2-cycle, never the fixed point. Checked in Lean (ProductLiar.lean).
- Theorem A(4) `classical_liar_low/high`: at p = 1 the limit is the Boolean 0,1 oscillation, split at 1/φ. Checked in Lean (ProductLiar.lean).
- `conj`, `boolean_cycle`: x ↦ 1 − p x² is conjugate to z² + c, c = −p; the 0→1→0 cycle exists. Checked in Lean (ProductLiar.lean).
- Proposition B: n-fold liar x = 1 − p xⁿ has monodromy Sₙ; all branch points outside [0,1]. Proved here.
- Proposition C: Boolean revision cycles have integer multipliers: superattracting, neutral or repelling, never mildly attracting. Proved here (Margulis–Russo reading cited).
- Curio E: xⁿ + x − 1 has Galois group Sₙ (or S_{n−2} cofactor when n ≡ 5 mod 6). Computed only (Dedekind certificate, 2 ≤ n ≤ 20; general n cited, Osada).
- Proposition D(1–3): s₁ = 0 and s₀ ≤ 1 gives an in-range branch point; s₁ ≥ 1 gives none. Proved here.
- "Iff" version of Prop D: true for k ≤ 4 occurrences, fails at k = 5 (x₁ ∨ x₂ ∨ Maj). Refuted (counterexample proved here; k ≤ 4 computed only).
- p = 0.75 "chaos" entry of EXPLORE-1: actually slow convergence to 2/3. Refuted (old claim); Thm A covers it.
- Overall novelty: all mathematics restatement of prior work (quadratic family, Moore–Shannon, von Neumann); only the "dictionary" possibly new.

### explore/LEHMER-PARADOX.md (16:54)
Verdict: one clean statement about paradoxes (hidden liar, no odd cycles); the Lehmer side is relabelled toral dynamics.
- Theorem A (3)⇒(2)⇒(1) `no_odd_period`, `no_static`: an invariant integer vector with y·c = ½ forbids odd cycles and static valuations. Checked in Lean (LehmerParadox.lean).
- Theorem A (1)⇒(3): every affine paradox has such a vector (a hidden rotation liar λ_y). Restatement of prior work (CORE Thm 2.4, proved there).
- Theorem A, S_mon derives λ_y ⊣⊢ ρT⌜λ_y⌝: the hidden liar is syntactically a liar. Proved here.
- Theorem A, existence of even cycles: every such paradox has a periodic valuation, necessarily of even period. Proved here.
- Theorem A, sharpness: with classical ∧ a paradox can have only a 3-cycle. Proved here.
- Corollary: a paradox's revision always has an eigenvalue-1 direction, so it is never hyperbolic. Proved here.
- Proposition 1.1 (realisability): every integer matrix K and c ∈ {0,½}ⁿ is a sentence system's revision map. Proved here.
- D1: number of static valuations = |P(1)| when P(1) ≠ 0, for every c. Proved here (plus computed check).
- D2: |det(I − Kᵖ)| counts period-dividing-p valuations, not cycles (correction to EXPLORE-1). Proved here.
- D3: revision entropy = log M(P) (Sinai, Yuzvinskii, Bowen). Cited (Lind–Schmidt 2018; Bowen/Walters from memory).
- D3′: periodic counts grow at the entropy rate, Salem case included. Cited (Lind 1982, from memory) + computed.
- D4: zero entropy ⇔ P cyclotomic. Cited (Kronecker 1857).
- D4′: "tame = root-of-unity" too strong; zero entropy ≠ eventually periodic. Proved here (counterexample).
- D5: Lehmer's conjecture ⇔ affine self-reference has an entropy gap. Restatement of prior work (Lind; "chaos is quantised").
- Theorem B (13 occurrences): minimal 10-sentence system with charpoly L uses exactly 13 T-occurrences. Proved here (lower bound by hand; upper bound found by search).
- Theorem B identity `lehmer_identity`: L(z) = (z+1)(z³−1)(z⁶−1) − z⁵. Checked in Lean (LehmerParadox.lean).
- Charpoly of that system equals L. Computed only (exact BigInt) + proved by hand here; not in Lean (attempt failed).
- E₁₀ tree: sentences on T(2,3,n−3) tame up to 9, Lehmer entropy at 10. Computed only + cited (McMullen 2002, from memory).
- Paradoxical version with P = (z−1)L needs 14 occurrences in all searches. Computed only.
- Open: prior art for Theorem A in revision theory (Rivello, Gupta–Belnap) not checked. Open.

### explore/DIMITROV-CONSTANT.md (17:35)
Verdict: Dimitrov's (log 2)/4 comes from a Dubinin bound that ignores the shorter spikes; a two-length bound would give +29%, a multi-length one more. Nothing here is a theorem.
- Verdict 1: the method as written gives exactly (log 2)/4; loss is Dubinin's max-length bound. Proved here (from the paper).
- Verdict 2: (log 2)/4 binds only for reciprocal α with unit-circle conjugates. Proved here + cited (Smyth, Dubickas, Dimitrov Thm 6, Pritsker).
- Conjecture A: n spikes ≤ a, n ≤ b give d(K) ≤ ((aⁿ + bⁿ)/4)^{1/n}. Conjecture (exact for the alternating star; computed for n = 2, 3, 4).
- Consequence of A: c = ½ log((√17 − 1)/2) ≈ 0.2228, and this is the ceiling of the uniform argument. Proved here, given Conj A.
- Conjecture B (multi-length, k-fold symmetric extremal): reciprocal c ≈ 0.4457, general 0.3096. Conjecture (κ-table computed only).
- Falsification scan: no reciprocal polynomial below 0.4457 (min 1.184); non-reciprocal min 0.42180 = Boyd's value. Computed only.
- p = 3 variant gives only c ≈ 0.107: worse. Proved here.
- WLOG α is a unit, so Robinson's criterion is available; Pritsker's weighting does not obviously help. Proved here (observation) + speculation.
- Literature: no improvement of (log 2)/4 found since 2019/2021. Cited (search 2026-12-08).

### explore/DIMITROV-CONSTANT-CHECK.md (17:56)
Verdict: Conjecture A survives every test, still unproved; the constant follows from it with no other gap.
- (1) The (log 2)/4 chain matches the paper step by step. Cited (Dimitrov v1) + proved here.
- (2) Conj A: no counterexample, n = 1…6, six length ratios, all cyclic orders (n ≤ 4), exact conformal-map method (~10⁻¹²). Computed only. Worst ratio left as placeholder `__WORST__`: unclear.
- (3) Arithmetic: t² + t < 4 ⇒ c = 0.2228404 (file's "0.22286" a 5th-digit slip); +28.6%. Proved here.
- (3) No other gap: overlaps, reducible P₂ (induction to α²), P₄ square cases all fine. Proved here.
- (3) Reciprocal bonus: A ⇒ c ≥ 0.4457 > Pritsker 0.4407 for reciprocal α without circle roots. Proved here, given Conj A.
- (4) Proof needs a genuine two-length Dubinin inequality; clustered orders block sector arguments. Speculation/opinion.
- (4) Lean: the public proof never defines capacity; a two-length version needs a new explicit containment. Cited (mlgraham repo, read on web) + speculation.
- Not rechecked: Conjecture B, κ-table, falsification scan, Pritsker weighting. Unclear.

### explore/TWO-LENGTH-PROOF.md (18:15)
Verdict: stuck; Conjecture A proved only on thin families, and no improvement of Dimitrov's constant is proved.
- Lemma 1.1 (contraction): 1-Lipschitz images do not increase transfinite diameter. Proved here (standard).
- Lemma 1.2 (polarization): polarizing a hedgehog in a line does not increase capacity. Proved here (standard, Dubinin/Solynin).
- Lemma 1.3 (Dubinin's dissymmetrization): d(Dis E) ≤ d(E) for Φ-symmetric E. Proved here in needed form; cited (Dubinin 1985 Thm 1; survey Thm 1.10).
- Lemma 1.4 (exterior map): Conj A ⇔ circle inequality (S_n). Proved here / cited (Schwarz–Christoffel for stars).
- Theorem 1 (n = 1): d([0,a] ∪ [0, b e^{iα}]) ≤ (a + b)/4, any angle. Proved here.
- Theorem 2: the alternating regular star attains ((aⁿ + bⁿ)/4)^{1/n} exactly. Proved here.
- Lemma 4.1 (profile of a dissymmetrization): profile g is ±1-sloped, crosses levels 2n times, locates rays. Proved here.
- Theorem 4: any configuration admitting a "profile path" satisfies Conj A. Proved here.
- Theorem 3: directions on a regular 2n-gon, any long/short assignment, satisfy Conj A. Proved here.
- Example (aabb, gaps 60°,110°,100°,90°) satisfies A; open family of aabb configurations. Proved here (example); family unclear (sketch with gap).
- Conjecture (§4): "all long–short distances ≥ π/n" suffices for a profile. Conjecture.
- Theorem 5 (obstruction): dissymmetrization of K_alt only reaches configs with long–short distances ≥ π/n. Proved here.
- §6: axis polarizations reach only alternating and fully clustered assignments (n = 2…7). Proved here (by exhaustive script).
- §6: no polarization chain reaches near-extremal configurations. Unclear (sketch with gap).
- Near-alternating perturbations (n = 2, 5°, 15°) stay below the bound. Computed only.
- (S_n) circle inequality, sliding dissymmetrization, second variation (§7). Open.

### explore/SN-ATTEMPT-PRELIM.md (18:24)
Verdict: stuck on (S_n) for n ≥ 2; gap pinned to the non-symmetric Fourier modes around the alternating star.
- Claim 1.1: the radial-slit map Φ realizes every capacity-1 hedgehog, lengths = arc maxima. Proved here.
- Claim 1.2: Conj A ⇔ (S_n) ⇔ M₍₁₎ + M₍ₙ₊₁₎ ≥ 4 (one inequality per configuration). Proved here.
- Claim 1.3: Dimitrov needs only (D_n): M₍₁₎ ≥ 2.4385 or M₍ₙ₊₁₎ ≥ 1.5616. Proved here.
- Proposition 2 (symmetric sliding): m-fold rotation-invariant hedgehogs satisfy A if A holds for n/m. Proved here.
- Corollary 2.1: every n-fold symmetric configuration satisfies A, any relative angle. Proved here (and computed check to 10⁻¹⁴).
- Lemma 3.1: the alternating star is a critical point of capacity in the directions. Proved here.
- Second variation: alternating star is a strict local maximum, n = 2…6, b ∈ {0.3, 0.7, 0.95}. Computed only.
- Soft-mode scaling ≈ −0.2·bⁿ (heuristic gives −bⁿ/4). Unclear (sketch with gap).
- Proposition 4.1: regular-gon case, sign split, short Chebyshev proof of (S_n). Proved here.
- Failure of averaging off the regular gon: Φⁿ not a Laurent polynomial. Proved here (failure mode).
- §5 Dimitrov structure ⇔ A for centrally symmetric configs of twice the size; neither helps nor hurts. Proved here.
- §5 Other cut sets (segment matchings): threshold moves only to 0.224–0.225, within error. Computed only.
- Conjecture: capacity does not decrease under ℤ/n-averaging of spike directions. Conjecture.
- Conjecture: Stahl's minimal cut here is the hedgehog. Conjecture.
- (S_n) for n ≥ 2; n = 2 by hand; non-sharp (D_n) bound. Open.

### explore/WEYL-FEASIBILITY.md (17:07) — verdict only
Don't commit weeks. The modulus-uniform Lindelöf step from GRH is public (AIOvernight/rh-implies-lindelof); Lindelöf-from-RH exists in at least four repos; TARGETS-2 #3 (Lamzouri–Li–Soundararajan) is very likely taken too (unconfirmed). If wanted: ≤ 2-day conditional glue milestone; main risk is being scooped.

### dimitrov/STATUS.md (16:51)
Accepted lean-eval `dimitrov` solution (Bogatyy, 2026-09-19, an adaptation of mlgraham's proof). Cited (lean-eval-submissions results JSON). Lesson: check `results/<login>.json` before picking any target.

## 2. The live lead: Dimitrov's constant via a two-length hedgehog bound

- **Today's record:** every non-root-of-unity algebraic integer α of degree n has n·log house(α) ≥ (log 2)/4 = **0.1733** (Dimitrov 2019; Lean proof public, lean-eval solved).
- **The target:** **0.2228** = ½·log((√17 − 1)/2), exact value 0.2228404 (+28.6%). It follows from Conjecture A with no other gap (checked twice). It is also the ceiling of this argument.
- **Bonus if A holds:** reciprocal α without unit-circle conjugates get 0.4457 (beats Pritsker's 0.4407). Conjecture B would push the general constant to 0.3096, limited by Dubickas.
- **Conjecture A:** n spikes of length ≤ a and n of length ≤ b from the origin, in any directions, have capacity ≤ ((aⁿ + bⁿ)/4)^{1/n}.
- **n range checked numerically:** n = 2, 3, 4 (first BEM solver, ~10⁻⁴); n = 1…6, all orders up to n = 4 and sampled orders at n = 5, 6 (exact map, ~10⁻¹²). No counterexample. Hessian (strict local maximum at the alternating star) computed for n = 2…6.
- **Proved for every n, but only on special families:** n = 1; the alternating star (equality); directions on a regular 2n-gon; profile-path families; all n-fold symmetric configurations (sliding mode); images under polarization, contraction and shortening.
- **Still open:** configurations near the alternating star that are not symmetric (the non-symmetric Fourier modes). Dissymmetrization provably cannot reach them, and polarization apparently cannot either. Those are exactly the cases that matter for Dimitrov. No improvement of the constant is proved.
- **The circle inequality (S_n), plainly:** put 2n points on a circle with positive weights adding up to 2n. Walk around the circle and multiply your distances to the points, each raised to its weight. The points cut the circle into 2n arcs; note the peak of that product on each arc. Claim: the largest peak plus the (n+1)-th largest peak is always at least 4. Equivalently, split the arcs into any two groups of n; the top peaks of the two groups add up to at least 4. The known one-group version (the largest peak alone is at least 2, Konyagin–Lev) is what the public Lean proof uses. (S_n) is the same as Conjecture A, and Dimitrov needs only one corner of it.
- **Open bookkeeping:** SN-ATTEMPT.md (the full session) does not exist yet. CHECK's worst-ratio and table placeholders are unfilled.

## 3. REVIEW-1 findings and how they were answered

- F1 (fatal): fixed. O-4 is ill-posed in the product topology (now a theorem); Conj 4.3 vacuous as posed; reformulations listed.
- F2: fixed. "π₁(𝕋) ≠ 0" replaced by "fixed-point-free translation definable"; also fixed a P1 error on ℚ/ℤ (divisible, so injective).
- F3: fixed. Verdict line now "S ≅ revision theory → restatement + formalization"; Thm 2.1 marked trivial/restatement.
- F4: fixed. Bridge and rule fencing added to §1.4; soundness, no completeness claimed; Lean naming warning.
- F5: fixed, point 3 partly rebutted. Hypotheses added; "contains Q" → conservative over PA, proved; ¬R example sound internally, fails only externally.
- F6: fixed. Thm 2.2 split into an ℕ-model (quantifier-free Ł) and a citation (Ł∀ has no standard model).
- F7: fixed. Prop 5.3 no longer "separates from Łukasiewicz"; Thm 5.1 relabelled trivial/restatement.
- F8: fixed. Thm 6.1 labelled a Kleene/Post restatement; Cor 6.2 scope narrowed.
- F9: fixed. FOUR as ordered set; with designated {1} the logic is K3-style / Exactly True Logic, not FDE.
- F10: fixed, partly rebutted. Obs 1.1 regrouped; Kauffman's algebraic i shown to be on both sides.
- F11: already fixed in P1 (Conj 3.3 refuted there by the same example). No change.
- F12: fixed. Curry check "per sentence, not per language"; Prop 5.2 restricted to the ¬-reading.
- F13: fixed. S^{ℤ/2}_mon is FS only once classical ¬, →, ∀ are added.
- F14: fixed. ω-stage notion defined; "not r.e." proved directly; transfinite results marked comparison only.
- F15: fixed. Ł∀ calculus r.e.; [0,1]-consequence not r.e. (Scarpellini, unverified).
- F16: fixed. Cyclic negation fixed-point-free for every m ≥ 2; LITMAP C7 fix proposed, not made.
- F17: fixed. "No lattice order" → "no lattice-ordered group structure".
- F18: fixed. Two-line Baer/injectivity proof added; "liar = AvN obstruction, a restatement".
- F19: fixed. Craig's trick and conservativity named as WS-E tasks.
- F20: fixed. New Remark 1.2a on half-negation (period 4, no covering monodromy).
- F21: fixed. "Reflection only" restricted to affine involutions.
- F22: already fixed in P1 (depth-indexed soundness in Thm 1.3). No change.
- F23: fixed on CORE's side; LITMAP itself not edited (outside the session's files).
- Totals: 21 fixed, 2 already fixed, 0 fully rejected; LAWVERE.md and COVER.md unchanged (no errors found); O4.md untouched.

## 4. Lean status (lean/GodelMonodromy/ and root)

Root file `lean/GodelMonodromy.lean` (16:55) imports: `Defs.Starter`, `Defs.ProductLiar`, `Starter`, `ProductLiar`.

| file | modified | imported by root? |
|---|---|---|
| GodelMonodromy/Starter.lean | 16:54 | yes |
| GodelMonodromy/ProductLiar.lean | 16:55 | yes (MANDELBROT-LIAR §6 still says "not imported"; that line is now stale) |
| GodelMonodromy/LehmerParadox.lean | 16:51 | **no** |
| GodelMonodromy/Defs/Starter.lean | 16:59 | yes |
| GodelMonodromy/Defs/ProductLiar.lean | 16:54 | yes |

Also at `lean/` top level (outside GodelMonodromy/): `Challenge.lean`, `Smoke.lean`.
Build claims (from the explore files, not re-run here): ProductLiar builds green on Lean v4.36.0 with axioms {propext, Classical.choice, Quot.sound}; LehmerParadox checks with `lake env lean`, same axioms, no `sorry`. No Lean file for the Dimitrov / two-length work exists.
