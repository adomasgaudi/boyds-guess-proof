Status: exploratory, BUILDS (13 Dec 2026, 01:10), statements only (insight agent, 13 Dec 2026). Full discussion: ../INSIGHTS.md §B1.

# Explore/Counts: five faces of the degree of a Blaschke product, and the signature

**Paper paragraph.** For a finite Blaschke product of degree n, four integers coincide:
- the degree;
- the number of Schur layers before a unimodular parameter;
- the winding number on the unit circle (its homotopy class);
- the rank of the Pick matrix I − T_N T_Nᵀ for N ≥ n, where T_N is the lower-triangular Toeplitz matrix of its first N coefficients.

The rank equals the dimension of the model space and minus the Fredholm index of the Toeplitz operator. It is a discrete Levinson theorem.

The index bound m ≤ min(k, d − k) is this fact for two media that share their first m coefficients:
- the shared Pick matrix of size m has rank min(k, m) from the inside product and min(d − k, m) from the outside one;
- they can agree past min(k, d − k) only if k = d − k, and then rigidity applies.

**Names.** `toeplitzLower`, `pickMatrix`, `HasSchurParams g n`.

**Claims.**
- `claim_pick_rank_eq_params` [C]: the rank statement; I believe it is classical (Schur–Takagi), but it is not checked.
- `claim_pick_rank_full`.
- `claim_pick_local`: immediate.
- `claim_index_bound_by_rank`, `claim_rank_route`.

**Verdict.** STRICT should keep the layer proof of the index bound (ARCHITECT §4.3), which is shorter. This file records the homotopy and operator faces so the paper can say why the old winding proof (T1/T4) and the new layer proof are the same theorem. The winding face is not formalised here: stating winding numbers in Lean is heavy, and nothing on the main path needs it.

**Correction (v2, after CURIOSITY N9).** The homotopy face of the index bound is not "the winding of f = c_in/c_out". That winding is 2k − d, and the bound min(k, d − k) is not a function of it: (k, d) = (1, 4) and (2, 6) both wind −2 but give 1 and 2. The invariant is the pair, i.e. the **signature** (k, d − k) of the Schur–Cohn Hermitian form of P, or equivalently two separate winding numbers (of c_in and of c_out). In the generalised Schur algorithm for P*/(εP), k is the number of negative squares. k = 1 is the Dufresnoy–Pisot setting.

**Fifth face (N10).** When m = k, the Clark measure of z·c_in is the (k + 1)-node Szegő quadrature of that of z·c_out. The index bound says that such a quadrature cannot match more than k moments of a different measure, and the echo identity is the classical first quadrature error.
