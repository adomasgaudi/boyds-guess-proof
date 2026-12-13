# Rows other than the certificate rows (R4, written by R2, revised by R4b; paper draft, AI-only)

Every row theorem concludes `BoydIneq plastic P`, where `plastic` is the real root θ of θ³ = θ + 1 (Basic/Theta). Basic/Theta speaks only about `plastic` (`plastic_gt_one`, `plastic_lt`, `plastic_le_of_cubic`, `plastic_rpow_three_halves_lt`, `log_plastic_lt`, ...); the one statement about an arbitrary root is `eq_plastic` (any real root of the cubic is `plastic`). The working tree states its rows for any θ with θ³ = θ + 1; the cross-checks pass between the two with `boydIneq_iff_plastic`.

Where the nine disjuncts of `ProvedRow` live:

| disjunct | row | file |
|---|---|---|
| reciprocal | `row_reciprocal` | Rows/Reciprocal (input: cited Theorem T) |
| \|P(0)\| ≥ 2 | `row_nonunit` | Rows/NonUnit |
| d ≤ 31 | `row_small_degree_of_certificates` | Rows/Search (input: search program output) |
| d ≤ 3k | `row_many_inside` | Rows/Smyth |
| k = 1 | `row_one_inside` (d ≥ 9; d ≤ 8 is inside d ≤ 31) | Rows/OneInsideRoot |
| k = 2, 3; k = 4, d ≥ 44; k = 5, d ≥ 75 | certificate rows | not in Rows/. R3's Certificate/ chapter has the certificate lemma and the cell bound; R5 is writing the certificate rows (Rows/CertRow) and the assembly that will prove `MainTheoremStatement` (planned, not yet in the tree at 03:10). |

## Notation
- P monic of degree d, roots β; `house P` = max |β|; k = `kIn P` = number of roots in the open unit disc; x = `logMahler P` = Σ_{|β|>1} log|β|; c = e^{−x} = 1/M.
- f = `recipRatio P` = εP/P* ∈ ℤ⟦z⟧, f(0) = 1 (Arith's a_n are the coefficients of f). In Smyth's argument the integer series is called A and its coefficients A_n; for the triple of P, A = f.
- c_in = `blaschkeIn P`, c_out = `blaschkeOut P` (Schur functions with c_in(0) = c_out(0) = c); `schurParamIn P j`, `schurParamOut P j` are their Schur parameters γ_j.
- In the search row, `revCoeff P d j` is the coefficient of x^{d−j} (so revCoeff 1 is the subleading coefficient and revCoeff d = P(0)). `Normal` asks revCoeff 1 = `P.coeff (d − 1)` ≥ 0 and P(0) = ±1.

## Rows/NonUnit.lean — |P(0)| ≥ 2

`two_le_abs_of_not_isUnit`: a non-zero integer that is not ±1 has |n| ≥ 2. `row_nonunit`: house^d ≥ ∏|β| = |P(0)| ≥ 2 > θ^{3/2}.

## The shared triple (Reduction/SchurTriple.lean)

One object serves three rows (insight A3): the Schur triple of P, `schurTriple_of_unit`: A = f = εP/P* ∈ ℤ⟦z⟧, g = c_out, h = c_in, with h = A·g and g(0) = c = e^{−x}. The Smyth row applies Smyth's inequality to it; the k = 1 row uses its swap (c_out = f⁻¹·c_in); the certificate rows read their traces off the same pair (c_in, c_out). The file lives in Reduction/ because it is about P's configuration, not about one row.

- `SchurTriple A g h c` bundles the hypotheses: g and h are Schur functions, h = A·g with A ∈ ℤ⟦z⟧, A(0) = 1, g(0) = c. Coefficients of h = A·g when A has a gap: `coeff_of_gap` (A_i = 0 for 0 < i < n gives h_n = g_n + A_n c) and `coeff_of_one_gap` (one non-zero A_k inside the gap gives h_n = g_n + A_k g_{n−k} + A_n c). Both come from the ring-generic `coeff_mul_of_gap`, `coeff_mul_of_one_gap`. `abs_coeff_sub_le`: |h_n − g_n| ≤ 2(1 − c²) (first-order bounds on both). `swap`: (A⁻¹, h, g, c) is again a triple; `coeff_invOfUnit_of_gap`: A⁻¹ has the same gap with A⁻¹_n = −A_n.
- Rows/Smyth/Bounds.lean: the four-point (and, as its special case x_3 = 0 on {0, n, 2n, 3n}, the three-point) and second-order consequences of "multiplication by g is a contraction on every truncation" (finite sections of the Toeplitz operator).
- Rows/Smyth/Inequalities.lean: the two final real inequalities. `cubic_le_one_of_quadratic_bound` (regular case: a quadratic in y = h_k or −g_k) and `cubic_le_one_of_four_point_family` (irregular case: a two-parameter family of four-point inequalities; the parameter β = c(c − x + cγ)/(2(1 − c²)) optimises the second test coordinate, and what is left is a quadratic in γ whose discriminant identity gives 40c⁴ − 93c² + 40 < 0 when c³ + c² > 1, because then c > 40/53). The constants 5/4 and 40/53 come from Smyth's test vector (1, γ, ∓1, β) on the indices {0, m, k, m + k}.
- Rows/Smyth/Core.lean, the case split. Let k be the first index with A_k ≠ 0.
  - |A_k| ≥ 2: h_k − g_k = A_k c and the first-order bounds give 2c ≤ 2(1 − c²), so c < 3/4 (the Lemma S0 argument with a better contrast).
  - A_k = 1: `smyth_regular` if A_i = 0 for k < i < 2k (second-order bounds at index 2k, sign of A_{2k}); otherwise `smyth_irregular` at the first l ∈ (k, 2k) with A_l ≠ 0 (|A_l| ≥ 2 is excluded by first-order bounds, A_l = ±1 goes through the four-point family). `smyth_of_first_coeff_one` does the split.
  - A_k = −1: `smyth_core` applies the A_k = 1 case to the swapped triple.
  No heartbeat override is needed.
- Rows/Smyth/Row.lean: `smyth_cubic` (Smyth's inequality on P's triple) (c³ + c² ≤ 1), `smyth` (θ ≤ M, via `plastic_le_of_cubic`), `row_many_inside` (d ≤ 3k: log θ ≤ x ≤ (d − k) log house ≤ (2d/3) log house).

The complex Blaschke factorisation of Smyth's original proof (`IsSchurC`, `blaschkeFactor`, `rePart`) is not used by any row; the files moved to Schur/Complex/ (R1's, imported only by CrossCheck/R1).

