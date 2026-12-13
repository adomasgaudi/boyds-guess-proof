Status: DONE (explain pass, agent EQUI, 12 Dec 2026). Explanation only: no new runs, and every number is taken from f345_code/K4-EQUI.md, INSIGHT-A.md, INSIGHT-B.md and fp_IDEAS.md. AI-only, unrefereed. Verdict: arithmetic equidistribution (cluster 3) is a dead end for k = 4 at 32 <= d <= 43.

Labels: [S] literature, [P] derived on paper (unrefereed), [N] float number from an existing log or md, [C] conjecture.
Diagrams:
- explain/EQUI-scale.svg: the scale 1/k against the error floor sqrt(log d / d).
- explain/EQUI-bar.svg: the m = 4 term at d = 41 for each input, against the needed value.

## 1. Plain language

We need the outer roots of P to be spread fairly evenly around the circle at the resolution of a quarter turn (frequency 4). Theorems of the Bilu / Favre-Rivera-Letelier / Erdos-Turan type do say that roots of small-height polynomials spread evenly. Their error terms, however, have the size sqrt(log d / d). At d = 32..43 that is about 0.30 to 0.33, which is LARGER than the scale 1/k = 1/4 we need to resolve.
- So at these degrees the theorems cannot tell a configuration with a frequency-4 bias apart from an even one.
- They start to resolve frequency 4 only near d = 70 (EQUI-scale.svg). They beat the cut only far beyond that: near d = 1386 for the discriminant mechanism, and near d = 95 for the stronger Res(P, P*) mechanism with a realistic inner allowance.
- The existing certificate LP is itself already an equidistribution theorem of exactly this kind, about 2.7 times sharper than the literature mechanism. Equidistribution therefore adds nothing in the open range.

## 2. Goal

Row m = 4, k = 4, d in 32..43. With zero Schur remainder we need
  T = 2 sinh(x) + |O_4|/4 < 1   (< 0.993 at d = 41, leaving room for rounding),
for every x up to x_top = L_B (1 - 4/d), where L_B = (3/2) log theta.

At x = top all N = d - 4 outer roots sit on |z| = R = e^tau, with tau = L_B/d. Then O_4 = 2 sinh(4 tau) S_4, where S_4 = sum_outer cos(4 theta_j - phi). So T depends only on the frequency-4 Weyl sum of the outer angles [P].

Needed [N, K4-EQUI section 0]:

| d | needed \|S_4\| | normalised \|S_4\|/N |
|---|---|---|
| 41 | <= 10.36 | 0.280 |
| 36 | <= 9.92 | |
| 32 | <= 9.29 | |

The current cyclotomic LP gives the equivalent of 10.54 (0.285 normalised) at d = 41, so T = 0.997.

Tightness at Boyd's family [N]: x^12 + x^8 - 1 gives T = 1 exactly, with |S_4|/N = 0.76. Boyd's family is far from equidistributed, so any valid bound must allow it at d = 12.

## 3. Why it fails (the mechanism)

**(a) Self-energy floor [P].** Every explicit quantitative equidistribution theorem over Q follows the same route:
- it uses the product formula, which at the infinite place means |disc P| >= 1;
- it regularises each root at a small scale;
- it applies Cauchy-Schwarz in the logarithmic energy.

Regularising d point masses costs a self-energy of about N log(1/tau), roughly N (log d + 0.86). The energy controls sum_n |S_n|^2 / n. Even if every frequency except 4 were exactly zero, this leaves
  |S_4| of order 2 sqrt(N log(1/tau)), i.e. |S_4|/N of order sqrt(log d / d).
- The best explicit form gives 28.2 at d = 41 (normalised 0.761), against 10.36 needed: T = 1.359.
- Favre-Rivera-Letelier have exactly this shape, (h + C log|F| / |F|)^{1/2}, but their constant C is not explicit.
- Erdos-Turan with the best known constant 4/sqrt(pi) (Carneiro et al. 2021) is even weaker here. Its input h(P), the circle mean of log^+|P|, is only known to be >= log M, and with h = log M the bound is trivial (T = 1.54).

EQUI-scale.svg puts the two scales side by side:
- sqrt(log d / d) is 0.301 at d = 41 (INSIGHT-B), while 1/k = 0.25.
- The curve crosses the 1/k line only near d = 70.
- In the open range 32..43 the error floor sits above the scale being resolved.

**(b) The stronger pairing Res(P, P*) also misses [P + N].** Res(P, P*) != 0 has no diagonal term, so its rate is sqrt(1/d) with no log. At the top:
  S_4^2 <= 4 R^8 (2 N^2 tau + E_mixed),
where E_mixed collects the pairs that involve an inner root.
- With E_mixed = 0, T = 1.0075 at d = 41. This setting is invalid: it would exclude Boyd's own polynomial, for which E_mixed = +5.62.
- With E_mixed = 5.62, T = 1.029 / 1.035 / 1.040 at d = 41 / 36 / 32.
- The outer-outer budget alone already gives |S_4|/N <= 0.299 at d = 41, against 0.280 needed. EQUI-bar.svg shows all rows.

