# Rows/Reciprocal: from Theorem T to a purely analytic input (AI-only, 13 Dec 2026)

Files (all in `lean/GodelMonodromy/BoydClean/Rows/Reciprocal/`, no comments, no sorry, axioms
[propext, Classical.choice, Quot.sound]):
RootOfUnity, Graeffe, DimitrovIrrational, EvenReduction, CutSystems, FromPotentialTheory.
Build: `lake build GodelMonodromy.BoydClean.Rows.Reciprocal.FromPotentialTheory`.

Main results:
- `citedTheoremT_of_potentialTheory : PotentialTheoryInput → CitedTheoremT`
- `row_reciprocal_of_potentialTheory : PotentialTheoryInput → Admissible P → Reciprocal P → BoydIneq plastic P`

So the trusted field `TrustedInputs.citedTheoremT : CitedTheoremT` can be replaced by
`potentialTheory : PotentialTheoryInput`, with `citedTheoremT := citedTheoremT_of_potentialTheory H`.
Nothing else in the main theorem changes.

## The story (paper paragraph)

Theorem T is proved in three layers. The analytic layer (Robinson's rationality theorem in Pritsker's
weighted form, the conformal identity for the two cut systems, Lemma S, Haliste's theorem, the one-needle
formulas) produces real numbers with inequalities. The arithmetic layer says that the conclusion of
Robinson's theorem, "the square root of P₂P₄ is a rational function", is impossible for an admissible P
that is not a polynomial in x². The descent layer handles P = R(x²): R is again admissible and reciprocal,
of half the degree, with the same share s of roots off the circle and the same c = d log house. The
bookkeeping layer combines the numbers into the inequality of Theorem T. Everything except the analytic
layer is now proved in Lean.

## RootOfUnity
`Admissible.root_pow_ne_one`: no root of an admissible P is a root of unity (P would be the minimal
polynomial of that root over ℚ, hence a cyclotomic polynomial). `Admissible.map_rat_eq_minpoly` is the
step "P over ℚ is the minimal polynomial of each of its roots". `mem_rts_iff` is the root test for monic P.

## Graeffe
`IsGraeffe P Q`: Q(x²) = ±P(x)P(-x), i.e. the roots of Q are the squares of the roots of P.
`IsGraeffe.aeval_sq`: Q(β²) = 0 iff β or -β is a root of P. `IsGraeffe.exists_sq_eq`: every root of Q is
the square of a root of P. `IsGraeffe.coeff_zero_ne_zero`: Q(0) = ±P(0)², so Q(0) ≠ 0.

## DimitrovIrrational (Dimitrov's Lemma 2.3, a new elementary proof)
`DimitrovSqrtRational P`: for some Graeffe pair P → Q₂ → Q₄, the product Q₂Q₄ is the square of a rational
function (p² = q²Q₂Q₄ with q ≠ 0). This is exactly what Robinson's theorem concludes about
F = √(P₂P₄).

`not_dimitrovSqrtRational`: if P is admissible and P(-x) ≠ P(x), this is false. Proof:
1. (`Admissible.comp_neg_X_eq_self`) if δ and -δ are both roots then (-1)^d P(-x) is monic with root δ,
   so it equals the minimal polynomial P; comparing constant terms, P(-x) = P(x). So in our case
   P(-δ) ≠ 0 for every root δ.
2. (`aeval_sq_eq_zero_of_sqrtIsRational`) substitute x² into p² = q²Q₂Q₄ and count the multiplicity of a
   root δ of P on both sides: left side even; right side 2·(mult in q) + 1 (P is separable) + 0 (P(-δ) ≠ 0)
   + (mult in Q₄(x²)). So δ is a root of Q₄(x²): δ² is a root of Q₄.
3. Hence δ² = β⁴ for some root β of P (Graeffe twice). Choosing such a β for every root gives a map g on
   the finite root set with δ² = g(δ)⁴, and by induction g^m(δ)^(2^(m+1)) = δ². A cycle g^k(y) = y
   (pigeonhole, k ≥ 1) gives y^(2^(k+1) - 2) = 1, so y is a root of unity: contradiction with RootOfUnity.