## Rows/OneInsideRoot — one inside root (k = 1), d ≥ 9

Input `DufresnoyPisotDepthBound` (P-free; T8's `DPTree` in clean words, named after the Dufresnoy–Pisot tree search it encodes): no integer series f with f(0) = 1 and Schur function g with g·(1 − cz) = f·(c − z), 40/61 < c < 1, has its first eight Schur parameters all inside (−1, 1).

Status: proved. T8 proved its statement by a finite kernel check in the working tree (`BoydTeam.T8.dpTree_proved`). Appendix/DufresnoyPisotTree.lean shows the clean and T8 statements are equivalent (`dufresnoyPisotDepthBound_iff_T8`) and re-exports the proof under a clean name, `theorem dufresnoyPisotDepthBound : DufresnoyPisotDepthBound`, together with the unconditional row `row_one_inside_proved`. The Appendix (R5's folder; the file was proposed to R5 in R5.md, and R5 may move or rename it) is where clean statements meet the working tree's kernel data, so a cold reader of Rows/ sees the hypothesis and finds its proof there, not in a cross-check.

Proof of the row (`row_one_inside`), through the triple instead of T8's complex glue:
- not Boyd ⟹ M ≤ house^{d−1} < θ^{3/2} < 61/40 (`plastic_rpow_three_halves_lt`), so c = 1/M > 40/61; and c < 1 since x > 0 (`logMahler_pos`, from Lemma S0).
- `exists_depth_quotient`: for k = 1, c_in is a single real Blaschke factor ±(z + a)/(1 + az) with |a| = c (`blaschkeIn_mul_of_kIn_eq_one`). With E = f⁻¹ ∈ ℤ⟦z⟧ (the swapped shared triple, from Reduction/SchurTriple), c_out = E·c_in, so c_out·(1 − cz) = E·(c − z), after z ↦ −z if the inside root is negative (`reflectZ`, which preserves Schur-ness and the squares of Schur parameters: OneInsideRoot/Reflection). The witness keeps the squared parameters of c_out.
- The depth bound then forces a unimodular parameter among γ_0..γ_7, but c_out has d − 1 ≥ 8 non-unimodular paramList (n-layer theorem): contradiction.

So the k = 1 row is the index-bound argument with the depth of the outside medium measured against an explicit finite tree. Mathlib's Mahler measure and T8's rotation of complex Blaschke products are not needed. (The folder was called Pisot: P* has one root outside the disc, a Pisot-type reverse, but the code never reverses P, so it is named by k = 1.)

## Rows/Reciprocal — P* = ±P

- Kronecker.lean: an admissible P has a root off the unit circle (`exists_root_off_circle`; all roots of modulus 1 ⟹ roots of unity ⟹ cyclotomic, via Mathlib's number-field embeddings). Hence the share s of roots off the circle is positive (`offCircleShare_pos`).
- Row.lean: `CitedTheoremT` is a cited hypothesis (BOYD-RECIP3 Theorem T, a capacity bound in the style of Robinson, Dimitrov and Haliste; project theorem, AI-refereed once): for admissible reciprocal P, with c = d·log house P, `TheoremTInequality s c` holds. The earlier hypothesis s > 0 is dropped (it is always true); the cross-check supplies it to T9's version. `row_reciprocal`: house ≥ 1 for every admissible P (P(0) is a non-zero integer), so c ≥ 0, and not Boyd ⟹ c ≤ 0.423; no split on |P(0)| is needed (`log_plastic_lt`: log θ < 0.282), and Numerics.lean (which also holds the definition `TheoremTInequality`) shows it fails for every 0 ≤ s ≤ 1, 0 ≤ c ≤ 0.423 (`not_theoremTInequality`, from `theoremTInequality_fails_of_lt_one` and `_of_eq_one`) (margin about 10⁻³, by `Real.cos_bound`, `Real.exp_bound` and π > 3.141592).

The capacity bookkeeping of T9 (CutData, Haliste, Robinson statements) is not ported; it does not change the row's hypothesis.

## Rows/Search — degree d ≤ 31

Two P-free inputs, both statements about integers:
- `SearchProgramOutput d ρ L`: the one trusted program claim (`rigor_search.js`). Every monic P of degree d with P.coeff (d − 1) ≥ 0 and P(0) = ±1 whose Newton power sums pass all Toeplitz tests at scale ρ has its coefficient vector in L.
- `CertOK d cert = true`: tags (split / cyclotomic divisor / family member) for every entry, checked by evaluation.

`searchClass_of_cert` turns them into `SearchClass d ρ`: every irreducible survivor is cyclotomic or in Boyd's family x^{3k} ± x^{2k} ∓ 1.

Maths:
- Newton.lean: Newton's identities; the integer power sums satisfy the program's recursion (`newtonSeq_intPowerSum`). The row uses only this direction: the program claim quantifies over every sequence satisfying the recursion.
- Prune.lean: `StartupOK ρ d` says ρ > 0 and θ³ ≤ ρ^{−2d}. Under not-Boyd every root lies in |β|^{2d} ≤ θ³, so the start-up condition puts ρβ in the closed disc. Then the power sums form a positive Toeplitz form and the Hankel corner is bounded by it (R1's `toeplitz_psd`, `abs_hankelForm_le_toeplitzForm`). This is the third use of the Schur chapter (integer data in a Schur ball).
- Normalise.lean: P or (−1)^d P(−x) has P.coeff (d − 1) ≥ 0, with the same root moduli.
- Classify.lean: a survivor dividing x^n − 1 is cyclotomic (excluded); a family member has a root with |β|^d = θ^{3/2} exactly (the cubic x³ + x² − 1 has a root with |α|² = θ), so Boyd's family attains equality.
- Radii.lean: the program's radii ρ_d = p_d/2^30 pass the integer start-up check `rhoOK` for d = 1..31 (kernel evaluation), and `rho_startup` turns `rhoOK` into `StartupOK` (with y = ρ^{−2d} − 1 rational, y³ − y − 1 ≥ 0 gives θ ≤ y, so θ³ = θ + 1 ≤ ρ^{−2d}).
- Row.lean: `row_small_degree` from `SearchClass d ρ_d`, d = 1..31; `row_small_degree_of_certificates` from CertOK + SearchProgramOutput.

## External inputs, by status
| input | status | where it is discharged |
|---|---|---|
| `DufresnoyPisotDepthBound` | proved (kernel check, working tree) | Appendix/DufresnoyPisotTree `dufresnoyPisotDepthBound` |
| `CitedTheoremT` | cited theorem | not in Lean |
| `SearchProgramOutput` | trusted program output (`rigor_search.js`) | not in Lean; `CertOK` is checked by evaluation |
