Status: DONE, DEAD END (k = 4 idea agent EQUI, 12 Dec 2026, about 1 h, AI-only, float only). No explicit quantitative-equidistribution theorem from the literature, and no explicit inequality derivable from its arithmetic inputs (disc P, Res(P, P*), Mahler measure), brings the m = 4 term below 0.993 at d = 41 or below 1 anywhere in 32 <= d <= 43. This holds even at the single point x = top and with the most optimistic error terms. Best case: Res(P, P*) energy with zero inner allowance gives 1.0075 at d = 41. That allowance is not a valid lemma; it already rules out Boyd's own polynomial. Nothing here changes a PROOF OK line.

Labels: [S] standard/literature, [P] derived here on paper (unrefereed), [N] float (k4equi_bounds.py), [C] conjecture, [C?] literature recalled, not checked.
Script: f345_code/k4equi_bounds.py (float, under 1 s).

## 0. Margin first: what the test must achieve [P + N]

Model point x = top. All N = d - 4 outer roots lie on |z| = R = e^tau, with tau = L_B/d and L_B = (3/2) log theta = 0.42180. There
  O_4 = 2 sinh(4 tau) * S_4,   S_4 = sum_outer cos(4 theta_j - phi)   (exact).
With zero Schur remainder, the m = 4 term is
  T = 2 sinh(x_top) + 2 sinh(4 tau) |S_4| / 4.
Any equidistribution input acts only through a bound on |S_4|, the frequency-4 Weyl sum of the outer angles. Angular scale 1/4 means exactly this.

| d | N | 2 sinh x_top | \|S_4\| needed for T < 0.993 | for T < 1 | current LP (B_4/4 = 0.217 at d = 41) |
|---|---|---|---|---|---|
| 32 | 28 | 0.7550 | 9.02 | 9.29 | |
| 36 | 32 | 0.7676 | 9.62 | 9.92 | |
| 41 | 37 | 0.7798 | 10.36 | 10.70 | equivalent \|S_4\| = 10.54 |

So at d = 41 the needed normalised Weyl sum is |S_4|/N <= 0.280. The LP already proves about 0.285.

x = top is only one point. Below the top, the outer roots carry unequal weights u_j in O_4 = sum 2 sinh(4 u_j) e^{-4 i theta_j}. Counting-measure equidistribution controls only S_4, not this weighted sum. A method that fails at the top therefore fails outright [P].

Tightness at Boyd's family x^12 + x^8 - 1 (k = 4, d = 12, N = 8) [N]:
- S_4 = -6.099 and |O_4|/4 = 0.4302.
- 2 sinh x + |O_4|/4 = 1.000000, an equality.
- log|Res(P, P*)| = 0.
- Any valid equidistribution bound must allow |S_4|/N = 0.76 at d = 12. Boyd's family is far from equidistributed (INSIGHT-A section 3).

## 1. The literature statements (exact forms, checked online)

1. **Erdos-Turan type, explicit constants [S].** Carneiro, Das, Florea, Kumchev, Malik, Milinovich, Turnage-Butterbaugh, Wang (arXiv 2104.00105, JFA 2021), Theorem 1. For monic P of degree N with P(0) != 0:
   D(P) <= (4/sqrt(pi)) sqrt(N h(P)).
   - D is the arc-count discrepancy, an absolute number of roots.
   - h(P) is the mean over the circle of log^+(|P| / sqrt|a_0|).
   - The constant 4/sqrt(pi) = 2.2567 improves Soundararajan's 8/pi = 2.546 (arXiv 1802.06506), Ganelius's 2.5619, and Erdos-Turan's 16.
   - (z - 1)^N shows the constant cannot go below 1.7594.
2. **Favre-Rivera-Letelier (arXiv math/0407471, Math. Ann. 2006), Theorem 3 / Corollary 1.4 [S].** For C^1 test functions, the error is at most (h(F) + C log|F| / |F|)^{1/2} Lip(phi), for Galois-stable F.
   - The constant C is NOT explicit: "il existe une constante C > 0".
   - The proof (section 5.5): regularise each point at scale |F|^-1. Then Cauchy-Schwarz in the Dirichlet pairing, with the arithmetic input from the product formula. At the archimedean place over Q, that input is |disc| >= 1 plus the height.
