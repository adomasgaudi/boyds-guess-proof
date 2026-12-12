Status: W5 finished one pass (12 Dec 2026, one AI session, unrefereed). Boyd's conjecture is NOT proved and the wedge is NOT closed. Proved here: a signed Hermite-Biehler structure theorem for the class j = k (and its extension "defect = number of negative masses"); integrality of the moments of the mass measure; the complete list of members with m_0 = 1; Boyd's inequality G >= theta^(3/2) for ALL degrees on one explicit two-parameter five-term family that contains Boyd's extremals (equality exactly there). Not proved: Boyd's inequality for the whole class j = k, |c_k| = 1. Honest size of the class: 28% of the exhaustively known wedge polynomials with G <= 2.1, d <= 26, but only 2 of the 92 primitive ones.

Labels: [P] proved here (one AI session, unrefereed) / [N] numerical / [C2] cited second hand.
Code: `explore/jk_code/` (`jklib.py`, `enum_small.py`, `m0one.py`, `thm3_check.py`); data in `explore/jk_code/data/`. Every run took under 90 s.

Notation as in BOYD-WEDGE.md. P monic in Z[x], degree d, P(0) = eps = +-1, no root on the unit circle, k roots in |z| < 1,
n = d - k outside, k < n. P*(z) = z^d P(1/z). theta = 1.32471795724..., B = theta^(3/2) = 1.52470257993, b = log B = 0.42179936148.
H = house, G = H^d, M = Mahler measure, phi = golden ratio. N := d - 2k.
U := P - eps P*,  S := P + eps P*,  Psi := S/U.  So P = U (1 + Psi)/2 and eps P/P* = (Psi + 1)/(Psi - 1).
"The class": U = sigma z^k C(z), sigma = +-1, C a squarefree product of cyclotomic polynomials, deg C = N >= 1
(equivalently: first asymmetric index j = k and |c_k| = 1; BOYD-WEDGE R2, confirmed by the referee).

---------------------------------------------------------------------------------------------------

## 0. Results at a glance

