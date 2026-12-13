Status: exploratory, BUILDS (13 Dec 2026, 01:25). Two theorems proved, the rest claims. Full discussion: ../INSIGHTS.md §v2.3.

# Explore/Window: the open windows contain only primitive polynomials

**Paper paragraph.** Suppose P = Q(z^q) with q ≥ 2 is an admissible, non-reciprocal unit with k = 4 or k = 5 roots inside. Since k(P) = q·k(Q), only three cases are possible:
- (q, k(Q)) = (2, 2) or (4, 1) when k = 4;
- (q, k(Q)) = (5, 1) when k = 5.

Rows k = 1 and 2 hold in every degree, and house^degree is invariant under induction. So Boyd's inequality holds for every induced P in the windows. The polynomials that remain open are primitive. Primitivity has a Langlands-shaped test: P is induced from z^q exactly when its roots are invariant under rotation by a primitive q-th root of unity (the "twist test", the GL_1 shadow of "π is induced iff π ≅ π ⊗ χ"). K4-GAS's rotated self-resultant Res(P(z), P(ωz)) ≠ 0 is the quantitative form of the same test.

**Proved.** `kIn_induced_k4`, `kIn_induced_k5`. Both use `kIn_expand` from Explore/Induced.lean.

**Claims.**
- `claim_induced_iff_twistInvariant`;
- the descent claims `claim_admissible_of_expand`, `claim_not_reciprocal_of_expand`, `claim_isUnit_of_expand`;
- `claim_induced_window_proved`, `claim_window_only_primitive`.

**Next step.** Prove the three descent claims. Then the window theorem is glue between `boydIneq_expand_iff`, the two proved lemmas and the rows k = 1, 2.
