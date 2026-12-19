# Boyd circle certificates for rows 1 and 2

`CircleRow1.lean` and `CircleRow2.lean` supply the row-one and row-two cases of `BoydClean.Nine.LogCircleCertificates` from `Nine-integration/NineData.lean`.

| Row | Unit-circle cap | Outer radius | Outer-circle cap | Unit cells | Outer cells |
| --- | ---: | --- | ---: | ---: | ---: |
| 1 | 0.14305 | `Real.exp (BoydNine.C * 0.06)` | 0.15594 | 956 | 1597 |
| 2 | 0.15604 | `Real.exp (BoydNine.C * 0.08)` | 0.17330 | 204 | 361 |

Each theorem has the following type.

```lean
LogCircleCap r 1 r.discBound ∧
  LogCircleCap r (Real.exp (BoydNine.C * r.radius)) r.circleBound
```

With both row modules imported, use `BoydClean.Nine.row1_log_caps` for `.one` and `BoydClean.Nine.row2_log_caps` for `.two` in the match that constructs `LogCircleCertificates`. The two component theorems for each row also have names ending in `_unit` and `_outer`. The complete bundle still requires the separate cases for rows 3 and 4.

## Certificate

Write `x = Re z` and `s = ‖z‖²`. The identity `z² − 2xz + s = 0` reduces each auxiliary polynomial to `a + bz`. Its squared norm becomes `a² + 2xab + sb²`. Lean proves these identities for the actual polynomial evaluation in `NineData`, then transports the computation to fixed-point intervals with integer endpoints at scale `2^48`. Row one reduces Horner evaluations directly. Row two expands the squared norms in advance and proves that each expanded polynomial agrees with the corresponding Horner reduction. This reduces the number of cells.

On each dyadic cell, the checker either bounds each log directly or uses a centered affine bound. For the centered bound it encloses the finite-difference coefficient `D` in `S(x) = S`c` + D(x − c)`, where `S(x)` is a squared norm and `c` is the cell midpoint. A log tangent at a positive upper bound for (S`c`) gives an intercept and slope enclosure. Lean sums the weighted slopes before applying the cell width. Seven terms of the atanh series and a geometric tail give the rational log bounds.

For the outer circles, Lean checks Taylor bounds on the exact radii and their squares. The interval evaluation applies throughout those enclosures. The hypotheses on nonzero auxiliary values come directly from `LogCircleCap`. Lean checks the dyadic cover, the arithmetic of each leaf and the connection to the integration weights and caps. The Python generator chooses the subdivisions, and their validity is proved by `decide +kernel`.

## Reproduce

Run these commands from `Desktop/coding` after building the Boyd project and staging the `NineData` imports.

```powershell
python -B output/boyd-wedge/review/Nine-circles-lean/generate_rows12.py --check
python -B output/boyd-wedge/review/Nine-circles-lean/stage_rows12.py
```

Omit `--check` to rewrite the two generated sources. The stage script uses the project's Windows compiler guard and pinned Lean toolchain. It writes the compiled modules under `objects-rows12`. The row-one kernel check took about 26 minutes on this workspace. The source-level axiom audits are at the end of the generated modules. See `verification.log` for the recorded run.

