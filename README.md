# Boyd’s house bound in Lean

Partial result. See the exact statement of [BoydClean.boydExtended](Boyd.lean).

## Verification level

We ran the local checks under the original module paths with cached imports. Some cached proof objects predate removal of three unused declarations. Reversing the path and import changes restores the checked sources byte for byte. We have not rebuilt the renamed project from source.

Floating-point search suggests certificates that Lean’s kernel checks with exact integer arithmetic. Generation can fail on a different platform.

| Check | Result |
| --- | --- |
| Q1 · Axioms | Lean reported only the three axioms below. |
| Q2 · Definitions | The local comparison checked the definitions referenced by a separately written statement and 26 primitives. Independent review remains open. |
| Q3 · Statement | A local adapter applied [the public theorem](Boyd.lean) to the frozen question. `Lake.Check.compareAt` matched the result. No sandboxed `lake comparator --paranoid` pass has been established. |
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
