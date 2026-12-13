# Explore/Induced and Explore/InducedSeries: covering equivariance, proved (R2; AI-only)

Status: both files build; no sorry, no axiom; every statement is a theorem (no `claim_` definitions).

## What is proved
Let Q be monic in ℤ[X], q > 0 (`0 < q`), and P = Q(z^q) (the pull-back under z ↦ z^q) (`Polynomial.expand ℤ q Q`).
- `rts_expand`: the roots of P are the q-th roots of the roots of Q, with multiplicity (a multiset bind over `nthRoots q`).
- `filter_bind_nthRoots`: any condition p(|β|) with p(r^q) ⇔ p(r) commutes with taking q-th roots (one induction, used for both counts below).
- `kIn_expand`: k(P) = q·k(Q). (Each root α of Q has q preimages, all inside iff α is inside.)
- `logMahler_expand`: x(P) = x(Q). (The q preimages of an outside α each carry log|α|/q.)
- `boydIneq_expand_iff`: Boyd's inequality holds for P iff it holds for Q, since |β|^{qe} = |β^q|^e.
- `recipRatio_expand`: f_P(z) = f_Q(z^q). Uses `reverse_expand` ((Q(z^q))* = Q*(z^q), a coefficient computation not in Mathlib; now in Explore/Expand with `coe_expand`) and uniqueness of f·P* = εP.
- `admissible_of_expand`: if Q(z^q) is admissible then so is Q (irreducibility by Mathlib's `of_irreducible_expand`; non-cyclotomic because a cyclotomic Q would put every root of Q(z^q) on the circle, against Kronecker's `exists_root_off_circle`).
- `firstIndex_expand`: m(P) = q·m(Q) (order of a power series is multiplied by q under z ↦ z^q).
- `skewTrace_expand`: S_n(P) = q·S_{n/q}(Q) if q | n, else 0. (Euler derivative: z d/dz (g(z^q)) = q·(zg′)(z^q); the generic lemmas `eulerDeriv_expand`, `expand_inv`, `logDerivCoeff_expand` live in Schur/LogDerivCoeff.)
- `skewTrace_firstIndex_expand`: S_{m(P)}(P) = q·S_{m(Q)}(Q).

## What it teaches
1. **Equivariance, not more** (INSIGHTS B2, CURIOSITY N1): under P = Q(z^q) the first index and S_m both scale by q (`firstIndex_expand`, `skewTrace_firstIndex_expand`), so |S_m|/m is invariant under pull-back. This is the honest form of `claim_quantum_is_covering_degree`. It does NOT show that the factor m arises as a covering degree for a primitive P; for primitive P the factor m remains the 1/n of the logarithm (or the necklace congruence).
2. **N2 (functoriality), partly a theorem:** `boydIneq_expand_iff` (Boyd for Q(z^q) ⇔ Boyd for Q), `kIn_expand` (k scales by q) and `logMahler_expand` (x invariant) are proved. NOT proved, and needed before the reduction closes: (a) [now proved: `admissible_of_expand`]; (b) the degree conditions of `ProvedRow` are not invariant under z ↦ z^q (d ≤ 31, d ≥ 44, d ≥ 75 change with d ↦ qd), so "induced P in the k = 4, 5 windows are covered by the rows k = 1, 2" requires the k = 1, 2 rows for all degrees of Q. Row k = 2 is proved for all d, so k = 4 with q = 2 is covered; k = 4 with q = 4 and k = 5 with q = 5 go to k(Q) = 1, whose row needs deg Q ≥ 9 (and the search for smaller degrees).
3. Sanity test of the clean statements (insight B2's proposal): k, x, m, S_m, BoydIneq all transform exactly as the pull-back predicts. No theorem in the Explore files states that Lemma S0 or the index bound is invariant; that is a reader's consequence of the stated scalings.

## Not done / open
- Covering of the Schur data: c_in(P) = c_in(Q)∘z^q and the interleaving γ_{qj}(P) = γ_j(Q), γ_i(P) = 0 for q ∤ i (B2 item 4). The series identity should follow from `eq_of_logDerivCoeff_eq` and `logDerivCoeff_expand` exactly as c_in = f·c_out did; the parameter interleaving needs a lemma "schurStep of g(z^q) when g(0)… ", i.e. q − 1 plain shifts. Promising, about 80 lines.
- The degree bookkeeping of 2(b).
