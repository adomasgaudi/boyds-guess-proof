# BOOK: the clean proof as one book (BEAUTY, 13 Dec 2026; AI-only, unrefereed)

The table of contents of `lean/GodelMonodromy/BoydClean/`, one line per file, in reading order.
Paths are relative to `BoydClean/`. Two umbrellas split the STRICT tree:
- `BoydClean/Proof.lean` imports exactly the 109 files `mainTheorem` needs (its import closure);
- `BoydClean/Extras.lean` imports the 6 STRICT files off that route (marked "extra" below);
- `BoydClean.lean` imports both. `Explore/` and `CrossCheck/` are listed at the end and are not
  imported.

How to read it. Part I is the proof, read top-down: the statement, the main theorem as a case split
into rows, each row, then the reduction every hard row uses (including the project-specific Schur
computations: low-order centres, the crude remainder, the trace of given parameters). Parts II to IV
are textbook chapters (Schur functions, certificates, polynomial basics), read bottom-up in
definition order, with no project-specific file inside them. The appendix is the bookkeeping between
the clean statements and the programs' data; it is read top-down from the one trusted hypothesis
`TrustedInputs`. A file marked "second view" proves again, by another route, something the main line
already has.

The trust boundary. `mainTheorem (H : ∃ trees, TrustedInputs trees)` mentions only clean names:
`SplitTrees` is the type of the split-tree data, and `TrustedInputs` (its first field is `PotentialTheoryInput`, a checklist of named analytic facts) is
stated with the clean copies
of the programs' formulas (`ratioValue`, `roundUp7`, `sinhUpper9`, `cellSinhUpper`, `GridLeaf`,
`stageCertificates`, `annulusCandidates`, `toRealTable`, `verdictThreshold`, `annulusCornerBound`)
and the clean accessors of a raw certificate (`c.sign`, `c.minDegree`, `c.budget`,
`c.annulusRadii`), each equal to the working definition by a proved lemma (`…_eq`). The underlying
data types (`StageSpec`, `CellQ`, `CertRaw`, `QR`) and the data lists are the programs'. P-free is
therefore also working-vocabulary-free, except for these data types.

Vocabulary, one name per concept:
- P monic in ℤ[X] of degree d; its complex roots `rts P` (= `complexRoots` of P over ℝ,
  `rts_eq_complexRoots`); `house P` the largest root modulus; `logMahler P` = x.
- The number of roots in the open unit disc: `kIn P` for P, `insideCount u` for a real
  polynomial u (`kIn_eq_insideCount`, Schur/RootCount); `countInDisc` counts in any disc;
  `chainInside` is what inertia proves equal to it.
- No root on the unit circle: `NoCircleRoot P` for P, `NoRootOnCircle u` for u
  (`noCircleRoot_iff_noRootOnCircle`).
- Schur parameters: `schurParam g j` for a series; `schurParamIn P j`/`schurParamOut P j` for the
  two Schur functions `blaschkeIn`/`blaschkeOut` of P; `schurCohnParam` on the polynomial side.
  Everything built from given parameters says "param": `paramTrace`, `ParamVerdict`,
  `ParamBoxBound`, `paramRadiusCap`, `paramFraction`, `paramNumerator`, `paramQuad`.
  The word "layer" is no longer used.
- One constant L0: `certL0 : ℝ` (Rows/CertRow/Region), with its rational `certL0q`
  (`certL0_eq_cast`); the working names `L0q`, `L0R` occur only in `_eq` lemmas.
- Traces: `skewTrace P n` = S_n = `insideTrace` + `outsideTrace` (I_n + O_n); `firstIndex P` = m.
  `skewPowerSum` is the same sum over a multiset of roots; `powerSum` and `intPowerSum` are the
  search row's Newton power sums (ordinary, not skew).
- Signs: still two types (see BEAUTY.md, "not done"): `sig : ℤ` with `sig = 1 ∨ sig = -1` in the
  acceptance tests and the appendix, `sign : ℝ` in `CertData`, `skewSign P : ℤˣ`.

## Part 0. The statement
- `Basic/Theta.lean`: the plastic number θ, its defining cubic, and the numerical facts the rows use
  (θ^{3/2} < 2, θ^{3/2} < 61/40, log θ < 0.282).
- `Statement.lean`: Boyd's inequality `BoydIneq`, admissible and reciprocal polynomials, `kIn`,
  `logMahler`, the nine proved rows `ProvedRow`, and `MainTheoremStatement`.

## Part I. The proof

### The main theorem
- `MainTheorem.lean`: `mainTheorem`: from the P-free hypothesis `TrustedInputs`, Boyd's inequality on
  every proved row, by a case split in the order reciprocal, |P(0)| ≥ 2, d ≤ 31, d ≤ 3k, k = 1,
  certificate rows. The file holds only this case split; the row inputs it needs come from
  `Appendix/RowInputs`.

