Status: DONE (13 Dec 2026). Step 1 assessment below; Step 2: the arithmetic layer of Theorem T is in Lean (strict tree), `citedTheoremT_of_potentialTheory : PotentialTheoryInput -> CitedTheoremT` proved; the remainder is purely analytic (Robinson/Pritsker, Haliste, Lemma S, needle formulas). AI-only, unrefereed.

# The reciprocal row: can `citedTheoremT` become Lean?

Short answer. Not in full, not in a session, and not by an elementary route. The inequality the row needs,
d log house(P) >= (3/2) log theta = 0.42180 for every reciprocal non-cyclotomic P, is **stronger than every
published unconditional bound** for reciprocal integers. The only proof we have is the project's own Theorem T
(BOYD-RECIP3, AI-only, margin 0.8 per cent), and it rests on potential theory that Mathlib does not have
(logarithmic capacity, Green functions, harmonic measure, conformal maps of slit domains, Haliste's
dissymmetrisation). What *can* be formalised now is the arithmetic layer of the proof: Dimitrov's integrality,
the "rational square root implies cyclotomic" step, and the reduction of even polynomials. Doing that shrinks
the trusted field from "Theorem T" to a purely analytic statement (capacities of cut sets) whose arithmetic
consequences are proved in Lean.

## 1. What the proof of Theorem T needs (BOYD-RECIP3 sec. 4, T9's `CutData`)

Notation: P monic irreducible reciprocal, degree d, not cyclotomic; s = share of roots off the circle;
c = d log house; P2, P4 the Graeffe transforms (roots beta^2, beta^4).