No Galois theory, no irreducibility of P₂ is needed.

## EvenReduction
`exists_expand_of_comp_neg_X_eq`: P(-x) = P(x) implies P = R(x²) (odd coefficients vanish).
`Admissible.of_expand`, `Reciprocal.of_expand`: R is again monic, irreducible, R(0) = P(0) ≠ 0, not
cyclotomic (a root ζ of Φ_n would give a root √ζ of P with √ζ^(2n) = 1), and reciprocal
(`reverse_expand` from Explore/Expand). `natDegree_lt_of_expand`: deg R < deg P.
`house_sq_of_expand`: house(P)² = house(R). `natDegree_mul_log_house_of_expand`: c(P) = c(R).
`rts_expand`: the roots of R(x²) are ±√γ over the roots γ of R, with multiplicity, so
`countP_offCircle_bind` and `offCircleShare_of_expand`: s(P) = s(R).

## CutSystems (the bookkeeping, BOYD-RECIP3 sec. 4.3-4.4, ported from T9 with one change)
`CutSystems s c d SqrtRational` (s < 1, two complementary arc systems) and `CutSystem c d SqrtRational`
(s = 1). Fields, with their meaning for the cut set of P:
- `capDiscNeedles`: capacity of (closed unit disc ∪ needles), the needles being the outer halves of the
  radial slits through the off-circle roots β², β⁴;
- `capImage₁,₂`: capacity of the image S_i ⊂ circle of the Dirichlet part of system i under the conformal
  map of the outside of (disc ∪ needles) onto the outside of the disc;
- `gapMeasure₁,₂`, `gapCount₁,₂`: total harmonic measure and number of the gaps of S_i;
  `needleMeasure`: harmonic measure of the needles from ∞;
- `robinson_i : capDiscNeedles · capImage_i² < 1 → SqrtRational`: Robinson + Pritsker (Lemmas 5, 8)
  through the identity 2 cap J(E_i) = capDiscNeedles · capImage_i². **This replaces T9's `r4` field
  `1 ≤ capD · capS²`**: the arithmetic half of R4 (that the conclusion is impossible) is now proved;
- `haliste_i`: Haliste's theorem for S_i; `needleCapacity`: (b), Lemma S + one-needle capacity;
  `needleHarmonicMeasure`: (c), Carleman + one-needle harmonic measure; `measure_sum`, `gap_count`: counts.
`CutSystems.inequality`, `CutSystem.inequality`: given ¬SqrtRational, the numbers satisfy Theorem T's
inequality (`arcSystem_bound`, `cos_mul_cos_le_cos_sq`, `exp_neg_div_le_of_one_le`; identical to T9).

## FromPotentialTheory
`PotentialTheoryInput`: for admissible reciprocal P with P(-x) ≠ P(x), the cut-system numbers exist with
`SqrtRational := DimitrovSqrtRational P`, s = `offCircleShare P`, c = d log house P, d = deg P.
`theoremTInequality_of_potentialTheory`: combine with `not_dimitrovSqrtRational`.
`citedTheoremT_of_potentialTheory`: strong induction on the degree, descending through P = R(x²).

## Honest limits
- `PotentialTheoryInput` still quantifies over free real numbers; nothing in Lean ties `capDiscNeedles`
  etc. to actual capacities, because Mathlib has no logarithmic capacity, Green function or harmonic
  measure. As a logical statement it is about as strong as Theorem T for non-even P. What changed is the
  trusted surface: it is now a list of named analytic facts about the cut set of P whose arithmetic
  consequence is refuted in Lean, instead of the final inequality.
- It is weaker than T9's `CutInput` (each `r4` implies the corresponding `robinson` field trivially) and
  needs the cut data only for P not of the form R(x²).
- Not formalised: integrality of √(P₂P₄) at ∞ (an input of Robinson, absorbed into the analytic field).
