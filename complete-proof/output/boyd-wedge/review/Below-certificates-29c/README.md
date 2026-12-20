# Compact 29-row certificates

`BoydClean.boyd_nonreciprocal_units_29c_native` proves the same statement as `BoydClean.boyd_nonreciprocal_units_29_native` from the same frozen [columns-29.json](../Below-certificates-29/columns-29.json):

```lean
theorem boyd_nonreciprocal_units_29c_native (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P
```

Its generated Lean is 76,060 characters, down from 18,330,961, a 241-fold reduction. The hand-written closure grew by 23,299 characters.

## Before and after

Both columns count the import closure of the final theorem. [measure.py](measure.py) reports them, and [size-breakdown.md](size-breakdown.md) has the old breakdown. Generated means emitted by a script. Hand-written means every other review-folder Lean file. Mathlib and the project library are not counted.

| | Old (`BelowCertificates29Native`) | New (`BelowCertificates29c`) |
| --- | ---: | ---: |
| Generated characters | 18,330,961 | 76,060 |
| Generated lines | 150,238 | 1,169 |
| Generated files | 291 | 35 |
| Hand-written characters | 209,234 | 232,533 |
| Native-decision axioms in the export | 1,025 | 116 (4 per row) |
| Summed Lean compiler time | 9,522 s (273 modules with logs) | 3,797 s: 29 rows 3,363 s, 8 shared checkers 224 s, final 210 s |

The new checkers add 31,276 hand-written characters: `BC29cCircleCheck` 6,471, `BC29cHarmonic` 3,645, `BC29cRow` 1,272, and the non-circle checkers 19,888. Old hand-written modules that the closure no longer imports remove 7,977.

## What remains

| Generated module | Characters | Content |
| --- | ---: | --- |
| `BelowCert29Rows` | 47,823 | The 29 frozen rows, with their weights and harmonics |
| `BelowCertAuxData` | 9,242 | The shared table of 114 auxiliary polynomials, 74 of them used |
| `BC29cFactorData` | 6,607 | Irreducibility certificate data for the used auxiliaries |
| `BelowCert29Coverage` | 6,373 | Proof that the rows cover `[1/9, 1/3)` |
| `BelowCertificates29c` | 2,117 | Final assembly |
| 29 × `BC29cRNN` | 2,407 | `boyd_row NN` and its axiom audit, 83 characters each |
| `BelowCert29AuxData` | 1,491 | The auxiliaries new to this candidate |

The floor is the frozen data itself. Minified, columns-29.json is 46,627 characters, and its 10,153 numbers use 27,359 digits. The row table restates that data at 47,823 characters, within 3% of the floor. The other 28,237 characters are the auxiliary table, factor data, coverage and assembly.

## How it works

- Circles (`BC29cCircleCheck`, `BC29cHarmonic`). A row stores no cells, Taylor coefficients, radii, targets or grid. The checker encloses each cap radius with a verified rational `exp` series. It derives the integer target from the cap bound and computes the harmonic and weight Taylor data from the row's lists. It bisects the chart adaptively to depth 12 and checks every leaf with the existing `Taylor.cellsOK`. Soundness reuses `Taylor.cell_certificate` and `cap_of_cells`. A list comparison replaces the 29 per-row harmonic identity proofs.
- Inward strips, scalars and factors (`BC29cInwardCheck`, `BC29cScalarCheck`, `BC29cFactorCheck`, `BC29cIrreducibleCheck`, from "Compact non-circle data"). These checkers bisect adaptively, recompute the Schur steps, and check each row's auxiliaries against `BC29cFactorData`.
- Rows (`BC29cRow`). `boyd_row NN` expands to one theorem `rowNN_certificate : RowCertificates row29_NN`. It runs four `native_decide` checks on `numeric% row29_NN`, the computable copy of the row literal. Every hand-written module is kernel-checked with `propext`, `Classical.choice` and `Quot.sound` only.
- [Integrated29.lean](../Below-certificates-29/Integrated29.lean), `RowRegistry29`, `BelowCert29Coverage` and `BelowCert29Rows` are reused unchanged from `Below-certificates-29`.

## Verification

The final audit lists `propext`, `Classical.choice`, `Quot.sound` and 116 `native_decide` axioms, four per row. The receipt is [objects-native/BelowCertificates29c.audit.json](objects-native/BelowCertificates29c.audit.json), and the log is [logs/BelowCertificates29c.log](logs/BelowCertificates29c.log).

The `boyd_row` build passed on December 20 with receipt `sha256=f0336c4b…`. An earlier build used one module per component per row. It had 122,866 generated characters in 151 files and passed with the same 119 axioms.

The rows ran one at a time behind the kernel-only run, so their times include contention: 42–428 s each, with row 14 alone at 87 s.

Peak private commit is about 4.8 GiB for each row module and 8.8 GiB for the final assembly. Any module that imports Mathlib starts at about 4.8 GiB, and the old pipeline peaked at 9.5 GiB.

## Reproduce

From this folder:

```powershell
python -B emit.py
python -B stage.py --all --jobs 1 --retry
python -B measure.py
```

`stage.py` uses the shared compiler guard, where exit 75 means retry. Generated modules go to `objects-native` with a native audit receipt. Hand-written modules go to `objects`. Module ownership and formats are in [INTERFACE.md](INTERFACE.md).
