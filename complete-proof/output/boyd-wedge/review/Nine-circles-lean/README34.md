# Boyd circle certificates for rows 3 and 4

The two modules prove the existing `BoydClean.Nine.LogCircleCap` statements using the active indices, weight numerators and nonvanishing hypothesis from `NineData.lean`.

| Theorem in `BoydClean.Nine.Circle34` | Row | Radius | Bound |
| --- | --- | --- | --- |
| `row3_unit` | `.three` | `1` | `0.16259` |
| `row3_outer` | `.three` | `Real.exp (BoydNine.C * (1/10))` | `0.19250` |
| `row4_unit` | `.four` | `1` | `0.16864` |
| `row4_outer` | `.four` | `Real.exp (BoydNine.C * (1389/12500))` | `0.20368` |

The exact theorem statements use `ScalarRow.radius`, `ScalarRow.discBound` and `ScalarRow.circleBound`. Add `objects34` and `objects-rows12` to the integration's `LEAN_PATH` and import `CircleRow3` and `CircleRow4`. The `.three` and `.four` branches of `LogCircleCertificates` are `Circle34.row3_caps` and `Circle34.row4_caps`, respectively.

## Certificate

Write `x = z.re` and `s = ‖z‖²`. Reduction of each auxiliary polynomial modulo `z² - 2*x*z + s` gives a residue `a + b*z` with real `a` and `b`. Its squared norm is `a² + 2*x*a*b + s*b²`. The generator expands this expression as a polynomial in `x` and `s`. Lean verifies each expansion against the corresponding auxiliary from `NineData.lean`.

`CircleExpanded.lean` checks each cell with fixed-point interval arithmetic at scale `2^48`. It bounds the logarithms either directly or with an affine majorant about the cell midpoint. The affine check sums the weighted slopes before bounding the displacement from the midpoint. The logarithm estimates use seven terms of the atanh series and a geometric tail bound. A bisection tree covers the full range of `z.re`. Lean encloses the exact outer radii and their squares with the first ten terms of the exponential series and a rigorous tail bound.

| Row | Unit cells | Outer cells |
| --- | ---: | ---: |
| 3 | 184 | 298 |
| 4 | 169 | 288 |

The generator reuses the shared Python subdivision and interval routines from `generate_rows12.py`. Closed comparisons are checked by `decide +kernel`. Both modules compiled with Lean 4.36.0. The four endpoint theorems and their row pairs depend only on `propext`, `Classical.choice`, and `Quot.sound`.

## Reproduce

From `Desktop/coding`, with the existing `Nine-integration/objects/NineData.olean` and its staged dependencies available, run the following PowerShell commands.

```powershell
python -B output/boyd-wedge/review/Nine-circles-lean/stage_rows12.py CircleCommon CircleExpanded
python -B output/boyd-wedge/review/Nine-circles-lean/generate34.py
python -B output/boyd-wedge/review/Nine-circles-lean/stage34.py
```

The first command can be skipped when the shared objects are already staged. The last command runs the pinned compiler from `godel-monodromy/lean` through `GodelMonodromy/BoydClean/Reciprocal/check.py` and writes the two row modules to `objects34`. The session log is `verification34.log`. The complete integration also needs the circle cases for rows 1 and 2 and the independent exception certificates.
