Status: W8 (CURVE) STOPPED AT HANDOFF (12 Dec 2026, one AI session, unrefereed; archived by the owner mid-work). Boyd's conjecture is NOT proved. Main results: (C*) delta(M) >= 1/(1 + M^(-r)) is FALSE for general non-reciprocal units (two exact counterexamples, both k = 2, both with G > 2.9, so harmless for Boyd); the trade-off (T) log M >= (1 - t)(3/2) log theta has NO violation in any data set here; there is no single closed-form lower envelope, the true infimum is an irregular arithmetic function of t. Proved here: only small lemmas (section 4). No new range of t is settled for Boyd.

Labels: [P] proved here (one AI session, unrefereed) / [N] numerical / [C] cited.
Notation: theta = real root of x^3 = x + 1; B = theta^(3/2); phi^2 = phi + 1; P monic in Z[x], P(0) = +-1, non-reciprocal, no root on the circle, degree d, k roots inside (k < d/2 after reversal), t = k/d, r = (d - 2k)/k, delta(M) = M - 1/M; M*(r) = root of delta(M) = 1/(1 + M^(-r)).
Code and data: explore/curve_code/ (curvelib.py; pickles best_all.pkl, best_fam.pkl, best_sparse.pkl, smallG_exact.pkl, limit_pairs.pkl, twovar_T.pkl, exact_table.pkl). The run cells themselves are in the session notebook, not saved as scripts (see HANDOFF).

---------------------------------------------------------------------------------------------------

## HANDOFF

### What was found about (C*)
FALSE in general. Exact counterexamples [N: exact factorisation by sympy, roots at 50 digits, irreducible and non-reciprocal so no root on the circle]:
1. x^13 - x^10 + x^8 - x^6 + x^4 - x^2 + 1 = (x^12 (x^3 + x - 1) + 1)/(x^2 + 1). 11 roots inside, 2 outside; its reversal has d = 13, k = 2, r = 9/2.
   M = 1.5184190007881496602 < M*(9/2) = 1.525468273369495303. G of the reversal = 2.93372.
   The reversal has j = k = 2, c_j = 1, W = -(x - 1) Phi_20(x): it lies INSIDE BOYD-JK's class j = k (with m_0 > 1). So (C*) fails even in that class.
2. x^14 - x^12 + x^10 - x^9 + x^7 - x^4 + x^3 - x + 1. 12 inside, 2 outside; reversal d = 14, k = 2, r = 5 (an integer r).
   M = 1.5444337709555451377 < M*(5) = 1.5452156497327552433 (= Pisot root of x^5 (x^2 - x - 1) + x^2 - 1). G = 3.45005. Here j = 1 < k, W has a non-cyclotomic factor of degree 10.
   Consequence: at t = 1/7 the reversed Pisot value is NOT the infimum.
3. The x -> x^2 image of 1 (d = 26, k = 4). No other violation found.
Where (C*) does hold [N]: all 317 distinct polynomials of search/small_G.csv (327 rows, all irreducible and non-reciprocal, 0 reducible rows now; G <= 2.1, d <= 29): 0 violations. So "(C*) for G <= 2.1" is unrefuted; both violators have G > 2.9.
k = 1: (C*) is equivalent to "the smallest Pisot unit of degree d is the root of x^(d-2)(x^2 - x - 1) + x^2 - 1" (section 4.4); in the enumerations equality holds at every (d, 1), d = 3..14. That this follows from the Dufresnoy-Pisot list of Pisot numbers below phi is [C, from memory, NOT checked against the paper in this session].

### What was found about (T)
No violation anywhere. Data, exactly counted:
- every monic height-1 unit polynomial of degree 3..14 (floating classification with circle tolerance 1e-3, then the six smallest M per (d, k) verified exactly);
- height <= 2 for d <= 9, height <= 3 for d <= 7 (and height 3, 4, 5, 6 for d = 6, 5, 4, 3);
- families x^n A(x) + C(x): A monic height 1 of degree 2..4 with C of degree <= 4, n <= 26; A of degree 5, 6 with C of degree <= 3, n <= 20;
- all 3-, 4-, 5-term polynomials with coefficients +-1 and degree 5..30;
- small_G.csv (317 distinct);
- 976 + 410 candidates re-verified exactly (table exact_table.pkl; smallest distance of a root from the circle 1.5e-4);
- two-variable limits y A(x) + C(x), A and C of height 1 and degree <= 7 (limit t = measure of {|C| > |A|}/(2 pi), limit M = exp(mean log max(|A|, |C|)); pairs with |A| = |C| identically removed, they are the reciprocal constructions): smallest ratio log M/((1 - t) log B) is 1.14, near t = 1/3 with M near M(1 + x + y).
Smallest ratio log M/((1 - t)(3/2) log theta) off the edge t = 1/3 is still 8 log M_4/(9 log theta) (1.0188) at t = 1/4, M_4^4 = M_4^3 + 1 (x^4 - x - 1 and its x^m images); next 1.0675 at t = 2/7 (x^7 - x + 1), 1.0873 at t = 1/5, 1.0909 at t = 3/10 (x^10 - x - 1).

