# Boyd’s house bound in Lean

Partial result. See the exact statement of [BoydClean.boydExtended](GodelMonodromy/Boyd.lean).

## Verification level

| Check | Result for this branch |
| --- | --- |
| Q1 · Axioms | Passed locally with cached imports. Lean reported only the three axioms below. |
| Q2 · Definitions | The local check expanded the root count, reversal test and house. Independent review remains open. |
| Q3 · Statement | Lean accepted the expanded statement and checked that it covers all [previous ranges](https://github.com/adomasgaudi/boyds-guess-proof/blob/f925237f85e98a1ce017a26e9dadb2e01e3b1257/GodelMonodromy/Boyd.lean). The [historical comparisons](https://github.com/adomasgaudi/boyds-guess-proof/blob/9c3c6f18d77e6fc1217ca31cdb8dc58273d992e5/lean/evidence/README.md) apply to earlier proofs. No structural comparison was run for this branch. |
| Q4 · Clean isolated build | Unverified |
| Q5 · Independent kernel replay | Unverified |

We checked the statement module and public entry point locally. Cached proof objects predate the removal of three unused declarations. We did not rebuild the full project from source.

## Run the check

Install [elan](https://github.com/leanprover/elan) and Git. Run these commands from a directory where `boyd-lean-only` does not already exist. Elan selects Lean 4.36.0 from the project.

```sh
git clone --single-branch --branch lean-only https://github.com/adomasgaudi/boyds-guess-proof.git boyd-lean-only
cd boyd-lean-only
lake exe cache get
lake build
lake env lean GodelMonodromy/Boyd.lean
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
