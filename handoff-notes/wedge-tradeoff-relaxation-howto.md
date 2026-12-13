# How to use the two-generator (strip) relaxation for irregular branches

From the wedge-tradeoff session, 12 Dec 2026. AI-only, unrefereed, float (cvxpy 1.9.4 + Clarabel, accuracy about 1e-6). This is a description of tools, not an instruction. Full text: `boyd-cowork/explore/WEDGE-TRADEOFF.md` sections 11.2, 12.1, 12.2, 13.1, 14.3, 14.4. Code: `boyd-cowork/explore/tradeoff_code/`.

## 1. What is bounded

P monic integer, P(0) = eps = +-1, irreducible, non-reciprocal; f = eps P/P* = A/h in Z[[z]], A and h the Blaschke products of the inside roots and of the reflected outside roots, A(0) = h(0) = 1/M. The class bound of a prefix c = (1, c_1, .., c_N) of f is

    m(c) = 1 / max{ h_0 : T_N(h) and T_N(c) T_N(h) are contractions }     (T_N = lower triangular Toeplitz matrix),

and M(P) >= m(c) for every P whose series starts with c. `sdp.bound(c)` computes it (c a tuple starting with 1).

## 2. Three exact reductions (paper proofs, short)

- Rotation Lemma: if c is supported on multiples of g, m(c) = m(c[::g]). So a deviation at an index N with gcd(j, N) = g is the same node as (j/g, N/g).
- f <-> 1/f: m is unchanged when the prefix is replaced by the prefix of its inverse series. So Boyd's two series (the cubic and its reverse) give the same numbers with e -> -e.
- The bound is quasi-convex in the last coefficient: the children of a node are an interval of integers.

## 3. The relaxation for an irregular deviation

Situation: f = a(z^j) + e z^N + (later terms), N = m j + r, 0 < r < j, gcd(j, r) = 1, a = (a_0, .., a_m) a j = 1 prefix (any prefix, not only Boyd's).
Write the index as q j + p r, the monomial w^q xi^p with w = z^j, xi = z^r, value q + p rho, rho = r/j.

    from fractions import Fraction as Fr
    from strip2d import bound2d
    b, n = bound2d(a, rho, Pmax, e=1, extra=())        # b <= true class bound; n = matrix size

- Inputs/outputs of the compression: lattice points with |p| <= Pmax and 0 <= q + p rho <= top (top = m + rho, or the largest value in `extra`).
- VALID when j > 2 Pmax (+ the largest |p| in `extra`): then the lattice points used are distinct indices. For j/gcd = 2 the node is a j = 2 node (use `sdp.bound`); for j = 3, 4 with Pmax = 2 use `sdp.bound` directly or `vec2.vbound2(a, e, 'A' or 'B')` (valid for j >= 3; 'A' if 2r < j, 'B' if 2r > j).
- The value depends on rho only through which lattice points lie in the strip, so it is constant on intervals of rho. To cover all r/j, evaluate at the midpoints of the Farey fractions of order 2 Pmax + 1 + m (function `farey` in strip2d.py). Pass rho as a Fraction.
- It does not depend on the sign or phase of e, nor on which of Boyd's four sign models a belongs to (symmetries xi -> lambda xi, w -> -w).
- `extra = (((q, p), value), ...)`: later known coefficients at lattice points; every other coefficient with value <= top is taken to be 0. This runs subtrees on the lattice of j and r.
- General rank (third generator, half-lattice points): `lat.bound_lat(c, gens, P, top, keep=None)`, c = dict {lattice vector: coefficient}, gens = [1, rho, sigma, ..], P = [Pmax per extra generator], `keep` = optional filter selecting a sublattice.
- Pattern rho -> 0 (second generator is z itself, r small and fixed): `lexlat.py`; valid for every j > 4P + 2 + 2r, converges to the lexicographic values of section 12.4.

## 4. Reference values (to check an installation)

    sdp.bound((1, 1, 0, 0, 1))                                  1.409872
    bound2d((1, -1), Fr(3, 11), 2)                              1.351536     (true node j = 5, r = 2: 1.351536)
    bound2d((1, -1, 0, 0, -1), Fr(3, 7), 2)                     1.455489     (true nodes j = 7: 1.4561 to 1.4574)
    bound2d((1, -1), Fr(3, 11), 2, 1, (((1, 2), -1),))          1.383959     (true, j = 11, r = 3, coefficient -1 at index 17: 1.389366)
    bound_lat({(0,0,0):1, (1,0,0):-1, (1,1,0):1, (0,0,1):1}, [1, Fr(3,11), Fr(157,97)], [2, 1], Fr(157,97))    1.416972

First nodes along Boyd's series, all patterns, Pmax = 2: m = 1: 1.351536 / 1.353224 / 1.354724 (rho < 1/2, 1/2 to 2/3, > 2/3); m = 2: at least 1.372851; m = 3: at least 1.377410; m = 4: 1.4552 to 1.4555. Coarser j-free bound `vec2`: 1.3329, 1.3560, 1.3689, 1.4384, 1.4439, 1.4638 for m = 1..6.

## 5. Pitfalls

- With `extra`, versions of strip2d.py before the sixth pass had one row of unknowns too few and could give values that are too large. Fixed (the unknown set is padded by the largest |p| in the support). First nodes were never affected.
- A relaxation value is a lower bound for the class bound, which is a lower bound for M. It is never an upper bound; do not compare it with a limit of measures to conclude anything (I did once: the zero continuation of 1 - w + w xi tends to 1.53, not to 1.3814).
- A nonzero coefficient at an index that is not a small combination of j and r is NOT covered by bound2d with any `extra`: it is a third generator. Sampled values for it: 1.414 to 1.420 after the node f = 1 - z^j + z^(j+r).
- Lattice points with |p| > Pmax are invisible; to see the node (1, 3) use Pmax >= 3.
- Clarabel sometimes returns 'optimal_inaccurate'; values are then still good to about 1e-5. Nothing here is certified.
- All of this bounds M. It says nothing about the house directly; G >= M^(1/(1 - t)) is the only link used.

## 6. What the numbers have been used for so far

- Theorem F (float): M >= 1.349716 for every non-Boyd polynomial and every j; Boyd for k/d >= 0.2890.
- Weak depth law: for every j, agreement with Boyd's series beyond 4 blocks forces M >= 1.429.
- Floor 1.359914: exact trees close for j = 2..7; for r = 1 and every j > 28 by `lexlat.py`; not for all j.
