# Below-certificates-29c interface

Compact pipeline for `BoydClean.boyd_nonreciprocal_units_29c_native`. Same statement and frozen data as `Below-certificates-29`. [columns-29.json](../Below-certificates-29/columns-29.json) is read-only.

Owner and integrator: "Boyd · Compact circles" (this folder's layout, circles, assembly, measurements, stage).

## Rules

- Generated Lean goes in `generated/`. Hand-written Lean goes in the folder root. [measure.py](measure.py) counts the import closure of the final theorem by folder. Everything in `generated/` counts against the budget.
- Each component is one module per row with O(1) boilerplate: decoded data, one `native_decide`, one soundness theorem applied. No theorem per cell, cap or witness.
- Data the checker can recompute is not stored. Store shapes, not endpoints. Store integers in hex or packed strings when that is shorter.
- Hand-written soundness modules are kernel-checked. Only the final Boolean check of each row uses `native_decide`.
- Compile only through `python -B stage.py <Module> --retry` in this folder (`--rows N …` or `--all` for row and final assembly). Exit 75 means retry. At most three checks at once, under 4 GiB commit each.
- Allowed axioms: `propext`, `Classical.choice`, `Quot.sound`, and the native-decision axioms.

## Reused objects (unchanged sources, staged in `../Below-certificates-29/objects`)

`BelowCert29AuxData`, `BelowCert29Rows` (defines `BoydClean.BelowCert.row29_NN`, `row29_NNWeights`, `row29_NNHarmonics`, `rows29`), `BelowCert29Coverage`, `RowRegistry29`, `Integrated29`, and the shared checkers in `../Below-certificates`.

## Modules

Namespace `BoydClean.BelowCert29c`. `NN` is `01`–`29`.

| Module | Exports | Owner |
| --- | --- | --- |
| `BC29cCircleCheck` (root) | `circles_of_check`, `circles_of_numeric` | Compact circles |
| `BC29cHarmonic` (root) | `harmonic_of_list`, `circles_of_row` | Compact circles |
| `BC29cScalarCheck`, `BC29cInwardCheck`, `BC29cFactorCheck`, `BC29cIrreducibleCheck` (root) | `numeric%`, `scalar_of_check`, `inward_of_check`, `factors_of_check` | Compact non-circle data |
| `BC29cRow` (root) | command `boyd_row NN` | Compact circles |
| `generated/BC29cFactorData` | `auxCerts`, `special`, `special_facts` | Compact non-circle data |
| `generated/BC29cRNN` | `rowNN_certificate : RowCertificates row29_NN`, via `boyd_row NN` | Compact circles |
| `generated/BelowCertificates29c` | `BoydClean.boyd_nonreciprocal_units_29c_native` | Compact circles |

`boyd_row NN` expands to one theorem that applies the four checkers, each with one `native_decide`. A change to a checker's arguments must update the template in `BC29cRow.lean`. The per-component files `generated/BC29cRNN{Circles,Factors,Inward,Scalar}` are earlier layouts and are not in the final closure.

## Circle format

A row stores no cell, coefficient, radius, target or grid data. `circles_of_row` takes `numeric% row29_NN` and `row29_NNHarmonics`, and one `native_decide` checks the harmonic list and `rowOK`. The checker:

- encloses `exp(x)` for each cap from a verified rational series,
- computes the harmonic and weight Taylor data from `row29_NNHarmonics` and `row29_NNWeights` (existing `Taylor.harmonicData` and `Taylor.weightData`),
- derives the integer target from the cap bound,
- bisects `[-1, 1]` adaptively to depth `maxDepth` until every leaf passes `Taylor.cellsOK`.

Soundness reuses `Taylor.cell_certificate` and `cap_of_cells`. Cell reductions from "Fewer certificate cells" enter as a better per-cell test or a smaller `maxDepth`, not as stored partitions. Report a proposed test as a Lean function with its soundness statement.

## Measure

`python -B measure.py` writes `measure.json` and prints generated and hand-written characters, lines and files for the final closure. The baseline is in [size-breakdown.md](size-breakdown.md).
