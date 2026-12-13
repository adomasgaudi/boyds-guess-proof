Status: exploratory, UNBUILT, statements only (insight agent, 13 Dec 2026). Full discussion: ../INSIGHTS.md §A2.

# Explore/Transfer: Schur's algorithm as a stack of layers

**Paper paragraph.** One inverse Schur step `layer γ f = (γ + z f)/(1 + γ z f)` is the Möbius action of the 2×2 polynomial matrix L(γ) = [[z, γ], [γz, 1]], whose determinant is z(1 − γ²). Peeling m layers is the action of Θ_m = L(γ_0)⋯L(γ_{m−1}) = [[A, B], [C, D]] on the m-th tail. Its determinant is z^m ∏_{j<m}(1 − γ_j²) (the transmission of the stack), and at z = 0 it is [[0, γ_0], [0, 1]]. Hence

  g − B/D = z^m ∏(1 − γ_j²) · g_m / (D (C g_m + D)).

The first m Taylor coefficients of g are those of B/D, a function of γ_0..γ_{m−1} only. The m-th coefficient is that of B/D plus ∏(1 − γ_j²)·γ_m: the affine law, for every m.

**Physical reading.** z is one round-trip delay. The m-th coefficient is the signal arriving at time m. The primary reflection from interface m arrives then, with amplitude "transmission down and up" ∏(1 − γ_j²) times γ_m. Everything else arriving at time m bounces among the first m interfaces only (the centre B/D).

**Names in the file.** `Quad` (four power-series entries, no Mathlib `Matrix`), `Quad.mul`, `Quad.det`, `Quad.act`, `paramQuad`, `transfer`, `transmission`, `centreSeries`.

**Claims** (each a `def claim_… : Prop`; none proved):
- `claim_act_paramQuad`: unfold and ring.
- `claim_det_mul`, `claim_det_paramQuad`, `claim_det_transfer`: ring plus induction.
- `claim_transfer_at_zero`: induction.
- `claim_act_mul`: Möbius composition, with two invertible denominators.
- `claim_act_sub_act_zero`: one field identity.
- `claim_schur_unfold`: from R1's `layer_schurStep`.
- `claim_head_is_centre`, `claim_coeff_affine`, `claim_centre_local`: the payoff.
- `claim_transfer_route`: the implication chain from the elementary claims to the payoff, stated as a Prop.

**Hand checks.**
- m = 1: B/D = γ_0, slope 1 − γ_0².
- m = 2: Θ_2 = [[z² + γ_0γ_1 z, γ_1 z + γ_0], [γ_0 z² + γ_1 z, γ_0γ_1 z + 1]]; [z](B/D) = (1 − γ_0²)γ_1; [z²](B/D) = −γ_0γ_1²(1 − γ_0²).

**Status and next step.** Not built (this agent may not build). Build, fix syntax, then prove the claims in the listed order. The estimate for the whole route is 80–130 lines [C].
