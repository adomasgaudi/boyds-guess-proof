Status: @@STATUS@@

Labels: [P] proved on paper by this AI session (unrefereed); [P-ref] proved and checked by an earlier AI referee (cited); [ARB] proved by Arb ball arithmetic (python-flint 0.9) in a run of this session; [EX] exact rational or exact symbolic (sympy) computation; [N] numerical only (floating point). Everything here is AI-only. No human has read any of it.

Code: `f345_code/` (this folder is next to this file). Machine log of every final check: `f345_code/region.log`. Nothing outside `BOYD-F345.md`, `BOYD-F345-PROGRESS.md` and `f345_code/` was edited.

Notation as in `BOYD-F.md`: P monic irreducible non-reciprocal in Z[x], degree d, k roots strictly inside the unit circle, G = house^d, L = log G, x = log M(P), theta the real root of x^3 = x + 1, L_B = (3/2) log theta, L0 = 4218070/10^7 (a rational just above L_B). S_n = s_n - s_(-n) = I_n + O_n (inside part, outside part). m = the least n with S_n != 0; then m | S_m, |S_m| >= m, m <= min(k, d - k) [P-ref, BOYD-REFEREE-F.md rows 3, 4].

---------------------------------------------------------------------------------------------------

## 0. Result table

| Row | Statement | d0 | Trust | What blocks the rest |
|---|---|---|---|---|
| k = 3 | Boyd's bound G >= theta^(3/2) for every d >= 41 | 41 (was 5750) | CERT: [P] + [ARB] certificates + [ARB] Schur remainder; unrefereed. With the search for d <= 40 (NUM) this closes k = 3. | nothing (the method still passes at d = 37 in floats; not needed) |
| k = 4 | Boyd's bound for every d >= 54 | 54 (was 108371) | CERT, same kind | d = 53 fails the final check (remainder needed 0.03099 x 4, available less). At d = 41 the certificate bound for O_4 alone is too large: 2 sinh x + B_4/4 = 0.781 + 0.223 > 1 with zero remainder (section 6). Open window: 41 <= d <= 53. |
| k = 5 | @@K5ROW@@ | @@K5D0@@ (was 234226) | @@K5TRUST@@ | d = 74 fails. At d = 41: 2 sinh x + B_5/5 = 0.757 + 0.257 > 1. Open window: 41 <= d <= @@K5OPEN@@. |
| Schur remainder, m = 3, 4, 5 | rigorous (it was sampled before) | | [EX] polynomials + [ARB] branch and bound | none |
| Joint bound, linear range k <= c d | not obtained | | one new lemma [P], float experiments [N], three dead ends | section 7 |

The sharp target d0 <= 41 is reached for k = 3 only. For k = 4 and 5 the borders above are what the certificate method of BOYD-F.md gives with an exact remainder; section 6 shows by experiment that the certificate bound itself (not the remainder, not the key set) is the obstruction.

---------------------------------------------------------------------------------------------------

## 1. What was there before, and one erratum

BOYD-F.md proves k = 2 (refereed as correct in BOYD-REFEREE-F.md, extended there to d >= 22). For m >= 3 it used either the crude remainder m q_m^+ (Lemma 4, rigorous, too weak) or "the exact Schur remainder sampled on the grid {-B, 0, B}" (not a proof). This file replaces the sampled remainder by a proved one.

Erratum to BOYD-F.md Lemma 3 (harmless). The line "|I_2 + I_1^2| <= 4 sinh x - 2 I_1^2/(e^x + 1)" is not the exact Schur interval. The exact statement is |I_2 + coth(x) I_1^2| <= 4 sinh x - I_1^2/sinh x, i.e.
  I_2 <= 4 sinh x - I_1^2 coth(x/2),   -I_2 <= 4 sinh x + I_1^2 tanh(x/2).
The two consequences used in the k = 2 proof (I_2 <= 4 sinh x and -I_2 <= 4 sinh x + tanh(x/2) I_1^2) are correct. The referee found the same sharper form (BOYD-REFEREE-F.md row 6). [EX: it is the case n = 2 of the polynomials of section 2.3.]

---------------------------------------------------------------------------------------------------

## 2. The Schur remainder, made rigorous

