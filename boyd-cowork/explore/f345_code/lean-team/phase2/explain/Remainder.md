# Reduction/Remainder (R4, written by R2, revised by R4b; paper draft, AI-only)

The certificate rows bound sig·S_m = sig·I_m + sig·O_m from above (sig = ±1, I_m = `insideTrace P m`, O_m = `outsideTrace P m`). The outside part is the certificate lemma (R3). For the inside part the programs use a bound of one shape,

  sig·I_m ≤ 2m sinh x + rem,

which is `RemainderBound P m sig rem` (x = `logMahler P`; sig is a unit of ℤ, so ±1 is part of the type). The slope 2m sinh x is the size of the last affine term of the inside law I_m = C_m(γ_0..γ_{m−1}) + 2m sinh x ∏_{1≤j<m}(1 − γ_j²)·γ_m; `rem` pays for everything else. This file gives the remainders the programs use. No file consumes them yet: R5's cell mode is planned to (not in the tree at 03:10). `remainderBound_of_abs_le` turns a two-sided bound |I_m| ≤ 2m sinh x + rem into both signs.

## The crude remainder, every m (`remainderBound_crude`)
P-free form: Reduction/CrudeRemainder `abs_logDerivCoeff_le_crude`. For a Schur function g with g(0) = e^{−x} (any real x; no sign condition is needed), write ℓ_n for its log-derivative coefficients (z g'/g = Σ ℓ_n zⁿ). If |ℓ_n| ≤ B_n for 1 ≤ n < m, then

  |ℓ_m| ≤ 2m sinh x + Σ_{j=1}^{m−1} B_j e⁺_{m−j},

where e⁺_n (`expMajorant`) are the coefficients of exp(Σ B_n zⁿ/n), computed by the recursion n e⁺_n = Σ_{j≤n} B_j e⁺_{n−j}, and the sum is `crudeRemainder B m` (= m q_m⁺ in BOYD-F Lemma 4, `pipe.py qplus_m`). Proof: the recursion m g_m = Σ_{j≤m} ℓ_j g_{m−j} (`coeff_succ_eq_sum_logDerivCoeff`) gives |g_n/g_0| ≤ e⁺_n for n < m by induction, and isolates ℓ_m = m g_m/g_0 − Σ_{j<m} ℓ_j g_{m−j}/g_0. The first term is at most m(1 − g_0²)/g_0 = 2m sinh x by the first-order Schur bound |g_m| ≤ 1 − g_0² (BOYD-F Lemma 3). Applied to g = c_in, whose ℓ_n are I_n (`logDerivCoeff_blaschkeIn`); `remainderBound_crude` needs only that P is a circle-free unit.

## m = 1 (no remainder)
The centre series with one layer is the constant γ_0 (`centreSeries_one`), whose log-derivative coefficients vanish (`logDerivCentre_one`). So I_1 = 2 sinh x · γ_1 (`insideTrace_one_eq`) and `remainderBound_one`: rem = 0 for both signs.

## m = 2 (closed form)
Generic part (Reduction/LowOrderCentre): ℓ_1 = g_1/g_0, ℓ_2 = (2g_2 − g_1²/g_0)/g_0, ℓ(1/g) = −ℓ(g), ℓ_2(u + vz) = −(v/u)². With two layers the centre series is (γ_0 + γ_1 z)/(1 + γ_0γ_1 z) (`centreSeries_two`), so

  C_2 = −γ_1²(1/γ_0² − γ_0²) = −4 sinh x cosh x · γ_1²   (γ_0 = e^{−x}; `logDerivCentre_two`),

matching the architect's hand check. Hence (`insideTrace_two_eq`, when the first index of f is 2)

  I_2 = −4SKγ_1² + 4S(1 − γ_1²)γ_2,  S = sinh x, K = cosh x.

Since I_1 = 2Sγ_1 and |γ_2| ≤ 1:
- `remainderBound_two_plus`: I_2 ≤ 4S (rem = 0 for sig = +1);
- `remainderBound_two_minus`: −I_2 ≤ 4S + I_1²·tanh(x/2) (sig = −1), using (K − 1)/S = tanh(x/2) (`cosh_sub_one_div_sinh`, Basic/Hyperbolic);
- `remainderBound_two_minus_le`: −I_2 ≤ 4S + I_1²·x/2, the form the programs evaluate, from tanh t ≤ t for t ≥ 0 (`tanh_le_self`: t cosh t − sinh t is non-decreasing, its derivative being t sinh t).

## Cross-checks (CrossCheck/R4)
`expMajorant_eq_eplus`, `crudeRemainder_eq_qrem`: the clean remainder is T3's `qrem` (T3/Crude). `tanh_le_self_same`: the clean `tanh_le_self` has exactly the statement of BoydF345A/Elementary's.

## Not done
- The box-checker remainders for m = 3..5 (RemBound; planned for R5's appendix).
- No cross-check yet against BoydF345/Logic `m2_closed_forms` (same algebra as `insideTrace_two_eq`).