### The rows
- `Rows/NonUnit.lean`: |P(0)| ≥ 2 gives house^d ≥ |P(0)| ≥ 2 > θ^{3/2}.
- `Rows/Reciprocal/Row.lean`: reciprocal P, from Theorem T (`CitedTheoremT`) and the share of roots
  off the circle.
- `Rows/Reciprocal/FromPotentialTheory.lean`: `PotentialTheoryInput`, the trusted analytic checklist,
  and `citedTheoremT_of_potentialTheory`: every algebraic step from it to Theorem T is proved.
- `Rows/Reciprocal/CutSystems.lean`: the two cut-system structures (Robinson's capacity criterion,
  Haliste's estimate, the needle capacity and harmonic-measure formulas, arc counting) and the
  inequality they give.
- `Rows/Reciprocal/DimitrovIrrational.lean`: for odd-type P, Dimitrov's square root over the Graeffe
  iterates is irrational, so Robinson's alternative is excluded.
- `Rows/Reciprocal/EvenReduction.lean`: P(−z) = P(z) reduces to P = R(z²) with the same share and
  the same d·log house.
- `Rows/Reciprocal/Graeffe.lean`: the Graeffe transform Q(z²) = ±P(z)P(−z) and its roots.
- `Rows/Reciprocal/RootOfUnity.lean`: roots of an admissible P are not roots of unity.
- `Rows/Reciprocal/Numerics.lean`: the inequality of Theorem T fails whenever d·log house ≤ 0.423.
- `Rows/Reciprocal/Kronecker.lean`: an admissible polynomial has a root off the unit circle.
- `Rows/Search/Row.lean`: d ≤ 31 from the search class: every survivor is cyclotomic or in Boyd's
  family, which attains equality.
- `Rows/Search/Certificate.lean`: the program's output and its tags turned into `SearchClass`.
- `Rows/Search/Classify.lean`: divisors of x^n − 1 are cyclotomic; family members have a root with
  |β|^d = θ^{3/2}.
- `Rows/Search/Normalise.lean`: P or (−1)^d P(−x) has a non-negative subleading coefficient.
- `Rows/Search/Radii.lean`: the program's radii ρ_d pass the start-up test, checked by evaluation.
- `Rows/Search/Prune.lean`: under not-Boyd the scaled power sums form a positive Toeplitz form, so
  the program's pruning test is sound.
- `Rows/Search/Newton.lean`: Newton's identities; integer power sums satisfy the program's recursion.
- `Rows/Search/IntLists.lean`: integer coefficient lists and their polynomials.
- `Rows/Smyth/Row.lean`: d ≤ 3k from Smyth's inequality c³ + c² ≤ 1 for c = 1/M(P).
- `Rows/Smyth/Core.lean`: Smyth's case split on the first non-zero coefficient of the integer series.
- `Rows/Smyth/Bounds.lean`: second-order and four-point consequences of "multiplication by a Schur
  function is a contraction".
- `Rows/Smyth/Inequalities.lean`: the two closing real inequalities (constants 5/4 and 40/53).
- `Rows/OneInsideRoot/Row.lean`: k = 1, from the Dufresnoy–Pisot depth bound and "degree n means n Schur
  parameters".
- `Rows/OneInsideRoot/Reflection.lean`: z ↦ −z keeps Schur functions and squared Schur parameters.
- `Rows/CertRow/Row.lean`: the certificate rows `CertificateRow` (k = 2, 3; k = 4, d ≥ 44; k = 5,
  d ≥ 75): a `CellCertificate` contradicts not-Boyd.
- `Rows/CertRow/Cell.lean`: the verdict on one cell: |S_m| ≥ m against Lemma S0 and the remainder.
- `Rows/CertRow/Region.lean`: the constant `certL0` (the programs' L0 = 0.4218070, as a real number);
  not-Boyd puts (1/d, log M) in the phase triangle under it.
- `Rows/CertRow/Accept.lean`: the acceptance tests for one cell (skip, m = 1, m = 2, crude, box).
- `Rows/CertRow/Box.lean`: the box test: P's inside traces are a point of the `paramTrace` box.

### The reduction (the quantities S_m, I_m, O_m and the two Schur functions)
- `Reduction/LemmaS0.lean`: Lemma S0, |S_m| ≤ 4m·sinh(log M), hence log M > 0.
- `Reduction/IndexBound.lean`: the index bound m ≤ min(k, d − k), from rigidity of Schur functions.
- `Reduction/ParamDifference.lean`: S_m as the difference of two affine parameter terms (second view of
  Lemma S0).
- `Reduction/Remainder.lean`: `RemainderBound`, the gap between I_m and its leading term: crude for
  every m, closed forms for m = 1, 2.
- `Reduction/SchurParams.lean`: `schurParamIn`, `schurParamOut`; c_in and c_out agree below m and share
  m Schur parameters.
- `Reduction/InsideOutside.lean`: the two Schur functions c_in, c_out of P and c_in = f·c_out.
- `Reduction/SignedBlaschke.lean`: a signed Blaschke product of a polynomial with all roots inside.
- `Reduction/RootPolys.lean`: the real polynomials of the inside roots and of the reflected outside
  roots.
- `Reduction/SchurTriple.lean`: the triple (f, c_out, c_in) shared by the Smyth, k = 1 and
  certificate rows.
- `Reduction/LowOrderCentre.lean`: the first centres and log-coefficient recursions in closed form.
- `Reduction/CrudeRemainder.lean`: the crude bound on log-coefficients beyond the known parameters.
- `Reduction/ParamTrace.lean`: `paramTrace`, the log-coefficients of the Schur function with given
  parameters, and `paramRadiusCap`, the cap on the m-th parameter radius used by the box test.
- `Arith/LogSeries.lean`: the integer series f = εP/P*, the skew traces S_n, the first index m, and
  quantisation |S_m| ≥ m.
- `Arith/Splitting.lean`: S_n = I_n + O_n.
- `Arith/RootSums.lean`: log-coefficients of a Blaschke quotient are skew power sums.
- `Arith/EulerDerivFactors.lean`: the Euler operator on linear factors and products.
- `Arith/ResultantLog.lean`: Σ log|F(β)| over the roots of P is log|Res(P, F)| ≥ 0.

## Part II. Schur functions (textbook chapter)
- `Schur/Contraction.lean`: Schur functions as contractions; coefficient bounds.
- `Schur/Mobius.lean`: the Möbius map of a Schur function.
- `Schur/Shift.lean`: division by z.
- `Schur/Algorithm.lean`: the Schur step, its inverse, the Schur sequence and parameters.
- `Schur/Locality.lean`: the first n Schur parameters depend only on the first n coefficients.
- `Schur/Rigidity.lean`: |g(0)| = 1 forces g constant, so Schur functions agreeing in their
  parameters up to the first unimodular one are equal.
- `Schur/LogDerivCoeff.lean`: log-derivative coefficients; a series is determined by them.
- `Schur/Affine.lean`: the m-th coefficient is affine in the m-th parameter (Schur's parametrisation).
- `Schur/Transfer.lean`: extra, second view: the same affine law from a product of 2×2 transfer matrices.
- `Schur/Blaschke.lean`: the Blaschke quotient u*/u; degree n means n Schur parameters.
- `Schur/SchurCohn.lean`: the Schur–Cohn algorithm on polynomials with all roots inside.
- `Schur/SchurCohnRecursion.lean`: (1 − γ²)u = z·step(u) + γ·step(u)*, the identity behind every
  count.
- `Schur/RootCount.lean`: `insideCount`, `outsideCount`, `countInAnnulus` as filters of the roots;
  `kIn_eq_insideCount`, `rts_eq_complexRoots`, `noCircleRoot_iff_noRootOnCircle` tie them to P;
  `countInDisc` is the only count by disc.
- `Schur/ContractiveStep.lean`: a step with |γ| < 1 removes exactly one inside root (Rouché by
  Jensen and a homotopy).
- `Schur/Inertia.lean`: the inertia theorem: inside roots = positive partial products ∏(1 − γ_j²).
- `Schur/SchurCohnElementary.lean`: second view: the all-inside converse by direct induction.
- `Schur/SchurCohnConverse.lean`: the all-inside converse as the corner of inertia.
- `Schur/Confinement.lean`: dilation; roots in an annulus from two Schur–Cohn tests (Lemma A).
- `Schur/CountedConfinement.lean`: extra: root counts in discs and annuli from chain counts of
  dilates.
- `Schur/ParamFraction.lean`: the Schur–Cohn algorithm run backwards rebuilds the polynomial.
- `Schur/Toeplitz.lean`: positive Toeplitz forms of power sums; the Hankel corner is bounded by them.
- `Schur/Complex/BlaschkeFactor.lean`: extra: complex Blaschke factors are Schur functions.
- `Schur/Complex/RealPart.lean`: extra: the real part of a complex Schur function.

## Part III. Certificates (textbook chapter)
- `Certificate/CertData.lean`: a certificate F with its budgets and the 16 checkable conditions.
- `Certificate/CertBound.lean`: `certBound`, the bound computed from the four budget numbers.
- `Certificate/WeakDuality.lean`: weak duality for the per-root budget.
- `Certificate/CertLemma.lean`: the certificate lemma: sign·O_n ≤ certBound.
- `Certificate/SmallHouse.lean`: d·log house < L0 bounds log M and every inside root from below.
- `Certificate/CertSums.lean`: the sums of the statistic and of the budget over the roots.
- `Certificate/RootBounds.lean`: from circle budgets to the budget at each root.
- `Certificate/RadialMono.lean`: |F(re^{iθ})| increases in r ≥ 1 when all roots of F are on the circle.
- `Certificate/SinhRatio.lean`: sinh y / y is increasing and at least 1.
- `Certificate/StripMaxPrinciple.lean`: the maximum principle on a strip, for periodic norms.
- `Certificate/AnnulusMax.lean`: the maximum principle on the outer and inner annuli.
- `Certificate/Corner.lean`: the bound is affine in each cell variable, so its maximum is at a corner.
- `Certificate/CellBound.lean`: sign·O_n on a whole cell, by a certificate or the trivial bound.
- `Certificate/AnnulusCert.lean`: the annulus variant: inside roots confined to an annulus.
- `Certificate/InsideConfinement.lean`: P's inside Schur parameters rebuild
  its inside polynomial, whose roots then lie in the confirmed annulus.
- `Certificate/CyclotomicCert.lean`: extra: products of cyclotomic polynomials are certificate
  shapes.

## Part IV. Polynomial basics
- `Basic/Roots.lean`: roots, the house, inside and outside roots, log M ≤ (d − k)·log house.
- `Basic/UnitCircle.lean`: a non-reciprocal admissible P has no root on the unit circle.
- `Basic/Reverse.lean`: the reverse polynomial.
- `Basic/ComplexEval.lean`: evaluation of the reverse and of conjugates; complex factorisation.
- `Basic/RealRootPoly.lean`: a real polynomial from a conjugation-closed set of roots.
- `Basic/EulerDeriv.lean`: the Euler operator z·d/dz on power series.
- `Basic/Hyperbolic.lean`: monotonicity of y·cosh y − sinh y, tanh y ≤ y, 4 sinh x in terms of e^{−x}.
- `Basic/MahlerRadius.lean`: Jensen at two radii: the Mahler measure counts roots in a disc.
- `Basic/Ronkin.lean`: extra, second view: the Ronkin function is convex with slopes k and d,
  which gives log M ≤ (d − k)·log house again.

## Appendix. Bookkeeping between the clean statements and the programs
- `Appendix/TrustedInputs.lean`: the one trusted hypothesis: seven P-free fields over program data.
- `Appendix/RowInputs.lean`: from `TrustedInputs` to the inputs of the rows: the search class for
  d ≤ 31 and a `CellCertificate` on every certificate row (standard, kernel-checked or annulus).
- `Appendix/ProgramDefinitions.lean`: clean copies of the program's formulas, each equal to the
  working definition.
- `Appendix/CellBoundTable.lean`: the outside bound table: trivial bound or best certificate corner.
- `Appendix/CertRowRoute.lean`: the standard route: stage, cell and leaf give a `CellCertificate`.
- `Appendix/AnnulusRoute.lean`: the k = 4, d = 44..48 route through confined inside roots.
- `Appendix/StageGrid.lean`: the grid geometry: every (1/d, log M) lies in a leaf of a stage.
- `Appendix/StageCover.lean`: kernel-checked facts: the stages are well formed and cover all d.
- `Appendix/ProgramCellBound.lean`: the table bound bounds sign·O_n on every leaf.
- `Appendix/ProgramVocabulary.lean`: the program's acceptance equals `CellAccepted`.
- `Appendix/ProgramIdentities.lean`: three program formulas equal their clean definitions.
- `Appendix/ParamBox.lean`: the program's box claims equal `ParamBoxBound`.
- `Appendix/CentreTable.lean`: the program's centre polynomials C_1..C_5 are the clean centres.
- `Appendix/KernelCertificates.lean`: the kernel-checked k = 2 certificates as clean certificates.
- `Appendix/DufresnoyPisotTree.lean`: the depth bound from eight kernel checks; the k = 1 row.
- `Appendix/DufresnoyPisotCheck.lean`: soundness of the tree's node check.
- `Appendix/FractionFreeSchur.lean`: the fraction-free Schur algorithm the tree check runs.
- `Appendix/CoefficientLists.lean`: soundness of the list arithmetic and interval sign tests.

## Not in the umbrella
- `Explore/` (EXPLORATORY track): Cayley, Counts, Covering, Echo, GroundState, Induced,
  InducedSeries, Expand (z ↦ z^q on reverses and power series, moved out of Basic), Inertia (the refuted naive count), MassGap, SplitConfinement, CountedConfinement,
  Window. See `explain/Explore.*.md`.
- `CrossCheck/` (faithfulness): R1, R1Affine, R2, R3, R3Cells, R3Confine, R4, R5, Inertia,
  WorkingIdentities, ProgramRowInputs, ConfinementTest. Each proves that a clean statement implies,
  or equals, its working counterpart; `CrossCheck/R5` derives the working assembly from the clean
  inputs.