### The sharp curve I believe in
There is none in closed form. inf M at fixed t is an irregular function. Smallest M found per t (exhaustive only within the limits above) [N]:
 t = 1/3: theta. t = 4/13: 1.380460 (x^13 - x + 1 type). t = 3/10: 1.380031 (x^10 - x - 1). t = 2/7: 1.379367 (x^7 - x + 1). t = 3/11: 1.454602 (Rhin-Wu P11). t = 1/4: 1.380278 = M*(2). t = 3/13: 1.465842 (P13). t = 2/9: 1.505972 (x^9 + x^6 + x^3 - x + 1). t = 1/5: 1.443269 = M*(3). t = 2/11: 1.513348 ((x^14 + x^12 - x^11 - 1)/(x^3 - 1)). t = 1/6: 1.501595 = M*(4). t = 2/13: 1.518419 (counterexample 1). t = 1/7: 1.544434 (counterexample 2; the reversed Pisot value is 1.545216). t = 1/d, d = 8..14: M*(d - 2).
 Features: (a) not monotone: the value at 2/7 is below the value at 1/4; (b) for 1/4 < t < 1/3 the minima sit at 1.3794..1.3805, the trinomials x^(3m+1) - x +- 1 (k = m), which tend to M(1 + x + y) (1.38136) as t -> 1/3 from below, then the value drops to theta exactly at t = 1/3; (c) the reversed Pisot curve M*(r) is attained at t = 1/(n + 2) for n = 1, 2, 3, 4 in the data but is undercut at t = 1/7 and t = 2/13, so it is neither a lower bound nor the envelope; (d) as t -> 0 everything seen tends to phi: a search for limit pairs (A, C) with |C| <= |A| on the circle, C(0) = +-1, A with 1 to 4 roots outside, M(A) < 1.72 (heights 1..3, degree <= 8) found ONLY A = x^(2k) +- x^k - 1 with C = +-1, +-(x^(2k) - 1), all with M(A) = phi.
 Conjectures that the data support and that would matter for Boyd:
 (S1) k < d/3 implies M >= M(x^7 - x + 1) (1.379367...). With flatness this gives Boyd for t >= 1 - log M(x^7 - x + 1)/((3/2) log theta) (0.2375). [N only.]
 (T) itself. [N only.]
 (L) every limit pair has M(A) >= phi (the k-roots-inside analogue of "phi is the smallest limit point of the Pisot numbers"). [N only.]

### Proved here [P, unrefereed], with exact ranges (details section 4)
- Reduction: (C*) and (T) for irreducible P imply them for all P of the setting.
- delta(M) >= |c_j|/2, c_j the first non-zero coefficient of eps P/P* - 1. Hence |c_j| >= 2 gives M >= phi and G >= phi^(1/(1 - t)) > theta^(3/2): Boyd's bound holds for every P whose first asymmetric coefficient has modulus >= 2. Equality at x^2 + x - 1. Not tight at Boyd's family (there |c_j| = 1 and delta(theta) = theta^-2 > 1/2); it is used only to dispose of the case |c_j| >= 2.
- Schur-parameter identity (section 4.3) and, from it: in the class j = k, |c_k| = 1, 1/delta(M) <= 1 + |gamma|, gamma the k-th Schur parameter of the outside Blaschke product; (C*) there is the statement |gamma| <= M^(-r), which counterexample 1 shows to be false in general.
- Limit of the m_0 = 1 family: M(A_L + z^k) >= phi for every integer antisymmetric A_L (closes the gap "M_L >= sqrt 2" of BOYD-JK Prop. 5).
- NO new range of t is settled for Boyd. The unconditional range stays t >= 1 - (2/3) log theta_2/log theta (BOYD-WEDGE R5).

