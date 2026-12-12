Status: HANDOFF (W2 then W2b, 12 Dec 2026, two AI sessions, unrefereed; session archived by owner). PROVED with machine-checked exact certificates: non-reciprocal units with exactly k = 2 roots inside the unit circle have G >= theta^(3/2) for EVERY degree d >= 41 (48 rational certificates, each inequality proved for all theta in Arb ball arithmetic; final inequality in exact rationals; worst ratio 0.99158 < 1). NUMERICAL only (float LP, sampled Schur remainder): k = 2 for d >= 22, k = 3 for d >= 41, k = 4 for d >= 56, k = 5 for d >= 80 (borderline, solid from 100). Boyd's conjecture is NOT proved. Read section HANDOFF (10) first.

Labels: [P] proved on paper by one AI session; [N] numerical (floating point, method stated); [C] cited, read first hand; [C2] cited second hand.

Code: /home/claude/boyd/w2/core.py (LP + verification), pipeline.py (degree check), sanity.py (tests on explicit polynomials).

---------------------------------------------------------------------------------------------------

## 0. Setting and notation

P in Z[x] monic, irreducible, degree d, not cyclotomic, NON-RECIPROCAL (P* != +-P, where P*(z) = z^d P(1/z)).
Roots a_1..a_d, house H = max|a_i|, G = H^d, L = log G, tau = L/d = log H. B = theta^(3/2) = 1.5247026, L_B = log B = 0.4218070.

Lemma 0 (no roots on the circle) [P]. If |a| = 1 for a root a of P then 1/a = conj(a) is a root of P, so P and P* share a root; both are irreducible of degree d, so P* = +-P. Hence a non-reciprocal irreducible P has no root on |z| = 1, and k := #{|a_i| < 1} and n := d - k = #{|a_i| > 1} are well defined; k is the winding number of P(e^{it}) about 0.

Lemma 0' (units only) [P]. If |P(0)| >= 2 then G = H^d >= H^n >= M(P) >= |P(0)| >= 2. So assume eps := P(0) = +-1 from now on. Then k >= 1 and n >= 1.

Outside roots: a_j = exp(t_j + i th_j), 0 < t_j <= tau. Inside roots: |a_i| = exp(-u_i), u_i > 0.
x := log M(P) = sum_out t_j = sum_in u_i (unit). Note x <= n tau = L (1 - k/d).

Integers: s_n = sum_i a_i^n, s_(-n) = sum_i a_i^(-n) (a_i are units), S_n := s_n - s_(-n).
Split S_n = O_n + I_n with
  O_n = sum_out (a_j^n - a_j^(-n)) = sum_out 2 sinh(n t_j) cos(n th_j)   (real; the set is closed under conjugation),
  I_n = sum_in (a_i^n - a_i^(-n)).

## 1. Decomplected skeleton (which input is used where)

| Step | Statement | Arithmetic input | Geometric input |
|---|---|---|---|
| L1 | f = eps P/P* = exp(sum S_n z^n/n) in Z[[z]]; first nonzero S_m has m \| S_m, so \|S_m\| >= m | P(0) = +-1, integer coefficients | none |
| L2 | m <= k (winding lemma) | P != +-P* | winding number of P on the circle = k |
| L3 | Schur: \|[z^m] (B/B(0))\| <= 2 sinh x for the inside Blaschke product B | none | k inside roots, product of moduli e^(-x) |
| L4 | main inequality m <= 2m sinh x + m q_m^+ + \|O_m\| | L1 | L2, L3 |
| L5 | certificate lemma: \|O_n\| <= a L (1-k/d) + lam x + ... | Res(P, Phi_q) is a nonzero integer for every q | outside roots in 1 < \|z\| <= H, maximum principle |
Bilu's theorem, Erdos-Turan and the discriminant are NOT used in the effective theorem. (They appear only in the soft limit theorem of section 6.)

## 2. Lemmas with proofs

Lemma 1 (integer series) [P]. eps P(z) = prod (1 - z/a_i), P*(z) = prod (1 - a_i z), P*(0) = 1. So f := eps P/P* is in Z[[z]], f(0) = 1, and log f = sum_{n>=1} S_n z^n / n. Since P is non-reciprocal, f != 1. Let m be the least n with S_n != 0. Then f = 1 + (S_m/m) z^m + ..., so S_m/m is a nonzero integer: |S_m| >= m.

