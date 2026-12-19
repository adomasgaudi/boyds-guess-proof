# Below-nine Lean interfaces

The declarations in [INTERFACES.lean](INTERFACES.lean) use the namespace `BoydClean.Below`. Each owner exports a theorem of the corresponding bundle type in its own module. [ProofChain.lean](ProofChain.lean) imports those theorems, and [RowRegistry.lean](RowRegistry.lean) supplies the frozen table and its cover.

The common objects are the project’s `rts`, `insideRoots`, `outsideRoots`, `firstIndex`, `kIn`, `house`, `logMahler`, and `plastic`. Root averages count multiset multiplicities and are divided by the full degree, including averages over a restricted side. All root inequalities allow the trial house boundary. The middle argument uses `1/9 ≤ u < 1/3`. Numerical certificates are on closed intervals, with the final row’s factor exclusion using strict `u < 1/3`.

| Owner | Interface | Work |
| --- | --- | --- |
| L1 `BelowProximity` | `Proximity` | Closed-disc finite Blaschke products with equal jets. Include unimodular final Schur remainders. Instantiate with the inside roots and reflected outside roots and prove the Green-potential corollary. |
| L2 `BelowEnergy` | `Energy` | Weighted summability, exact normalized resultant identity, ordered-pair decomposition, nonnegative kernels, diagonal inequalities, and the Green–Fejér comparison. Derive (3) from `Proximity`. |
| L3 `BelowCoefficients` | `Coefficients` | Contractive formal quotient, recursion (5), even and odd Carlson inequalities, the interpolated Parseval penalty, weighted head transport, and (4) from (3). |
| L4 `BelowRadial` | `RadialCaps` | Three-circle interpolation and the closed inner-disc estimate, auxiliary nonvanishing, inward (6), the outer tangent, and the lower bound on the auxiliary log average. |
| L5 `BelowCertificates` | `Certificates rows` | Generate 65 exact rows and prove each row’s circles, factors, inward arithmetic, head and endpoint inequalities, plus coverage. |
| L6 `Assembly` | `SmythMahler` | Adapt the project’s `BoydClean.smythLowerBound`. The endpoint converts `d ≤ 3m` to the required house bound using the logarithmic Mahler upper bound. |
| L7 `Assembly` | `boyd_nonreciprocal_unit`, `boyd_nonreciprocal_unit_strict` | Select Nine, the middle strip or the Smyth endpoint. Assemble the middle strip via (3), (4), (6), and (7). |

## Analytic obligations

- In L1, `SharedJet` represents divisibility of the analytic germ by `z^m`. Reflected outside zeros are `1 / conj a`. The sum in `root_potential` has no division by the degree. See the [pointwise proximity proof](../../below-nine/proximity/proof.md).
- In L2, weight the positive terms indexed by `n + 1`. The exact Fejér expansion places the normalized log of the absolute resultant on the left. Both cross orientations contribute, as expressed by `Energy.pair_decomposition`. The finite-`d` trapezoid yields `J` on each diagonal. See the [resultant and Fejér derivation](../../below-nine/seven/proof.md).
- In L3, reuse `Nine.scaled_closed`, `Nine.scaled_jet_closed`, and `Nine.head_penalty`. The quotient is identified as a formal power series, so a root on the trial radius causes no pointwise (0/0) issue. Use the same series for the exact head, Carlson and the prefix inequalities. `NineWeighted.weighted_prefix_le` and `NineWeighted.weighted_contraction` provide the existing summation-by-parts and Young inequality shapes. Weighted transport takes `Spectral` as a premise alongside `HeadCertificate`, so the tilt and transport-weight monotonicity use the certified range. The head certificate supplies the first-half multiplier bound. The second half and midpoint follow by algebra. See the [weighted head proof](../../below-nine/consolidated/proof.md).
- In L4, `LogCircleCap` is a conditional inequality because real `log 0` is totalized in Lean. Lift to a norm cap for a holomorphic exponential times an auxiliary polynomial product to extend across zeros. `NineTrace.norm_cap_of_log_cap`, `NineTrace.norm_le_of_circle_caps`, and `NineTrace.sum_log_signed_eval_nonneg` provide the starting lemmas. The degree and conjugate-lifting lemmas in `NineTraceExclusion` cover two of the arithmetic exclusions. Trace equality uses equal multiplicity of the lifts of each conjugate, or the corresponding polynomial norm identity. The outward cap uses the derivative upper bound directly in the tangent. This is valid for `xi ≤ C`, and the derivative bound cancels when setting `x = C(1-s)`.

## Generator contract

Read [proximity/columns.json](../../below-nine/proximity/columns.json) in source order. The generator should emit Lean data, finite witnesses and proofs for the following declarations.

1. Emit `rows : Fin 65 → Row`. Parse rational strings exactly, including finite decimals. Use `width → width`, `tilt → tilt`, `head → head`, `carlson → carlson`, `anchor → anchor`, `a → a`, `aSlope → aSlope`, and `b → b`. Map `open_upper` to `openUpper`, defaulting to `false`. The affine line is `a + aSlope * (upper - u) + b*w`.
2. Decode the first cap at depth `-C*upper` as `B`, the next at depth zero as `F`, and the rest as increasing positive-depth pairs in `inwardCaps`. `Row.grid` prepends the zero-depth pair. The 4,160 circle checks cover that grid and one outer circle per row.
3. Divide harmonic and logarithm weight numerators by `10^8`. Harmonics start at degree 2. Store polynomials with integer coefficients, translating the descending JSON lists into Lean coefficients. A shared table may deduplicate the 114 distinct polynomials. Prove that the row references select the exact coefficients and weights.
4. Emit one `LogCircleCertificates` proof per row. Provide finite closed cells covering the full circle, or the upper semicircle together with conjugation symmetry. Enclose radii using certified exponentials at the exact depths, and certify sector bounds using checked rational arithmetic. The [Nine circle generators](../Nine-circles-lean/README.md) demonstrate horizontal cells, fixed-point enclosures and kernel-checked leaf inequalities.
5. Emit `FactorCertificates` using exact product identities, primitive positive-leading irreducible factors, and a per-factor exclusion. House and unit-circle exclusions require a certified root. The final row’s open endpoint permits the degree-three exclusion with equality in `degree * upper ≤ 1`. Other rows require a degree product strictly below 1 when using the degree exclusion.
6. Emit the `InwardArithmetic` and `ScalarCertificates` proofs. Supply closed rational interval covers for the head, each depth strip, the infinite-tail intercept and slope, positivity of the tangent slope and (x)-price, and both endpoint margins. Supply elementary-function enclosure proofs and check each leaf in Lean. `Certificates.cover` must check adjacency and the middle interval’s endpoints. Python and Arb can choose intervals and isolation witnesses. Their outputs become proof inputs checked by Lean.

The project’s [guard](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Reciprocal/check.py) runs the interface check via [stage.py](stage.py). The shared Lean interface has no generated numeric certificate data.