| step | content | kind | in Mathlib? |
|---|---|---|---|
| D1 | `sqrt(P2 P4)` has integer Taylor coefficients at 0 (Dimitrov Prop. 2.2: P4 = P2 mod 4, Catalan series) | algebra | **proved** (T9 `DimitrovCongr`) |
| D2 | integrality at infinity: for reciprocal P, P2 and P4 are reciprocal, so z^d F(1/z) = +-F | algebra | not yet (easy) |
| D3 | if `sqrt(P2 P4)` is rational then P is cyclotomic, provided P2 is not a square (Dimitrov Lemma 2.3) | algebra | **this work** |
| D4 | if P2 is a square then P = R(x^2), and R has the same c and s: reduce to R | algebra | **this work** (row level) |
| R  | Robinson's rationality theorem (Trans. AMS 1968): F holomorphic off a compact E, integer coefficients at 0 and at infinity, a Laurent polynomial with extreme coefficients >= 1 and sup < 1 on E => F rational | analysis + arithmetic (Hankel determinants are integers, Kronecker's rationality criterion) | no |
| P5, P8 | Pritsker's Lemmas 5 and 8: weighted Chebyshev constant t_w(E)^2 = cap(E) exp(-g_G(0,inf)), weighted Fekete polynomials for z -> 1/z symmetric E, so 2 cap J(E) < 1 gives Robinson's h | potential theory | no |
| C  | the conformal identity gamma_i = gamma_D + 2 log cap S_i (map the outside of disc + needles onto the outside of the disc; mixed Dirichlet-Neumann problem) | conformal maps, boundary behaviour | no (no Riemann mapping theorem, no Green functions) |
| S  | Lemma S: cap(K1 u K2) cap(K1 n K2) <= cap(K1) cap(K2) (Green functions + Carleman's principle) | potential theory | no |
| H  | Haliste (1989): n disjoint arcs of total length l have capacity <= sin(l/4)^(1/n) | dissymmetrisation, research-level | no |
| N  | one-needle formulas: capacity cosh^2(L/2), harmonic measure (2/pi) gd(L/2) (Joukowski map) | explicit complex analysis | no (needs capacity and harmonic measure defined) |
| B  | bookkeeping: counts, concavity, `cos u cos v <= cos^2((u+v)/2)`, numerics at B0 | real inequalities | **proved** (T9 `theoremT_of_cut`, clean `Numerics`) |

Important honesty point about the current interface. T9's `CutInput` (and therefore `CutData`) quantifies over
*free real numbers* standing for capacities; nothing ties `capD`, `capS_i`, `omega_N` to P. So "discharging
fields of CutInput" one at a time is not meaningful: a numerical field can only be discharged after the
objects it names (cut set E(P), its capacity, harmonic measure) are *defined* in Lean. CutInput is, as stated,
equivalent in strength to Theorem T's inequality itself. The arithmetic parts (D1-D4) are the exception: they
can be stated about P directly.

## 2. What Mathlib has (this checkout, `lake-manifest.json`)

- Jensen's formula (`Analysis/Complex/JensenFormula.lean`), circle averages (`circleAverage`).
- Mahler measure of complex polynomials with the root product formula (`Analysis/Polynomial/MahlerMeasure.lean`).
- Harmonic functions: mean value property, Poisson kernel, Liouville (`Analysis/Complex/Harmonic/*`).
- Number-field Kronecker (`NumberField.Embeddings.pow_eq_one_of_norm_eq_one`), cyclotomic polynomials,
  power series, `catalanSeries`, `PowerSeries.substAlgHom`, root multiplicities, separability.
- **Absent:** logarithmic capacity / transfinite diameter / Chebyshev constant (and the Fekete-Szego
  equality between them), Green functions, equilibrium measures, harmonic measure, the Dirichlet problem,
  subharmonic function theory beyond basics, the Riemann mapping theorem and boundary correspondence,
  Hankel determinants and Kronecker's rationality criterion, Polya-Bertrandias / Robinson rationality.

**Already in this repository, outside Mathlib (found during this work):** `lean/Vendor/MlgrahamDimitrov/`
is a vendored copy (Apache-2.0, 86 files, 13,167 lines, no sorry) of mlgraham's complete Lean proof of
Dimitrov's Schinzel-Zassenhaus theorem, house >= 2^(1/(4n)). It contains Polya's rationality criterion
via Faber polynomials and integer Hankel determinants (`Faber*`, `IntegerHankel`, `DetDecay`, `Polya*`),
explicit exterior conformal maps of star-like sets (`Starlike`, `ExtRiemann`, `Univalent`), Konyagin-Lev
in place of Dubinin, the descent and the arithmetic contradiction (`Descent*`, `ArithContradiction`).
`MainChain.isOfFinOrder_of_conformal` is "Riemann map of the inverted hedgehog complement with conformal
radius < 1 => root of unity". Only 56 of its 86 modules are built here (`MainChain` is not); the
project's `SchinzelZassenhaus/Assembly.lean` uses it, conditionally on `RecipDubininFor`, for the doubled
bound house >= 2^(1/(2n)) for reciprocal alpha (c >= 0.3466 < 0.4218).
Why it does not finish our row: its Polya theorem is for **simply connected** domains with a given Riemann
map. Theorem T needs the cut set E(P) of Pritsker (radial slits plus arcs of the unit circle), whose
complement is multiply connected. In the w = z + 1/z plane the circle roots map into [-2, 2], and a
connected compact set has capacity >= diameter/4; when the circle roots spread over [-2, 2] (the generic
case for s < 1) every connected cut set has capacity close to 1 or above, so the simply connected route is
closed. What the reciprocal row needs is Robinson's theorem for multiply connected complements plus the
capacity estimates.

## 3. Is there a more elementary route?

1. **Dimitrov's Schinzel-Zassenhaus proof as is.** Its arithmetic heart (Polya-type rationality from
   integer Hankel determinants + integrality of sqrt(P2 P4)) is elementary; its analytic input is Dubinin's
   hedgehog theorem (cap of n spikes of length <= L is <= L 4^(-1/n)). Counted honestly for reciprocal P with
   circle roots it gives c >= log 2 / (2(2 - s)), i.e. **between 0.173 and 0.347**, below Boyd's 0.4218 for
   every s (BOYD-RECIP R2). So even a complete formalisation of Dimitrov + Dubinin does not prove the row.
2. **Pritsker** (s = 1 only, no circle roots): 0.4407 > 0.4218, but it needs P5, P8 and Robinson; it does not
   cover s < 1.
