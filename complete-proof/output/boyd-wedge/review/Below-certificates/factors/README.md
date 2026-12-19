# Below-nine factor irreducibility

The row emitter should import `BelowCertFactorIrreducibility`. For each
coefficient list `auxNNN` from `BelowCertAuxData`, use
`BoydClean.BelowCert.auxNNN_certificate`. Its two fields prove
`(Schur.poly auxNNN).IsPrimitive` and
`Irreducible ((Schur.poly auxNNN).map (algebraMap ℤ ℚ))`, in that order.
The aliases `auxNNN_primitive` and `auxNNN_irreducible` provide the fields
individually. The checked import is staged as
`../objects/BelowCertFactorIrreducibility.olean`.

The [row factor emitter](../emit_factors.py) uses the imported irreducibility
theorems to generate `BoydClean.BelowCert.rowNN_factors : FactorCertificates rowNN`
as an unconditional theorem. It retains `rowNN_factors_of_irreducible`
for the existing row assembly.

## Proof modules

| Module | Proof |
| --- | --- |
| `BelowCertFiniteFactors` | List arithmetic, Frobenius and Bézout verification, and the modular product bridge |
| `BelowCertQuarticFactor` | `aux035_no_quartic`, the supplement for the degree-eight polynomial |
| `BelowCertModP2Part1`–`Part4`, `BelowCertModP3Part1`–`Part3`, `BelowCertModP5Part1`–`Part2`, `BelowCertModP7Part1`, `BelowCertModP11Part1` | The 254 distinct finite-field factor proofs |
| `BelowCertIntegerFactors1`–`BelowCertIntegerFactors6` | `aux000_certificate` through `aux113_certificate` and their individual fields |
| `BelowCertFactorIrreducibility` | Row imports and all 114 axiom audits |

The frozen nine-to-one table has 11 exact whole-polynomial matches, at auxiliary
IDs 003, 035, 036, 038, 040, 041, 044, 045, 050, 066 and 069.
Factoring the nine-to-one table adds IDs 046 and 079, for 13 distinct matches.
Its theorem
`BoydClean.Nine.remainingFactorCertificates` provides a minimal polynomial
and an exclusion for each root in the specified rows. Whole-auxiliary
irreducibility remains open under that conclusion.

Of the 114 irreducibility proofs, 113 use newly checked modular certificates
and one uses Mathlib's `irreducible_X_sub_C` for `aux003 = X - 1`. The
nine-to-one table contributes zero whole-polynomial irreducibility theorems.
The construction reuses the 114 primitivity proofs from
`BelowCertPrimitivity` and the degree-pattern machinery in
`BelowCertModular`. The two degree-four factors of `aux035` modulo 2
leave a possible quartic factor over the integers. The supplement uses
the frozen Kronecker evaluation points −2, −1, 0 and 1 and rejects all
32 value tuples by divisibility at 2.

## Reproduce

From `Below-certificates`, after staging the shared row interface and
`BelowCertAuxData`, build the shared prerequisites and emitted proof modules.

```powershell
python -B emit_primitivity.py
python -B stage.py BelowCertModular BelowCertPrimitivity --retry
$factorModules = (python -B factors/emit_irreducibility.py) -split ' '
python -B stage.py @factorModules --retry
```

The staging script enters the Lean workspace, submits these modules through
the compiler guard's priority lane and writes passing objects to
`../objects/`. Its audit rejects any axiom outside
`propext`, `Classical.choice` and `Quot.sound`.
The guarded build passed all 114 certificate audits using exactly these
three axioms. All 65 factor emissions reference the expected auxiliaries.
The guarded Lean check compiled the emitted factor certificates for rows 1
and 65 and imported them together. [Verification log](verification.log)
