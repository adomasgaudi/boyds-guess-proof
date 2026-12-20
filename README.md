# Boyd’s house bound in Lean

## Kernel-only proof for nonreciprocal units, 20 Dec 2026

The full theorem now has a kernel-only Lean proof: `BoydClean.boyd_nonreciprocal_units_29_kernel` under [complete-proof/](complete-proof/). It proves the bound for every monic irreducible nonreciprocal integer polynomial with constant term ±1. Its axioms are exactly `propext`, `Classical.choice` and `Quot.sound`. The numerical certificate is checked in Lean's kernel across 587 modules, in about 64,000 compiler-seconds.

Two compiled-track theorems prove the same statement from the same certificate. `BoydClean.boyd_nonreciprocal_units_29_native` uses 1,025 `native_decide` axioms. The compact `BoydClean.boyd_nonreciprocal_units_29c_native` uses 116.

To check the proofs, follow [COMPLETE-PROOF.md](COMPLETE-PROOF.md). It gives the statement, trust base, build commands and file map.

Open points: AI agents produced the work, and no human has reviewed it. No one has run a clean rebuild from this branch.

The rest of this README describes the earlier Lean-only theorem `BoydClean.boydExtended` in [Boyd/](Boyd/).

## Earlier Lean-only theorem

Partial result. See the exact statement of [BoydClean.boydExtended](Boyd.lean).

## Verification level

We recompiled the affected project modules under their original module paths and checked the theorem's type, expanded statement, earlier coverage cases, and axioms. The audit found the expected project modules and resolved all references in their declarations. Unchanged imports and imports whose source only lost diagnostics or whitespace reused cached proof objects. Some baseline cached objects predate removal of three unused declarations. Reversing the public path and import changes restores the checked source tree. A clean build under the public paths remains unverified.

The Lean source closure contains 850,316 Unicode characters on 19,824 lines across 205 files. The preceding snapshot contained 889,972 characters.

Floating-point search suggests certificates that Lean’s kernel checks with exact integer arithmetic. Generation can fail on a different platform.

The retained Dimitrov vendor files preserve their upstream attribution. [Vendor license](Vendor/MlgrahamDimitrov/LICENSE).

| Check | Result |
| --- | --- |
| Q1 · Axioms | Lean reported only the three axioms below. |
| Q2 · Definitions | The local comparison on `a165d24f` checked the definitions referenced by a separately written statement and 26 primitives. Independent review remains open. |
| Q3 · Statement | Lean checked the same theorem type and the expanded formulation. The local adapter on the original-path sources for `a165d24f` matched the frozen question with `Lake.Check.compareAt`. A sandboxed `lake comparator --paranoid` pass remains unverified. |
| Q4 · Clean isolated build | Unverified |
| Q5 · Independent kernel replay | Unverified |

## Run the check

Install [elan](https://github.com/leanprover/elan) and Git. Run these commands from a directory where `boyd-lean-only` does not already exist. Elan selects Lean 4.36.0 from the project.

```sh
git clone --single-branch --branch lean-only https://github.com/adomasgaudi/boyds-guess-proof.git boyd-lean-only
cd boyd-lean-only
lake exe cache get
lake build
lake env lean Boyd.lean
```

Every command must exit successfully. Look for this line in the final output.

```text
'BoydClean.boydExtended' depends on axioms: [propext, Classical.choice, Quot.sound]
```

If a command fails, the line is missing or another axiom appears, the check has not passed.

These commands alone do not establish a Q4 or Q5 pass.

## Coverage

Here d is the degree and k counts roots strictly inside the unit circle with multiplicity. For a monic irreducible noncyclotomic integer polynomial with nonzero constant term, any one condition suffices.

- Reciprocal up to sign, or absolute constant term at least 2
- d ≤ 3k or d ≥ 31k
- k ≤ 4
- k = 5 and d ≥ 75

All remaining cases are outside this theorem.
