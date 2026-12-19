# Below-nine radial module

These modules use `BoydClean.Below` for the shared row parameters and `BoydClean.BelowRadial` for the proofs.

| Declaration | Statement |
| --- | --- |
| `signed_power_sum_eq_nsmul` | If a monic irreducible rational factor vanishes at one signed power, there is a positive integer n such that every additive test sum over the signed powers equals n times the test sum over the factor roots. |
| `signed_powers_eq_nsmul` | The multiset of signed powers equals n copies of the factor's complex-root multiset for some positive n. |
| `mismatch_eq_zero_of_equal_traces` | Equality of the direct and reciprocal factor traces implies `skewTrace P m / (m : ℝ) = 0`. The two signs are handled using η⁻¹ = η. |
| `signed_factor_coeff_zero` | The constant coefficient of a monic irreducible signed-power factor of an algebraic unit is 1 or −1. |
| `signed_eval_ne_zero_of_row` | For a nonreciprocal unit with small house and index ratio admitted by the row, the signed powers are nonzeros of each auxiliary polynomial with a `RowExclusionCertificate`. |
| `row_nonvanishing` | The shared integer certificates give the same conclusion. Positivity of the leading coefficient and primitivity make a factor vanishing at an algebraic integer monic, and the coefficient identity implies equal direct and reciprocal traces. |
| `row_log_average` | `moment P 1 + ∑ j ∈ Icc 2 r.N, r.gamma j * moment P j ≤ rootAvg P (rts P) (fun a => r.V (beta P a))`. |
| `row_inside_cap` | `r.V z - r.kappa t * fIn r.width r.tilt w t ≤ r.A t + (r.b : ℝ) * w` under the row certificates, the positive-depth modulus condition, nonvanishing, and the L2 energy interface. |
| `fOut_deriv_le`, `fOut_tangent` | `deriv (fOut L h) C ≤ -2 / C + h / (2 * C ^ 2)` and `fOut L h C + deriv (fOut L h) C * (ξ - C) ≤ fOut L h ξ` for spectral parameters and 0 < ξ ≤ C in the tangent theorem. |
| `radialCaps` | The shared L4 interface `BoydClean.Below.RadialCaps`. |
| `root_average_bound` | Integrating the two pointwise bounds gives sA + (1 − s) × outBase + xPrice × log M(P) as an upper bound on the root average net of both radial costs. |
| `margin_pos_between` | Positivity at t and 1 − t implies positivity at any s in [t, 1 − t]. |
| `house_pow_gt_of_row` | The L1–L4 interfaces and an admitted certified row imply `Real.exp C < house P ^ P.natDegree`. |
| `house_pow_gt_of_cover` | The L1–L3 interfaces and the shared certificate cover imply the same strict bound for 1/9 ≤ u(P) < 1/3, using this implementation of L4. |

The degree exclusion uses the existing composition proof of (d ≤ e m), with a strict test at a closed upper endpoint and a weak test at an open endpoint. The remaining exclusions are equal traces, a factor root above the powered comparison radius, a unit-circle factor root, and a constant coefficient different from both 1 and −1.

The circle argument clears the rational auxiliary weights in a holomorphic product. This makes the norm caps meaningful on boundary circles that pass through an auxiliary zero. Inside the unit circle, a consecutive pair in the frozen grid gives a bound in the powered depth y = uw. At the final cap, the bound on log cosh(uw) and the tail slope certificate control the entire enclosed disc.

The final theorem takes the coefficient inequality, energy estimates and row certificates through the shared interfaces as explicit hypotheses. Certification of the 65 numerical rows and proofs of the upstream interfaces are separate deliverables.

The entry points, with the shared namespace open, have these types.

```lean
theorem radialCaps : RadialCaps

theorem house_pow_gt_of_row (rad : RadialCaps) (eng : Energy)
    (coeffs : Coefficients) (prox : Proximity)
    {P : ℤ[X]} (hP : NonReciprocalUnit P)
    {r : Row} (hu : r.Admits (u P)) (cert : RowCertificates r) :
    Real.exp C < house P ^ P.natDegree

theorem house_pow_gt_of_cover (eng : Energy) (coeffs : Coefficients)
    (prox : Proximity) {rows : Fin 65 → Row} (certs : Certificates rows)
    {P : ℤ[X]} (hP : NonReciprocalUnit P)
    (hlo : (1 / 9 : ℝ) ≤ u P) (hhi : u P < 1 / 3) :
    Real.exp C < house P ^ P.natDegree
```

## Guarded checking

From Desktop/coding, use the same Python guard and Lean library search paths as the nine-row staging script. Stage the shared `INTERFACES` module, then `Exclusion`, `Radial` and `Final`. You can stage the interface into this directory's `objects` folder while reading its source from `../Below-integration`. Keep `objects` first on `LEAN_PATH`, followed by the shared interface objects, nine-row staging objects, and the project and Mathlib libraries. Use `--root` for the source directory and `-j2`.

The source files contain `#print axioms` commands for the main declarations. See `verification.log` for the compiler outcome and axiom audit.