### 2.1 The two Schur functions [P]

Let c_in(z) := e^(-x) exp(sum_{n>=1} I_n z^n/n) and c_out(z) := e^(-x) exp(-sum_{n>=1} O_n z^n/n).
- c_in = e^(-x) prod_in (1 - z/a_i)/(1 - conj(a_i) z) = (+-1) x (the Blaschke product with zeros the k inside roots). The sign is real because the inside roots are closed under conjugation; e^(-x) = prod |a_i| because P(0) = +-1.
- c_out = (+-1) x (the Blaschke product with zeros 1/conj(a_j), a_j the d - k outside roots), by the same computation applied to prod_out (1 - a_j z)/(1 - z/a_j) = exp(-sum O_n z^n/n).
Both are real Schur functions (analytic, |c| <= 1 in the disc, real Taylor coefficients) with c(0) = e^(-x), and c_in/c_out = eps P/P* = exp(sum S_n z^n/n) = 1 + (S_m/m) z^m + ... . So c_in and c_out have the same Taylor coefficients below z^m, and
  [z^m] c_in - [z^m] c_out = e^(-x) S_m/m.       (2.1)

### 2.2 Lemma S (Schur parametrisation) [P, classical]

Let c be a real Schur function, not a Blaschke product of degree < m, with c(0) = g_0 = e^(-x). Its Schur parameters gamma_0 = g_0, gamma_1, ..., gamma_(m-1) lie in (-1, 1), gamma_m lies in [-1, 1], gamma_j depends only on the Taylor coefficients c_0..c_j, and
  [z^n] c = A_n(gamma_0..gamma_(n-1)) + gamma_n prod_{j<n} (1 - gamma_j^2)   for n <= m.
(Schur algorithm: c = (gamma_0 + z c_1)/(1 + gamma_0 z c_1) with c_1 again a Schur function, and so on.) Writing c = g_0 exp(sum I_n z^n/n), this reads
  I_n = C_n(gamma_1..gamma_(n-1); x) + Sl_n gamma_n,   Sl_n := 2 n sinh(x) prod_{j=1}^{n-1} (1 - gamma_j^2),      (2.2)
because [z^n] c = g_0 (I_n/n + terms in I_1..I_(n-1)) and (1 - g_0^2)/g_0 = 2 sinh x. Both c_in and c_out qualify for every n <= m (their degrees are k >= m and d - k >= m).

Consequences. Put sig = sign(S_m) and let gamma_1..gamma_(m-1) be the common parameters of c_in and c_out.
- (S1) sig I_m <= F_sig(x; I_1..I_(m-1)) := sig C_m(gamma_1..gamma_(m-1); x) + Sl_m, hence
    m <= sig S_m <= F_sig(x; I_1, ..., I_(m-1)) + sig O_m,   with I_n = -O_n for n < m.
- (S0) By (2.1) and (2.2) applied to both functions: S_m/m = 2 sinh(x) prod_{j<m} (1 - gamma_j^2) (gamma_m(c_in) - gamma_m(c_out)) (this is the identity stated without proof in BOYD-F.md 10.1; it is proved by the lines above). Hence
    |S_m|/m <= 4 sinh(x) prod_{j=1}^{m-1} (1 - gamma_j^2) <= 4 sinh x.
  So nothing has to be checked where 4 sinh x < 1 (x < asinh(1/4), which is 0.2475), and a configuration with 4 sinh(x) prod_{j<=m-2} (1 - gamma_j^2) < 1 is harmless ("cap rule").
Both statements are tight at Boyd's family: for x^(3m) + x^(2m) - 1, I_n = O_n = 0 for n < m, all gamma_j = 0, F_-(x; 0) = 2 m sinh x = -I_m, and -S_m = m exactly (test T2, section 2.6).

### 2.3 The polynomials C_n [EX]

