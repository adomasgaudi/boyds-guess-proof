> AI-only, unrefereed. Archive part 4 (Lean). Sources: `boyd-cowork/explore/f345_code/lean-team/THEOREMT.md`, `lean-team/phase2/explain/Rows.Reciprocal.PotentialTheory.md`, `lean-team/phase2/BEAUTY.md` (Theorem T wiring), `lean-team/AUDIT.md` (row `thmT`, concern C2), `boyd-cowork/explore/BOYD-RECIP3.md`, `lean/GodelMonodromy/BoydClean/Rows/Reciprocal/*.lean`, `BoydClean/Appendix/TrustedInputs.lean`, `lean/GodelMonodromy/BoydTeam/T9/*.lean`, transcript of the reciprocal-row agent `adebdde74ed074d4e`.

**Summary.** The reciprocal row of Boyd's guess (d·log house(P) ≥ (3/2) log θ ≈ 0.42180 for every reciprocal non-cyclotomic P) rests in Lean on one trusted input: the project's own AI-only "Theorem T" (BOYD-RECIP3, margin 0.8 per cent), which uses Robinson's rationality theorem, Pritsker's lemmas, Haliste's 1989 capacity bound, a conformal identity and Dimitrov's integrality of √(P₂P₄). Asked on 13 Dec 08:28 local to make the row fully Lean, agent `adebdde74ed074d4e` concluded (in writing, first) that this is impossible in a session: the needed potential theory (logarithmic capacity, Green functions, harmonic measure, conformal maps of slit domains) is absent from Mathlib and the full proof is estimated at 30,000–50,000 Lean lines. It then formalised the arithmetic layer in the strict tree (`BoydClean/Rows/Reciprocal/`, 661 lines, six new files, 08:42–09:00): Dimitrov's "√(P₂P₄) rational ⇒ contradiction" for P(−x) ≠ P(x) (`not_dimitrovSqrtRational`), the even reduction P = R(x²), and the capacity bookkeeping with the Robinson step turned into an implication. Result: `citedTheoremT_of_potentialTheory : PotentialTheoryInput → CitedTheoremT`. At about 09:31 the trusted field of the clean `TrustedInputs` was switched from `citedTheoremT : CitedTheoremT` to `potentialTheory : PotentialTheoryInput` (done by the BEAUTY agent on coordinator request). The remaining input is a checklist of analytic facts about free real numbers; the agent itself says it is "not much weaker than Theorem T itself".

## Sources

| Kind | Path / id |
|---|---|
| Report | [`lean-team/THEOREMT.md`](../../../boyd-cowork/explore/f345_code/lean-team/THEOREMT.md) (Step 1 at 08:36, Step 2 appended 09:00) |
| Explanation | [`lean-team/phase2/explain/Rows.Reciprocal.PotentialTheory.md`](../../../boyd-cowork/explore/f345_code/lean-team/phase2/explain/Rows.Reciprocal.PotentialTheory.md) |
| Wiring | [`lean-team/phase2/BEAUTY.md`](../../../boyd-cowork/explore/f345_code/lean-team/phase2/BEAUTY.md) line 157 ("Theorem T (coordinator)") |
| Paper proof | [`boyd-cowork/explore/BOYD-RECIP3.md`](../../../boyd-cowork/explore/BOYD-RECIP3.md) (Theorem T, sec. 4; human-check list line 22) |
| Lean (new) | [`lean/GodelMonodromy/BoydClean/Rows/Reciprocal/`](../../../lean/GodelMonodromy/BoydClean/Rows/Reciprocal/): RootOfUnity, Graeffe, DimitrovIrrational, EvenReduction, CutSystems, FromPotentialTheory |
| Lean (before) | [`lean/GodelMonodromy/BoydTeam/T9/`](../../../lean/GodelMonodromy/BoydTeam/T9/) (RecipT: `TheoremT`, `CutData`, `CutInput`, `theoremT_of_cut`; Kronecker: `kronecker_off`, `thmT_input'`; DimitrovCongr: `dimitrov_congr`, `sqrt_Q2Q4_integral`) |
| Trusted inputs | [`BoydClean/Appendix/TrustedInputs.lean`](../../../lean/GodelMonodromy/BoydClean/Appendix/TrustedInputs.lean) (mtime 09:31) |
| Transcript | subagent `adebdde74ed074d4e` (06:28:58Z–07:00:54Z = 08:28–09:00 local) |

## The argument being formalised (from THEOREMT.md §1 and BOYD-RECIP3)

Notation: P monic irreducible reciprocal of degree d, not cyclotomic; s = share of roots off the unit circle; c = d log house(P); P₂, P₄ the Graeffe transforms (roots β², β⁴).

