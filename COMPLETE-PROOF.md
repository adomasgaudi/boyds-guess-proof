# Boyd's bound for nonreciprocal units in Lean

This branch adds a complete Lean proof of Boyd's bound for nonreciprocal units, as it stood on 19 Dec 2026. AI agents produced the proof, the certificates and the formalization. No human has reviewed them.

## Theorem

From [BelowCertificates29Native.lean](complete-proof/output/boyd-wedge/review/Below-certificates-29/generated/BelowCertificates29Native.lean), line 71:

```lean
theorem boyd_nonreciprocal_units_29_native (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P :=
  boyd_nonreciprocal_units_29 Below.verifiedRows29Native P hP
```

The definitions are in [Statement.lean](complete-proof/godel-monodromy/lean/GodelMonodromy/BoydClean/Statement.lean) and [Theta.lean](complete-proof/godel-monodromy/lean/GodelMonodromy/BoydClean/Basic/Theta.lean).

```lean
def BoydIneq (θ : ℝ) (P : ℤ[X]) : Prop :=
  ∃ β ∈ rts P, θ ^ ((3 : ℝ) / 2) ≤ ‖β‖ ^ P.natDegree

structure NonReciprocalUnit (P : ℤ[X]) : Prop where
  admissible : Admissible P   -- monic, irreducible, P(0) ≠ 0, not cyclotomic
  unit : IsUnit (P.coeff 0)
  notReciprocal : ¬ Reciprocal P   -- P.reverse ≠ P and P.reverse ≠ -P
```

`rts P` is the multiset of complex roots. `plastic` is a real θ in [1, 2] with θ³ = θ + 1, the plastic number, about 1.3247.

In words, let P be a monic irreducible integer polynomial of degree d with constant term ±1. If P is not reciprocal up to sign, some root β satisfies |β|^d ≥ θ^(3/2), about 1.5247.

## What is machine-checked

- Lean's kernel checks the analysis: the reduction to the degree band, the proximity and energy estimates, coefficient bounds, radial caps, Smyth's bound, the exact interval cover, and the assembly.
- Lean's compiler evaluates about 15,000 numerical inequalities through `native_decide`. These cover 29 certificate rows, 332 circle caps and 15,394 Taylor cells.
- The final axiom audit lists `propext`, `Classical.choice`, `Quot.sound` and 1,025 `native_decide` axioms. The compiler and its runtime are therefore trusted. [Audit](complete-proof/output/boyd-wedge/review/Below-certificates-29/audit-native/BelowCertificates29Native.audit.json)

## What is not established

- The proof is not kernel-only. No row has been closed without `native_decide` yet.
- No human has reviewed the paper proof, the certificates or the formalization.
- Only AI systems have refereed the paper proof and the certificates.
- AI agents produced all of this work on 19 Dec 2026.

## Reproduce

The proof was built on Windows with Lean 4.36.0 and Mathlib `fc4f59e5`. The commands below are those used on the build machine. A clean rebuild from this branch has not been performed.

1. Install [elan](https://github.com/leanprover/elan), Git and Python 3.11 or later. Install `python-flint` 0.9.0, `psutil` and NumPy.
2. Build the library subset.

   ```sh
   cd complete-proof/godel-monodromy/lean
   lake exe cache get
   lake build
   ```

3. Stage the prerequisite review folders. Each folder's README gives its guarded command: `Nine-*`, `Below-integration`, `Below-proximity`, `Below-energy`, `Below-coefficients`, `Below-radial`, `Below-smyth`, then the shared modules in `Below-certificates`. The staging scripts call `lean` from the paths in `LEAN_PATH` and write objects to each folder's `objects` directory.
4. Regenerate and check the 29 rows. Run from `complete-proof/output/boyd-wedge/review/Below-certificates-29`.

   ```sh
   python -B prepare.py --jobs 6
   python -B emit.py
   python -B stage.py --shared --retry
   python -B stage.py --track native --all --jobs 3 --retry
   ```

   `prepare.py` rebuilds the witness JSON that this branch omits. `emit.py` writes both tracks; this branch keeps only the native files the final module imports. The final audit regenerated rows 1 and 14 and found every native source identical. The last command checks every row and the final module and then audits its axioms.

The original batch passed 28 rows in 1 hour 8 minutes with three jobs on a machine with 16 logical cores and 32 GB of RAM. The final module took another 131 s. Row checks peaked at 4.8 GiB private commit per job. The final module peaked at 9.2 GiB. On Windows the guard waits for 4 GiB of free RAM before starting Lean.

The certificate checker runs without Lean. It took 138 s on this branch and reproduced `rows.csv`.

```sh
cd complete-proof
python -B output/boyd-wedge/below-nine/lean-cert/certify.py --relative-floor .65 --counts hybrid --jobs 4 --estimates output/boyd-wedge/below-nine/lean-cert/cayley-estimates.json --report rows.csv
```

## Files

Paths are under `complete-proof/`. The folder names match the build machine, so the scripts' relative paths still work.

| Path | Contents |
| --- | --- |
| `godel-monodromy/lean/` | Lake project, toolchain, 62 library modules and the guard `check.py` |
| `output/boyd-wedge/review/Below-certificates-29/` | Final module, 29 rows, emitters, frozen `columns-29.json`, logs and 176 axiom audits in `audit-native/` |
| `output/boyd-wedge/review/Below-certificates/` | Shared checkers, soundness proofs, emitters and the frozen factor table |
| `output/boyd-wedge/review/Below-*` | Analytic chain: integration, proximity, energy, coefficients, radial, Smyth |
| `output/boyd-wedge/review/Nine-*` | Band 9k ≤ d < 31k |
| `output/boyd-wedge/review/Below-audit/` | Statement and soundness audits, including the [final audit](complete-proof/output/boyd-wedge/review/Below-audit/final-29-report.md) |
| `output/boyd-wedge/below-nine/proximity/` | Paper proof, certificate checker and three referee reports |
| `output/boyd-wedge/below-nine/lean-cert/` | 29-row certificate, checker and two referee reports |
| `output/boyd-wedge/below-nine/` | [STATUS.md](complete-proof/output/boyd-wedge/below-nine/STATUS.md) and [MEMORIAL.md](complete-proof/output/boyd-wedge/below-nine/MEMORIAL.md) |

The import closure of the final module has 410 Lean files totalling 21.0 MB. It imports only Mathlib and Lean core from outside. Of these files, 271 are generated certificate modules. Their sources match the SHA-256 hashes in the 176 audits.

Some links in STATUS.md and MEMORIAL.md point to folders not on this branch. The audit reports, JSON audits and logs contain absolute paths from the build machine.
