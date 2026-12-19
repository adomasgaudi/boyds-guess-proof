# Boyd scalar contradiction for d ≥ 9k

[Scalar.lean](Scalar.lean) proves that the scalar margin exceeds `0.00001690` on each closed interval in the four-row table. The last interval ends at `1/9`. The bound uses rational Taylor polynomials, with one-sided finite differences to propagate the rational bounds at the left endpoints. The proof uses the upper energy and trace envelopes and the lower trace envelope for the positive squared-trace term.

`BoydNine.scalarContradiction` accepts (7), nonnegative `L`, `0 ≤ u ≤ 1/9`, and the four row-wise implications in (8). `scalarContradictionAt` accepts the conditions for one row. `traceCap_eq` gives the expression for (8) with division by `U` at the end. The definitions and theorems use the exact constants from the paper.

The coefficient, energy, and signed-trace arguments must supply (7) and (8) for the application to a polynomial. This file closes the scalar step.

## Recheck

From `Desktop/coding/godel-monodromy/lean` in PowerShell, run

```powershell
$env:Path = "$env:USERPROFILE\.elan\bin;$env:Path"
python -B GodelMonodromy/BoydClean/Reciprocal/check.py '../../output/boyd-wedge/review/Nine-scalar/Scalar.lean' --check
```

Lean reports only `[propext, Classical.choice, Quot.sound]` for `scalarMargin` and `scalarContradiction`.