| Step | Content | Kind | Lean status at the end |
|---|---|---|---|
| D1 | √(P₂P₄) has integer Taylor coefficients at 0 (Dimitrov Prop. 2.2: P₄ ≡ P₂ mod 4, Catalan series) | algebra | proved earlier by T9 (`BoydTeam.T9.dimitrov_congr`, `sqrt_Q2Q4_integral`) |
| D2 | integrality at ∞ (P₂, P₄ reciprocal) | algebra | not formalised (input of Robinson, absorbed into the `robinson` fields) |
| D3 | √(P₂P₄) rational ⇒ contradiction when P(−x) ≠ P(x) (Dimitrov Lemma 2.3 form) | algebra | **this work**: `not_dimitrovSqrtRational` |
| D4 | P(−x) = P(x) ⇒ P = R(x²), R admissible, reciprocal, lower degree, same s and c | algebra | **this work** (EvenReduction) |
| R | Robinson's rationality theorem (Trans. AMS 1968) for F = √(P₂P₄) on the complement of a cut set | analysis + arithmetic | not formalised (field `robinson₁,₂` / `robinson`) |
| P5, P8 | Pritsker's Lemmas 5 and 8 (weighted Chebyshev constant, symmetric Fekete polynomials) | potential theory | not formalised (inside `robinson`) |
| C | conformal identity γ_i = γ_D + 2 log cap S_i | conformal maps | not formalised (inside `robinson`) |
| S | Lemma S: cap(K₁∪K₂)·cap(K₁∩K₂) ≤ cap K₁·cap K₂ | potential theory | not formalised (`needleCapacity`) |
| H | Haliste (1989): n arcs of total length l have capacity ≤ sin(l/4)^{1/n} | research-level | not formalised (`haliste₁,₂`) |
| N | one-needle formulas: capacity cosh²(L/2), harmonic measure (2/π) gd(L/2) | explicit complex analysis | not formalised (`needleCapacity`, `needleHarmonicMeasure`) |
| B | bookkeeping: counts, concavity, cos u cos v ≤ cos²((u+v)/2), numerics at B0 | real inequalities | proved (T9 `theoremT_of_cut`; clean `CutSystems`, `Numerics`) |

