# Boyd’s house bound in the two strict ranges

`BoydClean.boydAngles` proves `θ ^ ((3 : ℝ) / 2) ≤ house P ^ P.natDegree` for every monic, irreducible polynomial `P : ℤ[X]` with `P.coeff 0 ≠ 0` and `P ≠ cyclotomic n ℤ` for every `n : ℕ`. Here `θ : ℝ` satisfies `θ ^ 3 = θ + 1`. Its unique real solution is the plastic constant. [Boyd.lean](Boyd.lean) · [Theta.lean](Boyd/Basic/Theta.lean)

Write `d = P.natDegree` and `k = kIn P`. Lean takes the complex root multiset `P.aroots ℂ`, counts its members of modulus strictly less than 1 with multiplicity for `k`, and defines `house P` as the supremum of all its root moduli. For admissible `P`, the house is attained by a root. [Statement.lean](Boyd/Statement.lean) · [Roots.lean](Boyd/Basic/Roots.lean)

The theorem assumes `d < 3 * k ∨ 31 * k < d`. These strict inequalities specify the two open ranges and imply the corresponding weak inequalities used in the proof. The same range applies to reciprocal polynomials and to polynomials with nonunit constant term. Admissibility gives `d > 0`, so `k = 0` falls in the large-degree range.

## Proof

The entry proof substitutes the plastic constant for `θ` and uses `boydIneq_iff_house` to reduce the house bound to a bound witnessed by one root. A unit constant term is `1` or `-1`.

- **Reciprocal** (`P.reverse = P` or `P.reverse = -P`). Reduce a counterexample, construct a normalized conformal map of the slit domain, and derive a contradiction from capacity bounds on its boundary charts. [Reciprocal/Row.lean](Boyd/Reciprocal/Row.lean) · [Boundary.lean](Boyd/Reciprocal/Boundary.lean)
- **Nonunit constant term.** The product of root moduli is `|P.coeff 0|`, which is at least 2 and bounded above by `house P ^ d`. [NonUnit.lean](Boyd/Rows/NonUnit.lean)
- **Nonreciprocal unit with `d < 3 * k`.** Combine Smyth’s Mahler measure bound with an upper bound on the measure by `house P ^ (d - k)`. [Smyth/Row.lean](Boyd/Rows/Smyth/Row.lean)
- **Nonreciprocal unit with `31 * k < d`.** Compare Schur parameters to bound by `k` the first index where the polynomial differs from its signed reverse. A scaled Schur estimate and a weighted energy bound then rule out a house below the target. [LargeDegree/Row.lean](Boyd/LargeDegree/Row.lean)

## Build

Install Git and elan. The checkout selects Lean 4.36.0 and pins mathlib. [Elan installation](https://github.com/leanprover/elan) · [Lake configuration](lakefile.toml)

```sh
git clone --single-branch --branch lean-angles https://github.com/adomasgaudi/boyds-guess-proof.git boyd-lean-angles
cd boyd-lean-angles
lake exe cache get
lake build
lake env lean Boyd.lean
```

All commands should succeed. The last command prints the axiom dependencies of the entry theorem. The expected output is

```text
'BoydClean.boydAngles' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Verification

In a private sandbox, Lean rebuilt the changed modules, their affected dependents, and the entry theorem under the original module names. The check reused hash-verified project proof objects and cached package artifacts. Some reused objects predate removal of diagnostics or unused declarations from the base sources.

Lean checked the exact and expanded theorem statements and reported the axioms above. The audit matched the project import graph and resolved every declaration reference. SHA-256 hashes tie the public source tree to the checked source mapping. A clean public-path build and independent kernel replay remain unverified.

## Source

This branch extracts the proof from `lean-only` at `52f2b11` and includes the retained Boyd and Dimitrov source. The vendored files preserve their upstream attribution and Apache 2.0 license. [Base revision](https://github.com/adomasgaudi/boyds-guess-proof/tree/52f2b11a57232d12e8760e01295fc6edc44f7ac9) · [Vendor license](Vendor/MlgrahamDimitrov/LICENSE)
