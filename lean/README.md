# Boyd’s house bound in Lean

[BoydClean.boyd](GodelMonodromy/Boyd.lean) proves **Rᵈ ≥ θ^(3/2)** for the cases below. Here θ is the real root of θ³ = θ + 1 and R is the largest modulus of a complex root of P.

Let P be a monic irreducible integer polynomial of degree d, with nonzero constant term, excluding all cyclotomic polynomials. Let k count its roots strictly inside the unit circle, with multiplicity. Any one condition suffices.

- P is reciprocal up to sign (P* = ±P).
- |P(0)| ≥ 2.
- d ≤ 3k or d ≥ 31k.
- k ≤ 3.

The theorem leaves out nonreciprocal units with k ≥ 4 and 3k < d < 31k. The full conjecture remains open.

## Check the theorem

From this directory with [elan](https://github.com/leanprover/elan) installed, use the pinned Lean and Mathlib 4.36.0 versions.

```sh
lake exe cache get
lake build GodelMonodromy.Boyd
lake env lean GodelMonodromy/Boyd.lean
```

The last command prints the theorem’s axiom dependencies. Expect only `propext`, `Classical.choice` and `Quot.sound`. The finite checks use Lean’s kernel. No external certificate files are required.

To use the result in another file, write `import GodelMonodromy.Boyd`. See [the definitions](GodelMonodromy/BoydClean/Statement.lean), [the house](GodelMonodromy/BoydClean/Basic/Roots.lean) and [the vendored code’s license](Vendor/MlgrahamDimitrov/LICENSE).