Lemma 2 (winding lemma; found independently by W3 as "index lemma R1") [P]. m <= min(k, d-k).
Proof. Q := eps P - P* = P* (f - 1) vanishes to order exactly m at 0. Its coefficients satisfy q_(d-j) = -eps q_j, so q_j = 0 for j > d - m and Q = z^m E(z) with deg E <= d - 2m; Q is not 0. On |z| = 1, P*(z) = z^d conj(P(z)), so Q(e^{it}) = 0 iff psi(t) := d t - 2 arg P(e^{it}) - arg(eps) is in 2 pi Z. psi is continuous and psi(2 pi) - psi(0) = 2 pi (d - 2k). If d > 2k, the intermediate value theorem gives at least d - 2k distinct points of [0, 2 pi) where psi is a multiple of 2 pi, so Q has at least d - 2k distinct nonzero roots: d - 2k <= d - 2m. If d <= 2k then m <= d/2 <= k anyway. The bound m <= d - k follows by applying this to P* (which swaps k and d-k and replaces f by 1/f, same m). QED

Lemma 3 (Schur) [P]. Let B(z) = prod_in (z - a_i)/(1 - conj(a_i) z), |B(0)| = e^(-x), and beta := B/B(0) = prod_in (1 - z/a_i)/(1 - conj(a_i) z) = exp(sum I_n z^n/n). Then for every m >= 1: |[z^m] beta| <= 2 sinh x. For m = 2 more precisely |I_2| <= 4 sinh x + tanh(x/2) I_1^2.
Proof. h(w) := (1/m) sum_{omega^m = 1} B(omega z), w = z^m, is analytic in the unit disc, |h| <= 1, h(w) = B(0) + B(0) [z^m]beta * w + ... . Schwarz-Pick at 0: |h'(0)| <= 1 - |h(0)|^2, i.e. e^(-x) |[z^m] beta| <= 1 - e^(-2x). For m = 2 apply one Schur step to B itself: with c_0, c_1, c_2 the Taylor coefficients, |c_2 (1-|c_0|^2) + conj(c_0) c_1^2| <= (1-|c_0|^2)^2 - |c_1|^2, hence |c_2| <= 1 - |c_0|^2 - |c_1|^2/(1+|c_0|). Here c_1/c_0 = I_1 and c_2/c_0 = I_2/2 + I_1^2/2, which gives |I_2 + I_1^2| <= 4 sinh x - 2 I_1^2/(e^x + 1), so |I_2| <= 4 sinh x + I_1^2 (e^x - 1)/(e^x + 1). QED

Lemma 4 (main inequality) [P]. Let m be as in Lemma 1 and let B_n >= |O_n| for n <= m. Then
  m <= |S_m| <= 2 m sinh x + m q_m^+(B_1, ..., B_(m-1)) + B_m,
where m q_m^+ := m [z^m] exp(sum_{n<m} B_n z^n / n) (so q_1^+ = 0, 2 q_2^+ = B_1^2, 3 q_3^+ = 3 B_1 B_2 / 2 + B_1^3 / 2, ...). For m = 2 the middle term may be replaced by tanh(x/2) B_1^2.
Proof. [z^m] beta = I_m/m + q_m(I_1..I_(m-1)) where q_m collects the terms of exp(sum I_n z^n/n) not containing I_m; |q_m| <= q_m^+(|I_1|, ...). For n < m, S_n = 0 so |I_n| = |O_n| <= B_n. By Lemma 3, |I_m| <= 2 m sinh x + m q_m^+. Finally |S_m| <= |I_m| + |O_m|. QED

Trivial bound [P]. |O_n| <= sum_out 2 sinh(n t_j) <= 2 x sinh(n tau)/tau (t -> sinh(nt)/t is increasing).

Lemma 5 (certificate lemma; this is where the integers Res(P, Phi_q) enter) [P]. Fix n >= 1, a sign sig, a degree d0, L0 > 0, tau0 = L0/d0, kap = sinh(n tau0)/(n tau0). Suppose reals c_q >= 0 (q in a finite set of positive integers), a >= 0, lam, w0 >= 0, w1 <= 0 satisfy, for all real th, with W(z) := sum_q c_q log|Phi_q(z)|:
  (C0) W(e^{i th}) <= a and W(e^{i th}) <= w0,
  (C1) 2n (kap c^+ - c^-) + W(e^{tau0 + i th}) <= a + lam, where c = sig cos(n th), c^+ = max(c,0), c^- = max(-c,0),
  (C2) W(e^{-L0 + i th}) <= w0 + w1 L0.
