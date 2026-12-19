# Boyd · Nine weighted

[NineWeighted.lean](NineWeighted.lean) formalizes the finite coefficient argument in equations (4)–(6) of [the Boyd wedge proof](../../proof.md). The Lean module uses `x m j = (j : ℝ) / m` and sums over `Finset.Ico 1 m`. In equation (4), a Lean prefix ending just before `N` corresponds to the paper’s prefix ending at `N-1`. The hypotheses and conclusions also cover the empty prefixes when `m = 1`.

- `prefix_contraction` derives (4) from `BoydClean.IsSchur` and the coefficient recurrence below the mismatch. `prefix_contraction_of_logDeriv` derives that recurrence from the normalized logarithmic derivative and the nonzero constant coefficient.
- `weighted_prefix_le` applies Mathlib’s finite summation by parts to the difference of the two sequences. `weighted_contraction` instantiates it to give (5).
- `weighted_error` proves (6) by summing Young’s inequality and reindexing the reflected coefficients by `i ↦ m - i`. `weighted_error_cap` uses the scalar cap to reduce its right side to `(q / 2) * ∑ i ∈ Ico 1 m, h i ^ 2 / x m i ^ 3`.

The capped theorem takes six arguments in this order.

1. `NineWeighted.prefix_contraction_of_logDeriv hg hg0 hlog`, with `hlog : ∀ j ∈ Ico 1 m, BoydClean.logDerivCoeff g j = -(m : ℝ) * h j`.
2. `fun _ hz => NineQuartic.ratio_nonneg hz`
3. `NineQuartic.ratio_antitone`
4. `fun _ hz => NineQuartic.A_pos hz`
5. `fun _ _ => NineQuartic.complementary_weight`
6. `fun _ => NineQuartic.weight_bound`

The scalar declarations belong to [NineQuartic.lean](../Nine-quartic/NineQuartic.lean). This module treats them as ordinary theorem arguments. For the polynomial application, integration supplies `hg`, `hg0` and `hlog` for the quotient.

From `godel-monodromy/lean`, the targeted check is:

```powershell
$env:Path = "$env:USERPROFILE\.elan\bin;$env:Path"
python -B GodelMonodromy/BoydClean/Reciprocal/check.py '../../output/boyd-wedge/review/Nine-weighted/NineWeighted.lean' --check
```

The guarded checker exited 0 without diagnostics on 2026-12-18 22:28:36 +02:00 (Vilnius time). All six public theorem audits reported only `propext`, `Classical.choice` and `Quot.sound`. The first run rejected the source’s UTF-8 byte order mark. The checked source is UTF-8 without a byte order mark. Its SHA-256 is `ab5ba51d61bc9a15f1e29b35545d8231ad9fd2dc4bbfb8a4aa7e0fb0553b0aef`.
