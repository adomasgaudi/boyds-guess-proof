# Boyd 29-row Lean certificates

The frozen candidate covers `[1/9, 1/3)`. Both tracks use the same exact data and shared soundness theorems. The native track evaluates the Taylor and inward predicates with `native_decide`. The kernel track evaluates them in Lean's kernel.

## Reproduce the witnesses and sources

Run these commands in PowerShell from `Desktop/coding` with Python 3.11 or later, `python-flint`, and `psutil`. The Lean commands use the existing Windows compiler guard and staged objects in the sibling review folders.

```powershell
Set-Location 'output/boyd-wedge/review/Below-certificates-29'
python -B prepare.py --jobs 6
python -B emit.py
```

`prepare.py` validates the exact interval tilings and their positivity bounds, each Taylor cell and its coverage, and the factor witnesses. It records the candidate hash in [source-29.json](source-29.json). If the referees supply corrected columns in a separate file, run `python -B prepare.py --jobs 6 --source 'path/to/corrected-columns.json'` before emitting again.

The candidate uses 74 distinct auxiliaries, with 56 drawn from the existing 114. The 18 additions have kernel proof sources. Seventeen use the shared coefficient and modular certificates. For `X^4 + 1`, the emitter uses Mathlib's irreducibility theorem for the eighth cyclotomic polynomial. The existing factor certificate for the degree-eight exception remains available through the shared import.

## Staging

Run the desired track from this folder. The stager retries when the guard defers admission, builds shared prerequisites, and reuses passing objects. The native batch can run three guarded checks at once. Set `$env:BOYD_LEAN_PRIORITY = '1'` for the priority lane.

| Purpose | Command |
| --- | --- |
| Native pilot, row 14 | `python -B stage.py --track native --pilot 14 --jobs 2 --retry` |
| Shared table, coverage, registry, integration, and new factors | `python -B stage.py --shared --retry` |
| All rows and final native assembly | `python -B stage.py --track native --all --jobs 3 --retry` |
| All rows and final kernel assembly | `python -B kbatch.py --final --jobs 2` |
| Refresh the progress snapshot | `python -B stage.py --status` |

The staged objects are in `objects/` and `objects-native/`. [status-29.json](status-29.json) uses the frozen pipeline's status schema. The logs record compile times and axiom audits. The native audit permits the compiler trust axioms. The kernel audit permits `propext`, `Classical.choice`, and `Quot.sound`.

The native batch caps arithmetic packs at 1,000 Taylor cells and partitions analytic wrappers into groups of at most eight caps. The pilot has separate four- and nine-cap packs. Taylor certifies every cap, including the 71 with independently checked Fourier witnesses. Those 71 caps account for 7,535 of the 15,394 Taylor cells.

[Integrated29.lean](Integrated29.lean) exports `BoydClean.boyd_nonreciprocal_units_29` given `Below.FrozenRowProofs29`. [RowRegistry29.lean](RowRegistry29.lean) adapts the 29 rows to the existing 65-slot proof-chain interface by filling the unused slots with copies of the first row. The coverage proof always chooses an index below 29. The final assemblies export `BoydClean.boyd_nonreciprocal_units_29_native` or `BoydClean.boyd_nonreciprocal_units_29_kernel` with the row certificates supplied.

## Exact witness counts

| Rows | Caps | Taylor cells | Head cells | Scalar cells | Inward cells | Factor exclusions |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 29 | 332 | 15,394 | 9,528 | 845 | 218,578 | 744 |
| Pilot row 14 | 13 | 506 | 339 | 6 | 4,638 | 28 |

Both referees confirmed the stored columns at the input hash recorded here. The mathematical referee requested corrections to the candidate README and verification log. See the [mathematical referee report](../../below-nine/lean-cert/referee-analysis/report.md), [independent certificate audit](../../below-nine/lean-cert/referee-certificates/report.md), [witness totals](generated/counts.json), and [guarded pilot log](logs/native-row14.log).

Row 14 passed end to end. The priority pilot pass took 232.44 seconds with shared prerequisites and the harmonic module staged. Its row-specific Lean work totaled about 234 seconds, including the harmonic module. The final row object passed both the axiom audit and the recursive check of the native receipts. [Pilot circle log](logs/pilot-14-CirclesNative.log) · [Pilot scalar and inward log](logs/pilot-14-InwardNative.log)

