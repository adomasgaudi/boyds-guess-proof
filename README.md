# Boyd's guess

A Lean 4 proof that a monic irreducible integer polynomial `P` of degree `d`, other than `X` and the cyclotomic polynomials, has a root `β` with `|β|^d ≥ θ^(3/2)`. Here `θ` is the real root of `θ³ = θ + 1`.

The statement is [`boyd_guess`](Boyd/Main.lean). Its definitions are in [Statement.lean](Boyd/Statement.lean).

| Part | Content |
|---|---|
| [Reciprocal](Boyd/Reciprocal) | Reciprocal polynomials: two systems of arcs through the roots on the circle |
| [Wedge](Boyd/Wedge) | Nonreciprocal polynomials: the main inequality for one certificate row |
| [Nine](Boyd/Nine) | Nonreciprocal polynomials whose first index is at most `d/9` |
| [Check](Boyd/Check), [Elab](Boyd/Elab) | Checkers for the rows, and the commands that prove them |
| [Cert](Boyd/Cert) | Certificate data: 29 rows, their auxiliary polynomials, and circle caps for Nine |

General mathematics and tools are in [lean-analytic-number-theory-tools](https://github.com/adomasgaudi/lean-analytic-number-theory-tools), pinned in the lakefile.

## Build status

This branch moves the general code out of branch `minimal`. The 406 certificate files are unchanged.

- Compiled after the move (21 December 2026): every hand-written file here and in the tools repository, and 27 certificate files. Those 27 include all of row 1 and circle row 3.
- **Not rebuilt after the move:** the other 379 certificate files. `boyd_guess` was compiled with their 31 results assumed. No other declaration is assumed, and no axioms are added.
- A full `lake build` rebuilds everything. The certificates take about 10 hours of processor time, and circle row 1 needs 12 GB of memory.

Run `lake exe cache get`, then `lake build`. Lean v4.36.0, Mathlib `fc4f59e5`.