`f345_code/sym_gen.py` runs the inverse Schur algorithm symbolically (sympy, exact) for m = 5 and writes `schur_poly.py`: C_n as a polynomial in gamma_1..gamma_(n-1) whose coefficients are integer polynomials in S = sinh x, K = cosh x. Number of monomials in the gammas: C_2: 1, C_3: 5, C_4: 20, C_5: 69. The script asserts, exactly, (a) the slope identity dI_n/dgamma_n = 2 n sinh(x) prod (1 - gamma_j^2) and (b) the conversion of every coefficient from a Laurent polynomial in e^(-x) to S, K. Examples:
  C_2 = -4 S K gamma_1^2,
  C_3 = (8 K^2 - 2) S gamma_1^3 + 12 S K gamma_1^3 gamma_2 + 6 S gamma_1^3 gamma_2^2 - 12 S K gamma_1 gamma_2 - 6 S gamma_1 gamma_2^2.
Fact used below, checked on the generated data by an assert in `schur_rig2.py`: C_m has degree <= 2 in the last parameter gamma_(m-1).

### 2.4 The quantity to bound and how it is bounded [P + ARB]

Fix m, sig, an interval [x1, x2] and a box lo_n <= I_n <= hi_n (n < m). Needed: an upper bound for sup F_sig over all real Schur functions compatible with the box. In the chart v = (x, gamma_1, ..., gamma_(m-2)), g = gamma_(m-1):
  F_sig = A(v) + B(v) g + D(v) g^2   (polynomials in the gammas, by 2.3),
  the condition on I_(m-1) is g in J(v) := [ (lo_(m-1) - C_(m-1))/Sl_(m-1), (hi_(m-1) - C_(m-1))/Sl_(m-1) ] cap [-1, 1],
  the conditions on I_n, n <= m - 2, are gamma_n in ([lo_n, hi_n] - C_n)/Sl_n.
So sup F_sig = sup_v Obj(v), Obj(v) := max_{g in J(v)} (A + B g + D g^2), and the inner maximum is in closed form (an end point of J(v), or the vertex -B/(2D) when D < 0 and the vertex is in J(v)). There is no singularity at the feasibility boundary |gamma_j| = 1, because everything is polynomial in the gammas (an earlier version in the chart (x, I_1, ..) had one).

`schur_rig3.prove_box(m, sig, x1, x2, Ilo, Ihi, thresh, sub, cap)` proves "Obj < thresh on the feasible set" (with sub = True: "Obj - 2 m sinh x < thresh"; with cap = True: "... or 4 sinh(x) prod_{j<=m-2}(1 - gamma_j^2) < 1"). Branch and bound over boxes R in v, all arithmetic in Arb balls with exact rational box end points:
1. Contract R with the constraints n <= m - 2 (interval division, outward rounding checked in Arb). R stays a superset of the feasible points it contained. Empty: done.
2. Cap rule on R (if asked).
3. Upper bound of Obj on R: each smooth piece (end-point values, vertex value) is enclosed by its ball value and by the mean value form piece(mid) + sum_i (dpiece/dv_i)(R) [-r_i, r_i]; gradients by forward-mode automatic differentiation over balls. If the bound is < thresh: done. When the code cannot decide which end point of J(v) applies, or whether the vertex is in J(v), it takes all candidates (the vertex value is the global maximum of the parabola when D < 0, so it is always a valid bound); when the sign of D is undecided it uses A + |B| + max(D, 0).
4. Monotonicity, used only when it is proved that on all of R: J(v) is nonempty, its end points are given by one formula each, and Obj equals the maximum of the listed pieces. If then every piece is monotone in v_i on R, sup_R Obj = sup_F Obj for the face F. The face is evaluated as in 3, WITHOUT contraction and without discarding (F is only a majorising set; its points need not be feasible). Repeated on F.
5. Otherwise R (not F) is bisected, in the non-frozen coordinate with the largest |gradient| x radius.
The return value True is a proof; False means "not proved".

Mistake found and repaired during this session (recorded so nobody repeats it): versions 1 and 2 (`schur_rig.py`, `schur_rig2.py`) replaced R by the face F and then went on contracting and discarding parts of F with the constraints. That is invalid: F majorises R only as a whole. All final checks were re-run with version 3. The `prove_box` functions of versions 1 and 2 are marked superseded in their headers; their evaluation routines are still used.

### 2.5 What the final check proves [P]