### Dead ends
1. Proving (C*): false.
2. Area identity sum i |g_i|^2 = k for a degree-k Blaschke product (carries k exactly) gives no upper bound on low coefficients: high indices are free.
3. Harnack / Caratheodory on the zero-free disc of the outside product: bound 2 mu log M G^(1/d) for the first coefficient, at the cubic 0.4886 against the true theta^-4 = theta - 1 (0.3247): not tight at Boyd, drops phases like the "trivial bound" of BOYD-F.
4. Averaging over j-th roots of unity reduces to the Dufresnoy-Pisot class only when the inside part is a function of z^k, and then P = R(x^k) with R reversed Pisot: nothing new.
5. A general Blaschke-product inequality |h'(0)| <= (1 - |h(0)|^2) |h(0)|^(n-1) (which would give (C*) at k = 1) is false (two equal real zeros); (C*) at k = 1 is genuinely arithmetic.
6. Two-variable limits as counterexamples to (T): none of height 1, degree <= 7.

### Files and how to resume
- explore/curve_code/curvelib.py: batch_stats (companion eigenvalues, circle tolerance 1e-3), update (keeps the smallest M per (d_eff, k)), enum_height(best, d, h), Mstar(r).
- exact_table.pkl: dict (d, k) -> {poly: {d, k, M, G, margin, poly}}, every entry an irreducible non-reciprocal polynomial verified at 30 digits. This is the table to trust; the best_*.pkl files are float candidates and contain artefacts (repeated cyclotomic factors, roots within 1e-3 of the circle).
- To resume: python3 with sys.path including explore/curve_code; load exact_table.pkl; rerun enumerations with enum_height (d = 14 height 1 takes 82 s on one core; d = 10 height 2 about 70 s).

