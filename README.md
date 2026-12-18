# Boyd’s house bound in two strict ranges

[**BoydClean.boydAngles**](Boyd.lean#L10) proves that the house of $P$ raised to its degree $d$ is at least $\theta^{3/2}$, where $\theta$ is the plastic constant and $P$ is a monic, irreducible, noncyclotomic integer polynomial with nonzero constant term. The theorem requires **`d < 3k` or `31k < d`**, where `k` counts complex roots strictly inside the unit circle, with multiplicity. The house is the largest root modulus. These conditions apply to the entry theorem even for reciprocal and nonunit cases. [Definitions](Boyd/Statement.lean) · [House](Boyd/Basic/Roots.lean) · [Plastic constant](Boyd/Basic/Theta.lean)

## Review the proof

Start at the theorem, then follow the case that interests you.

- **Reciprocal up to sign.** Reduce even polynomials by degree, then derive a contradiction using a normalized slit map and capacity estimates on its boundary charts. [Reciprocal proof](Boyd/Reciprocal/Row.lean) · [Boundary argument](Boyd/Reciprocal/Boundary.lean)
- **Nonunit constant term.** The product of root moduli is at least 2 and bounded above by the house raised to the degree. [Root product argument](Boyd/Rows/NonUnit.lean)
- **Nonreciprocal unit, `d < 3k`.** Combine Smyth’s Mahler measure lower bound with the upper bound `house P ^ (d - k)`. [Smyth and the house bound](Boyd/Rows/Smyth/Row.lean)
- **Nonreciprocal unit, `31k < d`.** Bound the first index at which the polynomial differs from its signed reverse by `k`. A scaled Schur estimate and a weighted energy bound rule out a house below the target. [Large-degree proof](Boyd/LargeDegree/Row.lean)

For the detailed proof links and the seven-file branch diff, see the [proof map](DEPENDENCIES.md#proof-map) and [changes from the base revision](DEPENDENCIES.md#changes-from-the-base-revision).

## Source and credit

| Provenance | Lean files | Lines | Unicode characters |
| --- | ---: | ---: | ---: |
| Installable Lean/Lake and nine pinned Lake packages | Outside checkout | — | — |
| Adapted upstream source in `Vendor/MlgrahamDimitrov` | 14 | 1,771 | 81,630 |
| Boyd project source in `Boyd.lean` and `Boyd/` | 141 | 13,708 | 589,152 |
| **Full Lean source in this checkout** | **155** | **15,479** | **670,782** |

All 155 files are reachable through imports from `Boyd.lean`. Counts include blank lines, comments and final lines without a newline. See the [package pins and counting method](DEPENDENCIES.md).

The Boyd formalization was developed with substantial AI assistance, including Codex. The project-source count includes earlier work from the same project and local Lean proofs of classical results. Boyd proposed the bound, and the proof uses ideas and results from Smyth, Haliste, Dimitrov, and the rationality methods of Pólya and Robinson. The vendor files come from Michael Graham’s AI-assisted LEAN-EVAL formalization of Dimitrov. [Mathematical and source attribution](DEPENDENCIES.md#adapted-upstream-source) · [Boyd’s conjecture](https://doi.org/10.2307/2008062)

## Verify locally

Follow the [setup commands](DEPENDENCIES.md#setup). The expected output for the entry theorem is

```text
'BoydClean.boydAngles' depends on axioms: [propext, Classical.choice, Quot.sound]
```

In a private sandbox, Lean rebuilt the changed modules, their affected dependents, and the entry theorem under the original module names. The check reused hash-verified project proof objects and cached package artifacts. Some reused objects predate removal of diagnostics or unused declarations from the base sources.

Lean checked the exact and expanded theorem statements and reported the axioms above. The audit matched the project import graph and resolved every declaration reference. SHA-256 hashes tie the public source tree to the checked source mapping. **A clean public-path build and independent kernel replay remain unverified.**
