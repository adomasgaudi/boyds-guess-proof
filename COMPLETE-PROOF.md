# Boyd's bound for nonreciprocal units in Lean

The full theorem now has a kernel-only Lean proof. AI agents produced the proof, the certificates and the formalization on 19–20 Dec 2026. No human has reviewed them.

## Theorem

From [BelowCertificates29Kernel.lean](complete-proof/output/boyd-wedge/review/Below-certificates-29/generated/BelowCertificates29Kernel.lean), line 71:

```lean
theorem boyd_nonreciprocal_units_29_kernel (P : ℤ[X]) (hP : NonReciprocalUnit P) : BoydIneq plastic P :=
  boyd_nonreciprocal_units_29 Below.verifiedRows29Kernel P hP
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

## Three Lean proofs of the same statement

| Theorem | Axioms | Numerical checks | Built |
| --- | --- | --- | --- |
| `BoydClean.boyd_nonreciprocal_units_29_kernel` | `propext`, `Classical.choice`, `Quot.sound` | Lean's kernel, 587 modules, about 64,000 compiler-seconds | 20 Dec, 02:41 |
| `BoydClean.boyd_nonreciprocal_units_29_native` | the same three plus 1,025 `native_decide` | Lean's compiler, 9,522 s | 19 Dec, 19:08 |
| `BoydClean.boyd_nonreciprocal_units_29c_native` | the same three plus 116 `native_decide` | Lean's compiler, 3,797 s, 76,060 generated characters | 20 Dec, 00:17 |

All three use the same frozen 29-row certificate, [columns-29.json](complete-proof/output/boyd-wedge/review/Below-certificates-29/columns-29.json), and the same kernel-checked analysis: the reduction to the degree band, the proximity and energy estimates, coefficient bounds, radial caps, Smyth's bound, the interval cover and the assembly.

- **Kernel track.** The audit lists only the three standard axioms for the export, for `verifiedRows29Kernel` and for every `row29_NN_certificate`, with `native_decide_axioms: 0`. The 587 measured modules include probes and modules from a second runner. The final module took 98 s and peaked at 9,472 MiB. [Audit](complete-proof/output/boyd-wedge/review/Below-certificates-29/audit-kernel/BelowCertificates29Kernel.audit.json) · [Compiler output](complete-proof/output/boyd-wedge/review/Below-certificates-29/logs/BelowCertificates29Kernel.out) · [Timings](complete-proof/output/boyd-wedge/review/Below-certificates-29/logs/kernel-measure.jsonl)
- **Native track.** The compiler evaluates about 15,000 inequalities: 332 circle caps and 15,394 Taylor cells. [Audit](complete-proof/output/boyd-wedge/review/Below-certificates-29/audit-native/BelowCertificates29Native.audit.json)
- **Compact track.** Checkers recompute the Taylor data and bisect adaptively, so rows store no cells. [README](complete-proof/output/boyd-wedge/review/Below-certificates-29c/README.md) · [Audit](complete-proof/output/boyd-wedge/review/Below-certificates-29c/audit-native/BelowCertificates29c.audit.json)

## What is not established

- No human has reviewed the paper proof, the certificates or the formalization. Only AI systems have refereed the paper proof and the certificates.
- No one has run a clean rebuild from this branch. Each theorem was built once on the machine that produced it.

## Check it

The proofs were built on Windows with Lean 4.36.0 and Mathlib `fc4f59e5`. The commands below are those used on the build machine.

1. Install [elan](https://github.com/leanprover/elan), Git and Python 3.11 or later. Install `python-flint` 0.9.0, `psutil` and NumPy.
2. Build the library subset.

   ```sh
   cd complete-proof/godel-monodromy/lean
   lake exe cache get
   lake build
   ```

3. Stage the prerequisite review folders. Each folder's README gives its guarded command: `Nine-*`, `Below-integration`, `Below-proximity`, `Below-energy`, `Below-coefficients`, `Below-radial`, `Below-smyth`, then the shared modules in `Below-certificates`. The scripts call `lean` with the paths in `LEAN_PATH` and write objects to each folder's `objects` directory.
4. From `complete-proof/output/boyd-wedge/review/Below-certificates-29`, regenerate the witnesses and the shared modules.

   ```sh
   python -B prepare.py --jobs 6
   python -B emit.py
   python -B stage.py --shared --retry
   ```

5. Check one track.

   | Track | Commands |
   | --- | --- |
   | Kernel | Emit with the commands in the [kernel track section](complete-proof/output/boyd-wedge/review/Below-certificates-29/README.md#kernel-track), then `python -B kbatch.py --final --jobs 2` |
   | Native | `python -B stage.py --track native --all --jobs 3 --retry` |
   | Compact | From `../Below-certificates-29c`: `python -B emit.py`, then `python -B stage.py --all --jobs 1 --retry` |

The kernel batch stops any check above 6 GiB private commit. The final kernel module needs about 10 GiB. The native batch took 1 hour 8 minutes for 28 rows with three jobs on a machine with 16 logical cores and 32 GB of RAM. Its row checks peaked at 4.8 GiB each.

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
| `output/boyd-wedge/review/Below-certificates-29/` | Kernel and native final modules, the rows of both tracks, emitters, frozen columns, logs, `audit-kernel/` and 176 native audits in `audit-native/` |
| `output/boyd-wedge/review/Below-certificates-29c/` | Compact track: checkers, generated modules, audits and logs |
| `output/boyd-wedge/review/Below-certificates/` | Shared checkers, soundness proofs, emitters and the frozen factor table |
| `output/boyd-wedge/review/Below-*`, `Nine-*` | Analytic chain and the band 9k ≤ d < 31k |
| `output/boyd-wedge/review/Below-minimports/` | Import minimization: results, tools and [import-changes.patch](complete-proof/output/boyd-wedge/review/Below-minimports/import-changes.patch) with the four import changes |
| `output/boyd-wedge/review/Below-certificates-29m/` | Cell-count measurements for the radial interpolation lemma `BelowCertRadialInterp` |
| `output/boyd-wedge/review/Below-audit/` | Statement and soundness audits of the native track |
| `output/boyd-wedge/below-nine/` | Paper proof, 29-row certificate, [STATUS.md](complete-proof/output/boyd-wedge/below-nine/STATUS.md), MEMORIAL.md, OBSTACLES.md and `anatomy/` |

The import closures have 776 Lean files (24.8 MB) for the kernel theorem, 410 (21.0 MB) for the native theorem and 160 (2.6 MB) for the compact theorem. They import only Mathlib and Lean core from outside. The native and compact sources match the SHA-256 hashes in their audits. Every kernel source is older than the final kernel object.

`Below-certificates-29/light/` holds copies of three compute modules without `import Lean`. `light_env.py` checks that their declarations equal the canonical ones.

Some links point to files that are not on this branch. The branch stores audits in `audit-kernel/` and `audit-native/`, not `objects/` or `objects-native/`. Audit JSON and logs contain absolute paths from the build machine.