### Next three steps
1. Referee the two counterexamples independently (Schur-Cohn or Sturm root count, not floating moduli) and check (C*) at k = 1 against the Dufresnoy-Pisot list first hand; read Garth, "Complex Pisot numbers of small modulus" (C. R. Acad. Sci. Paris 336 (2003); abstract only seen here: all complex Pisot numbers of modulus < 1.17 by Chamfy's algorithm) for the k = 2 analogue.
2. Attack (S1) instead of (C*): "M < M(x^7 - x + 1) forces k >= d/3". It is a statement about the finitely-many-shapes region below M(1 + x + y), the natural tool is Smyth's / Dixon-Dubickas' coefficient tree for eps P/P* carried further, tracking the winding number; equality case x^7 - x + 1 and the trinomials x^(3m+1) - x +- 1 should write the proof. Then the window t in [0.2375, 1/3) would be closed and only t < 0.2375 remains, where the data have at least 8.7 per cent of slack except at t = 1/4.
3. Extend the exhaustive data where (T) is nearest: (d, k) = (16, 4), (17, 4), (20, 5), (21, 5) with M < 1.41 (a Smyth-type tree search on the coefficients of eps P/P*, not height enumeration).

---------------------------------------------------------------------------------------------------

## 4. Proofs [P, one AI session, unrefereed]

Setting as above. Inside roots alpha_i (k of them), outside roots beta_j (n = d - k), mu := 1/M.
A_0 := prod (z - alpha_i)/(1 - conj(alpha_i) z), h_0 := prod (z - g_j)/(1 - conj(g_j) z) with g_j = 1/conj(beta_j). Both root sets are closed under conjugation, |A_0(0)| = |h_0(0)| = mu. Choose signs so that A := +-A_0, h := +-h_0 have A(0) = h(0) = mu. Then f := eps P/P* = prod (1 - z/a)/(1 - a z) = A/h, f in Z[[z]], f = 1 + c_j z^j + ..., c_j a non-zero integer, j <= k (index lemma).

4.1 Reduction to irreducible P. Let P = P_1 ... P_s be the factorisation. No factor is cyclotomic. If two factors are non-reciprocal, M >= theta^2 > phi > max(M*(r), B^(1-t)). If exactly one, P_1 (degree d_1, k_1 inside), the others are reciprocal with half their roots inside, so t >= t_1 (when t_1 <= 1/2), r <= r_1, M >= M(P_1); M* is increasing in r and B^(1-t) decreasing in t. QED

4.2 First-coefficient bound. A - h = (f - 1) h = c_j mu z^j + O(z^(j+1)). For a function g analytic and bounded by 1 in the disc, g_bar(w) := (1/j) sum over omega^j = 1 of g(omega z), w = z^j, is again bounded by 1, g_bar(0) = g(0), g_bar'(0) = [z^j] g; Schwarz-Pick gives |[z^j] g| <= 1 - |g(0)|^2. Apply to A and to h: |c_j| mu <= 2 (1 - mu^2), i.e. delta(M) >= |c_j|/2.
Corollary. |c_j| >= 2 implies delta(M) >= 1, M >= phi, G >= M^(1/(1-t)) >= phi > theta^(3/2).
Tightness: x^2 + x - 1 (f = 1 - 2x + ..., delta(phi) = 1). At Boyd's cubic: |c_1| = 1, delta = theta^-2, [z]A = 1 - mu^2 = theta^-3... (Schur is an equality for A) but |[z]h| = theta - 1 = theta^-4 < 1 - mu^2: the slack is entirely in the outside product, as the audit said.

4.3 Schur-parameter identity. Let gamma_0, gamma_1, ... be the Schur parameters. A and h agree to order j - 1, so they share gamma_0 = mu, ..., gamma_(j-1), and [z^j](A - h) = (gamma_j(A) - gamma_j(h)) prod_{i<j} (1 - |gamma_i|^2). Hence
   |c_j| mu = |gamma_j(A) - gamma_j(h)| (1 - mu^2) prod_{0<i<j} (1 - |gamma_i|^2).
If j = k then A has degree k, so |gamma_k(A)| = 1, and with |c_k| = 1:  1/delta(M) = |u - gamma| prod_{0<i<k}(1 - |gamma_i|^2) <= 1 + |gamma|, gamma := gamma_k(h), |u| = 1.
At Boyd's family gamma_i = 0 for 0 < i < k and gamma = -u/theta: equality, and it is (C*) at r = 1. (C*) in the class is "|gamma| <= M^(-r)"; counterexample 1 violates it.
(By Khrushchev's formula the gamma_i are the reversed Schur-Cohn parameters of the numerator polynomial; not used.)

4.4 k = 1. Take alpha > 0. A = (alpha - z)/(1 - alpha z), [z]A = -(1 - alpha^2), so [z]h = -(1 - alpha^2) - c alpha with |[z]h| <= 1 - alpha^2: c <= -1, and for c = -1 the first Schur parameter of h is gamma = (alpha^2 + alpha - 1)/(1 - alpha^2). With x = 1/alpha, "|gamma| <= alpha^(d-2)" reads x^(d-2)(x^2 - x - 1) + x^2 - 1 >= 0. So (C*) at k = 1 is exactly the statement that the reversed Pisot family gives the smallest Pisot unit in each degree. No proof here independent of the classification.

4.5 M_L >= phi. E := A_L + z^k with A_L = sum_{i=1..k} lam_i (z^(k+i) - z^(k-i)), lam_k = 1, integers. E has k roots inside (BOYD-JK), degree 2k, E(0) = -1, E* = -A_L + z^k, so eps E/E* = (A_L + z^k)/(A_L - z^k) = 1 - 2 z^k + ... (1/A_L in Z[[z]], A_L(0) = -1): first index j <= k with |c_j| = 2 (j = k). By 4.2, M(E) >= phi; equality for lam_i = 0, i < k. So in the m_0 = 1 family of BOYD-JK Theorem 2'' the limit N -> infinity of M is >= phi for every L. [N: 780 choices of lam, k <= 5: minimum phi at pure L, next 1.7368.]

## 5. Tight at Boyd's family?
| Tool | Tight at x^(3m) + x^(2m) - 1 |
|---|---|
| 4.2 delta(M) >= |c_j|/2 | NO (1/2 against theta^-2); case-splitting tool only, tight at x^2 + x - 1 |
| 4.3 identity | exact identity; equality case of its inequality is Boyd's family |
| Harnack bound on [z^j]h | NO (dead end 3) |
| (C*) | tight at r = 1 but false elsewhere |
| (T) | tight, conjecture |

## 6. Unexplained constants
- 1.5184190007..., 1.5444337709...: Mahler measures of the two counterexamples; minimal polynomials are the polynomials themselves (M is the squared modulus of the outside pair); no relation to theta, phi looked for.
- 1.539121 (two-variable limit of x^n (x^3 + x - 1) +- 1, limit t = 1/6): = M(y (x^3 + x - 1) + 1); not identified in closed form; the limit fraction 1/6 was read off numerically (0.16667), not derived.
- 1.14 (smallest (T) ratio over two-variable limits): grid value, three digits.