For a cell [s1, s2] x [x1, x2] (s = 1/d) let B_n^+, B_n^- be rational upper bounds of O_n and -O_n valid on the cell (section 3). Then I_n = -O_n lies in [-B_n^+, B_n^-] for n < m, and by (S1), (S0) a contradiction with |S_m| >= m follows if for every m <= k and both signs
  F_sig(x; I_1..I_(m-1)) + B_m^sig < m   for all compatible Schur data, or the cap alternative holds.
`pipe.py region` checks exactly this: m = 1: 2 sinh x + B_1^sig < 1; m = 2: the closed forms of section 1 (as in the k = 2 proof); m >= 3: first the crude remainder m q_m^+ (exact rationals), and where it fails `prove_box` with sub = True, cap = True, on groups of at most 8 neighbouring x-cells (4 for m = 5), with the largest box and the smallest threshold of the group; a group that is not proved is halved. Cells with 4 sinh x < 1 are skipped by (S0). 160 x-cells per s-cell; s-cells: 1 for a single degree, 3 for a finite stage, 6 for a stage up to infinity. sinh is bounded above by its Taylor polynomial plus twice the next term (as in fverify.py).

### 2.6 Tests (`python tests.py`, output in `f345_code/tests.log`) [N comparisons of ARB enclosures]

- T1. Explicit polynomials against the Schur recursion on power series at 300 random points: maximal difference 1.1e-18.
- T2. Boyd's family x^(3m) + x^(2m) - 1, m = 1..5: -I_m = F_-(x, 0) = 2 m sinh x to 9 digits and -S_m = m. The tool is tight there.
- T3. 400 random height-1 polynomials (degree 4..11, 2 <= k <= 5): I_m lies in [-F_-, F_+] for every m <= k (0 violations) and I_k is an end point of that interval (distance 1.4e-13), as it must be for a Blaschke product of degree k.
- T4. `prove_box` against a float estimate of the supremum (grid + local optimiser): for m = 2..5 it proves "sup + 0.002 m" and does not prove "sup - 0.002 m" (10 cases, including one box that reaches the feasibility boundary).
- Size of the exact remainder at realistic boxes (float): at x = 0.39, box (0.15, 0.35): sup F - 6 sinh x = 0.0143 for m = 3; at x = 0.37, box (0.19, 0.42, 0.68, 0.97): 0.0966 for m = 5.

---------------------------------------------------------------------------------------------------

## 3. Theorem F(k) for k = 3, 4, 5

Theorem F(k). Let P in Z[x] be monic, irreducible, non-reciprocal, with exactly k roots in |z| < 1 and degree d >= d0(k), where d0(3) = 41, d0(4) = 54, d0(5) = @@K5D0@@. Then house(P)^d >= theta^(3/2).

Proof structure.
1. If |P(0)| >= 2 then G >= 2 [P-ref]. Otherwise suppose G < theta^(3/2); then L < L0, x <= L (1 - k/d) < L0 (1 - k/d), and there is m <= k with |S_m| >= m, S_n = 0 for n < m [P-ref].
2. Certificate lemma (BOYD-F.md 10.1 step 3, re-derived by the referee in BOYD-REFEREE-F.md section 3) [P-ref]: a certificate (n, sig, d0; c_q, a, lam, w0, w1) satisfying (C0), (C1), (C2) gives, for every such P of degree d >= d0, sig O_n <= lam x + (L0/d) max(0, a (d - k) + k w0 + w1 x). The conditions do not involve k, so one certificate serves every k. Also |O_n| <= 2 n x sinh(y)/y, y = n L0/d [P-ref].
3. The certificates were designed by the float LP of `f_code/flp.py` (unchanged) and every one used below was proved for all angles by `f_code/fverify.verify_cert` (unchanged; audited by the referee, BOYD-REFEREE-F.md section 4) [ARB].
4. Section 2.5 with these bounds: `pipe.py region` prints PROOF OK for every stage [ARB + EX]. Contradiction with step 1. QED (given 1 to 4).

Stages and certificates (all weights rational, design point at the far end of the stage, x0/top in {1, 0.93, 0.7} unless noted):

@@STAGES@@

Every line of `f345_code/region.log` that says "Arb-proved only ... PROOF OK" and is dated after the repair of section 2.4 is a final check. Lines with "ALL, incl. unproved" are design probes and prove nothing.