3. **Petsche 2005 (IJNT), the quantitative Bilu theorem [S, statement not retrieved].** FRL describe it as weaker than theirs. **D'Andrea-Narvaez-Clauss-Sombra 2017** has explicit constants on tori [C?, constants not retrieved]. Both use the same energy mechanism (disc + height), and section 2(b) bounds that mechanism directly.
4. **Bilu 1997, Fekete/capacity [S].** Bilu is qualitative only. Capacity: the circle of radius R has transfinite diameter R. Fekete points are equally spaced, and give log|disc| about d log d + d(d-1) tau. This d log d "diagonal budget" is exactly why the discriminant constraint is weak (fp_IDEAS: 147 at d = 41).

## 2. What each input gives at the top [N, k4equi_bounds.py]

(a) **Erdos-Turan/Carneiro et al., with the most optimistic admissible h(P) = x.** Jensen gives h >= log M, and no upper bound for h follows from M at all. Koksma on the circle gives |S_4| <= 8 D + 4: the superlevel sets of cos(4 theta) are 4 arcs.
- At d = 41: D <= 2.2567 sqrt(41 * 0.3806) = 8.9 roots, so |S_4| <= 75. That is more than N = 37, so the bound is trivial; T = 1.54.
- Even a hypothetical Fourier-direct version with |S_4| <= D + 4 gives 12.9 > 10.36 (T = 1.045).
- At Boyd's family, h(P) = 0.427 > x = 0.281.

(b) **Discriminant energy, the mechanism behind Bilu, Petsche and FRL.** Explicit form of fp_IDEAS 1.1 [P]:
  sum_n |b_n| S_n^2 <= b_0 N^2 - N log(R - 1) + E_in,
where b_n are the Fourier coefficients of (1/2) log((R - 1)^2 + 4 R^2 sin^2(theta/2)). The optimum keeps only n = 4:
  S_4^2 <= (b_0 N^2 - N log(R - 1) + E_in) / |b_4|.

(c) **Res(P, P*) != 0.** This is an arithmetic pairing of P with P*, and it has no diagonal term. At the top, exactly [P]:
  sum_{i,j outer} log|1 - a_i a_j| = 2 N^2 tau - sum_n R^(-2n) S_n^2 / n,
so S_4^2 <= 4 R^8 (2 N^2 tau + E_mixed). E_mixed is the sum over pairs that involve an inner root.