Then for every P as in section 0 of degree d >= d0 with exactly k roots inside and L = log G <= L0:
  sig O_n <= L (1 - k/d) a + lam x + (L/d) (k w0 + w1 x) <= L0 (1 - k/d) a + lam x + (L0/d) max(0, k w0 + w1 x).
Proof. Put tau = L/d <= tau0. (i) Outside. On the annulus 1 < |z| < e^tau the function
  Psi(z) := sig Re(z^n - conj(z)^(-n))/tau + W(z) - a - lam log|z|/tau
is subharmonic (z^n and conj(z^(-n)) are harmonic, log|z| is harmonic, log|Phi_q| is subharmonic and c_q >= 0) and upper semicontinuous on the closed annulus, so it is <= its boundary supremum. On |z| = 1 it equals W - a <= 0 by (C0). On |z| = e^tau it equals sig (2 sinh(n tau)/tau) cos(n th) + W(e^{tau + i th}) - a - lam; since 1 <= sinh(n tau)/(n tau) <= kap and r -> |r e^{i th} - zeta| is increasing for r >= 1, |zeta| = 1, this is <= the left side of (C1) minus a + lam, so <= 0. Hence for every outside root, sig 2 sinh(n t_j) cos(n th_j) <= tau a + lam t_j - tau W(a_j). (ii) Inside. z -> W(z) - w0 + w1 log|z| is subharmonic on e^(-L0) < |z| < 1 and <= 0 on both boundary circles by (C0), (C2); so W(a_i) <= w0 + w1 u_i for every inside root (u_i <= x < L0). (iii) Arithmetic. For each q, Res(P, Phi_q) is a nonzero integer (P irreducible, not cyclotomic), so sum over ALL roots of log|Phi_q(a)| >= 0, i.e. -sum_out W(a_j) <= sum_in W(a_i) <= k w0 + w1 x. Summing (i) over the n = d - k outside roots: sig O_n <= tau a (d-k) + lam x + tau (k w0 + w1 x). The second form uses a >= 0, L <= L0. QED

Remark (uniform version). The right side is <= L0 a + lam x + (L0/d0) max(0, k w0 + w1 x) for ALL d >= d0, and x ranges in (0, L0).

Remark (how the certificate is found). Minimising the right side over (c, a, lam, w0, w1) subject to (C0)-(C2) on a grid of th is a linear programme; the result is then verified on every cell of a fine partition of [0, pi] with a rigorous cell bound (maximal distance from each root of unity to the cell; all functions are even in th), and a, w0 are increased by the measured violation. Only float rounding (double precision, margins >= 1e-3) is unaudited.

## 3. Theorem F, effective form

Theorem F1 [P given the certificates; certificates are [N] cell-verified]. Let k >= 1, d >= d0, and suppose that for every m <= k and every x in (0, L_B (1 - k/d)] the quantity
  g_m(x) := ( 2 m sinh x + rem_m(B_1(x), ..) + B_m(x) ) / m
is < 1, where B_n(x) is the minimum of the trivial bound and of the certified bounds of Lemma 5 (maximum over the two signs), rem_2 = tanh(x/2) B_1^2 and rem_m = m q_m^+ otherwise. Then every non-reciprocal irreducible P of degree d with exactly k roots inside the unit circle has G >= theta^(3/2).
Proof. If |P(0)| >= 2, Lemma 0'. Otherwise suppose L < L_B; Lemmas 1, 2, 4 give some m <= k with g_m(x) >= 1 at x = log M(P) <= L(1-k/d) < L_B (1-k/d). Contradiction. QED

(Table of results and all numbers: section 5, being filled.)

## 4. Sanity tests of the machinery [N]

x^6 + x^4 - 1 (k = 2, m = 2, G = B exactly): |O_2| = 0.86032, certified bound 0.86524; Schur bound |I_2| <= 4 sinh x is an equality (1.13968).
x^9 + x^6 - 1 (k = 3, m = 3): |O_3| = 1.29048, certified bound 1.30300.
x^3 + x^2 - 1 (k = 1): |O_1| = 0.43016, certified bound 0.43077.
So the method is essentially sharp on Boyd's extremal family and the bounds are never violated in the tests run so far.

## 5. Results (to be filled)

## 6. Limit theorem and where sqrt(3) comes from (to be written)

## 7. Literature (to be written)

