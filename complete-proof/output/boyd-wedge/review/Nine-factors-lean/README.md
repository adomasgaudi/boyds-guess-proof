# Lean certificates for the remaining Boyd factors

`BoydClean.Nine.remainingFactorCertificates : RemainingFactorCertificates` proves the factor hypothesis of the staged nine-to-one Boyd theorem. For every complex zero of auxiliary row 4, 6, 7, 10 or 11, Lean supplies its monic irreducible minimal polynomial over ℚ and proves that its degree is below nine or that it has a root of modulus strictly greater than `1049 / 1000`.

`NineSchur.lean` proves the closed-unit-disc coefficient bound and the Schur–Cohn step using the complex root factorization. It checks the integer coefficients after scaling the variable by `1049 / 1000` and clearing denominators. The absolute constant coefficient exceeds the absolute leading coefficient at degrees 8, 7, 5, 7 and 5 for rows 4, 6, 7, 10 and 11 respectively. Lean evaluates the five finite checks with `decide +kernel`. [Schur–Cohn proof](NineSchur.lean)

`NineRemainingFactors.lean` verifies the polynomial identities against the staged auxiliary table. Row 10 splits as `(X + 1)` times the degree-nine candidate. For each degree-nine candidate, a monic rational divisor of degree at least nine must be the whole candidate. A proper degree-nine divisor of the degree-ten candidate in row 4 would leave a monic integer linear quotient by Gauss's lemma. The unit constant coefficient would force a root at `1` or `-1`, and Lean verifies that both evaluations are nonzero. [Factor proof](NineRemainingFactors.lean)

## Reproduce the check

Run the command from `Desktop/coding` after building the staged objects. [Staging instructions](../Nine-integration/README.md)

```powershell
python -B output/boyd-wedge/review/Nine-factors-lean/verify.py
```

The launcher uses the pinned Lean toolchain from `godel-monodromy/lean`, the project's Mathlib and staged object paths, and the admission and compiler lock in `BoydClean/Reciprocal/check.py`. It builds both modules into `objects/`. Both guarded checks passed. The axiom audit reports only `propext`, `Classical.choice`, and `Quot.sound`. [Verification log](verification.log)

## Integration status

The staged code already handles row 5 by low-degree factorization and row 15 by divisibility into `X ^ 22 - 1`. The theorem `BoydClean.Nine.house_pow_gt_of_nine_of_log_caps` supplies the full factor bundle to the staged endpoint. Its remaining certificate hypothesis is `LogCircleCertificates`, the eight circle inequalities.