| input | d = 32: \|S_4\|, T | d = 36: \|S_4\|, T | d = 41: \|S_4\|, T | d -> inf | first d with T < 1 for good |
|---|---|---|---|---|---|
| needed | 9.29, 1 | 9.92, 1 | 10.36, 0.993 | | |
| ET/Carneiro, h = x (optimistic) | trivial (28), 1.49 | trivial, 1.52 | trivial, 1.54 | T -> 0.87 only for d >~ 10^4 | > 1000 |
| discriminant (FRL/Petsche/Bilu mechanism), E_in = 0 | 24.0, 1.388 | 25.9, 1.375 | 28.2, 1.359 | rate sqrt(log d / d), loses about 2.7x to the LP | 1386 |
| discriminant, E_in = fp value | 25.0, 1.413 | 26.8, 1.396 | 29.0, 1.376 | | |
| Res(P,P*), E_mixed = 0 (INVALID: forbids Boyd's polynomial, bound 4.88 < 6.10) | 9.58, 1.008 | 10.27, 1.008 | 11.06, 1.0075 | rate sqrt(1/d), no log | 60 |
| Res(P,P*), E_mixed = 5.62 (Boyd's own value; heuristic) | 10.81, 1.040 | 11.41, 1.035 | 12.11, 1.029 | | |
| Res(P,P*), E_mixed = k^2 log 2 + 2kN tau (fp_IDEAS value, about 14) | 12.4, 1.083 | 12.9, 1.071 | 13.6, 1.059 | | 95 |
| current cyclotomic LP (for comparison) | | | 10.54 equiv., 0.997 | | |

Reading:
- Every explicit equidistribution statement in the cluster is at least 2.7 times weaker than the cyclotomic LP at d = 32..43 (the DISC row). This agrees with INSIGHT-B section 3: the LP is already an Erdos-Turan theorem at rate 0.6 sqrt(log d / d).
- FRL has no explicit C. Supplying the optimal C from its own mechanism gives the DISC row. The m = 4 term would be 1.36 to 1.39, against 0.993 needed.
- The only stronger arithmetic pairing, Res(P, P*), still misses at every test point, even with the invalid zero allowance (1.0075 at d = 41 versus 0.993).
- fp_IDEAS already showed that Res(P, P*) and disc are redundant inside the LP at d = 41.

## 3. Why it cannot work at this scale [P sketch + H]

- **(i) Self-energy cost, a hard floor [P].** Any equidistribution input built from |disc| >= 1 pays about N log(1/tau) = N (log d + 0.86) of self-energy before saying anything. Freezing every other frequency at 0 still leaves |S_4| >= about 2 sqrt(N log(1/tau)) = 25 at d = 41. Regularising at any scale (FRL's |F|^-1, or any epsilon) only moves this cost around.
- **(ii) What a sharp Res(P, P*) bound would need [C].** The outer-outer budget 2 N^2 tau gives |S_4| <= 2 R^4 sqrt(2 tau) N, which is 0.299 N at d = 41 against 0.280 N needed. Even E_mixed <= 0, which is false, misses. A real gain would need a NEGATIVE inner allowance, i.e. the inner-outer pairs would have to pay. That is a coupling statement between c_in and c_out (PB / Verblunsky clusters 1-2), not an equidistribution statement.
- **(iii) Weighted versus counting measure [P].** Below the top, O_4 is a Fourier coefficient of the u-weighted measure sum u_j delta_{theta_j}. Counting equidistribution cannot stop the weight from sitting on the roots where cos(4 theta) is large.
  - Even under perfect equidistribution the ideal bound is |O_4| <= (8 L/pi) sin(pi x/L) (INSIGHT-B (b)).
  - So arithmetic equidistribution theorems, which all concern the counting measure of Galois orbits, can at best handle the top. Weights would need an "adelic height of the weighted measure", and no such explicit result exists in the literature.

## 4. Ranked table

| rank | idea | T at d = 41 / 36 / 32 (top, zero remainder) | status | next step |
|---|---|---|---|---|
| 1 | Res(P, P*) pairing energy, explicit, with the true inner allowance | 1.029 / 1.035 / 1.040 (E = Boyd's 5.62); 1.059 / 1.071 / 1.083 (fp's E) | [P] inequality, [N] numbers; dead end at 32-43 | none for 32-43. Asymptotic only (rate sqrt(1/d), no log), already LOCAL's BOYD-N2 route |
| 2 | Discriminant energy = optimal-constant FRL / Petsche / Bilu | 1.359 / 1.375 / 1.388 | [P] [N]; dead end | none |
| 3 | Erdos-Turan / Soundararajan / Carneiro et al. 4/sqrt(pi) | 1.54 / 1.52 / 1.49 (trivial bound) | [S] [N]; dead end; h(P) has no a priori bound from M | none |
| 4 | FRL with literature constant | not computable: C not explicit | [S] | none |

**Single most promising next step (for the program, not this cluster).** Item 3(ii): a quantitative equidistribution gain at d <= 43 would require the inner-outer part of Res(P, P*) to be negative. That is a statement about where the 4 inner roots sit relative to the outer clusters. It is the inside-root confinement / PB coupling already identified (INSIGHT-A section 5, f9_TILT).
- Cheapest check: compute E_mixed and S_4 on the near-extremal polynomials found by the d <= 31 exact search. Cost: float, under 10 minutes.
- If E_mixed is always >= about 5 there, close this cluster for good.
- Recommendation: close cluster 3 for 32 <= d <= 43.