| # | Statement | Range | Label |
|---|---|---|---|
| T1 | Signed Hermite-Biehler. Let P be real monic, P(0) = eps, U = sigma c z^j C with C real monic, all roots simple and on the circle. Then Psi = L(z) + sum over roots zeta of C of m_zeta (zeta+z)/(zeta-z), L = sum_{i=1..j} l_i (z^i - z^-i), m_zeta real. P has no root on the circle iff all m_zeta != 0, and then #(roots inside) = j + #{zeta : m_zeta < 0}. In particular P is in the class iff all m_zeta > 0. | all d, j | [P]; [N] 240 wedge polynomials with squarefree cyclotomic W (defect 0..7), 120 box members, 6,200 members with m_0 = 1: 0 failures |
| T2 | Integrality. If P is in Z[x] and c = 1, C(0) = +-1: all l_i are even integers, l_j = 2 sigma, and all moments mu_i = sum m_zeta zeta^-i are integers, with mu_0 = m_0 odd. In the class m_zeta = \|P(zeta)\|/\|C'(zeta)\| > 0 and m_0 is an odd positive integer. | class, and defect >= 1 with squarefree cyclotomic W | [P]; [N] 0 failures |
| T2' | Which data occur. (d, k, eps, sigma, C) occurs iff 1 <= k < d/2, deg C = d - 2k, (z - 1) divides C exactly when eps = +1, and (if d is even and eps = -1) the middle coefficient of C is even. Each occurring datum has infinitely many members P. Finitely many have G below any bound. P is NOT determined by C (correction to BOYD-WEDGE sec. 9). | all d | [P] |
| T2'' | m_0 = 1 forces C = z^N - c, \|P(zeta)\| = 1 at all roots of C, and P = (z^N - c) A(z) - c' z^k with A = sum_{i=1..k} lam_i (z^(k+i) - z^(k-i)), lam_k = 1, lam_i integers, c, c' = +-1. Conversely every such P is in the class with m_0 = 1. | all d, k | [P]; [N] 6,200 members, k inside roots every time |
| T3 | Five-term family P = (z^N - c)(z^(2k) - 1) - c' z^k = z^(N+2k) - z^N - c z^(2k) - c' z^k + c. For ALL N, k >= 1 and all signs: exactly k roots inside, none on the circle, and G >= theta^(3/2), with equality iff N = k and c' = -1 (Boyd's x^(3k) +- x^(2k) -+ 1). | all d = N + 2k | [P] with numeric constants verified by computation; six small polynomials checked by 40-digit root finding [N] |
| P4 | Same family: every inside root has \|alpha\|^k <= u*, u* the largest root in (0,1) of (1 + u^(N/k))(1 - u^2) = u. So M >= 1/u*(N/k); sharp for k = 1 (and for Boyd, the quartic 1.3803, the quintic 1.4433). 1/u* runs from 1.2808 (N/k -> 0) through theta (N = k) to phi (N/k -> infinity). | all N, k | [P]; [N] 3,120 members, sharp to 5e-13 |
| P5 | Mahler identity. In the class, log M(P) = log M_L + log((m_0+1)/2) + mean_T log\|1 - beta q\|, with M_L = M(A_L + z^k), q = L/(2+L), beta an inner function (Blaschke product of degree N) with beta(0) = (m_0-1)/(m_0+1). Hence M_L (m_0+1)/2 (1 - kappa) <= M(P) <= M_L (m_0+1)/2 (1 + kappa), kappa = max\|q\| < 1. For "pure" L = 2 sigma (z^k - z^-k): M(P) >= 0.0854 (m_0 + 1), so G >= B as soon as m_0 >= 17. | class | [P]; [N] 234 members |
| D1 | Empirical law. For every non-reciprocal unit polynomial with 2 <= k < d/3, no root on the circle and G <= 2.1, d <= 26 (W1's exhaustive survivor lists): \|c_j\| = 1 and W = (P - eps P*)/z^j is a product of cyclotomic polynomials (squarefree in 118 of 156 cases). When W is squarefree, defect k - j = number of negative masses and m_0 = 1 whenever the defect is >= 1 (74 of 74). Six survivors with G slightly above 2.1 have a non-cyclotomic W, so the law is about small G. | d <= 26, G <= 2.1 | [N] 156/156 |
| D2 | Minimum of G over the class inside the wedge, in all computed data: 1.77532 (only Q(x^m), Q = x^5 - x^3 - x^2 + x + 1, m >= 2). Smallest primitive class member in the wedge: 2.07581 (d = 11, k = 3). No class member in the wedge comes near B = 1.5247. | see section 5 | [N] |

What is NOT here: a proof of G >= B for the whole class. The obstruction is named in section 6.

---------------------------------------------------------------------------------------------------

## 1. Structure: the signed Hermite-Biehler theorem  [P]

Setting for this section (more general than the class): P real monic of degree d, P(0) = eps = +-1, and
U = P - eps P* = sigma c z^j C(z), c > 0, C real monic of degree d - 2j >= 1 with all roots simple and on the unit circle.

Lemma 1.1 (symmetries). U* = -eps U and S* = eps S. Hence C* = -eps C, Psi(1/z) = -Psi(z), and Psi is purely imaginary on the circle away from its poles.
Proof. (P*)* = P gives the first line. (z^j C)* = z^j C* as degree-d polynomials, so C* = -eps C. For |z| = 1, conj S(z) = S(1/z) = z^-d S*(z) = eps z^-d S(z) and conj U(z) = -eps z^-d U(z); divide. QED
Consequence: cyclotomic factors Phi_n, n >= 2, are self-reciprocal and (z-1)* = -(z-1), so for squarefree cyclotomic C: (z - 1) | C iff eps = +1.

Lemma 1.2 (partial fractions). Psi = L(z) + sum_zeta m_zeta (zeta + z)/(zeta - z), where the sum is over the roots of C,
m_zeta := -S(zeta) / (2 sigma c zeta^(j+1) C'(zeta)) is real, m_conj(zeta) = m_zeta, and L(z) = sum_{i=1..j} l_i (z^i - z^-i) with l_j = 2 sigma / c.
Proof. Psi is rational with simple poles at the roots of C, a pole of order j at 0 (S(0) = 2 eps) and of order j at infinity (S ~ 2 z^d, U ~ sigma c z^(d-j)). The residue at zeta is r = S(zeta)/(sigma c zeta^j C'(zeta)); (zeta+z)/(zeta-z) has residue -2 zeta, so m_zeta = -r/(2 zeta). Near zeta on the circle, z = zeta e^(i tau), Psi ~ r/(i zeta tau); Psi imaginary forces r/zeta real. Psi minus the sum is a Laurent polynomial in z of degrees -j..j; the sum is odd under z -> 1/z (the root set is closed under conjugation and (zeta + 1/z)/(zeta - 1/z) = -(conj zeta + z)/(conj zeta - z)), so L(1/z) = -L(z); leading term 2 z^d / (sigma c z^(d-j)). QED

Theorem 1 (count). P has no root on the circle iff m_zeta != 0 for every zeta. In that case
  #(roots of P in |z| < 1) = j + #{zeta : m_zeta < 0}.
Proof. On the circle minus the poles write Psi = i psi with psi real. There 1 + Psi != 0, so P = U(1+Psi)/2 != 0; at a pole P(zeta) = S(zeta)/2, zero iff m_zeta = 0. Assume all m_zeta != 0. eps P/P* = (i psi + 1)/(i psi - 1) =: T(psi). T maps the real line to the circle, T(infinity) = 1, and a direct computation gives T(cot(x/2)) = e^(-ix): as psi increases over the whole line T turns once anticlockwise. Near zeta, psi ~ 2 m_zeta / tau. On the open arc between consecutive poles zeta_1, zeta_2 (anticlockwise) psi is continuous, tends to sign(m_1) * (+infinity) at the start and to sign(m_2) * (-infinity) at the end, so T(psi) makes -1 turn if both masses are positive, +1 if both negative, 0 otherwise. With p positive and q negative masses, x arcs of type (+,+), y of type (-,-) and m mixed: 2p = 2x + m, 2q = 2y + m, so x - y = p - q and the winding number of P/P* is -(p - q). By the argument principle it is k_in - (d - k_in). With p + q = d - 2j this gives k_in = j + q. QED

Corollaries.
(a) The class is exactly: all m_zeta > 0. (b) Index lemma j <= k again; by symmetry j <= n. (c) "Defect = number of negative masses": this is the precise form of the induction parameter proposed in BOYD-WEDGE sec. 9. (d) The "harmonic measure 1 per arc" law of BOYD-WEDGE R2(c) is the statement that psi runs once over the real line on each arc; it carries no information beyond P - eps P* = sigma z^k C.
(e) Inside the disc: for all masses positive, H_m(z) := sum m_zeta (zeta+z)/(zeta-z) has positive real part (Herglotz). Roots of P inside are the solutions of L + H_m = -1; the points 1/conj(a), a an outside root, are the solutions of L + H_m = +1 in the disc.

Lenses. Homotopy lens: Theorem 1 is a winding count and nothing else. Decomplecting: geometry and counting are completely encoded by (L; masses); arithmetic enters only through Theorem 2 below. Bridges lens: beta := (H_m - 1)/(H_m + 1) is an inner function, i.e. the multiplier of a degree-N expanding circle map; the class is "a degree-k Laurent polynomial L plus an expanding circle map", and Boyd's family is L = 2(z^k - z^-k), beta = -z^k.

## 2. Integrality and the grading by m_0  [P]

Theorem 2. Let P be in Z[x] with c = 1 and C in Z[x], C(0) = +-1 (true in the class, and whenever W is a squarefree product of cyclotomic polynomials). Then
(i) l_i is an even integer for 1 <= i <= j, l_j = 2 sigma;
(ii) mu_i := sum_zeta m_zeta zeta^-i is an integer for every i >= 0; m_0 := mu_0 is odd;
(iii) in the class S(zeta) = 2 P(zeta), so m_zeta = |P(zeta)|/|C'(zeta)|, and m_0 is an odd positive integer.
Proof. 1/C is in Z[[z]] and S = U + 2 eps P* is congruent to z^j C sigma mod 2, so S/C is in Z[[z]] and congruent to z^j mod 2: all its coefficients are even except the coefficient of z^j, which is odd. The Laurent expansion of Psi = sigma S/(z^j C) at 0 is, by Lemma 1.2 and (zeta+z)/(zeta-z) = 1 + 2 sum_{i>=1} zeta^-i z^i,
  Psi = - sum_{i<=j} l_i z^-i + mu_0 + sum_{i>=1} (l_i + 2 mu_i) z^i   (l_i := 0 for i > j).
Compare coefficients: l_i = -sigma [z^(j-i)](S/C) even; mu_0 = sigma [z^j](S/C) odd; l_i + 2 mu_i even, so mu_i is an integer. QED

So the mass measure of a class member is a positive measure on roots of unity with integer Fourier coefficients and odd total mass m_0.

Theorem 2' (which data occur). Fix d, 1 <= k < d/2, eps, sigma and a squarefree cyclotomic product C of degree N = d - 2k. The class with this datum is non-empty iff (a) (z-1) | C exactly when eps = +1, and (b) if d is even and eps = -1, the coefficient of z^(N/2) in C is even. If non-empty it is infinite.
Proof. Necessity of (a): Lemma 1.1. (b): the middle coefficient of U is (1 - eps) P_(d/2). Sufficiency: choose integers S_i (0 < i < d/2) with S_i = U_i mod 2, put S_(d-i) = eps S_i, S_0 = 2 eps, S_d = 2, middle coefficient 0 (allowed by (b)) or any even number (eps = +1). Then P = (S + U)/2 is monic integer with P - eps P* = U. Now D := 2 z C' - N C is an integer polynomial with D* = eps D (differentiate z^N C(1/z) = -eps C), and replacing S by S + 2 K z^k D, K an integer, keeps every constraint and shifts every mass by the same amount: m_zeta -> m_zeta - 2K/sigma. For -K/sigma large all masses are positive, and Theorem 1 gives exactly k roots inside. Each further step gives a new member. QED
Finiteness under a bound G <= G_0: all roots lie in |z| <= G_0^(1/d), so the coefficients are bounded.
CORRECTION to BOYD-WEDGE sec. 9 item 1: the class is not "a small explicit family obtained by solving for P from C". For each C it is a lattice coset cut by N strict linear inequalities (an open cone); the free part of P is S, i.e. about d/2 integers.

Theorem 2'' (m_0 = 1). If m_0 = 1 then C = z^N - c with c = +-1, every mass is 1/N, |P(zeta)| = 1 at every root of C, and
  P = (z^N - c) A(z) - c' z^k,   A(z) = sum_{i=1..k} lam_i (z^(k+i) - z^(k-i)),  lam_k = 1, lam_i integers, c' = sigma c.
Conversely every P of this form (any integers lam_i, any signs, any N >= 1) is a class member with m_0 = 1; root equation: (z^N - c) L(z) = 2c, L = 2 sigma sum lam_i (z^i - z^-i).
Proof. |mu_i| <= mu_0 = 1. The sequence mu_i is periodic, so there is a least i_0 >= 1 with mu_(i_0) = c = +-1. Then sum m_zeta (1 - c zeta^-i_0) = 0 with positive masses forces zeta^(i_0) = c on the support, and mu_i = 0 for 0 < i < i_0 forces the measure to be uniform on the i_0 solutions of zeta^(i_0) = c. The support is the root set of C, so C = z^N - c, i_0 = N, m_zeta = 1/N = |P(zeta)|/N. Then H_m = (c + z^N)/(c - z^N) and P = U(1 + L + H_m)/2 = sigma z^k [(z^N - c) L/2 - c]; put A = sigma z^k L/2. The converse is Theorem 1 (masses 1/N > 0) read backwards. QED
Remark. For C = z^N - c, AM-GM gives m_0 = (1/N) sum |P(zeta)| >= |Res(P, C)|^(1/N) >= 1, so m_0 = 1 iff |P(zeta)| = 1 for all zeta.

## 3. Boyd's inequality for the five-term family, all degrees  [P + verified constants]

Theorem 3. Let N, k >= 1, c, c' in {+1, -1} and
  P = (z^N - c)(z^(2k) - 1) - c' z^k = z^(N+2k) - z^N - c z^(2k) - c' z^k + c,   d = N + 2k.
Then P has exactly k roots in |z| < 1, none on the circle, and house(P)^d >= theta^(3/2). Equality holds iff N = k and c' = -1, i.e. P = z^(3k) - c z^(2k) + c (Boyd's family and its image under z -> -z). In all other cases the inequality is strict.
(For N > k these polynomials lie in the wedge 2 <= k < d/3 when k >= 2.)

Proof.
Step 0 (count). This is Theorem 2'' with A = z^(2k) - 1 (sigma = 1, L = 2(z^k - z^-k)), so k roots inside, N + k outside. Hence M(P) <= H^(N+k) and
  G = H^d >= M(P)^((N+2k)/(N+k)).                                                   (3.1)
Step 1 (reductions). If g = gcd(N,k) > 1 then P = P_(N/g, k/g)(z^g) and G is unchanged; assume gcd(N,k) = 1. (-1)^d P(-z) = (z^N - (-1)^N c)(z^(2k) - 1) - (-1)^(N+k) c' z^k is again in the family. So it suffices to treat
 Case (i): c' = +1 (any c, any coprime N, k), which also covers c' = -1 with N + k odd;
 Case (ii): c' = -1, N and k both odd, c = +1:  P = (z^N - 1)(z^(2k) - 1) + z^k.
Step 2, Case (i): a real root. P(1) = -1 < 0 and P(x) -> +infinity, so P has a real root x_0 > 1. For 1 <= x <= B^(1/d), with x = e^(s/d), 0 <= s <= b, t = k/d in (0, 1/2):
  (x^N - c)(x^k - x^-k) <= (e^(s(1-2t)) + 1) 2 sinh(st) <= (e^(b(1-2t)) + 1) 2 sinh(bt) =: Y(t).
Y is increasing on [0, 1/2] (Y'/(2b) = (e^y + 1) cosh(bt) - 2 e^y sinh(bt) > 0 because tanh(bt) <= tanh(b/2) < 1/2 <= (e^y+1)/(2e^y)), so Y(t) <= Y(1/2) = 4 sinh(b/2) = 0.849866 < 1. Hence P(x) = x^k [(x^N - c)(x^k - x^-k) - 1] < 0 on [1, B^(1/d)], so x_0^d > B. Strict.
Step 3, Case (ii): Mahler measure with a resonance estimate. Put E = z^(2k) - z^k - 1 and q(v) = (v^2 - 1)/(v^2 - v - 1). Then P = z^N (z^(2k) - 1) - E = -E (1 - z^N q(z^k)). On |v| = 1, |q|^2 = 4 sin^2/(1 + 4 sin^2) <= 4/5, and M(E) = M(v^2 - v - 1) = phi. So
  log M(P) = log phi + mean_T log|1 - z^N q(z^k)| = log phi - Re sum_{m>=1} (1/m) mean_T [z^(Nm) q(z^k)^m].
q is analytic in the annulus 1/phi < |v| < phi; write q^m = sum_i q_(m,i) v^i there. The mean of z^(Nm) q(z^k)^m over the circle is q_(m,i) with k i = -N m, which exists only if k | m (gcd(N,k) = 1); for m = k m' it is q_(km', -Nm'), and Cauchy's estimate on |v| = rho, 1/phi < rho <= 1, gives |q_(km',-Nm')| <= (rho^N mu(rho)^k)^m', mu(rho) := max_{|v|=rho} |q|. Summing,
  log M(P) >= log phi + (1/k) log(1 - rho^N mu(rho)^k)   whenever rho^N mu(rho)^k < 1.           (3.2)
By (3.1) it is enough that the right side of (3.2) is >= b (N+k)/(N+2k) (and this is < b).
 Verified constants [N, `thm3_check.py`, 2e6-point grids]: mu(1) = 2/sqrt5 = 0.894427, mu(0.9) = 0.899642, mu(0.85) = 0.907945, mu(0.8) = 0.926521; log phi = 0.481212.
 - k >= 9, every N, rho = 1: log phi + (1/k) log(1 - (2/sqrt5)^k) is increasing in k and equals 0.430515 > b = 0.421799 at k = 9.
 - k = 1, 3, 5, 7 and N >= 27, 15, 8, 4 respectively, rho = 0.9: the right side of (3.2) is increasing in N and >= b at the threshold.
 - the finitely many remaining coprime odd pairs: (3.2) with the best rho in {1, 0.9, 0.85, 0.8} beats b(N+k)/(N+2k), with margin >= 0.0089 in the logarithm, except for the six pairs (N,k) = (1,1), (3,1), (5,1), (7,1), (9,1), (1,3).
 - those six polynomials, by 40-digit root finding [N]: G = 1.5247025799 (= B, the pair (1,1): z^3 - z^2 + 1), 1.7753233670, 2.0745607131, 2.3962324621, 2.8654327185, 1.8617083867.
 In every covered case the inequality in (3.1)-(3.2) is strict. QED

Independent numerical check [N]: all 4,416 members with gcd(N,k) = 1, d <= 90: k roots inside every time; the only members with G <= B + 1e-9 are the two with N = k = 1, c' = -1. Smallest values: 1.52470 (N=k=1), 1.77532 (N=3,k=1), 1.79191 (N=1,k=2), 1.86171 (N=1,k=3), 2.07456 (N=5,k=1), 2.16641 (N=3,k=2, the smallest primitive wedge member of the family).

Proposition 4 (sharp depth of the inside roots; a second, uniform route). For the family of Theorem 3 (no coprimality needed) every inside root alpha satisfies |alpha|^k <= u*, where u* = u*(N/k) is the largest root in (0,1) of (1 + u^(N/k))(1 - u^2) = u. Hence M(P) >= 1/u*(N/k).
Proof. Here H_m = (c + z^N)/(c - z^N), beta = (H_m - 1)/(H_m + 1) = c z^N, and P = U (2 + L - L beta)/(2(1 - beta)). At an inside root, beta(alpha) = 1 + 2/L(alpha) = 1 - 1/s with s := 1/u - u, u := alpha^k (replace u by -u if sigma = -1). So w := 1 - 1/s has |w| = |alpha|^N = |u|^(N/k) =: r, i.e. s = 1/(1-w) lies in the closed disc with diameter [1/(1+r), 1/(1-r)]. Write s = 2 sinh(xi); then u = e^(-xi) and |u| = exp(-Re xi). The level sets of Re arcsinh(s/2) in Re s > 0 are arcs of the ellipses with semi-axes 2 sinh x (real) and 2 cosh x (imaginary); the ellipse through s_0 = 1/(1+r) lies in Re s <= s_0 and the disc lies in Re s >= s_0, so Re xi is minimal over the disc at s_0, where w = -r and u/(1 - u^2) = 1 + r. Thus |u| <= u_max with u_max/(1 - u_max^2) = 1 + |u|^(N/k), which gives |u| <= (1 + |u|^(N/k))(1 - |u|^2), i.e. |u| <= u*. QED
Numbers [N]: 1/u* = 1.28116 (N/k = 0.01), 1.30132 (0.5), 1.32472 = theta (1), 1.35110 (1.5), 1.38028 (2), 1.44327 (3), 1.54522 (5), 1.61198 (10), -> phi. Compared with what (3.1) needs, B^((N+k)/(N+2k)): Proposition 4 alone proves Boyd for N/k <= 1 and N/k >= 1.6, and misses 1 < N/k < 1.6 by at most 0.0012 in the logarithm (there the outside roots are not all of the same modulus and (3.1) is lossy; Theorem 3 closes this window by the resonance estimate). This is the frequency-separated cow of BOYD-WEDGE 4(c) made exact: "M - 1/M >= 1" is the limit N/k -> infinity, and u* measures the resonance.

Proposition 5 (Mahler identity for the whole class). Let P be in the class, beta := (H_m - 1)/(H_m + 1) (a Blaschke product of degree N, beta(0) = (m_0 - 1)/(m_0 + 1)), q := L/(2 + L), L = i l(phi) on the circle, M_L := exp(mean (1/2) log(1 + l^2/4)) = M(A_L + z^k), A_L := sigma z^k L/2 (a monic integer polynomial; M_L >= sqrt 2 by convexity of log(1 + e^x)). Then
  log M(P) = log M_L + log((m_0 + 1)/2) + mean_T log|1 - beta q|,   |beta q| <= kappa := max|l| / sqrt(4 + max|l|^2) < 1.
Proof. 1 + Psi = (2 + L - L beta)/(1 - beta); |P| = |C| |2 + L| |1 - beta q| / (2 |1 - beta|) on the circle; M(C) = 1; 1 - beta has positive real part in the disc, so mean log|1 - beta| = log(1 - beta(0)) = log(2/(m_0+1)); mean log|2 + L| = log 2 + log M_L. QED
Consequence: M_L (m_0+1)(1-kappa)/2 <= M(P) <= M_L (m_0+1)(1+kappa)/2. For pure L (l = 4 sin k phi): M_L = phi, kappa = 2/sqrt5, M(P) >= 0.0854 (m_0 + 1); so pure-L members with m_0 >= 17 satisfy G >= M >= B. The gain log((m_0+1)/2) is real but is cancelled, in the expansion of the last mean, by the terms beta(0)^m; what survives is the size of beta at the k zeros of 2 + L in the disc ("resonance").

## 4. Defect >= 1: what extends and what breaks

Extends [P]:
- Theorem 1 as stated: if W = (P - eps P*)/z^j has only simple roots, all on the circle, then k = j + (number of negative masses). So "defect e" = "e negative masses", for every e, and the count needs no arithmetic.
- Theorem 2 (integrality): if moreover |c_j| = 1 (W squarefree cyclotomic), the masses form a SIGNED measure on roots of unity with integer moments, m_0 odd, l_i even.
- Proposition 5's algebra (P = U (2 + L - L beta)/(2(1 - beta))) with beta = (H_m - 1)/(H_m + 1) now a quotient of Blaschke products with e poles in the disc (generalised Schur class, e negative squares in the sense of Krein-Langer).
Breaks:
- Positivity. H_m is no longer Herglotz, |beta| <= 1 fails near its e poles, so Proposition 4 (Schwarz-type bound) and the lower bound in Proposition 5 are lost.
- The Kronecker-type classification (Theorem 2''): |mu_i| <= mu_0 fails for signed measures. Example [N]: x^8 + x^7 + x^4 - x^2 + 1 (k = 2, j = 1, G = 1.79173, the smallest primitive wedge polynomial known before tonight) has mass measure Unif(z^5 = 1) + Unif(z^2 = 1) - delta_1, moments mu_i = [5|i] + [2|i] - 1, m_0 = 1. Inclusion-exclusion combinations of uniform measures appear; not all examples are of this form (d = 11, k = 3, j = 1, G = 1.84242 has mu of period 12: mu_i = [6|i] - [i = +-1 mod 12]).
- Simple roots. In 38 of the 156 exhaustive wedge polynomials W has repeated cyclotomic factors (multiplicity up to 6, e.g. the new wedge minimum of W1's data, d = 16, k = 5, j = 4, G = 1.75488, W = Phi_1 Phi_2^5 Phi_4 or its mirror). Then Psi has higher-order poles and Theorem 1 needs principal parts instead of masses. Not done.
- |c_j| >= 2 or W with roots off the circle: 1/W is not in Z[[z]], no integrality. This never happens in the exhaustive data with G <= 2.1 (D1), which suggests proving: "G small forces W cyclotomic". Jensen gives only M(W) = M(P) exp(mean log|P/P* - eps|) <= 2 M(P); no proof found.

## 5. Computations  [N]

5.1 Box enumeration of the class in the wedge (free coefficients a_i, i < d/2, in {-1,0,1}; all C; all signs; `enum_small.py`). Members = exactly k roots inside, none on the circle.

| d | k | members in box | min G | min-G polynomial is primitive? |
|---|---|---|---|---|
| 7 | 2 | 30 | 2.16641 | yes (five-term, N=3) |
| 8 | 2 | 34 | 2.22074 | no (x^4+x-1 at x^2) |
| 9 | 2 | 64 | 2.49135 | yes |
| 10 | 2 / 3 | 92 / 114 | 1.77532 / 3.48972 | no / yes |
| 11 | 2 / 3 | 126 / 226 | 2.67867 / 2.07581 | yes / yes |
| 12 | 2 / 3 | 190 / 226 | 2.31082 / 2.22074 | yes / no |
| 13 | 2 / 3 / 4 | 206 / 626 / 800 | 2.51647 / 2.24360 / 3.02089 | yes / yes / yes |
| 14 | 2 / 3 / 4 | 254 / 548 / 1174 | 2.00552 / 3.21789 / 2.16641 | no / yes / no |
| 15 | 2 / 3 / 4 | 192 / 992 / 1722 | 3.88871 / 1.77532 / 3.61524 | yes / no / yes |
| 16 | 2 / 3 / 4 / 5 | (G<3 only) 4 / 0 / 20 / 0 | 2.36071 / - / 2.22074 / - | yes / - / no / - |

All 120 members with G < 3 (d <= 15) satisfy Theorems 1, 2 exactly; m_0 = 1 for 26, m_0 = 3 for 94.

5.2 The m_0 = 1 subclass up to d = 60 (`m0one.py`): k = 1..5, all N <= 60 - 2k, lam in boxes (|lam_i| <= 3, 2, 1, 1 for k = 2, 3, 4, 5), all signs: every member has exactly k inside roots; 1,784 members have G < 6. Minimum overall: B (Boyd, N = k). Wedge minimum: 1.77532 (compositions of the quintic). Smallest primitive wedge members: 2.07581 (d=11, k=3, A = (z^2-1)(z^4+1)), 2.16641 (d=7, k=2), 2.20167 (d=17, k=5), 2.60600 (d=19, k=3). The small ones all have A a product of cyclotomic polynomials. For fixed A and N -> infinity, G grows without bound (the root of P next to z = 1 sits at distance about log N / N from the circle; heuristic, consistent with the table: five-term k = 2: 2.17, 2.87, 3.29, 3.61 at d = 7, 9, 11, 13).

5.3 W3's sparse data (`wedge_code/frontier.json`): 568 wedge rows, 234 in the class (m_0 = 1: 50, m_0 = 3: 184; pure L: 194; five-term family: 42). Minimum in the class 1.77532.

5.4 W1's exhaustive survivor lists (`search/runs/d*_B2.1_u1/survivors.txt`, d = 3..26, read 12 Dec about 05:10 EET by the system clock; closed under x -> -x; these are W1's uncertified float survivors, a superset of {G <= 2.1}). Restricting to G <= 2.1, units, no root on the circle, non-reciprocal, 2 <= k < d/3:

| | all | primitive |
|---|---|---|
| wedge polynomials | 156 | 92 |
| in the class (defect 0) | 44 (28%) | 2 (2%) |
| defect 1 / 2 / 3 / 4 / 5 / 6 / 7 | 18 / 26 / 28 / 20 / 12 / 6 / 2 | 18 / 20 / 22 / 12 / 12 / 4 / 2 |
| \|c_j\| = 1 and W a product of cyclotomic polynomials | 156 | 92 |
| W squarefree | 118 | |
| in the five-term family | 12 | 0 |

The 42 non-primitive class members are Q(x^g) with primitive core of (degree, k) = (5,1): 24, (7,1): 12, (9,1): 2, (11,1): 2, (11,3): 2. The only primitive class members are the two mirror images at d = 11, k = 3 (G = 2.07581, m_0 = 1).
Per degree, min G over the wedge / over the class: d=8: 1.7917 / -, 10: 1.7753 / 1.7753, 11: 1.8424 / 2.0758, 13: 1.8391 / -, 14: 1.9933 / 2.0055, 15: 1.7753 / 1.7753, 16: 1.7549 / -, 18: 1.9913 / 2.0490, 19: 1.9729 / none, 20: 1.7753 / 1.7753, 21: 2.0055 / 2.0055, 22: 1.8424 / 2.0758, 23: 1.9349 / none, 24: 1.7917 / -, 25: 1.7753 / 1.7753, 26: 1.9744 / - ("-" = no class member with G <= 2.1).
Note for W1/W3: the exhaustive wedge minimum in this range is 1.75488 at d = 16, k = 5 (coefficients ascending 1,4,6,4,1,0,0,0,-1,-4,-6,-4,0,4,6,4,1 and its mirror), below the 1.7753 of BOYD-WEDGE R8 / Conjecture W. I did not check whether it is irreducible; it has no root on the circle and is not in the class (defect 1).

Infimum pattern. In every data set the class minimum inside the wedge is 1.77532, attained only at d = 5m (the reversed Pisot quintic at x^m); all other class members found have G >= 2.0055. Nothing in the class approaches B inside the wedge; B is attained only on the edge k = d/3.

## 6. How much of the wedge this covers, honestly

- Theorem 3 is a theorem for all d, but for a thin family: 12 of the 156 exhaustive wedge polynomials with G <= 2.1, d <= 26, all of them compositions of k = 1 polynomials (already covered by STATE's Theorem 2, which rests on a second-hand Pisot list; Theorem 3 does not use that list).
- The class j = k, |c_k| = 1 is 28% of that exhaustive set but only 2% of its primitive part. Almost every class member of small G in the wedge is Q(x^g) with k(Q) = 1.
- Boyd for the whole class is NOT proved. What is missing: (1) a classification of the mass measures for m_0 = 3, 5, ..., 15 (for pure L, m_0 >= 17 is done by Proposition 5); (2) for m_0 = 1 with general A, a resonance bound uniform in A (Theorem 3's proof uses that q is a function of z^k); (3) non-pure L.
- A general wedge polynomial cannot be reduced to the class by the available equivalences: x -> -x and x -> x^m preserve the defect ratio (k - j)/d, and reversal leaves the wedge. No reduction was found, and the data (defects up to 7 at d <= 26) say none should be expected. The right generalisation is section 4: signed mass measures (and higher-order poles), where W is still cyclotomic in all known small-G cases.

## 7. Dead ends

1. "Enumerate the class as a small explicit family": false premise; for each C the class is infinite (Theorem 2'). Exhaustive enumeration under a bound on G is the same job as W1's tree search.
2. The arc law of R2(c) as a source of inequalities: it is equivalent to U = sigma z^k C (Corollary (d)); used alone it gives nothing on H.
3. Schur-parameter comparison of g and eps h (they share gamma_0..gamma_(k-1); the k-th coefficients differ by 1/M): gives 2M^2 - M - 2 > 0, M > 1.2808 only. The same number comes out of Proposition 4 at N/k -> 0. Dead as a route to Boyd.
4. AM-GM on the masses: N |Res(P,C)|^(1/N) <= sum |P(zeta)| = N m_0 for C = z^N - c. True, but only says m_0 >= 1.
5. Convexity bound M(P) >= sqrt(M(S)^2 + 1)/2 >= sqrt5/2 (BOYD-WEDGE dead end 7 again): S and C are maximally anti-correlated on the circle (|C|/|S| = |tan(theta/2)|), convexity loses everything.
6. Real-root criterion for the general class (if eps = +1 and sigma = +1 there is a real root x_0 > 1, and x_0^d > B when 1 + sum |l_i| 2 sinh(i b/d) < m_1 coth(b/(2d))): correct [P] but it applied to 0 of the 234 class members in W3's data (irreducible small-G polynomials rarely have a real root outside the circle). Kept only inside Theorem 3, case (i).
7. Proposition 5 as a proof for m_0 >= 3: the factor (m_0+1)/2 is cancelled by the beta(0)^m terms; the crude bound needs m_0 >= 17.
8. Proposition 4 for m_0 >= 3: Schwarz-Pick gives only |beta(alpha)| <= (beta_0 + |alpha|)/(1 + beta_0 |alpha|), close to 1, so only M >= 1.2808.
9. Proposition 4 as the sole proof of Theorem 3: fails for 1 < N/k < 1.6 (by 0.0012), because G >= M^(d/n) is lossy there.

## 8. Best next steps

1. (Most promising.) Prove D1: for a wedge polynomial with G below some explicit bound (2 would do), W is a product of cyclotomic polynomials and |c_j| = 1. Then every small-G wedge polynomial is "L + signed integer-moment measure on roots of unity (+ higher-order poles)", a finite-parameter object.
2. Classify signed measures on roots of unity with integer moments, m_0 = 1 and e negative atoms (all 160 squarefree defect >= 1 polynomials in W1's survivor lists, 74 of them with G <= 2.1, have m_0 = 1). The examples are inclusion-exclusion sums of uniform measures; each type gives an explicit multi-term family generalising the five-term family, to which the resonance estimate (3.2) should apply.
3. Inside the class: classify positive integer-moment measures with m_0 = 3 (the other 184 of W3's 234), then run the proof of Theorem 3 on the resulting families.
4. Extend Theorem 3 to P = (z^N - c) A - c' z^k with A any product of cyclotomic polynomials (lam bounded): needs the Laurent coefficients of (A/E)^m at index -Nm, E = cA + c' z^k; poles of A/E are the k inside roots of E, so the resonance is governed by max |e_i|^N.
5. For the referee: recheck Theorem 1's turn count, Theorem 2's parity step, the Cauchy estimate behind (3.2) and the monotonicity claims in Step 3; rerun `thm3_check.py`.
