Status: exploratory, BUILDS (13 Dec 2026, 01:10), statements only (insight agent, 13 Dec 2026). Full discussion: ../INSIGHTS.md §0, A1, A3, A4.

# Explore/Echo: an integer echo cannot pass a nearly perfect mirror

**Paper paragraph.** Let A = 1 + a_m z^m + … be an integer series and g a Schur function with g(0) = c > 0, with h = A·g also Schur. Then g and h agree below z^m, and [z^m](h − g) = a_m·c (`claim_echo_coeff`). Both m-th coefficients have size at most 1 − c² (R1's `IsSchur.coeff_le`), so |a_m|·c ≤ 2(1 − c²) (`claim_echo_bound`). With c = e^{−x} this is |a_m| ≤ 4 sinh x (`claim_echo_bound_sinh`). For P this is Lemma S0, without the affine law.

The same comparison of logarithms gives quantisation: ℓ_m = m·a_m (`claim_quantisation`). Both are cases of `claim_logCoeff_first_difference`: series that agree below m have equal log-coefficients below m, and their m-th log-coefficients differ by m·(coefficient difference)/g(0). Here the log-coefficients are given abstractly by the recursion `IsLogCoeffOf`.

**Smyth in the same words.**
- `claim_smyth_is_echo`: c³ + c² ≤ 1 ⇔ c ≤ (1 − c²)(1 + c), i.e. the contrast is at most 1 + c instead of 2.
- `claim_double_echo_beats_smyth`: if |a_m| ≥ 2 the first-order bound alone gives Smyth's conclusion.
- `claim_echo_balance`: (M − 1/M)(1 + 1/M) = 1 ⇔ M³ = M + 1.

**The phase triangle.** `phaseTriangle θ κ x`: log θ ≤ x < (3/2) log θ (1 − κ), the region a counterexample with inside fraction κ = k/d would occupy after Smyth.
- `claim_triangle_nonempty_iff`: it is non-empty iff κ < 1/3.
- `claim_triangle_apex`: its apex x = log θ at κ = 1/3 is Boyd's family.

**Status.** Not built. All claims are short. The algebraic ones (smyth_is_echo, double_echo, echo_balance, triangle) should close by `constructor`/`nlinarith`/`field_simp; ring`. `claim_echo_bound` follows from `claim_echo_coeff` and `IsSchur.coeff_le`.

**Figure note (v2).** Draw two cuts in the triangle: Lemma S0 at x = asinh(1/4) ≈ 0.2475 meets the house line at κ ≈ 0.413; Smyth at x = log θ ≈ 0.2812 meets it exactly at κ = 1/3 (Boyd's apex).