Float picture of the margins (per-degree certificates, float supremum; [N]): worst g_m = (2 m sinh x + remainder + B_m)/m is
- k = 3: 0.9990 at d = 37, 0.9954 at d = 41 (m = 3 binds);
- k = 4: 1.0130 at d = 41, 1.0055 at d = 48, 0.9993 at d = 56 with the old symmetric sampled remainder; with the exact asymmetric remainder the rigorous check passes from d = 54 and fails at d = 53;
- k = 5: 1.0325 at d = 41, 1.0208 at d = 50, 1.0114 at d = 60, 1.0041 at d = 70; the rigorous check passes at d = 76 and fails at d = 74.

---------------------------------------------------------------------------------------------------

## 4. How to re-run (Windows, Python 3.12, python-flint 0.9; each command finishes within 10 minutes on 5 cores)

```
cd boyd-cowork/explore/f345_code
python sym_gen.py                                   # regenerates schur_poly.py (exact, about 3 min)
python tests.py                                     # section 2.6
python pipe.py design 3 41 44                       # float LP -> certs/k3_d41_44.json  ("lean": 3 design points)
python pipe.py verify certs/k3_d41_44.json 5        # Arb proof of (C0)-(C2), resumable, sets "proved"
python pipe.py region certs/k3_d41_44.json 3 41 44 5   # final check; appends one line to region.log
```
`region` keeps a cache `certs/*.bbcache.json` of the groups already proved (keys are hashes of the exact rational task data), so an interrupted run resumes. Delete the cache to force a full re-run.

---------------------------------------------------------------------------------------------------

## 5. Trust statement

