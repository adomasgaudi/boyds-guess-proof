Status: exploratory, BUILDS (13 Dec 2026, 01:10). One unconditional and one conditional theorem, two claims. Full discussion: ../INSIGHTS.md §v2.6.

# Explore/Cayley: the search's Toeplitz test is a Schur test

**Paper paragraph.** For a real sequence c with c_0 > 0, put F = c_0 + 2Σ c_n z^n (`carathSeries`) and g = (F − c_0)/(z(F + c_0)) (`cayleySchur`), so that F = c_0(1 + zg)/(1 − zg). Carathéodory, Toeplitz and Schur: all Toeplitz forms of c are positive semidefinite exactly when g is a Schur function.

The exact search prunes with Toeplitz positivity of the power sums of the candidate roots (scaled into the disc). So the search, Smyth's row and the certificate rows all use one positivity: integers forced into a Schur ball. This makes "one Schur chapter, used three times" a statement.

**Proved.**
- `toeplitzPSD_powerSumRe`, which repackages R1's `toeplitz_psd`;
- `isSchur_cayley_of_points`: assuming the claim below, the Cayley transform of the power sums of any finite set of points in the closed disc is Schur.

**Claims.** `claim_toeplitzPSD_iff_isSchur_cayley` (the classical equivalence), `claim_carath_eq_cayley` (the algebraic Cayley identity).

**What it predicts.** A search node is pruned exactly when a Schur parameter of the Cayley transform of its power-sum prefix leaves [−1, 1]. That makes the search a Dufresnoy–Pisot / Chamfy tree with the degree entering only through the radius. It does not make STRICT shorter, because the integer-vector Toeplitz test is cheaper.