## 8. Open points (to be written)


===================================================================================================
## 9. TAKEOVER by W2b (12 Dec 2026, 05:35 EET onwards). Sections 0-4 above are the first session's; re-derived here.

Code (new, independent of w2/): /home/claude/boyd/explore/f_code/flp.py (float LP design + rationalisation), fverify.py (rigorous: Arb ball arithmetic for all theta; exact rational final check). Certificates: f_code/certs/k2_d41.json.

Milestone 06:15: k = 2, all d >= 41: `python3 fverify.py certs/k2_d41.json region 2 41 inf` prints PROOF OK, worst g_1 = 0.96591, worst g_2/2 = 0.99158 (at d -> infinity, x -> L_B). Full statement and proof: section 10 (being written).


## 10. HANDOFF (W2b, written 06:42 EET 12 Dec 2026 when the session was archived)

### 10.1 What is proved (one AI session, unrefereed) and how it was verified

Theorem F(2). Let P in Z[x] be monic, irreducible, non-reciprocal, with exactly 2 roots in |z| < 1, of degree d >= 41. Then G = house^d >= theta^(3/2), theta the real root of x^3 = x + 1.
Proof structure (all steps re-derived by W2b; Lemmas 0, 0', 1, 2, 3 of section 2 are correct as written):
1. |P(0)| >= 2 gives G >= 2. Else f = eps P/P* = 1 + (S_m/m) z^m + ... in Z[[z]], |S_m| >= m, and m <= k = 2 (winding lemma).
2. m = 1: 1 <= |S_1| <= 2 sinh x + |O_1|.   m = 2 (then I_1 = -O_1), two signs, from one Schur step:
   S_2 >= 2:  2 <= 4 sinh x + O_2            (the Schur step gives I_2 <= 4 sinh x - I_1^2 (1 + 2/(e^x+1)) <= 4 sinh x);
   S_2 <= -2: 2 <= 4 sinh x + tanh(x/2) O_1^2 - O_2.
   Equivalent exact identity (new, valid for every m): eps_1 B_in and eps_2 B_out are Schur functions with the same Taylor coefficients below z^m, hence the same Schur parameters gamma_0 = e^(-x) = 1/M, gamma_1..gamma_(m-1), and
     |S_m|/m = 2 sinh x * prod_{j=1}^{m-1} (1 - gamma_j^2) * |gamma_m(B_in) - gamma_m(B_out)|.
   Tight at Boyd's family: for x^3 + x^2 - 1, 2 sinh(log theta) + |O_1| = (theta - 1/theta) + 0.43016 = 1 exactly.
3. Certificate lemma (Lemma 5, sharpened form used by the code). Let R1 >= exp(L0/d0), r2 <= exp(-L0), Lam >= log(1/r2), kap >= sinh(n L0/d0)/(n L0/d0), L0 = 4218070/10^7 > (3/2) log theta, c_q >= 0, w1 <= 0, W = sum c_q log|Phi_q|. If for all theta
     (C0) W(e^{i th}) <= min(a, w0),  (C1) 2n(kap c^+ - c^-) + W(R1 e^{i th}) <= a + lam with c = sig cos(n th),  (C2) W(r2 e^{i th}) <= w0 + w1 Lam,
   then for every P as above with degree d >= d0, k roots inside, log G < L0, x = log M:
     sig O_n <= lam x + (L0/d) max(0, a (d - k) + k w0 + w1 x).
   (Proof as in Lemma 5: maximum principle on 1 < |z| < e^(L/d) and on r2 < |z| < 1, monotonicity of |r e^{i th} - zeta| in r >= 1, and sum over all roots of W >= 0 because every Res(P, Phi_q) is a nonzero integer. The bracket is multiplied by the true tau = L/d in (0, L0/d), hence the max with 0.)
4. Verification. f_code/certs/k2_d41.json holds 48 certificates (n = 1, 2; both signs; design points 1/d in {1/41, 1/80, 0}, x0/top in {1, 0.93, 0.85, 0.7}), all weights rational, q <= 120. `fverify.py ... verify` proves (C0)-(C2) for ALL theta in [0, pi] (evenness) by adaptive bisection with Arb balls (python-flint, 80 bits), and checks R1, r2, Lam, kap, L0 > (3/2) log theta rigorously: 48/48 PROVED. `fverify.py certs/k2_d41.json region 2 41 inf` then checks, in exact rational arithmetic (sinh by a Taylor upper bound, tanh(y) <= y), on a 40 x 300 cell cover of {(s, x): 0 <= s <= 1/41, 0 < x <= L0 (1 - 2s)}, s = 1/d, that g_1 < 1 and both m = 2 right-hand sides are < 2 (bounds are bilinear in (s, x), so the cell maximum is at a corner): worst g_1 = 0.96591, worst g_2/2 = 0.99158, attained at s -> 0, x -> L0. Output: PROOF OK.
   Not audited by a second party: the code itself (fverify.py, about 110 lines) and Arb's correctness.

### 10.2 Numerical only (float LP + float checks; label [N])

D(k) = smallest d0 such that the method covers every d >= d0 (staged certificates built at d0, valid for all d >= d0; fregion.py; remainder for m >= 3 is the exact Schur remainder SAMPLED on the 3^(m-1) grid {-B, 0, B}, which is not a proof of the box supremum). Raw lines in f_code/scan.log.

| k | covered range [N] | stages used (worst ratio) | first failing probe | D(k)/k |
|---|---|---|---|---|
| 1 | d >= 9 (Theorem 2 covers k = 1 anyway) | 9..10 (0.9980) | 8..9 (1.0038) | 9 |
| 2 | d >= 22; first session: single degrees 20, 21 pass, 19 fails (1.0008) | 22-24 (0.9957), 24-27, 27-31, 31-41, 41-inf (0.9916, PROVED) | 20..24 as one stage (1.0047) | 10 to 11 |
| 3 | d >= 41 | 41-50 (0.9976), 50-62, 62-80, 80-110, 110-inf (0.9753) | 36..41 (1.0016) | about 13 |
| 4 | d >= 56 | 56-62 (0.9995), 62-70, 70-90, 90-130, 130-inf (0.9794) | 48..56 (1.0069) | 14 |
| 5 | d >= 80 (80-100 printed 1.0000, borderline; solid from 100: 100-140 (0.9917), 140-inf (0.9847)) | | not probed below 80 | 16 to 20 |
With the crude remainder m q_m^+ of Lemma 4 instead, k = 3 fails up to at least d = 80 (ratio 1.02 to 1.04 at x about 0.34): the Schur remainder is essential for k >= 3 and must be made rigorous (interval evaluation of the Schur algorithm over the box).

### 10.3 Structure found (what the numbers are)

(a) Equidistribution limit [P sketch + N]. As d -> infinity with ideal certificates, |O_n| <= (2 n L/pi) sin(pi x/L): this is the coefficient bound for maps of the disc into the strip 0 < Re < L (H = Herglotz transform of nu = sum t_j delta_(theta_j), 0 <= nu <= L dtheta/2pi). The optimal limiting certificate at design point x0 is the tangent line to this concave function: lam = 2n cos(pi x0/L), a = (2n/pi)(sin phi - phi cos phi), phi = pi x0/L (so lam -> -2n, a -> 2n at x0 = L; the computed lam = -3.857, a = 4.420 for n = 2, d0 = 41 are finite-d versions of -4 and 4). In this limit every g_m has supremum 2 sinh((3/2) log theta) = theta^(3/2) - theta^(-3/2) (0.86877) at x = L [N for m <= 6 with the Schur remainder]; with the crude remainder the supremum is 0.8713, 0.8925, 0.9236, 0.9625 for m = 3..6 and 1.0083 > 1 at m = 7: Lemma 4 as stated can never give k >= 7.
(b) Limit theorem, where sqrt 3 comes from [P sketch]. For fixed k the limit of f is an integer power series bounded by e^L < 2, hence a polynomial, with 1 <= |f| <= e^L on the circle; f != 1; two nonzero coefficients would put zeros on the circle, so sum f_n^2 >= 3 and e^L >= sqrt 3. Parseval alone gives only e^(2L) >= 2 (the sqrt 2 barrier); note e^(2 L_B) - 1 = theta^3 - 1 = theta > 1, which is why Parseval alone cannot reach Boyd.
(c) Pull-back scaling [P]. A certificate for frequency 1 at degree d' pulled back by z -> z^n is a certificate for frequency n at degree n d' (Phi_q(z^n) is a product of cyclotomic polynomials; the annulus e^(L/(n d')) maps to e^(L/d')). So B_n(d)/n <= B_1(d/n): the top condition m = k at degree d is the k = 1 condition at degree d/k. This is exactly how Boyd's family x^(3k) + x^(2k) - 1 arises from the cubic, and it shows the B-terms alone would give a LINEAR range d >= 9k (9 = the method's k = 1 threshold [N]); for 3 < d/k < 9 the LP relaxation itself fails already at k = 1.
(d) What obstructs a linear range. (i) The coupling of frequencies: with only box information |O_n| <= n beta the exact Schur remainder grows like about 0.15 (m - 1) beta^2 at x = 0.4 [N, sampled: 0.002, 0.005, ..., 0.034 for m = 2..12 at beta = 0.15], possibly saturating; the missing lemma is a bound for gamma_m(B_out) (the m-th Schur parameter of the outside Blaschke product) that uses the joint structure of O_1..O_m. (ii) Certificate quality decays slowly: the weights must be constant on Galois orbits of roots of unity; a continuous measure (1/2pi)(m + b cos n theta) would give a + lam = 4 n^2 R1^n log R1 (0.168 for n = 2, d0 = 41) but the cyclotomic LP gives 0.564; the Fourier side is f(j) = sum_{N | j} e_N with positivity of c_q, a sieve-type (truncated Moebius) problem, so the loss probably decays only logarithmically in d [heuristic].
Heuristic uniform range from (i)+(ii): k up to a power of log d, or k <= c d^(2/3) if the loss could be removed; no theorem.

### 10.4 Unexplained constants (open, per the owner's rule)
- 0.99158, 0.96591 (worst ratios): values of explicit LP optima; equal theta^(3/2) - theta^(-3/2) plus (B_2 + tanh-term)/2 with B_2 = L0 (a + lam) = 0.2435, a + lam = 0.5643 = optimum of min_W max_theta [2n(kap c^+ - c^-) + W(R1 e^{i theta})] over the key set q <= 80 and even q <= 120: not identified in closed form.
- Thresholds 9, 22, 41, 56, 80: depend on key set and staging; not canonical.
- Active q of the binding certificate (n = 2, sig = -1, design d = infinity, x0 = L): 3,4,5,6,7,8,9,10,11,13,14,16,18,22,24,26,36,60,84; pattern not explained.

### 10.5 Half-done
- k = 2 rigorous for 22 <= d < 41: reduced certificate sets (16 each) exist in f_code/certs/k2_d31.json, k2_d27.json, k2_d24.json, k2_d22.json and pass the float region check (0.98735, 0.98965, 0.99329, 0.99574). Arb verification: k2_d31.json has 12 of 16 proved, the others 0. Not needed for the conjecture (d <= 40 is covered by W1's search) but gives an independent overlap.
- The STATE.md line stamped "06:15 W2b" was written at about 05:55 by the system clock.

### 10.6 Resume commands (cd /home/claude/boyd/explore/f_code; each run < 3 min)
- Re-check the theorem: `python3 fverify.py certs/k2_d41.json region 2 41 inf` (18 s). Re-prove certificates from scratch: delete the "proved" flags, then `timeout 170 python3 fverify.py certs/k2_d41.json verify` four times (resumable).
- Finish the lower stages: `timeout 170 python3 fverify.py certs/k2_d31.json verify` (repeat for d27, d24, d22 until all PROVED), then `python3 fverify.py certs/k2_d31.json region 2 31 41`, `... k2_d27.json region 2 27 31`, `... k2_d24.json region 2 24 27`, `... k2_d22.json region 2 22 24`.
- Float scans: `python3 fregion.py k d0 d1|inf schur|crude` (certificates cached in certs/float_k*_d*.json); `./stage.sh k d0 d1` designs a small set aimed at the far end of a stage.

### 10.7 Next three steps, in priority order
1. Referee Theorem F(2) (section 10.1): re-derive step 3, read fverify.py, rerun; then finish 10.5 to get k = 2 for d >= 22.
2. Make the Schur remainder rigorous for m = 3, 4, 5 (interval Schur algorithm over the box |I_n| <= B_n with subdivision, or the closed formula for m = 3), extend check_region in fverify.py to general k, and prove k = 3 (d >= 41), k = 4 (d >= 56), k = 5 (d >= 100) with Arb-verified certificates.
3. Attack the missing lemma of 10.3(d)(i): bound the m-th Schur parameter of B_out jointly (in the limit: Schur parameters of exp(-H), H into a strip; conjecture sup = the m = 1 value), and use pull-back (c) so that one finite family of frequency-1 certificates serves all (n, d). That is the route to k <= c d.