Provenance (AUDIT row `thmT`, concern C2): Theorem T is "not a literature theorem": AI-only, refereed once by an AI, resting on Haliste 1989 "read second hand only" (via Dubinin–Karp arXiv 0905.3283 Lemma 4), Robinson 1968 and Dimitrov 2019. BOYD-RECIP3 line 22 lists what a human must check first: R4 (Pritsker's Lemma 8 and Robinson applied to cut sets containing unit-circle arcs), Haliste's theorem, Lemma S and the bookkeeping.

## Chronology (local time = UTC+2, 13 Dec 2026)

| Time | Step | Result | Why next |
|---|---|---|---|
| 08:28 | Coordinator brief (owner's goal "every partial-Lean row becomes fully Lean"; owner message 06:28Z "Get all the partial lean proofs to be full lean"). Step 1: honest assessment in THEOREMT.md (what the proof needs, what Mathlib has, elementary routes, line counts). Step 2: formalise the most feasible route in `BoydClean/Rows/Reciprocal/` or `Explore/`, discharge as many `CutInput` fields as possible, leave named hypotheses. Rules: no comments in Lean, no sorry, no new axiom. | — | Read T9.md, BOYD-RECIP*.md, T9's RecipT and DimitrovCongr. |
| 08:34–08:35 | Searched Mathlib: found `mahlerMeasure`, `circleAverage`, Jensen's formula (`Analysis/Complex/JensenFormula.lean`), harmonic-function files; **no** capacity, Green function, harmonic measure, Riemann mapping. | — | Write the assessment first, as instructed. |
| 08:36 | THEOREMT.md Step 1 written. Key claims: the needed bound is stronger than every published unconditional bound for reciprocal integers; no elementary route (see dead ends below); full Theorem T ≈ 30,000–50,000 lines; recommend formalising the arithmetic layer and replacing `citedTheoremT` by a narrower analytic input. | Decision: route = arithmetic layer (D3, D4, B), "the only part that can be stated about P itself". | Check what the repo already has. |
| 08:38–08:40 | Found `lean/Vendor/MlgrahamDimitrov/` (vendored, Apache-2.0, 86 files, 13,167 lines, no sorry): mlgraham's complete Lean proof of Dimitrov's Schinzel–Zassenhaus theorem, with Pólya rationality via Faber polynomials and integer Hankel determinants, exterior conformal maps of star-like sets, Konyagin–Lev. Only 56 of 86 modules built here (`MainChain`, `ArithContradiction`, `PolyaInstance`, `PolyaSeries` not built). | Rejected as a route: its Pólya theorem is for **simply connected** complements with a given Riemann map; Theorem T's cut set (radial slits + circle arcs) has a multiply connected complement; in w = z + 1/z a connected cut set through circle roots spread over [−2, 2] has capacity ≥ diameter/4 ≈ 1, so the simply connected route is closed. | Write the arithmetic files. |
| 08:42 | `RootOfUnity.lean` (admissible P has no root of unity as a root: `Admissible.root_pow_ne_one`), `Graeffe.lean` (`IsGraeffe P Q`: Q(x²) = ±P(x)P(−x); `IsGraeffe.exists_sq_eq`). Two build fixes (unsolved goal, unused simp lemma). | Built. | D3. |
| 08:45–08:47 | `DimitrovIrrational.lean`: `SqrtIsRational F := ∃ p q, q ≠ 0 ∧ p² = q²·F`; `DimitrovSqrtRational P`; **`not_dimitrovSqrtRational (hP : Admissible P) (hodd : P.comp (−X) ≠ P) : ¬ DimitrovSqrtRational P`**. Proof elementary: multiplicity parity plus a pigeonhole on the squaring map (`Admissible.count_roots_map_eq_one`, `aeval_sq_eq_zero_of_sqrtIsRational`); no Galois theory. | Built after two goal fixes. | D4. |
| 08:48–08:49 | `EvenReduction.lean`: `exists_expand_of_comp_neg_X_eq`, `Admissible.of_expand`, `Reciprocal.of_expand`, `natDegree_lt_of_expand`, `house_sq_of_expand`, `natDegree_mul_log_house_of_expand`; imports `reverse_expand` from `BoydClean/Explore/Expand.lean`. | Built. | Bookkeeping. |
| 08:50 | `CutSystems.lean`: T9's `CutData`/`CutDataOne` ported as `CutSystems (s c d) (SqrtRational : Prop)` and `CutSystem (c d) SqrtRational`; T9's field `1 ≤ capD·capS²` (R4) replaced by **`robinson₁ : capDiscNeedles * capImage₁ ^ 2 < 1 → SqrtRational`** (and ₂); `CutSystems.inequality`, `CutSystem.inequality`. | Built. | Top-level theorem. |
| 08:51–08:58 | `FromPotentialTheory.lean`: `PotentialTheoryInput`, `theoremTInequality_of_potentialTheory`, `citedTheoremT_of_potentialTheory` (strong induction on degree: even P descends to R; otherwise combine `not_dimitrovSqrtRational` with `CutSystems.inequality`), `row_reciprocal_of_potentialTheory`. Added `countP_offCircle_bind`, `offCircleShare_of_expand` (s is preserved by x ↦ x²). Induction restructured after a failed first attempt. | Built (HEAVY "THMT done 08:52"); `#print axioms` of `citedTheoremT_of_potentialTheory`, `row_reciprocal_of_potentialTheory`, `not_dimitrovSqrtRational`, `offCircleShare_of_expand` = [propext, Classical.choice, Quot.sound]; memory < 2 GB. | Report. |
| 09:00 | THEOREMT.md "Step 2 (DONE)" appended; explanation file written; HEAVY "THMT 09:00 finished". Agent did **not** edit `TrustedInputs`, `MainTheorem` or `BoydClean.lean` and gave the swap recipe. | — | Integration by others. |
| ~09:31 | BEAUTY agent (on coordinator request, BEAUTY.md line 157): `TrustedInputs` field `potentialTheory : PotentialTheoryInput` replaces `citedTheoremT`; `TrustedInputs.citedTheoremT` is now a theorem (`citedTheoremT_of_potentialTheory H.potentialTheory`); the six files added to `BoydClean/Proof.lean` and BOOK.md. | Verified in the tree: `TrustedInputs.lean` line 107 `potentialTheory : PotentialTheoryInput`, line 125–127 the theorem. `MainTheorem.lean` still calls `row_reciprocal H.citedTheoremT …` (now a derived theorem). `CrossCheck/R5.lean` uses `citedTheoremT_iff_working.mp H.citedTheoremT`. | — |

## What `PotentialTheoryInput` asks (verified in `FromPotentialTheory.lean`, `CutSystems.lean`)

For every `P : ℤ[X]` with `Admissible P`, `Reciprocal P`, `P.comp (−X) ≠ P`:
- if `offCircleShare P < 1`: `Nonempty (CutSystems (offCircleShare P) (P.natDegree * log (house P)) P.natDegree (DimitrovSqrtRational P))`;
- if `offCircleShare P = 1`: `Nonempty (CutSystem (P.natDegree * log (house P)) P.natDegree (DimitrovSqrtRational P))`.

`CutSystems` fields (free reals `capDiscNeedles`, `capImage₁,₂`, `gapMeasure₁,₂`, `needleMeasure`, naturals `gapCount₁,₂`): nonnegativity fields, `one_le_gapCount₁,₂`, `robinson₁,₂`, `haliste₁ : capImage₁ ^ gapCount₁ ≤ cos (π * gapMeasure₁ / 2)` (and ₂), `needleCapacity : capDiscNeedles ≤ exp (5/2 * s * c^2 / d)`, `needleHarmonicMeasure : needleMeasure ≤ 3 * s * c / π`, `measure_sum`, `gap_count : gapCount₁ + gapCount₂ ≤ (2 − s) d`.

## Final state

- **Proved in Lean (strict tree):** `BoydClean.not_dimitrovSqrtRational`, the even reduction lemmas, `CutSystems.inequality`, `citedTheoremT_of_potentialTheory : PotentialTheoryInput → CitedTheoremT`, `row_reciprocal_of_potentialTheory`; earlier (T9): `kronecker_off`, `dimitrov_congr`, `theoremT_of_cut : CutInput → TheoremT`, `thmT_input'`.
- **Trusted:** clean tree: `TrustedInputs.potentialTheory : PotentialTheoryInput` (fields `robinson₁,₂`, `haliste₁,₂`, `needleCapacity`, `needleHarmonicMeasure`, `measure_sum`, `gap_count`). Team tree (BoydAssembly2): unchanged, `RowInputs2.thmT : BoydTeam.T9.TheoremT`.
- **Honest strength:** the numbers in `CutSystems` are free reals not tied to any capacity of any set (none can be defined in Lean yet), so the input is "not much weaker than Theorem T itself for non-even P" (THEOREMT.md). The gain: every algebraic step (Dimitrov irrationality, even reduction, bookkeeping) is in Lean, and the trust boundary is a named list of literature-style analytic facts.
- **Remaining, as named by the agent:** (1) `robinson_i`: Robinson's theorem for multiply connected complements with Pritsker's Lemmas 5 and 8, plus the identity 2 cap J(E_i) = cap(disc + needles)·cap(S_i)²; (2) `haliste_i`; (3) `needleCapacity`, `needleHarmonicMeasure` (Lemma S, Carleman's principle, Joukowski one-needle formulas); (4) `measure_sum`, `gap_count` (combinatorics of the two arc systems); (5) integrality of √(P₂P₄) at ∞ (not used by any Lean proof).
- **Recommended next milestone (agent):** a Mathlib-grade logarithmic capacity library (transfinite diameter = Chebyshev constant, segment and arc values, monotonicity, Green function), then the Pólya–Hankel theorem; with these, Dimitrov's Schinzel–Zassenhaus theorem becomes formalisable, "a far better-defined target than the AI-only Theorem T". A human referee of R4-with-arcs and of Haliste's statement "is worth more than any further Lean here".

## Dead ends recorded by the agent (THEOREMT.md §3)

| Route | Why it fails |
|---|---|
| Dimitrov's Schinzel–Zassenhaus proof as is (+ Dubinin hedgehog) | gives c ≥ log 2 / (2(2 − s)), between 0.173 and 0.347 < 0.4218 for every s |
| Pritsker alone | 0.4407 > 0.4218 but only for s = 1 (no circle roots); needs P5, P8, Robinson anyway |
| Elementary Pólya–Hankel core | Lean-feasible (2,500–4,000 lines) but needs, for every configuration with c < 0.4218, an explicit polynomial with sup < 1 on the cut set; producing it *is* the capacity estimate; the product bound of Lemma S alone fails for 0.992 < s < 1 (BOYD-RECIP3 T4a) |
| Auxiliary-polynomial / resultant methods (Smyth, Schur–Siegel–Smyth) | blocked by circle roots: mean of log\|h\| over the circle is log M(h) ≥ 0; best is Dobrowolski type, → 0 |
| Power sums / Graeffe congruences | only Dobrowolski-type bounds |
| Finite search | covers finitely many d; c does not grow with d |
| Vendored mlgraham `MainChain` in conformal form | simply connected only; connected cut sets have capacity ≈ 1 when circle roots spread (rejected 08:38–08:40) |

## Open questions / unclear points

- The AUDIT has no section on the `potentialTheory` swap (checked: no match for "PotentialTheory" in AUDIT.md at read time); whether an auditor checked it is unclear in the sources.
- THEOREMT.md's line counts (e.g. 30,000–50,000 for full Theorem T) are the agent's estimates, not measured.
- Whether integrality of √(P₂P₄) at ∞ (D2) is really "easy" was not tested; it is not formalised.