All 29 native rows passed. The batch completed the remaining 28 rows in 1 hour 8 minutes at 24.7 rows per hour. Final assembly took another 131 seconds. Import `BelowCertificates29Native` to use `BoydClean.boyd_nonreciprocal_units_29_native`. The final audit verified its dependency receipts and recorded 1,028 axioms for the export, including the three standard Lean axioms and 1,025 native-decision axioms. [Batch progress](logs/native-progress.log) · [Assembly log](logs/BelowCertificates29Native.log) · [Final audit](objects-native/BelowCertificates29Native.audit.json)

## Kernel track

The kernel track uses the same frozen columns and needs no `native_decide`. Every module goes through `stage.py`. [kbatch.py](kbatch.py) runs rows as a dependency graph. It adopts checks that are already running, requeues guard deferrals and console-control exits, and kills a check above 6 GiB private commit. [kwatch.py](kwatch.py) restarts the batch after an interruption and stages `BelowCertificates29Kernel` once all 29 rows have closed. [Timings and peak commit](logs/kernel-measure.jsonl) · [Progress](logs/kernel-progress.log) · [Row split](../Below-certificates/blockers/kernel-split.md)

```powershell
python -B emit_tk29.py <rows> --pack-cells 128      # TK circle sources
python -B emit_inner29.py <rows>                    # cap 1 with off-dyadic cells
python -B q_rechunk.py <arithmetic modules> --chunk 1
python -B emit_inward_kernel.py <rows> --wide --install --group 8 --module-cells 512
python -B kbatch.py <rows> --jobs 5 --floor 1 --stagger 2
```

**Circles.** The circles use the proved TK checker (`BelowCertTKCompute`, `BelowCertTKSound`). The shared cap proof reduced every radius polynomial in one declaration, which exceeded 6 GiB. [BelowCert29TKSplit.lean](BelowCert29TKSplit.lean) reduces one polynomial per declaration. Lean hashes a natural-number literal by its value mod 2^64. Dyadic endpoints and the exact coefficients of cap 1 therefore collide in the kernel caches. One cap-1 cell took 6.5 s, against 0.88 s for a cell of cap 2. Row 09's cap 1 took 4,983 s for 64 cells. Moving cap 1's interior endpoints by odd offsets brings it to about 1 s per cell. Checking one cell per declaration roughly halves the time for the other caps.

**Inward.** Kernel memory grows by about 25 MiB per cell within one declaration. [BelowCert29InwardGroup.lean](BelowCert29InwardGroup.lean) and [BelowCert29InwardSplitU.lean](BelowCert29InwardSplitU.lean) therefore check bounded subtrees, one declaration each. The subtrees are joined with `strip_u_split`, `strip_y_split` and `positiveU_split`. Rows 08, 09 and 21–25 used 0.24–0.31 s per cell at 16 to 32 cells per declaration. The mean-value leaf in `BelowCert29WCheck.lean` cuts the pending inward cells about 17-fold.

| Measurement | Cells | Lean seconds | Peak private commit |
| --- | ---: | ---: | ---: |
| Mathlib import only | 0 | 9 | 4,301 MiB |
| Inward, row 23 part, 16-cell groups | 3,282 | 782 | 4,815 MiB |
| TK cap 1, row 09, dyadic cells | 64 | 4,983 | 3,024 MiB |
| TK cap 1, row 03, off-dyadic cells | 80 | 74 | 2,700 MiB |
| TK outer cap arithmetic, row 08 | 190 | 251 | 3,076 MiB |
| TK cap proof with split data | 1 cap | 21 | 5,106 MiB |

**Result.** All 29 rows closed by 02:37 on 20 Dec, covering 332 of 332 caps. `BelowCertificates29Kernel` passed at 02:41 in 98 s, with a peak of 9,472 MiB. This module was allowed a one-time 10 GiB limit because its memory is all imports.

```lean
theorem BoydClean.boyd_nonreciprocal_units_29_kernel (P : ℤ[X]) (hP : NonReciprocalUnit P) :
    BoydIneq plastic P
```

Axioms: `propext`, `Classical.choice` and `Quot.sound`, with no native-decision axioms. The same audit prints the axioms of `verifiedRows29Kernel` and of all 29 `row29_NN_certificate` theorems, and every one lists the same three. The object's sha256 is `51444562f2d7d1bac38807fa562da104b25701d5584ba4e7f4e8e1d4ee7cc791`. The 587 kernel modules in the measurement log took 17.8 compiler-hours in total, including probes and the second runner's modules. [Audit](objects/BelowCertificates29Kernel.audit.json) · [Log](logs/BelowCertificates29Kernel.out)
