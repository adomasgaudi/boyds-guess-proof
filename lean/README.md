# Boyd’s house bound in Lean

**[Watch the film · Did we prove what Boyd asked?](../research/boyd-evidence.mp4)** · [Transcript and sources](../research/boyd-evidence.md) · [Captions](../research/boyd-evidence.vtt)

[BoydClean.boydExtended](GodelMonodromy/Boyd.lean) proves **Rᵈ ≥ θ^(3/2)** for the cases below. Here θ is the real root of θ³ = θ + 1 and R is the largest modulus of a complex root of P.

Let P be a monic irreducible integer polynomial of degree d, with nonzero constant term, excluding all cyclotomic polynomials. Let k count its roots strictly inside the unit circle, with multiplicity. Any one condition suffices.

- P is reciprocal up to sign (P* = ±P).
- |P(0)| ≥ 2.
- d ≤ 3k or d ≥ 31k.
- k ≤ 3.
- k = 4 and either d ≤ 31 or d ≥ 60.
- k = 5 and [d ≥ 75](GodelMonodromy/BoydClean/KFive/Tail.lean).

The full conjecture remains open. For nonreciprocal units this theorem leaves out k = 4 with 32 ≤ d ≤ 59, k = 5 with 16 ≤ d ≤ 74, and k ≥ 6 with 3k < d < 31k.

For k = 4, the [small-degree proof](GodelMonodromy/BoydClean/KFour/RowSmall.lean) covers 13–31 and the [tail proof](GodelMonodromy/BoydClean/KFour/Tail.lean) covers 60–123. The general bounds cover d ≤ 12 and d ≥ 124. The [verification records](evidence/README.md) list the 11 statements compared with frozen questions. Those comparisons cover only part of the theorem above.

## Check the theorem

From this directory with [elan](https://github.com/leanprover/elan) installed, use the pinned Lean and Mathlib 4.36.0 versions.

```sh
lake exe cache get
lake build GodelMonodromy.Boyd
lake env lean GodelMonodromy/Boyd.lean
```

The last command prints the axiom dependencies of both theorems. Expect only `propext`, `Classical.choice` and `Quot.sound`. The finite checks use Lean’s kernel. No external certificate files are required.

To use the result in another file, write `import GodelMonodromy.Boyd`. The original `BoydClean.boyd` remains available. See [the definitions](GodelMonodromy/BoydClean/Statement.lean), [the house](GodelMonodromy/BoydClean/Basic/Roots.lean) and [the vendored code’s license](Vendor/MlgrahamDimitrov/LICENSE).