3. **Elementary Polya-Hankel core.** The rationality theorem itself has an elementary proof: Hankel
   determinants H_n of an integer series are integers; writing the coefficients as contour integrals over a
   curve G around E and changing the basis z^i -> monic T_i (an upper triangular change, determinant 1)
   gives |H_n| <= n! C^n prod ||T_i||^2 on G, so H_n -> 0 when a monic T with sup < 1 on G exists; then
   H_n = 0 for large n and Kronecker's criterion gives rationality. This is Lean-feasible
   (about 2,500-4,000 lines: Kronecker's criterion is the hardest part; the contour can be taken piecewise
   smooth). **But** it needs, for every admissible root configuration with c < 0.4218, an explicit
   polynomial T with sup < 1 on the cut set. Producing T *is* the capacity estimate (S, H, N, C); no explicit
   construction is known, and the 0.8 per cent margin rules out crude ones (the product bound of Lemma S alone
   already fails for 0.992 < s < 1, BOYD-RECIP3 T4a).
4. **Auxiliary-polynomial / resultant methods (Smyth, Schur-Siegel-Smyth).** Blocked by the roots on the
   circle: for every integer polynomial h, the mean of log|h| over the circle is log M(h) >= 0, so no
   auxiliary function can be uniformly negative where the circle roots may sit. The best elementary bound
   with circle roots allowed is Dobrowolski type, c >= (const)(log log d / log d)^3, which tends to 0.
5. **Power sums / Graeffe congruences** (Newton, S_{kp} = S_k mod p): give only Dobrowolski-type bounds.
6. **Search for small degree** covers finitely many d; the row needs every d (c does not grow with d).

Verdict: there is **no known elementary proof** of the reciprocal row's bound, and no published proof at
all: the bound is new (AI-only Theorem T). A self-contained Lean version of "the needed inequality" would
require formalising logarithmic potential theory first.

## 4. Line-count estimates per route (Lean 4 + Mathlib, experienced author)

| route | pieces | estimate |
|---|---|---|
| Arithmetic layer (D1-D4 + bookkeeping) | Graeffe, integrality at 0 and infinity, rational => cyclotomic, even reduction, `CutData` algebra | **1,000-1,500 (mostly done: D1, B by T9; D3, D4 here)** |
| Polya-Hankel rationality (elementary Robinson, no capacity) | Hankel integrality, Leibniz bound, contour representation, Kronecker criterion | simply connected case **exists** in the vendored mlgraham library; multiply connected (Fekete-polynomial) version 2,500-4,000 more |
| Capacity foundations | transfinite diameter, Chebyshev constant, equilibrium measure, Frostman, Fekete-Szego equalities, Green function with pole at infinity, maximum principle, harmonic measure | 10,000-15,000 |
| Pritsker's weighted lemmas (P5, P8) | weighted Fekete polynomials for symmetric sets | 2,000-3,000 on top |
| Conformal identity C | Riemann mapping for the outside of disc + needles, boundary correspondence, mixed problem | 8,000-15,000 |
| Lemma S + needle formulas (S, N) | Carleman's principle, Joukowski computations | 2,000-3,000 |
| Haliste's theorem (H) | dissymmetrisation of capacities | 5,000-10,000 (research formalisation) |
| **Full Theorem T** | all of the above | **30,000-50,000; person-years** |
| Dimitrov + Dubinin (for comparison) | Polya-Hankel + Dubinin's dissymmetrisation | 15,000-25,000, and it does **not** reach 0.4218 |

## 5. Recommendation

1. Formalise the arithmetic layer now (Step 2 below) and replace `citedTheoremT` by a strictly weaker,
   purely analytic trusted input in which the robinson fields conclude "P2 P4 is a square of a rational
   function" instead of a capacity inequality. The Lean then proves that this conclusion is impossible.
2. Keep the row labelled "conditional on potential theory (Robinson + Pritsker + Haliste + Lemma S + one
   conformal identity), AI-only Theorem T". A human referee of R4-with-arcs and of Haliste's statement is
   worth more than any further Lean here.
3. If the owner wants a real Lean project out of this row, the natural first milestone is not Theorem T but
   a Mathlib-quality **logarithmic capacity** library (transfinite diameter = Chebyshev constant, the segment
   and arc values, monotonicity, Green function), followed by the Polya-Hankel theorem. With those two,
   Dimitrov's Schinzel-Zassenhaus theorem (the famous result) would become formalisable, which is a far
   better-defined target than the AI-only Theorem T.