Rests on, in order of how much I would worry:
1. `schur_rig3.py` (about 230 lines) and `pipe.py region` (about 90 lines): written and tested by this session only. One invalid shortcut was found and repaired here (section 2.4), which shows the kind of error a referee should look for. The logic of step 4 and of the "exact" flag is the place to check.
2. The polynomials `schur_poly.py`: exact, with asserts, and cross-checked numerically three ways (T1, T2, T3).
3. `f_code/fverify.verify_cert` and the certificate lemma: refereed by an AI (BOYD-REFEREE-F.md), not by a human.
4. Arb / python-flint correctness; Python's Fraction.
5. Literature: none is used for these rows (the cut-off x < asinh(1/4) replaces Smyth's M >= theta). The rows k = 3, 4, 5 below d0 still rest on the float-pruned search for d <= 40 (k = 3) or are open (k = 4, 5).

---------------------------------------------------------------------------------------------------

## 6. What blocks d0 <= 41 for k = 4 and 5 (experiments, all [N])

Write g_m = (2 m sinh x + rem_m + B_m)/m at the top x = L0 (1 - k/d). At d = 41:

| k = m | 2 sinh x | B_m/m (LP optimum, cyclotomic keys) | sum | needed |
|---|---|---|---|---|
| 3 | 0.802 | 0.182 | 0.984 | < 1 - rem/3 (rem/3 is 0.005): passes |
| 4 | 0.781 | 0.217 (0.223 after rationalisation, at the binding x) | 0.998 to 1.004 | fails before any remainder is added (rem/4 is 0.009) |
| 5 | 0.757 | 0.252 (0.257) | 1.009 to 1.014 | fails (rem/5 is 0.02) |

So the remainder is not the main obstruction for k = 4, 5 at d = 41: the certified bound for the top frequency is. What was tried to lower it:

1. Larger cyclotomic key sets. `flp.design` with q <= 80 plus multiples of n up to 60 n, then q <= 160 / 120 n, then q <= 300 / 200 n: the LP optimum for (n = 4, k = 4, d = 41) is 0.86922 in all three cases, with the same 21 active q (largest 120). DEAD END: the optimum is a property of the lemma, not of the key set.
2. Non-cyclotomic keys (`nc_lp.py`). Res(P, Q) is a nonzero integer for every Q in Z[x] coprime to P, so log|Q| may be added to W (for roots of Q outside the unit disc the condition (C1) has to hold on every radius of [1, R1], because the monotonicity in r is lost). 128 irreducible non-cyclotomic polynomials of Mahler measure below 1.45 (starting with Lehmer's), with their images under z -> +-z^j, 1716 keys: LP optimum 0.86400 instead of 0.86922 (0.6 %), 3 keys active. DEAD END at this size.
3. Where the bound is spent. In sig O_n <= lam x + (L0/d)(a (d - k) + k w0 + w1 x) the LP always takes w0 = a = sup of W on the unit circle. At (n = 4, k = 4, d = 41): a = 9.01, lam = -7.52, w1 = -17.4; outside part 0.567, inside part 0.303 (35 %). The inside part is the price of allowing inside roots arbitrarily close to the circle at the peaks of W.
4. Confinement of the inside roots when m = k (`confine_explore.py`, `confine_lp.py`). When m = k, c_in is the Blaschke product of degree k with parameters gamma_1..gamma_(k-1) (small, by the boxes) and gamma_k = sig. With |gamma_j| <= 0.25 the inside roots stay in 0.84 <= |z| <= 0.965 for k = 4, x = 0.38 (random sampling). They sit radially below the peaks of W (zeros near z^k = -sig e^(-x), peaks of W at z^k = -sig), so there is no angular gain. With the inside condition imposed on the two circles e^(-0.175), e^(-0.035) instead of the unit circle, the LP optimum drops from 0.8692 to 0.8253, i.e. B_4/4 from 0.2173 to 0.2063. That is a gain of 0.011 in g_4, against a deficit of 0.013 at d = 41: it would move d0(4) to about 45, not to 41, and it needs a rigorous root-confinement lemma (Schur-Cohn conditions over the gamma-box). NOT DONE. It does not help the conditions m < k (for k = 5, m = 4 also fails below about d = 56).
5. Tilted (joint) certificates: for multipliers mu_n, sig S_m <= sup [F_sig + sum mu_n I_n] + cert(sig O_m + sum mu_n O_n), since I_n + O_n = 0 for n < m. The lemma holds for any real combination of the harmonic functions Re(z^n - conj(z)^(-n)). The gain is at most the remainder itself (0.009 for k = 4, 0.02 for k = 5 at d = 41). NOT TRIED numerically; with item 4 it might just reach d = 41 for k = 4, but not for k = 5.

Exact obstruction, in one sentence: the certificate lemma bounds each root separately (maximum principle) and couples them only through sum t_j = x and through the cyclotomic resultants; its optimum for the frequency-k functional at degree about 10 k is 2 to 5 % too large, and neither more keys nor an exact remainder changes that optimum. The method's own threshold for k = 1 is d = 9 (float), so by pull-back one cannot expect better than d0(k) near 9 k from it without a new idea; the borders found (41, 54, 76, i.e. 13.7 k, 13.5 k, 15.2 k) are the cost of the lower frequencies on top of that.

---------------------------------------------------------------------------------------------------

## 7. Task 3: joint bound on the Schur parameters of the outside product, linear range

### 7.1 What a joint bound has to say [P]

By (S0), |S_m|/m = 2 sinh(x) prod_{j<m}(1 - gamma_j^2) |gamma_m(c_in) - gamma_m(c_out)|, and gamma_m(c_in) is free in [-1, 1] (it is +-1 when m = k). So the whole problem is an upper bound for
  Q_m(c_out) := prod_{j=1}^{m-1} (1 - gamma_j^2) (1 - sig gamma_m)   over the outside Blaschke products c_out,
namely Q_m < 1/(2 sinh x). The certificate method bounds it through the m linear statistics O_1..O_m separately (boxes) plus the exact Schur remainder over the box. A joint bound would treat c_out as one function.

### 7.2 Limit model and numerical evidence that the joint supremum is the m = 1 value [N]

In the equidistribution limit (BOYD-F.md 10.3(a)) c_out = e^(-F) maps the disc into the annulus e^(-L) < |w| < 1, O_n/n = 2 integral cos(n theta) dnu with 0 <= nu <= L dtheta/(2 pi) of mass x. `joint_limit.py` maximises Psi_m(nu) = [F_sig(x; -O_1..-O_(m-1)) + sig O_m]/m (the exact remainder, O's treated jointly) over densities on a 48-cell grid by SLSQP from the pull-back start, lower-frequency starts and random starts:

| m | x/L | best Psi_m found | m = 1 value 2 sinh x + (2L/pi) sin(pi x/L) | maximiser |
|---|---|---|---|---|
| 1 | 0.9 | 0.860558 | 0.860586 | one arc (bathtub) |
| 2 | 0.9 | 0.860428 | 0.860586 | pull-back of the bathtub by z^2 |
| 3 | 0.9 | 0.860264 | 0.860586 | pull-back by z^3 |
| 2 | 0.7 | 0.816078 | 0.816379 | pull-back |
| 3 | 0.7 | 0.815739 | 0.816379 | pull-back |

(The differences are the grid error.) No start gave more than the m = 1 value. Conjecture J (limit form): for c: disc -> annulus e^(-L) < |w| < 1, c(0) = e^(-x), prod_{j<m}(1 - gamma_j^2)(1 + |gamma_m|) <= 1 + (L/(pi sinh x)) sin(pi x/L), with equality for the pull-back of the covering map. NOT PROVED. A local optimiser is weak evidence.

In the same limit there is a one-line proof of the weaker but sufficient bound |S_m|/m <= 2 sinh L for every m (so the limit is 2 sinh L_B = theta^(3/2) - theta^(-3/2) < 1 for all m at once, without any remainder): u = c_in/c_out is analytic in the disc with |u| <= e^L, u = 1 + (S_m/m) z^m + ..., so its average over the m-th roots of unity is a function of w = z^m bounded by e^L with value 1 and derivative S_m/m at 0; Schwarz-Pick. This proves in two lines what BOYD-F.md 10.3(a) states with [N] for m <= 6. It is the limit of Theorem R below.

### 7.3 Theorem R (ratio bound) [P]

Let 0 < rho < 1/house(P) and Lam_rho := max_{|z|=rho} log(1/|c_out(z)|) + x ... precisely Lam_rho := max_{|z| = rho} log |eps P(z)/P*(z)|. Then for the first index m with S_m != 0:
  |S_m|/m <= rho^(-m) (e^Lam - e^(-Lam)) = rho^(-m) 2 sinh(Lam_rho).
Proof. u = eps P/P* is analytic on |z| <= rho (the poles are the points 1/a_j, |1/a_j| >= 1/house), |u| <= e^Lam there, u = 1 + (S_m/m) z^m + ... . U(w) := (1/m) sum_{omega^m = 1} u(omega z), w = z^m, is analytic on |w| <= rho^m, bounded by e^Lam, U(0) = 1, U'(0) = S_m/m. Schwarz-Pick for maps of the disc of radius R into the disc of radius M: |U'(0)| <= (M^2 - |U(0)|^2)/(M R). QED
Also log|u(z)| <= sum over the outside roots of psi_z(a_j), psi_z(a) := log|a - z| - log|1 - conj(a) z| (the inside roots contribute a Blaschke product, <= 1), and psi_z is harmonic in a on 1 <= |a| < 1/rho and vanishes on |a| = 1. So Lam_rho is a supremum of LINEAR statistics of the outside roots, and the certificate lemma applies to it with psi_z in place of sig Re(a^n - conj(a)^(-n)). One certificate family then bounds S_m for every m at once, with no remainder and no dependence on k except through k w0/d: this is the joint bound in the form that the method can use.
Ideal-limit count: Lam_rho -> at most L, so the condition is rho^(-m) 2 sinh(L) < 1, i.e. log(1/rho) < (1/m) log(1/(2 sinh L_B)) = 0.1406/m, while rho < 1/house needs log(1/rho) > L/d = 0.4218/d: together d > 3.0 m. The ratio 3 is exactly Boyd's family x^(3k) + x^(2k) - 1. So Theorem R has the right linear shape.

Tightness test at Boyd's family (owner's rule; `ratio_tight.py`, [N]): for f_c(w) = (1 - w^2 - w^3)/(1 + w - w^3), min over r of (M_r - 1/M_r)/r is 1.647 (at r = 0.385), where 1 would be tight. Theorem R is NOT tight at Boyd's family; it becomes sharp only in the limit d/k -> infinity with k large.

### 7.4 Dead end: the certificates for Theorem R are far too weak [N]

`ratio_lp.py` solves the certificate LP for sup psi_z at one point z = rho e^(i alpha) (keys q <= 2 d0, full circle, (C1) with sup over t <= tau0). With m* := log(1/(2 sinh Lam))/log(1/rho) (the method covers m < m*):

| d0 | -log rho | in root spacings 2 pi/d0 | LP bound Lam (ideal: about L0 = 0.4218) | 2 sinh Lam | m* |
|---|---|---|---|---|---|
| 200 | 0.06 | 1.9 | 0.816 (alpha = 0), 0.983 (alpha = half a spacing) | 1.82, 2.30 | 0 |
| 200 | 0.2 | 6.4 | 0.529 | 1.108 | 0 |
| 400 | 0.25 | 15.9 | 0.482 | 1.001 | 0 |
| 100 | 0.5 | 8.0 | 0.478 | 0.993 | 0.01 |
| 200 | 0.5 | 15.9 | 0.464 | 0.962 | 0.08 |
| 400 | 0.5 | 31.8 | 0.456 | 0.943 | 0.12 |
| 200 | 1.25 | 39.8 | 0.439 | 0.906 | 0.08 |

The loss Lam - L0 is governed by the angular width log(1/rho) of the kernel, not by the number of root spacings, and it shrinks only slowly with d (0.478, 0.464, 0.456 for d0 = 100, 200, 400 at width 0.5). To cover m one needs width below 0.14/m and loss below 0.06 at that width; at width 0.25 the loss is still 0.06 at d0 = 400. So m* < 1 in the whole range tried: with cyclotomic certificates Theorem R proves nothing at these degrees, and a linear range would need the loss at width c/m to stay below 0.06 for d about C m, which the data contradict (the cyclotomic resultants do not prevent clustering of roots at fine angular scales; this is BOYD-F.md 10.3(d)(ii) seen from another side). DEAD END for now; what is missing is an arithmetic input that controls the root distribution at angular scale 1/k.

### 7.5 Other dead ends and remarks

- Averaging the Blaschke product itself (BOYD-F Lemma 3) applied to c_out gives only |S_m|/m <= 4 sinh x (this is (S0)); it cannot use the lower coefficients.
- Rogosinski-type coefficient bounds for functions subordinate to the covering map of the annulus would give Conjecture J only for convex univalent majorants; the covering map is neither.
- Pull-back scaling for the certificate method (BOYD-F.md 10.3(c)): B_n(d)/n <= B_1(d/n) holds for the B-terms only; the lower frequencies do not scale, and the direct LP at frequency n is in any case at least as good as the pulled-back one. Not used.
- The structural fact for m = k (P - eps P* = +-z^k E with E a product of distinct cyclotomic polynomials when |c_k| = 1, from BOYD-WEDGE R2) was not exploited beyond item 4 of section 6.

---------------------------------------------------------------------------------------------------

## 8. Files in f345_code

| File | Role | Rigorous? |
|---|---|---|
| sym_gen.py, schur_poly.py | exact generation of C_2..C_5 | exact |
| schur_rig3.py | prove_box (final version) | Arb |
| schur_rig.py, schur_rig2.py | Jet arithmetic, polynomial and series evaluation; their prove_box is superseded | evaluation only |
| pipe.py | design / verify / region / lean / prune | region and verify are the proof; design is float |
| tests.py, tests.log | section 2.6 | float comparisons |
| schurf.py, explore.py, sym_schur.py | float tools left by the first (stopped) subagent, used for exploration | no |
| nc_lp.py, confine_explore.py, confine_lp.py | section 6 experiments | no |
| joint_limit.py, ratio_lp.py, ratio_tight.py | section 7 experiments | no |
| certs/k{k}_d{d0}_{d1}*.json | certificates with "proved" flags; *.bbcache.json resume caches | |
| region.log | one line per final check (and per probe, marked "ALL, incl. unproved") | |
| run_k4.sh, design_k5.sh, *.log | drivers and raw logs | |

Process note: early in the session a machine-wide `taskkill /IM python.exe` was issued by mistake; it killed Python runs of sibling sessions (they were told). Nothing of this session's results depends on it.