**(c) Weights [P].** Below the top, O_4 is the Fourier coefficient of the WEIGHTED measure sum u_j delta(theta_j), where u_j = log|a_j|. Equidistribution theorems concern only the counting measure of a Galois orbit. They cannot stop the weight from sitting on the favourable angles. Even perfect equidistribution then gives only |O_4| <= (8L/pi) sin(pi x / L) (INSIGHT-B (b)). So these theorems could at most handle the top point, and they already fail there.

**(d) Redundancy with the LP [N, fp_IDEAS].** Both disc and Res(P, P*) were added as convex constraints to the certificate LP at (4, 4, 41). The discriminant left slack +111. Res(P, P*) is satisfied by an LP optimum. Neither moved the value. In the dual, the LP's worst case clusters the roots into about 19 clumps; these cost almost no energy because the d log d diagonal budget absorbs them.

## 4. Strategies tried (this cluster)

| idea | result at d = 41 / 36 / 32 (T, top, zero remainder) | why it failed | file |
|---|---|---|---|
| Erdos-Turan / Soundararajan / Carneiro 4/sqrt(pi), h = log M | 1.54 / 1.52 / 1.49 (trivial) | h(P) has no a priori bound beyond >= log M; arc discrepancy converts to S_4 with a factor 8 | K4-EQUI.md 2(a) |
| Discriminant energy = optimal-constant FRL / Petsche / Bilu | 1.359 / 1.375 / 1.388 | self-energy floor sqrt(log d / d) > 1/4 | K4-EQUI.md 2(b), k4equi_bounds.py |
| FRL as published | not computable | constant C not explicit | K4-EQUI.md 1 |
| Res(P, P*) energy, allowance 5.62 / about 14 | 1.029-1.040 / 1.059-1.083 | the outer budget 2 N^2 tau alone misses; inner pairs add positive energy | K4-EQUI.md 2(c) |
| Energy inside the LP (earlier fork) | value unchanged (0.86670) | redundant with cyclotomic keys at d = 41 | fp_IDEAS.md 1 |

## 5. When could equidistribution work? (conditions)

Each of the following would be sufficient on its own, for the top point. Item 4 is needed in addition for x below the top.
1. **Degree [P/N]:** d large enough that the floor drops below the scale with room to spare.
   - Res(P, P*) with a realistic allowance: d >= about 95.
   - Discriminant mechanism: d >= about 1386.
   - Neither helps, since d >= 44 is already certified.
2. **Negative inner allowance [C].** The inner-outer part of log|Res(P, P*)| would have to be <= about -3.5 at d = 41 (hand arithmetic: 10.36^2 = 4 R^8 (28.17 + E)). That means the 4 inner roots sit where the outer clusters make |1 - a beta| small. This is a coupling statement between c_in and c_out (inside-root confinement / pull-back principle), not an equidistribution statement.
3. **No diagonal budget plus a frequency-4-specific arithmetic input [C].** For example, resultants Res(P(z), P(i z)) or Res(P(z^4), ...) that pair roots at angle shift pi/2 would pay directly for a frequency-4 bias. They were listed in INSIGHT-B item 1 and are untested at k = 4. They are quadratic like Res(P, P*), so their honest allowance must first be checked at Boyd's family.
4. **Weighted equidistribution [C].** An explicit theorem for the measure sum log|a_j| delta(arg a_j) (Mahler-measure density) would be needed for x below the top. Nothing like it is known in the literature.

## 6. Plan (ranked; explanation-phase only, no runs now)

| rank | step | expected gain | cost | what kills it |
|---|---|---|---|---|
| 1 | Read off E_mixed and S_4 for the near-extremal polynomials of the d <= 31 exact search (when runs are allowed again) | decides condition 2 | under 10 CPU min, 0.5 agent h | E_mixed >= about 5 on all of them: close cluster 3 |
| 2 | Paper check of the shifted resultants Res(P(z), P(omega z)), omega = i, at Boyd's family (condition 3) | unknown, possibly the frequency-4-specific input | 1 agent h, no CPU | allowance at Boyd's family positive and of order k^2 |
| 3 | Hand the coupling question (condition 2) to the PB / confinement line | shared with clusters 1-2 | none here | see the PB file |

Recommendation: close cluster 3 for 32 <= d <= 43.

## 7. Honest risk

- All T values are float [N] from one script (k4equi_bounds.py). None is a proof; they are used here only to show failure, which is the safe direction.
- The top point x = top is one point. If a method fails there it fails, but the converse is not claimed.
- The Erdos-Turan row assumes the Koksma conversion |S_4| <= 8D + k. A sharper Fourier-direct version would still give about 12.9 > 10.36, so the verdict is unchanged.
- The fp_IDEAS inner allowance (about 14) was not re-derived by me. My conclusion does not depend on it, because even the invalid allowance 0 fails.
- Petsche 2005 and D'Andrea-Narvaez-Clauss-Sombra 2017 statements were not retrieved. I claim only that they use the same disc-plus-height mechanism, which section 3(a) bounds from below.
- The crossing "d about 70" in EQUI-scale.svg is hand arithmetic for sqrt(log d / d) = 1/4, not a run. It is illustrative only.