## Step 2 (DONE, 13 Dec 2026): the arithmetic layer in the strict tree

Route chosen: the arithmetic layer (D3, D4, B), because it is the only part that can be stated about P
itself. Files in `lean/GodelMonodromy/BoydClean/Rows/Reciprocal/` (no comments, no sorry, no axiom; 661
lines in all):

| file | lines | content |
|---|---|---|
| RootOfUnity | 32 | an admissible P has no root of unity as a root |
| Graeffe | 50 | `IsGraeffe P Q` (Q(x^2) = +-P(x)P(-x)); roots of Q are squares of roots of P |
| DimitrovIrrational | 157 | **D3**: `not_dimitrovSqrtRational`: if P is admissible and P(-x) != P(x), then P2 P4 is not the square of a rational function (elementary: multiplicity parity + pigeonhole on the squaring map, no Galois theory) |
| EvenReduction | 158 | **D4**: P(-x) = P(x) => P = R(x^2) with R admissible, reciprocal, deg R < deg P, house(P)^2 = house(R), same s, same c |
| CutSystems | 210 | **B**: T9's bookkeeping, renamed, with the R4 field replaced by the Robinson implication `capD * capS^2 < 1 -> SqrtRational` |
| FromPotentialTheory | 54 | `PotentialTheoryInput`, `citedTheoremT_of_potentialTheory : PotentialTheoryInput -> CitedTheoremT`, `row_reciprocal_of_potentialTheory` |

`#print axioms` of `citedTheoremT_of_potentialTheory`, `row_reciprocal_of_potentialTheory`,
`not_dimitrovSqrtRational`, `offCircleShare_of_expand`: [propext, Classical.choice, Quot.sound].
Build: `lake build GodelMonodromy.BoydClean.Rows.Reciprocal.FromPotentialTheory` (about 1 min on top of
built dependencies; memory under 2 GB). Explanation: `phase2/explain/Rows.Reciprocal.PotentialTheory.md`.

### What changed for the trusted field
- Before: `citedTheoremT : CitedTheoremT` (the final inequality of Theorem T, for every reciprocal P).
- Now available: `PotentialTheoryInput`, needed only for P with P(-x) != P(x); its fields are named
  analytic facts about the cut set of P:
  `robinson_i` (Robinson + Pritsker + conformal identity, conclusion `DimitrovSqrtRational P`, which Lean
  refutes), `haliste_i` (Haliste), `needleCapacity` (Lemma S + one needle), `needleHarmonicMeasure`
  (Carleman + one needle), `measure_sum`, `gap_count` (counts).
- Swap for the integrator (not done by me; I did not edit TrustedInputs or MainTheorem): change the field
  to `potentialTheory : PotentialTheoryInput` and use `citedTheoremT_of_potentialTheory H.potentialTheory`.
- Strength: weaker than T9's `CutInput` (r4 implies robinson). But honestly, because the numbers are
  free reals, it is not much weaker than Theorem T itself for non-even P: the gain is that the trusted
  statement is now a checklist of literature-style analytic facts, with every algebraic step in Lean.

### Remaining, precisely named
1. `robinson_i`: Robinson's theorem for multiply connected complements (Pritsker Lemmas 5 and 8) applied to
   F = sqrt(P2 P4), plus the identity 2 cap J(E_i) = cap(disc + needles) * cap(S_i)^2.
2. `haliste_i`: Haliste 1989.
3. `needleCapacity`, `needleHarmonicMeasure`: Lemma S, Carleman's principle, Joukowski one-needle formulas.
4. `measure_sum`, `gap_count`: the combinatorics of the two complementary arc systems.
5. Integrality of sqrt(P2 P4) at infinity (input of 1; not used by any Lean proof, so not formalised).
None of 1-4 can be discharged without defining logarithmic capacity and harmonic measure in Lean.

### Not done / ideas
- Building the vendored `MainChain` and stating a w-plane Polya input in its conformal form: rejected,
  because for s < 1 a connected cut set through circle roots spread over [-2, 2] has capacity near 1
  (capacity >= diameter/4).
- A Mathlib-grade capacity library is the real next milestone (see section 5).
