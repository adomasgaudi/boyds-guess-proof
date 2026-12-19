# Lean integration for the nine-to-one Boyd row

For a nonreciprocal unit with `9 * kIn P ≤ P.natDegree`, Lean proves that the house to the degree is strictly greater than `exp (421807 / 1000000)`, which is strictly greater than the plastic constant to the three-halves. [NineUnconditional.lean](NineUnconditional.lean) assembles the proof as `BoydClean.Nine.house_pow_gt_of_nine_unconditional`. It also exports `BoydClean.row_nine` in the `BoydIneq plastic P` form for all admissible nonreciprocal polynomials. Both are available from `import GodelMonodromy` in the [Gödel–Monodromy Lean library](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Nine/Row.lean).

- `LogCircleCertificates` combines eight weighted logarithm bounds on the unit and outer circles for the four tables in `trace.py`. Lean converts these to norm bounds that also hold at auxiliary zeros, then interpolates and applies the resultant argument. [Rows 1–2](../Nine-circles-lean/README.md), [rows 3–4](../Nine-circles-lean/README34.md)
- `remainingFactorCertificates` handles auxiliary polynomials 4, 6, 7, 10 and 11. The integration handles row 5 by splitting it into two low-degree factors, row 15 by divisibility into `X^22 - 1`, and the other active polynomials by degree. [Factor certificates](../Nine-factors-lean/README.md)

`row_nine_degree_of_factors` gives the existing `BoydIneq plastic P` interface and reuses the nonunit row. The passage from `9k ≤ d` to `9m ≤ d` reuses `BoydClean.index_bound`. The bound from (7) uses the closed-radius energy and Schur results, so the endpoint includes roots at the comparison radius and the case `d = 9k`. The plastic comparison uses a rational upper bound and a finite Taylor sum for the exponential.

The 27 coefficient lists and 59 active weights in [NineData.lean](NineData.lean) were compared exactly with the corresponding entries in [trace.py](../../trace.py). The scalar margin, weighted coefficient argument, energy and trace interpolation have their own Lean modules.

## Reproduce the staged check

Run from Desktop/coding.

```powershell
python -B output/boyd-wedge/review/Nine-integration/stage.py NineQuartic NineWeighted NineEnergy Scalar NineTrace NineTraceExclusion NineData NineRow NineFactors
```

Build the factor and circle objects using the linked instructions if their caches are missing. Then run the assembly and its audit.

```powershell
python -B output/boyd-wedge/review/Nine-integration/stage.py NineUnconditional Verify
```

The launcher uses the original-path `godel-monodromy/lean` object cache and the admission and compiler lock from `Reciprocal/check.py`. It writes review objects to the local `objects` directory. The assembly audit reports `propext`, `Classical.choice`, and `Quot.sound`. [Staged verification log](verification.log)

The guarded Lake builds, root imports, project-wide axiom audits and frozen-file checks passed in both libraries. [Gödel–Monodromy verification log](../../../../godel-monodromy/lean/GodelMonodromy/BoydClean/Nine/verification.log), [slim verification log](../../../../boyds-guess-proof-slim/lean/GodelMonodromy/BoydClean/Nine/verification.log)
