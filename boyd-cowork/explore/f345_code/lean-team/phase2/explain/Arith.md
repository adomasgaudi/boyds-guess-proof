# Arith (R2; paper draft, AI-only)

Throughout, P is monic with P(0) = ε = ±1, and P* = z^d P(1/z) is its reverse.

## Arith/LogSeries.lean — the integer series f and quantisation

Since P*(0) = 1, the quotient f = εP/P* (`recipRatio P`) is a power series with **integer** coefficients, f = 1 + a_1 z + a_2 z² + … (f(0) = ε² = 1). It equals 1 exactly when P* = εP, i.e. when P is reciprocal (`recipRatio_eq_one_iff`).

Its logarithmic-derivative coefficients S_n (`skewTrace P n` = `logDerivCoeff f n`), defined by z f′/f = Σ S_n z^n (so S_n = n·[z^n] log f), are the numbers the whole proof is about. Let m (`firstIndex P`) be the order of f − 1: the first n ≥ 1 with a_n ≠ 0. Write f = 1 + z^m w with w(0) = a_m. A first-order perturbation of the logarithm (`logDerivCoeff_add_X_pow_mul_of_lt` and `logDerivCoeff_add_X_pow_mul_self`, Schur chapter) gives

  S_n = 0 for n < m, and S_m = m · a_m.

Since a_m is a non-zero integer, **|S_m| ≥ m** (`firstIndex_le_abs_skewTrace`; paper name: quantisation). That is the only arithmetic input of Lemma S0 and of the certificate rows. (Insight A1: defining m as the order of f − 1, rather than as the first non-zero S_n, makes a_m ≠ 0 true by definition.)

Why the factor m and not 1: log f = Σ S_n z^n / n, and the first non-zero term of log(1 + a_m z^m + …) is a_m z^m. Arithmetically, m | S_m is the necklace (Dold) congruence for tr A^n − tr A^{−n}, A the companion matrix (INSIGHTS B5); in the Lean it is just the 1/n of the logarithm.

## Arith/RootSums.lean — log-coefficients of a Blaschke quotient

For a monic real polynomial u whose complex roots ρ are non-zero, the series u/u* has log-coefficients

  [z^n] z(u/u*)′/(u/u*) = Σ_ρ (ρ^n − ρ^{−n})   (n ≥ 1)   (`logDerivCoeff_blaschke`).

Proof: z(z − ρ)′/(z − ρ) = −Σ_{n≥1} ρ^{−n} z^n and z(1 − ρz)′/(1 − ρz) = −Σ_{n≥1} ρ^n z^n (`geomTail`, Arith/EulerDerivFactors), and the Euler derivative z·d/dz turns products into sums. The computation is done over ℂ and transported back to ℝ because a series with non-zero constant term has a unique logarithmic derivative. The combination Σ(ρ^n − ρ^{−n}) is named `skewPowerSum`: it is odd under ρ ↦ 1/ρ.

This one lemma is used three times: for f (u = P, all roots), for c_in (u = the inside polynomial) and for c_out (u = the reflected outside polynomial).

## A series is determined by its logarithm (Schur/LogDerivCoeff, `eq_of_logDerivCoeff_eq`)

If g(0) = h(0) ≠ 0 and g, h have the same log-derivative coefficients, then g = h. Proof: (n+1) g_{n+1} = Σ_{i≤n} ℓ_{i+1} g_{n−i}, so the coefficients are computed recursively from g(0) and the ℓ's. This is the tool that proves c_in = f·c_out without ever factorising P.

## Arith/ResultantLog.lean (R3's file)

The second integrality input, used by the certificate lemma: for an integer polynomial F with all roots on the unit circle, Σ_β log|F(β)| over the roots of P is log|Res(P, F)| (`sum_log_norm_eval_eq_log_abs_resultant`, via Res(P, F) = ∏ F(β), `resultant_eq_prod_eval_roots`), hence ≥ 0 (`sum_log_norm_eval_nonneg`), because the resultant is a non-zero integer. It sits in Arith next to the log-series because both are the only two places where integrality enters (INSIGHTS B5).

## Arith/Splitting.lean — inside and outside contributions

By RootSums applied to P itself, S_n = Σ_β (β^n − β^{−n}) over all roots (`skewTrace_eq_skewPowerSum`). Roots on the unit circle contribute purely imaginary terms (β^{−1} = conj β), so taking real parts

  S_n = I_n + O_n,  I_n = Re Σ_{|β|<1}(β^n − β^{−n}),  O_n = Re Σ_{|β|>1}(β^n − β^{−n})

(`skewTrace_eq_inside_add_outside`, no hypothesis on circle roots). 
