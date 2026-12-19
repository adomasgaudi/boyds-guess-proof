# Boyd nonreciprocal unit integration

[INTERFACES.lean](INTERFACES.lean) is the staged interface for the proof workers. [INTERFACES.md](INTERFACES.md) describes the formulas and the frozen JSON. [Integrated.lean](Integrated.lean) assembles the actual analytic proofs. The exports have a single numerical proof input, `FrozenRowProofs`. The admitted sample declarations have been removed from the interface.

```lean
theorem BoydClean.Below.house_pow_gt_unconditional
    (rows : BoydClean.Below.FrozenRowProofs) {P : ℤ[X]}
    (hP : BoydClean.NonReciprocalUnit P) (hlo : 3 * BoydClean.kIn P < P.natDegree)
    (hhi : P.natDegree < 9 * BoydClean.kIn P) :
    Real.exp (421807 / 1000000) < BoydClean.house P ^ P.natDegree

theorem BoydClean.Below.house_pow_gt_unconditional_of_index
    (rows : BoydClean.Below.FrozenRowProofs) {P : ℤ[X]}
    (hP : BoydClean.NonReciprocalUnit P) (h₃ : 3 * BoydClean.firstIndex P < P.natDegree) :
    BoydClean.plastic ^ ((3 : ℝ) / 2) < Real.exp (421807 / 1000000) ∧
      Real.exp (421807 / 1000000) < BoydClean.house P ^ P.natDegree

theorem BoydClean.Below.house_pow_gt_unconditional_of_k
    (rows : BoydClean.Below.FrozenRowProofs) {P : ℤ[X]}
    (hP : BoydClean.NonReciprocalUnit P) (h₃ : 3 * BoydClean.kIn P < P.natDegree) :
    Real.exp (421807 / 1000000) < BoydClean.house P ^ P.natDegree

theorem BoydClean.boyd_nonreciprocal_units
    (rows : BoydClean.Below.FrozenRowProofs) (P : ℤ[X])
    (hP : BoydClean.NonReciprocalUnit P) : BoydClean.BoydIneq BoydClean.plastic P
```

## Row worker export

[RowRegistry.lean](RowRegistry.lean) is the single import for the row list. It fixes the source-order table and supplies the checked interval cover. `stagedRowProofs` takes the proofs for row 1, rows 2–64 in order, and row 65. The finite index is zero-based, so `rows 0` is `row01` and `rows 64` is `row65` in the generated table.

For row `NN` with two digits, **`BelowCertRNNComplete.lean` must export `BoydClean.BelowCert.rowNN_certificate`**. For example, row 1 exports this signature.

```lean
#check (BoydClean.BelowCert.row01_certificate :
  BoydClean.Below.RowCertificates BoydClean.BelowCert.row01)
```

The certificate must be closed. The factor component includes the needed irreducibility proofs, and the circle component includes all 64 caps for the row. Once the canonical coverage and 65 row modules have compiled, the `BelowIntegrationRowProofs` stage imports the row modules in source order. It audits `BoydClean.Below.verifiedRows : FrozenRowProofs` and the closed exports obtained by applying that proof.

## Dependency graph

| Export or module | Direct integration dependencies |
| --- | --- |
| `BoydClean.Below.proximity` in `Proximity` | `INTERFACES`, project Schur parameters and unit-circle lemmas, Mathlib Schwarz lemma |
| `BoydClean.Below.energy_proof` | `Energy → CrossCosts → RadialCosts → Fejer → Resultant → NineEnergy`. `RadialCosts` also imports `INTERFACES` |
| `BoydClean.Below.coefficients` | `Coefficient → Head → Carlson`. `Head` also imports `INTERFACES` |
| `BoydClean.BelowRadial.house_pow_gt_of_cover` | `Final → Radial → Exclusion`. `Final` also imports `Exclusion` and `INTERFACES`. It applies `radialCaps` and the selected row to the three analytic proof arguments |
| `BoydClean.Below.verifiedSmythMahler` in `ProofChain` | `BelowSmyth.smythMahler` from `Smyth`. The many-inside-root branch passes it to `BoydClean.Below.house_at_smyth_k_endpoint` in `Assembly` |
| `BoydClean.Below.frozenCertificates` in `RowRegistry` | `BelowIntegrationRowData` supplies `BoydClean.BelowCert.rows` and `rows_cover`. The proof input supplies each `RowCertificates` |
| `BoydClean.Below.house_pow_gt_of_index_certificates` in `ProofChain` | `Nine.plastic_threshold_lt` and `BoydClean.Below.nine_index_strict` when `9 * firstIndex P ≤ d`. Otherwise it calls `house_pow_gt_of_cover` with `energy_proof`, `coefficients`, `proximity` and the certificate table |
| `BoydClean.Below.house_pow_gt_of_certificates` in `ProofChain` | The mismatch-index theorem and `index_bound` to obtain `3 * firstIndex P < d` from `3 * kIn P < d` |
| `BoydClean.boyd_nonreciprocal_units_of_certificates` in `ProofChain` | Smyth for `d ≤ 3 * kIn P`, `Nine.house_pow_gt_of_nine_unconditional` for `9 * kIn P ≤ d`, and the strict certificate theorem in between. The two strict branches use `Nine.plastic_threshold_lt` |
| `BoydClean.Below.house_pow_gt_unconditional`, `BoydClean.Below.house_pow_gt_unconditional_of_index`, `BoydClean.boyd_nonreciprocal_units` in `Integrated` | The corresponding `ProofChain` theorems specialized with `frozenCertificates` from `RowRegistry` |
| `BoydClean.Below.house_pow_gt_unconditional_of_k` | The mismatch-index export and `index_bound` |

`BelowIntegrationRowData` imports the L5 coverage module when its compiled object is available. The staged build otherwise compiles the L5 coverage proof and the same generated row definitions in a single review module with the available original row data imports. Use the canonical coverage module when linking the finished row proof modules so the row declarations are shared.

## Status and guarded audit

Guarded Lean checked `INTERFACES`, `ProofChain`, the exact frozen cover, `RowRegistry`, `Integrated`, and `VerifyIntegrated`. The four integrated exports and the proof-list assembly depend only on `propext`, `Classical.choice`, and `Quot.sound`. The audit also confirmed that the seven old admitted interface names are absent.

All 65 closed row certificates are outstanding. Rows 1 and 65 have generated circle, scalar, inward and factor witnesses, but neither has a compiled `BelowCertRNNComplete` module. The endpoint factor proofs require the shared irreducibility table. Rows 2–64 are being generated and checked by the row workers. The staged list represents unfinished proofs as explicit arguments.

Run from Desktop/coding with the project and worker object caches in place.

```powershell
$env:BOYD_LEAN_PRIORITY = '1'
python -B output/boyd-wedge/review/Below-integration/stage.py INTERFACES Proximity Assembly ProofChain row-data RowRegistry Integrated VerifyIntegrated
```

[VerifyIntegrated.lean](VerifyIntegrated.lean) checks the theorem types, checks the endpoint-plus-interior list application, and permits only `propext`, `Classical.choice`, and `Quot.sound`. It also rejects the obsolete admitted interface declarations. The launcher uses the project compiler guard and pinned toolchain. Integration objects are written under `Below-integration/objects`.
