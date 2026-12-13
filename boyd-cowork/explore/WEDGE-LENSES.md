Status: EIGHTH REPORT (12 Dec 2026, one AI session, Fable 5.2; nothing refereed, nothing read by a human). Boyd's guess is NOT proved. NEW (section 11): a LINEAR RANGE, proved on paper: Theorem L, Boyd's guess holds whenever the first asymmetric index j <= d/58, in particular for every k <= d/58 (borders k = 3: 172, 5: 286, 10: 571, 100: 5704). Sharpened in 11.5 (Theorem L2, tail of the energy): j <= d/47 for every k <= d/3, and every k <= d/38 (borders k = 3: 112, 5: 187, 10: 372, 100: 3720). Three inputs: Theorem H* (section 10: Newton's identity for Psi plus Parseval), the energy identity sum sigma_K^2/K <= 2 d log M (from |Res(P,P*)| >= 1; WEDGE-SCHUR's, re-derived in 11.1), and the new Lemma D: every outside root has height <= c/d (house), so the outside height measure has bounded density and its Fourier coefficients up to j have l^2 norm <= about 0.21, independent of j. The clustering statement about the inside roots (10.4) is not needed. Open: d/58 < j < d/3 (contains the low-degree problem by stretch invariance; needs exact tools, see 11.4). Earlier passes: sections 2-10 (Psi, Theorems G1, G4, U, R, H, H*, U2, U3). Fifth pass (section 12, joint step with WEDGE-SCHUR): Theorem WH (their B-type exact head with my l^2 remainder), Theorem L3 (j <= d/23.8 when c_j s_(-j) <= 0), Lemma Z2 (second-order remainder, constant 0.578 e^(j w_max)); and a negative finding: no inequality at the single index j passes about k = d/25, even with the conjectured second-order bound (S2*), because |s_j| near 0.155 d makes Psi_j small. The strip needs coefficients beyond j (a tree at the house radius). Sixth pass (section 13): the tree at the house radius is NEGATIVE as a j-free tool (about 5d children per node: the symmetric part of each coefficient pair has weight 2nc/d and absorbs the integer part); the strip d/18 < j, k < 0.289 d reduces to joint caps for (Tr beta, Tr beta^2)/d, beta = alpha^j. Seventh pass (section 14): branch (A) of WEDGE-SCHUR (s_j = c_j j) is NOT killed above tau = 0.1 by a proof. New: Theorem D0 (head-free: if c_j s_(-j) <= 0 and no inside root is deeper than c(1 - tau)/j then Boyd, every tau <= 1/3; certifies all 83 wedge polynomials of the data); the true second-order constant is about 0.17 against H2's 1.52 (expansion proved to second order, global value numerical), which would kill (A) up to tau = 0.245; the obstruction is one deep inside root. Eighth pass (section 15): the depth statement is NOT proved; pointwise it fails for some units with G = 1.97 (none found with G < B), the averaged form Exc <= 0 never failed for tau <= 1/3 below G = 7.4. Proved: Theorem D1 (branch (A) dead unless an inside root is deeper than Y1(tau)/j, Y1 = 0.87, 0.68, 0.56 at tau = 0.1, 0.2, 0.25), the proximity lemma (|h(b)| <= 2|b|^j: a deep inside root needs a cluster of outside roots), depth O(1/sqrt(j)) unconditionally.

Labels: [P] proved on paper here; [N] numbers only (script named); [S] sounds good, not tested; [DEAD] with reason. Scripts: `explore/lenses_code/` (Python 3.12, numpy/scipy/sympy; each runs in under 3 minutes on one core).

Notation (Cowork's): P monic in Z[x], degree d, roots a_i, eps = P(0) = +-1, P*(x) = x^d P(1/x), house R, G = R^d, c = log G, k roots inside the unit circle, theta^3 = theta + 1, B = theta^(3/2), phi^2 = phi + 1. Integers s_m = sum a_i^m, s_(-m) = sum a_i^(-m). f = eps P/P* = 1 + c_j w^j + ... in Z[[w]], j = first asymmetric index (j <= min(k, d-k), index lemma). P = sum p_n x^n.

---------------------------------------------------------------------------------------------------

## 0. What is new, in one screen

1. [P] Psi(z) := eps P(Rz) / P*(z/R). Then eps Psi / G is a finite Blaschke product (zeros a_i/R). Hence
   - |Psi(z)| <= G on the unit disc, Psi(0) = 1;
   - sum_{n>=1} Psi_n^2 = G^2 - 1 (Parseval, exact);
   - |Psi_n| <= G - 1/G for every n >= 1 (Schur);
   - Psi = exp( sum_m (s_m R^(-m) - s_(-m) R^m) z^m / m ), and Psi -> f coefficientwise as R -> 1.
   Boyd's guess <=> G - 1/G >= theta^(-1/2) <=> sum_{n>=1} Psi_n^2 >= theta. (Because (B - 1/B)^2 = 1/theta and B^2 - 1 = theta.)
   At x^3 + x^2 - 1 (and all stretches): Psi_j = G - 1/G = theta^(-1/2) exactly. Every inequality below is an equality there.
2. [P] Theorem G1 (gap heads). Let i >= 1 be the least index with (p_i, p_(d-i)) != (0, 0), a = eps p_i, b = p_(d-i). Then |a R^i - b R^(-i)| <= G - 1/G. If exactly one of a, b is zero, or ab < 0, or ab > 0 with |a| > |b|, then G >= theta^(3/2) (P irreducible, non-cyclotomic). Equality only in Boyd's family.
3. [P] Theorem G4 (heads cost at most their l^1 size). G - 1/G >= |c_j| R^j - (e^Lam - 1), Lam = sum_{m=1}^{j} ((R^m - R^(-m))/m) |s_m|.
4. [P] Lemma E (from |disc P| >= 1 only). sum_{m>=1} r^m |s_m|^2 / m <= d log d + (c+1) d for r = e^(-2(c+1)/d).
5. [P] Theorem U. If P is a non-reciprocal irreducible unit with k roots inside and d >= 24 k(k+1)(log d + 1.5), then R^d >= theta^(3/2). (k can be replaced by j.)
6. [P] Theorem R (flat rigidity). Irreducible P with m roots of maximal modulus, r of them real, and at least one root of smaller modulus: m <= (2d - r)/3. Corollary: in the wedge the outside roots never all have the same modulus.
8. [P] (sections 10, 11) Theorem H*: |X| <= (G - 1/G) + sqrt(1 - G^-2) E. Lemma D: the outside height measure has bounded density. Theorem L: Boyd's guess for j <= d/58, hence for k <= d/58. THE FIRST LINEAR RANGE.
7. [N] On the search data (all 347 non-reciprocal units with G <= 2.1, d <= 33, outside Boyd's family) the single inequality at index j refutes G < B with margin >= 0.055; margin 0 exactly on Boyd's family.

---------------------------------------------------------------------------------------------------

## 1. The fifteen ideas, triaged

| # | Lens | Idea (what would be true, why it might crack the wedge) | Label |
|---|---|---|---|
| 1 | dynamics / advice 1 | Schur function at the HOUSE radius: P(Rz)/(z^d P(R/z)) has all zeros in the disc, no poles; f = eps P/P* (radius 1) has both. Twisting f by R^(+-n) gives a bounded function with value 1 at 0. Tight at Boyd by construction. | [P], sections 2-4 |
| 2 | geometry of numbers / Galois | Flat rigidity: equal moduli a conj(a) = R^2 are algebraic relations; a Galois map moves them to pairs of smaller product. | [P], section 5 |
| 3 | advice 5 (descent) | Schur-Cohn descent at radius R: all roots of P(x) - eps G^(-2) x^d P(R^2/x) lie in the disc of radius R; this is the R-deformation of W = (P - eps P*)/z^j. The Schur parameters gamma_0 = eps/G, gamma_1, ... are the monotone quantities. | [P] fact; [N] depth data (section 4.4) |
| 4 | electrostatics | Head = low power sums; the cost of a head is its l^1 size, and |disc| >= 1 bounds its l^2 size. | [P], section 4 |
| 5 | capacity (the owner's question) | Hedgehog with k short spikes, Theorem J at each spike's own length. | [DEAD, N]: gives c >= 0.2115 (t = 0), 0.2374 (t = 0.2), 0.2603 (t = 1/3); Boyd needs 0.4218. `jcow.py` |
| 6 | capacity | Pritsker-style short cuts joining a^2 to 1/conj(a)^2 for the integer series sqrt(f_2 f_4), f_m = eps P_m/P_m* (integer by Dimitrov's congruence). | [DEAD, P]: it is Pritsker's theorem for P P* (degree 2d), c >= (1/4) log(1 + sqrt 2) = 0.2203. Capacity methods lose a factor 2 off the circle. |
| 7 | dynamics | Periodic-point counts N_n = prod |a_i^n - 1|; quantisation: Res(P, Phi_p) is 1 or >= p (it is congruent to P(1)^(p-1) mod p). Checkpoints are "tight or expensive", not merely >= 1. | [P] fact (standard); use [S]: branch-and-bound on top of the Theorem F certificates |
| 8 | electrostatics | Exterior powers: prod over m-subsets of (1 - zeta a_S) are non-zero integers (det(1 - zeta Lambda^m A)); a four-point integer Delta_4 = prod (a_i a_j - a_k a_l) over disjoint pairs. | [S -> weak]: paper analysis says integrality of low power sums makes these positive at order d^2 log d; binding only at exact resonance |
| 9 | spherical cow | Sparse limit: P = sum c_j x^(n_j), x = e^(w/d), is an exponential polynomial; generic frequencies give G -> >= 2 (amoeba of a hyperplane), resonance reduces to lower degree. | [S]; the sharp sparse statement is Theorem G1 |
| 10 | spherical cow | Macroscopic families x^m + B(x): c -> log max|B|, k/d -> measure{|B| < 1}/2pi. Trade-off (T) becomes: average of log|B| over {|B| > 1} is >= (3/2) log theta for integer B. | [S] (trade-off route; left to the sibling session) |
| 11 | geometry of numbers | Log-unit lattice and regulator bounds (Zimmert, Friedman). | [DEAD]: one short unit does not bound the regulator; any such bound is Lehmer-strength |
| 12 | geometry / Perron | R^2 = a conj(a) is a weak Perron unit; in the flat case its degree drops to d(d-1)/(d-k). | [DEAD]: Lind-Boyd for R^2 gives G >= 2^((1-t)/2), wrong direction |
| 13 | topology | Intermediate radius r in (1, R): the function at radius r has as many poles as roots beyond r (generalised Schur class). Wall-crossing cost = one pole per root crossed. Would bring in the second-largest modulus. | [S] |
| 14 | dynamics | Scale-free section: F(w) = sum f_(dn) w^n is an integer series of growth exactly G; Witt exponents: P*(w) = prod (1 - w^n)^(g_n), g_n in Z (necklace congruences), f = prod (1 - w^n)^(-gam_n), gam_n = 0 for n < j. | [P] facts; no bound extracted [S] |
| 15 | electrostatics | Positivity of -log|Phi| (superharmonic, mean c at 0) gives Fourier bounds on the unit circle. | [DEAD, P]: reduces to the termwise trivial bound 2m log(G/M) |

Tightness at Boyd's family (owner's rule): ideas 1, 3, 4 are equalities there (section 2.3); idea 2 is an equality (m = 2d/3); ideas 5, 6 are strict by a factor about 2 in c (dead for that reason).

---------------------------------------------------------------------------------------------------

## 2. The house-radius Schur function [P]

### 2.1 Definitions and the four facts
Let P be monic in Z[x] with P(0) = eps = +-1 (irreducibility is not needed in this subsection), R = house, G = R^d. Put
  N(z) = P(Rz),  D(z) = z^d P(R/z),  Phi = N/D,  Psi(z) = eps G Phi(z) = eps P(Rz) / P*(z/R).
(D(z) = R^d P*(z/R), so the two forms agree; Psi(0) = eps P(0) = 1.)

Fact 1. Phi(z) = prod_i (z - u_i)/(1 - u_i z), u_i = a_i/R, |u_i| <= 1 (roots are closed under conjugation). So Phi is a finite Blaschke product (factors with |u_i| = 1 are unimodular constants), Phi(0) = eps/G, |Phi| <= 1 on the disc, |Phi| = 1 on the circle.
Fact 2 (Parseval). sum_{n>=0} Psi_n^2 = G^2, i.e. sum_{n>=1} Psi_n^2 = G^2 - 1.
Fact 3 (Schur). |Psi_n| <= G - 1/G for every n >= 1.
  Proof. Multiplication by Phi is an isometry of H^2. With u = 1 + alpha z^n: (Phi u)_0 = Phi_0, (Phi u)_n = Phi_n + alpha Phi_0, so Phi_0^2 + (Phi_n + alpha Phi_0)^2 <= 1 + alpha^2 for all real alpha; the best alpha gives |Phi_n| <= 1 - Phi_0^2. Multiply by G. QED
Fact 4 (twisted trace formula). log Psi = sum_i [log(1 - Rz/a_i) - log(1 - a_i z/R)] = sum_{m>=1} (z^m/m) D_m(R), D_m(R) := s_m R^(-m) - s_(-m) R^m. Equivalently
  Psi(z) = f(Rz) * P*(Rz)/P*(z/R) = f(z/R) * P(Rz)/P(z/R).
Since s_m = s_(-m) for m < j and s_j - s_(-j) = j c_j (Cowork R3 with my sign of c_j):
  D_m(R) = -s_m (R^m - R^(-m)) for m < j,   D_j(R) = j c_j R^j - s_j (R^j - R^(-j)).

### 2.2 Reformulations of Boyd's guess
(B - 1/B)^2 = theta^3 + theta^(-3) - 2 = theta^2/(theta + 1) = 1/theta, and B^2 - 1 = theta. So for a unit P:
  R^d >= theta^(3/2)  <=>  G - 1/G >= theta^(-1/2) (0.868837)  <=>  sum_{n>=1} Psi_n^2 >= theta.
So Boyd's guess for units is: "some Taylor coefficient of Psi has absolute value >= theta^(-1/2)" would suffice, and "the l^2 mass of Psi - 1 is at least theta" is equivalent.

### 2.3 Tightness
For Q = x^3 + x^2 - 1: the two outside roots have modulus R, so Phi is a Blaschke factor of degree 1, Psi(z) = (1 - Gz)/(1 - z/G) up to sign of z, Psi_n = -(G^2 - 1) G^(-n), Psi_1 = G - 1/G. For Q(x^m) the same with z^m. [N] `psi_test.py`: Parseval holds to 1e-13 on all 363 polynomials of search/small_G.csv, sup_n |Psi_n|/(G - 1/G) <= 1 always, = 1 on Boyd's family and on every flat polynomial with one inside orbit, and the supremum is attained at n = j in 94 per cent of cases.

### 2.4 The deformed W [P]
z W_R(z) := N(z) - (eps/G) D(z) = sum_{n>=1} (p_n R^n - eps p_(d-n) R^(-n)) z^n. Its roots are the solutions of Phi(z) = Phi(0), so all d - 1 roots of W_R lie in the closed unit disc; leading coefficient G - 1/G, constant term p_1 R - eps p_(d-1)/R. In the variable x = Rz: all roots of P(x) - eps G^(-2) x^d P(R^2/x) lie in |x| <= R. At R = 1 this polynomial is P - eps P* = z^j W, Cowork's W (cyclotomic on all small-G data). W_R/(G - 1/G) is the next polynomial in the Schur-Cohn descent of P(Rz); repeating gives Schur parameters gamma_1, gamma_2, ... with |gamma_n| <= 1. This is the pruning rule of the search codes, written as an exact identity.

---------------------------------------------------------------------------------------------------

## 3. Theorem G1: gap heads [P]

Theorem G1. Let P be monic in Z[x], P(0) = eps = +-1. Let i >= 1 be the least index with (p_i, p_(d-i)) != (0,0); put a = eps p_i, b = p_(d-i), and assume a != b. Then
  |a R^i - b R^(-i)| <= G - 1/G.                                                        (G1)
Consequences (tau := i/d; G_0(tau) := the root of G - 1/G = G^(-tau); G_0(0) = phi, G_0(1/3) = B, decreasing: 1.6013 (0.05), 1.5856 (0.1), 1.5573 (0.2), 1.5445 (0.25), 1.5324 (0.3)):
 (i) a = 0: G - 1/G >= |b| G^(-tau), so G >= G_0(tau); for i <= d/3 this is >= B, with equality iff i = d/3 and G = B.
 (ii) b = 0: G - 1/G >= |a| G^tau >= 1, so G >= phi.
 (iii) ab < 0: G - 1/G >= 2, so G >= 1 + sqrt 2.
 (iv) ab > 0, |a| > |b|: |a| R^i - |b| R^(-i) >= 1, so G >= phi.
If moreover P is irreducible and not cyclotomic, then in all four cases R^d >= theta^(3/2): for (i) with i > d/3 the index lemma gives k >= j = i > d/3 and Theorem A (Smyth) applies.

Proof. With A = eps P = 1 + a w^i + ..., B = P* = 1 + b w^i + ..., Psi = A(Rz)/B(z/R) = 1 + (a R^i - b R^(-i)) z^i + O(z^(i+1)). Apply Fact 3. QED

Equality in (i). Equality in Schur's bound with Psi_1 = ... = Psi_(i-1) = 0 forces the i-section h(w) = sum_n Phi_(ni) w^n to be a Moebius map; then sum |Phi_(ni)|^2 = 1 = sum |Phi_n|^2, so Phi(z) = h(z^i): d - i roots have modulus R and the other i roots are the i-th roots of one number. With i = d/3 and G = B this gives M = theta, i.e. Boyd's family (Smyth's equality case, cited).

What G1 covers. Every trinomial; every polynomial x^d +- x^(d-i) + (terms of degree strictly between i and d-i) +- 1; every polynomial x^d + (terms of degree strictly between i and d-i) +- x^i +- 1. No condition on k or on the middle coefficients. Not covered by (i)-(iv): a = b (then the head is not trivial, section 4), and ab > 0 with |b| > |a|. Of the latter, |b| >= |a| + 2 is the known class |c_j| >= 2; |b| = |a| + 1 follows from (G1) only while (|a|+1) R^(-i) - |a| R^i >= theta^(-1/2), e.g. a = 1, b = 2 needs R^i <= 1.0447 (i <= 0.1037 d at the Boyd radius). OPEN: gap heads (a, a+1) with larger i/d.

Remark (the phi-cow made rigorous). Cowork's frequency-separated cow gave G >= phi^(1/(1-t)) and noted that Boyd's family escapes by resonance. (G1) is the exact form: G - 1/G >= G^(-j/d). It is the cow's M - 1/M >= 1 with M replaced by G and with the resonance factor G^(-j/d), which equals theta^(-1/2) at j = d/3.

---------------------------------------------------------------------------------------------------

## 4. General heads [P]

"Head" := the symmetric start of P: the integers s_1, ..., s_(j-1) (equal to s_(-1), ..., s_(-(j-1))), together with s_j.

### 4.1 Theorem G4
For every unit P that is not +-P*:
  G - 1/G >= |c_j| R^j - (e^Lam - 1),   Lam := sum_{m=1}^{j} kap_m |s_m|,  kap_m := (R^m - R^(-m))/m = 2 sinh(mc/d)/m.
Proof. By Fact 4, Psi = exp( sum_{m<j} (-kap_m s_m) z^m + (c_j R^j - kap_j s_j) z^j + O(z^(j+1)) ). So Psi_j = c_j R^j + [z^j] exp(-sum_{m<=j} kap_m s_m z^m), and the last coefficient is at most [z^j] exp(sum kap_m |s_m| z^m) <= e^Lam - 1 in absolute value. Apply Fact 3 at n = j. QED
(The same with s_(-j) and R^(-j): G - 1/G >= |c_j| R^(-j) - (e^Lam' - 1). For gap heads both are (G1).)

Corollary G5. If G < B then Lam > log(2 - theta^(-1/2)) = 0.12325. Since kap_m <= 2.0066 c/d for m <= d/3: a counterexample to Boyd with j <= d/3 has sum_{m<=j} |s_m| > 0.1456 d. In particular Boyd holds when |s_m| <= sig for all m <= j and j <= 0.1456 d / sig (sig = 1: j <= 0.145 d).

### 4.2 Lemma E (energy of the power sums)
For 0 < r with r R^2 < 1:
  sum_{m>=1} (r^m/m) |s_m|^2 = - sum_{i,l} log|1 - r a_i conj(a_l)| <= sum_i log(1/(1 - r|a_i|^2)) + (d(d-1)/2) log(1/r) - log|disc P|.
Proof. The identity is the Taylor series of the logarithm, summed over all pairs. For i != l use |1 - r a conj(b)|^2 = r |a - b|^2 + (1 - r|a|^2)(1 - r|b|^2) >= r |a - b|^2, and sum_{i != l} log|a_i - a_l| = log|disc P|. QED
With r = e^(-2(c+1)/d): r R^2 = e^(-2/d) <= 1 - 1/d, so the first sum is <= d log d, the second is <= (c+1) d, and |disc P| >= 1 for irreducible P:
  sum_{m>=1} r^m |s_m|^2 / m <= d (log d + c + 1).                                              (E)
[N] `g4_check.py`: identity and bound hold on all 363 polynomials (smallest slack 6.9); Theorem G4 holds with slack >= 0 (0 on flat cases).

### 4.3 Theorem U (uniform in k)
Theorem U. Let P be monic irreducible in Z[x], a non-reciprocal unit, with first asymmetric index j (j <= k = number of roots inside the unit circle). If
  d >= 24 j(j+1)(log d + 1.5)        (in particular if d >= 24 k(k+1)(log d + 1.5)),
then R^d >= theta^(3/2).
Proof. Suppose G < B, so c < (3/2) log theta = 0.42180. Cauchy-Schwarz and (E):
  Lam <= ( sum_{m<=j} kap_m^2 m r^(-m) )^(1/2) (d(log d + c + 1))^(1/2) <= c ( 2 j(j+1) sig (log d + c + 1)/d )^(1/2),
  sig := (sinh(c tau)/(c tau))^2 e^(2(c+1) tau), tau = j/d.
The hypothesis gives tau <= 1/(24 * 2 * 7) < 0.003 for d >= 250, so sig < 1.009, and then Lam^2 < 0.3558 * 1.009 * j(j+1)(log d + 1.4218)/d <= 0.3590/24 = 0.01496, Lam < 0.1223 < 0.12325. By G4, G - 1/G >= 2 - e^Lam > theta^(-1/2), so G > B. Contradiction. QED
(For d < 250 the hypothesis fails for every j >= 1, since 48 (log d + 1.5) > 250 there.)

Borders [N, `thresholds.py`, exact condition]: k = 1: 343; k = 2: 1203; k = 3: 2621; k = 4: 4633; k = 5: 7262; k = 6: 10529; k = 8: 19042; k = 10: 30281; k = 20: 129893; k = 100: 3929208.
Comparison with the map (MERGED 1.2): k = 2: 1400 (LOCAL, certificate) and 41 (Cowork, certificate); k = 3: 5750; k = 4: 108371; k = 5: 234226; k = 6: 447135; k = 8: 1239249 (all LOCAL certificates). Theorem U has no certificate and covers every k up to about 0.2 sqrt(d/log d). It is also stronger in constant: G - 1/G >= 2 - e^Lam, so G -> at least phi along any sequence with j^2 log d/d -> 0.
The class j = 1 (c_1 = p_1 - eps p_(d-1) != 0) holds for every k once d >= 343.

### 4.4 Where the wedge stands after this [N]
- `headtest.py`, `headtest_check.py`: the exact head-killed inequality at index j, (c_j R^(-j) - e_j)^2 <= (G - 1/G)^2 + S (G^2 - 1) (e = exp(sum_{m<j} kap_m s_m z^m + kap_j s_(-j) z^j), S = sum_{0<n<j} e_n^2; proof: isometry with u = e_(<=j) + alpha z^j), evaluated for all c in [0.30, log B]: refutes G < B for all 347 polynomials of small_G.csv outside Boyd's family, margin >= 0.055; margin 0 on Boyd's family.
- `depth.py`: Schur-Cohn depth = least N with |gamma_N(R)| >= 1, maximised over R <= B^(1/d). Search data: depth = j for all 347. All height-1 units with j <= d/3, d = 6..11 (about 113,000): depth = j for 97.4 per cent, j+1 for 2.5 per cent, at most j+4 otherwise. `headscan2.py`: the irreducible ones not refuted at depth j inside the wedge all have G > 9.
- So the open part of the wedge is exactly: heads with sum_{m<=j} |s_m| > 0.1456 d (average |s_m| > 0.44 when j is near d/3), or gap heads (a, a+1). Lemma E gives |s_m| of order sqrt(m d log d); the data show |s_m| <= 5. The missing lemma is a bound for sum_{m<=j} |s_m| that is linear in d with constant below 0.1456. Cyclotomic-resultant certificates for the FULL power sums s_m (the method of Cowork's Lemma 5, applied to all roots on |z| = R instead of to the outside roots) are the natural tool; that is the meeting point with the Schur-route session.

---------------------------------------------------------------------------------------------------

## 5. Theorem R: flat rigidity [P]

Theorem R. Let P in Z[x] be irreducible of degree d, R its house, m the number of roots of modulus R, r in {0,1,2} the number of real ones among them. If P has a root of modulus < R, then m <= (2d - r)/3.
Proof. Let p = (m - r)/2 be the number of conjugate pairs {a, conj a} of maximal modulus. In the splitting field: a conj(a) = R^2 =: rho for each pair, a^2 = rho for each real maximal root. Take a maximal root a_1 and a Galois automorphism sig with sig(a_1) = b, |b| < R. Then |sig(rho)| < R^2: if a_1 is real, sig(rho) = b^2; otherwise sig(rho) = b sig(conj a_1) and every root has modulus <= R. Each pair {sig(a), sig(conj a)} has product sig(rho), so it contains a root of modulus < R; each real maximal a has sig(a)^2 = sig(rho), so |sig(a)| < R. These p + r roots are distinct. Hence d - m >= p + r = (m + r)/2. QED

Corollary R1. A non-reciprocal unit whose outside roots all have the same modulus has k >= d/3. So inside the wedge G > M^(d/(d-k)) strictly: the flat inequality is never an equality there, and Boyd's family (m = 2d/3, r = 0) is the extreme case of Theorem R.
Sharpness beyond stretches: x^6 - x^4 - 2x^3 + x^2 + x + 1 (Dubickas-Sha, arXiv 2409.08625) is irreducible with 4 non-real roots of maximal modulus 1.2106 and 2 of modulus 0.682, not of the form Q(x^m).
Literature (a subagent searched; Boyd 1994 and Ferguson 1997 were not opened, only their citations): Boyd, Acta Arith. 68 (1994) and Ferguson, Acta Arith. 78 (1997) treat the case with a REAL root of maximal modulus (then P = g(x^m)); no statement "m <= 2d/3" was found. Dubickas-Smyth (Proc. Edinburgh 2001) classify norm +-1 conjugate sets on two circles. Treat Theorem R as "probably folklore, not found stated".
No stability version: for near-flat P the differences a conj(a) - a' conj(a') are non-zero algebraic integers, but their norms run over about d^4 Galois images of which only about d^2 are small, so "norm >= 1" gives nothing. This is why idea 2 stops at the exact statement.

---------------------------------------------------------------------------------------------------

## 6. Dead ends, with the reason (do not repeat)

1. Hedgehog / Theorem J in the wedge. Adversary's best profile (outside roots at the house, inside spikes of length 1): J is satisfied from c = 0.2115 (t = 0) to 0.2603 (t = 1/3). `jcow.py`. The gain over Dimitrov comes only from spikes of length <= 1, and the wedge has at most d/3 of them.
2. Pritsker-type short cuts for a non-reciprocal P. The integer series with paired branch points is sqrt(f_2 f_4); its branch points are those of P P*. Equally spaced model: N radial slits of half-log-length delta/N have capacity (sinh(delta)/2)^(1/N), so the bound is 2d log R >= about asinh 1, c >= 0.22. A capacity argument sees 2d branch points per d log R; Smyth-type arguments see d poles. Factor 2, structural.
3. "Handle the k inside roots separately" inside a capacity argument: the inside roots only shorten spikes; the missing 0.16 in c is not there.
4. Regulator / log-unit lattice: needs Lehmer-strength input.
5. Weak Perron property of R^2 and Lambda^2: degree goes up, bound goes down.
6. Four-point integer disc(Lambda^2 P) = disc(P)^(d-2) Delta_4: for near-lattice angles its size is (d^3/4) log(d * mean cluster width) + radial terms of order c d^3; integrality of the low power sums pushes it up, not down. Binding only for exact multiplicative coincidences (stretches).
7. Positivity of -log|Phi| on the unit circle: |I_m - R^(-m) D_m(R)| <= 2m log(G/M), which is the termwise bound.
8. Power map P -> P_n (roots a^n) to remove the head (j(P_j) = 1): gives |j c_j R^j - s_j (R^j - R^(-j))| <= G^j - G^(-j), useful only for j = 2 (G^2 - G^(-2) >= 2 means G >= sqrt(1 + sqrt 2) = 1.5538 when s_2 is small) and weaker than G4 there.
9. Cyclotomic multipliers C to cancel a head (apply G1 to PC): costs the factor G^(deg C / d); only useful when deg C << d (1/3 - j/d).

---------------------------------------------------------------------------------------------------

## 7. Tight at Boyd? (owner's table)

| Tool | Value at x^(3m) + x^(2m) - 1 |
|---|---|
| |Psi_n| <= G - 1/G | equality at n = m (= j) |
| Parseval sum Psi_n^2 = G^2 - 1 | identity; equals theta |
| (G1)(i): G - 1/G >= G^(-j/d) | equality (j/d = 1/3) |
| G4 | equality (s_m = 0 for m < j; with s_(-j) = 0 in the R^(-j) form) |
| Theorem R: m <= (2d - r)/3 | equality |
| Lemma E | strict (slack about d log d); used only where j^2 log d << d |
| Theorem J profile bound | strict: 0.2603 against 0.4218 |

---------------------------------------------------------------------------------------------------

## 8. Next steps, in order

1. Referee sections 2-5 (short proofs; the constants of Theorem U are in `thresholds.py`).
2. The head lemma: bound sum_{m<=j} |s_m| <= 0.145 d. Routes: (a) cyclotomic certificates for s_m on the single circle |z| = R (subharmonic, maximum on the boundary, no inside/outside split); with these, Theorem U's borders should drop from 24 k^2 log d toward the 41 of the certificate method, and the certificates no longer depend on k; (b) Witt exponents g_n (idea 14): a large head means many non-zero g_n for n < j.
3. Depth j+1, j+2 Schur parameters in closed form, to settle the gap heads (a, a+1) and the 2.6 per cent of heads not refuted at depth j.
4. Idea 13 (intermediate radius, one pole per root beyond r) to use the second-largest modulus.
5. Literature: open Boyd 1994 and Ferguson 1997 for Theorem R; Dubickas 1997 for anything like section 2.

---------------------------------------------------------------------------------------------------

## 9. Second pass: the head lemma (12 Dec, after reading WEDGE-SCHUR.md)

Both sessions stop at the same place. WEDGE-SCHUR needs (H_s): sum_{n<=m} w_n |s_n| < 0.0704 d (3.4 per cent off at Boyd). Section 4 here needs sum_{m<=j} |s_m| <= 0.1456 d (tight at Boyd). Both are l^1 conditions on the integer power sums. The point of this section: at the house radius the l^1 condition is not needed.

### 9.1 Theorem H: the head acts at second order [P]
Write kap_m = (R^m - R^(-m))/m, l_m = kap_m s_m (1 <= m < j), X := c_j R^j - kap_j s_j = c_j R^(-j) - kap_j s_(-j), and rho(phi) := - sum_{m<j} l_m cos(m phi), rho_max := max(0, max_phi rho) <= sum_{m<j} |l_m|.

Lemma N. Let lam(z) = sum_{m=1}^{j-1} y_m z^m be a real polynomial. Then |[z^j] exp(lam)| <= (1/2) e^(rho_max) sum y_m^2, rho_max = max(0, max over the circle of Re lam).
Proof. Put F_s = exp(s lam), a_s = [z^j] F_s. From F_s = F_(s/2)^2: a_s = 2 a_(s/2) + r_s, |r_s| <= S(s/2) := sum_{0<n<j} ([z^n] F_(s/2))^2 (Cauchy-Schwarz). Iterating, a_1 = 2^p a_(2^-p) + sum_{q<p} 2^q r_(2^-q), and 2^p a_(2^-p) -> 0 because lam has no z^j term. S(s) <= mean over the circle of e^(2 s Re lam) - 1 = mean of (e^y - 1 - y), y = 2 s Re lam (Re lam has mean 0), <= (1/2) mean(y^2) e^(2 s rho_max) = s^2 e^(2 s rho_max) sum y_m^2. Sum over s = 2^(-q-1): sum_q 2^q 4^(-q-1) e^(rho_max) = 1/2. QED
[N] `thmH_check.py`: 20,000 random heads, largest ratio 0.99993 (the constant 1/2 is sharp: j = 2 gives y_1^2/2).

Theorem H. For every unit P != +-P*:   G - 1/G >= |X| - (1/2) e^(rho_max) sum_{m<j} l_m^2.
Proof. By Fact 4, Psi_j = X + [z^j] exp(-sum_{m<j} l_m z^m). Lemma N and Fact 3. QED
The size of X. With xi := s_j/(j c_j): X = c_j [(1 - xi) R^j + xi R^(-j)]. So |X| >= R^(-j) whenever 0 <= xi <= 1, |X| >= R^j when xi <= 0, and X drops below R^(-j) only when c_j s_(-j) > 0: |X| >= R^(-j) - kap_j (c_j s_(-j))^+.
[N] Theorem H holds on all 363 polynomials (64 with a non-zero head), slack 0 at Boyd's family.

Corollary H1 (bounded heads, whole wedge). Suppose |c_j| = 1, |s_m| <= sig for 1 <= m < j and c_j s_(-j) <= sig. Put C_sig := 0.85 sig + 0.12 sig^2 e^(0.283 sig). Then R^d >= theta^(3/2) whenever j <= d/3 - 2.73 C_sig. Given Cowork's R5 (k < 0.33287 d in the wedge), this is the whole wedge once d >= 5930 C_sig.
Proof. For m <= d/3 and c < 0.4218: kap_m <= 0.8464/d, so sum |l_m| <= 0.8464 sig j/d <= 0.283 sig, sum l_m^2 <= 0.7164 sig^2 j/d^2 <= 0.2388 sig^2/d. Theorem H: G - 1/G >= R^(-j) - C_sig/d. If G < B then R^(-j) > B^(-j/d) >= theta^(-1/2) + 0.3665 (1/3 - j/d), so 0.3665 (d/3 - j) < C_sig. QED
Values: C_1 = 1.01 (j <= d/3 - 2.8), C_2 = 2.55, C_3 = 5.1, C_5 = 16.6 (j <= d/3 - 46). In the search data every head has |s_m| <= 5. Compare WEDGE-SCHUR Cor. (c): the same hypothesis gave k <= d/(29 sig).

Corollary H2 (what a counterexample must look like). If G < B and |c_j| = 1 then
  (1/2) e^(rho_max) sum_{m<j} l_m^2 + kap_j (c_j s_(-j))^+ > B^(-j/d) - theta^(-1/2) >= 0.3665 (1/3 - j/d),
while Parseval (Fact 2) caps the head energy from above: sum_{0<n<j} Psi_n^2 <= theta - Psi_j^2. So away from the top edge the head energy sum l_m^2 (about (0.85/d)^2 sum_{m<j} s_m^2) must be of order 1: sum_{m<j} s_m^2 of order d^2, i.e. root-mean-square of s_m at least about d/sqrt(j) >= sqrt(3d), or one-sided sup rho_max large (a virtual pole: many s_m of one sign), or c_j s_(-j) > 0.43 (1/3 - j/d) d.

### 9.2 What the head is [P]
Depth measure. lam_i := log(R/|a_i|) >= 0 (0 for roots of maximal modulus), sum_i lam_i = log G. Exactly, for every m:
  s_m sinh(mc/d) = sum_i sinh(m lam_i) cos(m phi_i),   so   l_m = (2/m) sum_i sinh(m lam_i) cos(m phi_i),
to first order l_m = 2 nuhat(m) for the positive measure nu = sum_i lam_i delta_(phi_i) of total mass c. So -rho is the degree-(j-1) Fourier partial sum of 2 nu, and rho_max measures how negative that partial sum gets.
Split nu = nu_in + nu_out. If G < B then (Smyth) log M >= log theta, so
  mass(nu_out) = (1 - t) c - log M < 0.1406 - 0.4218 t (-> 0 at t = 1/3),   mass(nu_in) = t c + log M > 0.2812.
So near the top of the wedge the head is carried by the k inside roots: s_m is, up to an error controlled by 0.1406 - 0.4218 t, the m-th Fourier coefficient of the measure sum_in (1 + |x_b|/c) delta_(phi_b) (x_b = d log|b|, total weight <= d). Head lemma <=> the depth-weighted inside roots are equidistributed in angle up to frequency j <= k. Boyd's family: a regular k-gon with equal depths, all Fourier coefficients below k vanish. (WEDGE-TRADEOFF proves (T) when the inside roots are a regular k-gon; this says why that class is the right one.)
Equivalent factorisation: Phi = A_R h_R, A_R the Blaschke product of the k inside roots in the R-disc, h_R that of the outside roots, h_R(0) = M/R^(d-k) > e^(-(0.1406 - 0.4218 t)), so ||h_R - h_R(0)||_2^2 < 2 (0.1406 - 0.4218 t): at the house radius the outside roots are an L^2-small perturbation, and Phi is close to a Blaschke product of degree k.

### 9.3 Unconditional range from Theorem H [P, N for the numbers]
With Lemma E (4.2): sum |l_m| <= 0.6 sqrt(y), sum l_m^2 <= 0.72 y/(j+1), kap_j |s_j| <= 0.85 sqrt(y/(j+1)), y := j(j+1)(log d + 1.42)/d. Boyd follows when 0.85 sqrt(y/(j+1)) + 0.36 (y/(j+1)) e^(0.6 sqrt y) <= 0.131. For j = 20: y = 0.3 (d >= about 15,500, hand computation; Theorem U: 129,893; WEDGE-SCHUR Theorem R: 9,895). For j = 100: y = 1.5 (d >= about 86,000; WEDGE-SCHUR: 219,498). The range is still about sqrt(d/log d) because rho_max is bounded only by the l^1 norm. If rho_max were bounded by a constant, the same computation would give j <= d/(42 (log d + 1.42)), and with WEDGE-SCHUR's log-free energy identity in place of Lemma E a linear range. So:

  THE MISSING STATEMENT, in its weakest form:  rho_max = O(1), i.e. the Fourier partial sum of order j of the depth measure nu is bounded below by -C. Then Boyd holds for j <= c_0 d / log d (Lemma E) at once.
  It fails only if the roots have a "virtual pole": an angle where the smoothed depth is far below average at resolution j. A positive kernel would make this automatic (nu >= 0); the Dirichlet kernel does not. Fejer smoothing is available on the full symbol (log|Psi| <= c in the disc) but N_j is defined by the sharp truncation. This is where I stopped.

### 9.4 Split with the Schur-route session (proposal, also in the hand-over note)
- WEDGE-SCHUR: certificates and windows at radius 1 (their I5 linear programme; bounds for sigma_n and O_n; rows k = 3, 4, 5).
- Here: the exact house-radius side. (a) rho_max: replace the sharp truncation by a positive kernel; (b) the angular distribution of the depth-weighted inside roots (9.2), using A_R of degree k and the Agreement Lemma of WEDGE-TRADEOFF; (c) depth j+1, j+2 Schur parameters and the gap heads (a, a+1).
- Shared target, now in l^2 form: sum_{m<j} s_m^2 <= c_1 d^2 with c_1 about 0.3 (1/3 - j/d), plus rho_max bounded. WEDGE-SCHUR's Lemma E (no log, from Res(P,P*)) bounds sigma_n, not s_n = sigma_n + O_n; a bound for sum_{n<j} O_n^2 of order j d would finish the l^2 part.

---------------------------------------------------------------------------------------------------

## 10. Third pass: the one-sided sup is not needed

### 10.1 Theorem H* [P]
Newton's identity for Psi. Psi'/Psi = sum_m D_m(R) z^(m-1) (Fact 4), so for every n >= 1
  n Psi_n = sum_{m=1}^{n} D_m(R) Psi_(n-m),    D_m(R) = s_m R^(-m) - s_(-m) R^m.
For n = j: D_m(R) = -m l_m for m < j (l_m = kap_m s_m) and D_j(R) = j X. Hence, with Cauchy-Schwarz and Parseval (Fact 2):
  |Psi_j - X| <= E * ( sum_{0<n<j} Psi_n^2 )^(1/2) <= E * (G^2 - 1 - Psi_j^2)^(1/2),    E := ( sum_{m<j} (m/j)^2 l_m^2 )^(1/2).
Theorem H*. For every unit P != +-P*: if E^2 <= 1/(G^2 - 1) then
  |X| <= (G - 1/G) + sqrt(1 - G^(-2)) * E,
and in general |X| <= sqrt((G^2 - 1)(1 + E^2)).
Proof. |X| <= p + E sqrt(G^2 - 1 - p^2) with p = |Psi_j| <= G - 1/G (Fact 3). The right side increases in p up to p* = sqrt((G^2-1)/(1+E^2)), and p* >= G - 1/G iff E^2 <= 1/(G^2-1); at p = G - 1/G the square root is sqrt(1 - G^(-2)). QED
No zero-free region, no fractional power, no sup of the head symbol: only the l^2 size of the head, with weights (m/j)^2 <= 1. Tight at Boyd's family (E = 0). At G = B the constants are theta^(-1/2) = 0.86884 and sqrt(1 - theta^(-3)) = 0.75488.
[N] `hstar_check.py`: Newton's identity to 4e-15 and Theorem H* with slack >= 0 on the 363 data polynomials and on 3163 random units of height 2.
Recall |X| >= |c_j| R^j - kap_j |s_j|, and |X| >= R^(-j) - kap_j (c_j s_(-j))^+ (9.1).

Corollary H*1. If G < B and |c_j| = 1 then kap_j |s_j| + 0.75488 E > 0.13116, and also kap_j (c_j s_(-j))^+ + 0.75488 E > B^(-j/d) - theta^(-1/2) >= 0.3665 (1/3 - j/d).

Second-order form [P]. Applying Newton's identity to the coefficients n < j as well: ( sum_{0<n<j} Psi_n^2 )^(1/2) <= ||l||_2 / (1 - F) when F := ( sum_{m<j} m l_m^2 )^(1/2) < 1, so |Psi_j - X| <= E ||l||_2/(1 - F). This replaces Lemma N of 9.1 (no rho_max) but F < 1 needs j^2 log d << d; Theorem H* is the form to use.
Other routes tried for rho_max: (a) fractional powers Psi(rz)^s for r below the least zero of Psi give |Psi_j - X| <= r^(-j) C_2 ||l||_2^2 with C_2 = 1 + (e^c - 1 - c)/c^2 <= 1.58 [P; `lemmaZ_check.py`, ratios <= 0.31], at the price (R/|b_min|)^j; superseded by H*. (b) [N] `blaschke_test.py`, `nstat.py`: for finite Blaschke products beta = B/B(0) = exp(-L), |beta_j + L_j| <= 0.54 sum_{m<j} L_m^2 at G = B in 30,000 random trials including deep zeros (0.70 at G = 4). So a second-order bound with an absolute constant and no extra factor looks true. NOT proved; it would improve constants, not the range.

### 10.2 Theorem U3: k <= d/(66 (log d + 1.5)), from |disc P| >= 1 alone [P]
If P is an irreducible non-reciprocal unit with first asymmetric index j (j <= k) and d >= 66 j (log d + 1.5), then R^d >= theta^(3/2).
Proof. Suppose G < B. kap_m <= 0.8464/d. E^2 <= (0.8464/d)^2 j sum_{m<j} s_m^2/m (since (m/j)^2 m <= j) and kap_j^2 s_j^2 <= (0.8464/d)^2 j s_j^2/j. By Cauchy-Schwarz and Lemma E (4.2):
  kap_j |s_j| + 0.75488 E <= (0.8464/d) sqrt(1.56984 j) sqrt( e^(2(c+1) j/d) d (log d + 1.4218) ) = 1.06048 sqrt( j e^(2.8436 j/d) (log d + 1.4218)/d ).
The hypothesis forces d >= 500 and j/d <= 0.00197, so the right side is <= 1.06048 sqrt(0.015082) = 0.13024 < 0.13116, contradicting H*1. QED
This is a range linear in d up to a logarithm, with no input beyond |disc P| >= 1, Schur's lemma and Parseval. Before today the best uniform range in the project was fixed k; WEDGE-SCHUR's Theorem R gives k + 1 <= 0.2169 sqrt(d).

### 10.3 Theorem U2: k <= min(d/100, (d/10)^(2/3)), with WEDGE-SCHUR's energy identity [P given that identity]
Inputs from WEDGE-SCHUR section 3 (their Lemma E, unrefereed; re-checked here in floating point, `hstar_check.py`: 2dx - energy >= 0.089 on all 363 polynomials): s_n = sigma_n + O_n, sum_{K>=1} sigma_K^2/K <= 2 d x (x = log M <= c), and the trivial |O_n| <= 2 x sinh(n tau)/tau <= 2.0066 x n for n <= d/3.
Theorem U2. If P is an irreducible non-reciprocal unit with first asymmetric index j and
  (0.8464/d) [ 1.1508 sqrt(j d) + 0.8464 j + 0.2857 j^(3/2) ] <= 0.13116       (true when d >= max(100 j, 10 j^(3/2))),
then R^d >= theta^(3/2).
Proof. Suppose G < B. Minkowski: E <= kap [ (sum (m/j)^2 sigma_m^2)^(1/2) + (sum (m/j)^2 O_m^2)^(1/2) ], and |s_j| <= |sigma_j| + |O_j|. Sigma part: kap ( |sigma_j| + 0.75488 (sum_{m<j} (m/j)^2 sigma_m^2)^(1/2) ) <= kap * 1.25293 * sqrt(j sum_{m<=j} sigma_m^2/m) <= kap * 1.25293 sqrt(2 j d c). O part: kap ( 2.0066 c j + 0.75488 * 2.0066 c j^(3/2)/sqrt 5 ). With c < 0.4218 the sum is the left side above, contradicting H*1. QED
Borders [N, `borders2.py`]:

| k | 1 | 2 | 3 | 4 | 5 | 6 | 8 | 10 | 20 | 30 | 50 | 100 | 300 | 1000 | 10^4 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| U2 | 69 | 141 | 215 | 290 | 366 | 443 | 600 | 761 | 1605 | 2502 | 4414 | 9707 | 35432 | 156747 | 3.23e6 |
| U3 (disc only) | 503 | 1109 | 1753 | 2421 | 3108 | 3809 | 5246 | 6720 | 14439 | 22530 | 39375 | 83678 | 274320 | 998884 | 1.16e7 |
| WEDGE-SCHUR Thm R | 110 | 241 | 416 | 633 | 892 | 1195 | 1927 | 2830 | 9895 | 21213 | 56606 | 219498 | | | |

So k <= d/72 up to k = 50, d/97 at k = 100, d/157 at k = 1000; then the j^(3/2) term takes over (k up to (0.54 d)^(2/3)), and for d above about 10^9.5 U3 is better. Rows k = 3, 4, 5 still do not reach d = 41 (215, 290, 366).

### 10.4 What a linear range now needs: the inside roots only [P for the reduction]
In U2 the sigma part costs 0.974 sqrt(j/d): fine for j <= d/60. The whole obstruction is the O part, bounded trivially. For m < j, D_m = 0 gives O_m = -I_m = sum over INSIDE roots of (conj(b)^(-m) - b^m): to first order O_m = 2 m hhat(m), h := sum_b w_b delta_(angle of b), w_b = log(1/|b|) > 0, total mass log M. So
  ( sum_{m<j} (m/j)^2 O_m^2 )^(1/2) <= 2 j ( sum_{m<j} hhat(m)^2 )^(1/2)   (first order; exactly with sinh(m w_b)/m in place of w_b),
and the O part of H*1 is 0.75488 * (0.8464/d) * 2 j (sum hhat^2)^(1/2) = 1.278 tau (sum_{m<j} hhat(m)^2)^(1/2).
- Trivial: hhat(m) <= log M, sum <= j (log M)^2: this is the j^(3/2) term.
- Large sieve: sum_{m<j} |hhat(m)|^2 <= (j + 1/delta) sum_b w_b^2, delta = least gap between the angles of the inside roots (in turns). If the inside roots are spread (delta about 1/k) with comparable depths (sum w_b^2 about (log M)^2/k), the sum is <= 2 (log M)^2 and the O part is <= 0.76 tau: a LINEAR range tau <= about 0.04.
- So: Boyd holds for j <= tau d as soon as (j + 1/delta) sum_b w_b^2 <= 1/(1150 tau^2) (this makes the O part <= 0.0377; with the sigma part at tau <= 1/130 the total is 0.129, below 0.13116). The statement to prove is about k points in the disc: the inside roots are not clustered in angle at scale 1/j, weighted by depth.
- It fails only for "singular-inner-like" inside parts: many inside roots at nearly the same angle. Then the inside Blaschke product is close to exp(-x (1+z)/(1-z)) and hhat(m) = log M for all m < j. Excluding this needs arithmetic (f in Z[[z]] with f = 1 + c_j z^j + ...): the outside roots would have to balance a point mass up to frequency j, i.e. O_m = -I_m with O_m built from d - k roots of height <= c/d each. Not done.
The head lemma, the (H_s) of WEDGE-SCHUR and "rho_max" are thereby replaced by ONE statement: sum_{m<j} hhat(m)^2 <= 1/(1150 tau^2) (with tau <= 1/130) for the depth measure h of the k inside roots (mass log M).

---------------------------------------------------------------------------------------------------

## 11. Fourth pass: a LINEAR range, j <= d/58 [P, unrefereed]

The statement asked for in 10.4 (inside roots not clustered) is not needed either. For m < j the inside sum I_m equals minus the OUTSIDE sum O_m, and the outside roots cannot cluster their height: each outside root has height log|a| <= c/d, because R is the house. So the outside height measure has density at most c with respect to the root-counting measure, and that one is nearly uniform by the energy identity. Bessel's inequality then bounds sum_m ghat(m)^2 by a constant, independent of j. The house enters here for the second time (the first was |Psi| <= G).

### 11.1 Lemma D (bounded density) [P]
Setting. P an irreducible non-reciprocal unit (so no root on the unit circle), R = e^(c/d) its house. Reflected roots z_i (i = 1..d): z_i = a_i if |a_i| < 1, z_i = 1/conj(a_i) if |a_i| > 1; all in the open disc. sigma_m := sum_i z_i^m (real). For an outside root a: lam_a := log|a| in (0, c/d], sum_out lam_a = x = log M. For r >= 1: G_r(m) := sum_out lam_a^r z_a^m (real), G_r(0) = sum_out lam_a^r <= (c/d)^(r-1) x.
Energy identity (WEDGE-SCHUR section 3; re-derived here): sum_{K>=1} sigma_K^2/K = - sum_{i,i'} log|1 - z_i conj(z_i')| = 2 d x - log|Res(P,P*)| - 2 sum_{b in, a out} log( |a - b|/|1 - conj(a) b| ) <= 2 d x. (Pairs in-in: |1 - b conj(b')|, the factor of Res. Pairs out-out: |1 - a conj(a')| = |a||a'| |1 - z_a conj(z_a')|. Pairs in-out: |1 - b conj(a)| = |a| |z_a - b| <= |a| |1 - b conj(z_a)| because |1 - b conj(z)|^2 - |z - b|^2 = (1 - |z|^2)(1 - |b|^2) > 0. The moduli |a| add up to 2 d x. Res(P,P*) is a nonzero integer.)
Kernel. Let K(phi) = sum_m Khat(m) e^(i m phi) >= 0 be a trigonometric polynomial with Khat(m) = Khat(-m) >= 0. For points z = rho e^(i phi), z' = rho' e^(i phi') of the closed disc put K(z, z') := sum_m Khat(m) (rho rho')^|m| e^(i m (phi - phi')). This is K convolved with the Poisson kernel of radius rho rho' <= 1, so K(z, z') >= 0.
Lemma D. With S := sum_{m>=1} Khat(m) sigma_m^2 and Y_r := sum_{m>=1} Khat(m) G_r(m)^2:
  Khat(0) G_r(0)^2 + 2 Y_r <= (c/d)^r [ Khat(0) G_r(0) d + 2 sqrt(Y_r S) ].
Proof. The left side is sum_{a,a' out} lam_a^r lam_a'^r K(z_a, z_a'). All terms are >= 0 and lam_a'^r <= (c/d)^r, so it is at most (c/d)^r sum_{a out} lam_a^r sum_{i=1..d} K(z_a, z_i) (the inner sum now runs over ALL roots, with weight 1). That double sum is Khat(0) G_r(0) d + 2 sum_{m>=1} Khat(m) G_r(m) sigma_m; Cauchy-Schwarz. QED
With q := (c/d) sqrt(S):
  r = 1:  2 Y_1 <= Khat(0) x (c - x) + 2 q sqrt(Y_1),  so  sqrt(Y_1) <= y_1 := q/2 + sqrt( q^2/4 + Khat(0) x (c - x)/2 );
  r >= 2: sqrt(Y_r) <= (c/d)^(r-1) y*,  y* := q/2 + sqrt( q^2/4 + Khat(0) x c/2 ).
Meaning: a density rho <= c with mean x has variance <= x (c - x). No arithmetic is used in Lemma D itself; arithmetic enters only through S (the energy identity).
Choice of K: Fejer, K = a F_N with N = L j (L >= 2 an integer), a = L/(L-1): Khat(m) = a (1 - m/N)^+ >= 1 for m <= j, Khat(0) = a, and S <= max_m (m Khat(m)) * sum sigma_m^2/m <= (a N/4)(2 d x), so q <= c sqrt(a L tau x/2), tau = j/d.

### 11.2 The outside sums [P]
O_m = sum_out (a^m - conj(a)^(-m)) = sum_out (e^(2 m lam_a) - 1) z_a^m = sum_{r>=1} ((2m)^r/r!) G_r(m). By Minkowski over r and Khat >= 1 on [1, j]:
  ( sum_{m<=j} (m/j)^2 O_m^2 )^(1/2) <= sum_r ((2j)^r/r!) sqrt(Y_r) <= 2 j y_1 + (d/c)(e^(2 c tau) - 1 - 2 c tau) y*.
At c = 0.4218, tau = 1/58, L = 3: y_1 <= 0.21, y* <= 0.40, so the O part is at most 0.42 j + 0.006 j. The trivial bound of 10.3 was 0.38 j^(3/2).
[N] `density_check.py`: Lemma D holds on the 363 data polynomials and on 3000 random point sets with no arithmetic (uniform, all roots clustered, inside roots clustered), relative slack >= 0.10 in every case; the O part is at most 0.69 of its bound and at most 0.29 * 2j on the data.

### 11.3 Theorem L (linear range) [P, given 10.1 and the energy identity]
Theorem L. Let P be a monic irreducible non-reciprocal integer polynomial of degree d with P(0) = +-1 and first asymmetric index j. If d >= 58 j then R^d >= theta^(3/2). In particular Boyd's guess holds for every k <= d/58 (as j <= k).
Proof. Suppose G < B, so c < 0.4218 and kap_m <= kap := 0.8464/d. By Corollary H*1 it is enough to show kap_j |s_j| + 0.75488 E <= 0.13116 (if |c_j| >= 2 the same inequality is more than enough). s_m = sigma_m + O_m for m <= j. Minkowski and Cauchy-Schwarz (1^2 + 0.75488^2 = 1.25293^2), as in 10.3:
  kap_j |s_j| + 0.75488 E <= 1.25293 kap [ ( sum_{m<=j} (m/j)^2 sigma_m^2 )^(1/2) + ( sum_{m<=j} (m/j)^2 O_m^2 )^(1/2) ]
                          <= 1.0605 [ sqrt(2 x tau) + 2 tau y_1 + (e^(2 c tau) - 1 - 2 c tau) y*/c ].
The first term used (m/j)^2 m <= j and the energy identity. The right side increases with c and tau; at c = 0.4218, L = 3, its maximum over x in (0, c] is <= 0.13116 for tau <= 0.017533 = 1/57.03 (`density_check.py`, bisection; the maximum is at x = c, where the three terms are 0.1290, 0.0020, 0.0001). QED
Border: d >= 57.04 j. So k = 3: 172, k = 5: 286, k = 10: 571, k = 100: 5704, k = 1000: 57036 (U2 of 10.3: 215, 366, 761, 9707, 156747). Theorem L supersedes U, U2 and U3 for every j (U2 had 69 and 141 at j = 1, 2; L gives 58 and 115).
[N] `density_check2.py`: on 369 random sparse units of degree 60 to 160 with j <= d/3, the quantity |s_j| + 0.75488 ||(m/j) s_m|| is at most 0.204 of the bound used in the proof. So the proof wastes a factor 5 in practice, all of it in the sigma part.
What Theorem L does not use: k itself, the inside roots, any zero-free region, Smyth's theorem, the discriminant. What it uses: |Res(P,P*)| >= 1 (energy), the house twice (|Psi| <= G; lam_a <= c/d), c_j a nonzero integer.

### 11.4 What limits the constant 1/58, and what the full wedge needs
- The whole budget 0.13116 is spent on the sigma part, 1.0605 sqrt(2 c tau) = 0.974 sqrt(tau): Cauchy-Schwarz against the energy, assuming all of it sits at frequency j. This is sharp for the method: stretches Q(x^j) do put their low energy at frequency j.
- The term kap_j |s_j| is taken in absolute value. X = c_j R^j - s_j (R^j - R^(-j))/j, so a head with c_j s_j < 0 costs nothing; Boyd's family has c_j s_j > 0 and kap_j |s_j| = 0.28 > 0.131. So no version with |s_j| reaches tau = 1/3: beyond about tau = 1/7 (Q(x^j), deg Q = 7, |s_1(Q)| = 1) the sign of c_j s_j and the exact value of X must be used.
- Stretch invariance: tau is the same for Q and Q(x^n). So tau > 1/58 contains the low-degree problem itself; the remaining range d/58 < j < d/3 cannot be done by equidistribution alone and needs the exact (Theorem W of WEDGE-SCHUR, equality at Boyd) or the SDP class bounds of WEDGE-TRADEOFF.
- Cheap gains not done: the lost terms log|Res(P,P*)| and the in-out cross terms in the energy; the tail sum_{K>j} sigma_K^2/K (positive, about d times a constant for points near a circle).

### 11.5 Lemma T (the tail of the energy) and Theorem L2: j <= d/47 in the wedge, k <= d/38 [P, unrefereed]
The energy identity bounds ALL frequencies, but d points cannot have small power sums at all frequencies up to several d (Turan, Cassels). So part of the budget 2 d x is spent above j, and the low part is smaller.
Lemma T. Let N be an integer, L = N/d, tau = j/d <= L/2, t = k/d, and I(L, g) := 1/(2g) - (1 - e^(-2 g L))/(4 g^2 L) (= int_0^L (1 - u/L) e^(-2 g u) du). Then
  A := sum_{K<=j} sigma_K^2/K <= d (2x - D)/(1 - 4 tau/L),    D := (2/L) ( 2 [ (1-t) I(L, c) + t I(L, x/t) ] - 1 ).
Proof. Fejer kernel F_N >= 0, also after Poisson smoothing. So sum_{i,i'} F_N(z_i, z_i') >= sum_i F_N(z_i, z_i): d^2 + 2 sum_{1<=K<N} (1 - K/N) sigma_K^2 >= sum_i phi(lam_i), where phi(lam) = 1 + 2 sum_{1<=K<N} (1 - K/N) e^(-2 K lam) and lam_i >= 0 is the depth of z_i (lam_a for outside roots, w_b for inside roots). phi is decreasing and convex, and by the trapezoid rule for a convex function phi(g/d) >= 2 d I(L, g). Outside roots: lam_a <= c/d. Inside roots: Jensen, mean depth x/k. So sum_i phi >= 2 d^2 [(1-t) I(L,c) + t I(L, x/t)]. On the left K (1 - K/N) <= j for K <= j and <= N/4 always: 2 j A + (N/2) T >= (left side) - d^2, T := sum_{K>j} sigma_K^2/K. With A + T <= 2 d x this is the claim. QED
At c = 0.4218, x = c: D = 0.349 for t -> 0 (L = 3.6), D = 0.184 for t = 1/3; the budget 2x = 0.844 drops to 0.50 and 0.66. (Mixtures of Fejer kernels, i.e. convex weights, give 0.386 at t = 0 by linear programming, `tail_lp.py`; not used.)
Theorem L2. Same P as in Theorem L. (a) If k <= d/3 and j <= d/47 then R^d >= theta^(3/2). (b) If k <= d/38 then R^d >= theta^(3/2).
Proof. As Theorem L, with the sigma part sqrt(j A) bounded by Lemma T, N = ceil(4 d): the criterion is 1.0605 [ sqrt( tau (2x - D)/(1 - 4 tau/L) ) + 2 tau y_1 + (e^(2 c tau) - 1 - 2 c tau) y*/c ] <= 0.13116, checked for all x in (0, c], L in [4, 4 + 1/d] (`tail_check.py`): borders tau = 1/46.21 for every t <= 1/3, tau = 1/37.20 when t = tau (the case j = k, the worst for (b)). QED
[N] `tail_check.py`: the two steps of the proof hold on the 363 data polynomials and on 400 random point sets with product of moduli 1; on the data A is at most 0.22 of the bound of Lemma T and at most 0.36 of 2 d x.
Borders now: k = 3: 112, k = 4: 149, k = 5: 187, k = 10: 372, k = 100: 3720 (j = k is the worst case).

---------------------------------------------------------------------------------------------------

## 12. Fifth pass: the joint step (exact head of WEDGE-SCHUR + l^2 remainder), and where every index-j method stops

WEDGE-SCHUR found the linear range independently the same day (their Lemma C = my Lemma D with a Poisson kernel; j <= d/53). This section does the joint step asked for: Theorem W's exact head combined with the l^2 remainder of H*. Result: the combination exists and is clean for one half of the head (B-type), is the sign of one integer for the other half (A-type), and the strip d/38 < k < d/3 is NOT reached by any inequality at the single index j. What is proved: 12.1, 12.2, 12.3. What is new evidence: 12.4. Where it stops: 12.5.

### 12.1 Theorem WH (B-type head exact, remainder in l^2) [P]
Let Z be any finite multiset of q points of the closed unit disc, closed under conjugation, sig_Z(m) := sum_{zeta in Z} zeta^m, and s'_m := s_m + sig_Z(m). Put Gam := G R^q = G^(1 + q/d). Then
  | c_j R^j - kap_j s'_j | <= (Gam - 1/Gam) + sqrt(1 - Gam^(-2)) E',    E'^2 := sum_{m<j} (m/j)^2 kap_m^2 s'_m^2
(if E'^2 > 1/(Gam^2 - 1): right side sqrt((Gam^2-1)(1+E'^2))).
Proof. BB(z) := prod_Z (1 - zeta R z)/(1 - zeta z/R) is analytic on the closed disc, |BB| <= R^q (WEDGE-SCHUR 9.2), BB(0) = 1, and log BB = - sum kap_m sig_Z(m) z^m. So Theta := Psi BB is bounded by Gam, Theta(0) = 1, and Theta'/Theta has coefficients -m kap_m s'_m (m < j) and j (c_j R^j - kap_j s'_j) at m = j. The proof of H* (10.1) used nothing else. QED
Reading: one may ADD q points to the root set before measuring its head, at the price G -> G^(1+q/d) (0.92 q/d on the right side at G = B). Z = empty is H*; E' = 0 is the B-half of Theorem W. A head with missing roots (deficit at roots of unity: negative Witt exponents) is filled exactly; the unstructured part of the head stays in E'.
[N] `wh_check.py`: 0 violations at the true house on the 347 data polynomials outside Boyd's family (Z = the Witt B-head). On these data Theorem WH is not needed: H* in its SIGNED form (X = c_j R^j - kap_j s_j, no absolute value on s_j) already refutes G < B for all 347, including every wedge polynomial (Theorem W alone: 109 of 110 in WEDGE-SCHUR's count).

### 12.2 The A-type half is the sign of one integer [P]
Excess roots (A-type factors, e.g. Boyd's head 1 + w^j) cannot be multiplied away: (1 - zeta z/R)/(1 - zeta R z) has a pole in the disc. But below index j they only enter E (l^2, cheap), and AT index j they enter through the sign of y := c_j s_j (take |c_j| = 1):
  c_j X = R^j - kap_j y = R^(-j) - kap_j (y - j).
So G < B forces  y_- < y < y_+,  y_-+ = j (R^j -+ (theta^(-1/2) + 0.75488 E))/(R^j - R^(-j)).  For small tau: y > (0.1555 - 0.895 E) d + j/2.
- y <= j (i.e. c_j s_(-j) <= 0; Boyd's family has y = j exactly): then |X| >= R^(-j) and only E has to be beaten: 0.75488 E <= B^(-tau) - theta^(-1/2) = 0.3665 (1/3 - tau) + ...
- Removing s_j by a B-type multiplier never pays: q = n j points change y by n j and cost d/dn (Gam - 1/Gam) = c tau (Gam + 1/Gam) > 2 sinh(c tau) = the gain. (Boyd's family: Z = the j-th roots of unity gives 1.151 <= 1.185, no contradiction, while y = j gives equality.)
Theorem L3 (sign case). If c_j s_(-j) <= 0 (s_(-j) = s_j - j c_j = sum of a_i^(-j)), then Boyd's guess holds for j <= d/23.8 when k <= d/3, and for every k <= d/20.8. [P given sections 10, 11; borders by `strip_borders.py`.]

### 12.3 Lemma Z2 (second-order remainder with a depth weight) [P]
Let r := min_i |a_i|/R (so r = e^(-(w_max + c/d)), w_max the depth of the deepest inside root). Then
  |Psi_j - X| <= C_G sum_{m<j} l_m^2 r^(2m - j),    C_G := (G - 1 - log G)/log^2 G   (0.578 at G = B).
Proof. Psi_r(z) := Psi(rz) has no zero in the open disc, |Psi_r| <= G, Psi_r(0) = 1. So Psi_r = e^(-V), Re V >= -c, and e^(-sV) is bounded by G^s for 0 <= s <= 1. With T the lower triangular Toeplitz matrix of the jet of V (entries l_m r^m, m < j, entry 0 at m = j): e^(-T) = 1 - T + int_0^1 (1-s) T e^(-sT) T ds, the corner entry is r^j (Psi_j - X), the vectors T e_0 and e_j^T T have norm (sum l_m^2 r^(2m))^(1/2), and the middle block of e^(-sT) is a Toeplitz section of e^(-sV), of norm <= G^s. int_0^1 (1-s) G^s ds = C_G. QED
So the second-order statement (S2) of WEDGE-SCHUR 10.3 holds with the constant 0.578 e^(c tau + j w_max): fine when no inside root is much deeper than 1/j (equal depths: j w_max = x j/k <= 0.42), useless when one inside root is deep. Soft tools do not exclude a deep inside root: balancing it needs only O(1/tau) extra outside roots in a window of size 1/j, below the fluctuation sqrt(d) that the energy allows.

### 12.4 (S2) with an absolute constant: evidence [N]
`s2_opt.py` maximises |Psi_j - X| / sum_{m<j} l_m^2 over ALL jets of functions bounded by G = B with value 1 at 0 (parametrised by Schur parameters, so zeros are allowed; quasi-Newton from random starts, j <= 32). Suprema found: 0.500 (j = 2), 0.538, 0.551, 0.562, 0.566 (j = 3, 4, 6, 8), nothing larger up to j = 32. All below C_B = 0.578, the constant of the zero-free case.
Conjecture (S2*). For every analytic Psi with |Psi| <= G on the disc and Psi(0) = 1: |Psi_j - [z^j] log Psi| <= C_G sum_{m<j} l_m^2. (True for zero-free Psi by 12.3 with r = 1.)
Reductions [P]: (S2*) with some constant follows from either (a) sup_{0<=s<=1} || exp(-s T) || <= C for the Toeplitz log-jet T, or (b) the low part of Parseval at second order, sum_{0<n<j} Psi_n^2 <= C sum l_m^2. Dead for (a)/(b): fractional powers (zeros), the resolvent formula Psi - 1 - log Psi = int_0^inf (Psi-1)^2/((1+t)^2 (Psi+t)) dt (Psi takes every value of modulus < G), Riccati equation for the Schur transform u (returns first order), iterating Newton (needs the H^(1/2) norm sum m l_m^2).

### 12.5 Where every index-j method stops [P for the arithmetic, N for the borders]
Even with (S2*) the range moves only to k <= d/25.2 (j <= d/30.5 for k <= d/3) (`strip_borders.py`): the energy may sit at frequency j itself, |s_j| up to d sqrt(tau (2x - D)), and then y passes y_- = 0.1555 d. The same threshold appears in Theorem W (p + 1.1 q < 0.155 d). It is intrinsic: with y near 0.155 d + j/2 the j-th coefficient Psi_j is simply small, and no inequality on Psi_j alone refutes G < B. In a stretch Q(x^j) this is deg Q < 6.4 |s_(-1)(Q)| + ..., a low-degree polynomial with a large trace.
So the strip needs coefficients beyond j. At depth 2 (index 2j) for gap heads, with rho = R^j, a = eps p_j, b = p_(d-j), a2 = eps p_(2j), b2 = p_(d-2j):
  Psi_j = a rho - b/rho,  Psi_(2j) = a2 rho^2 - b2/rho^2 - (b/rho) Psi_j,   |Psi_(2j) + Psi_j^2/(G^2-1)| <= (G - 1/G) - Psi_j^2/(G - 1/G)   (Schur, second step; equality at Boyd, where a2 = -1 makes the left side 0).
[N] `gap2.py`: in the box |a|,|b| <= 4, |a2|,|b2| <= 8 the two inequalities leave 298 integer quadruples with some G < B (all with (a,b) = +-(1,2), (2,3), (3,4); the class (0,+-1) survives only at G = B, Boyd). So depth 2 does not close the gap heads (a, a+1) either; a tree is needed, as in WEDGE-TRADEOFF, but at the house radius every node inequality is explicit in the integers s_(+-n) and R and tests G directly, not M.

### 12.6 State of the wedge after this pass
Proved (unrefereed): Boyd for j <= d/47 (k <= d/3), for k <= d/38, and for j <= d/23.8 (k <= d/20.8) when c_j s_(-j) <= 0.
Open, in order of value: (1) (S2*) -- would give k <= d/25 and make the remainder harmless in any tree; (2) a house-radius Smyth tree: nodes = integer prefixes of (s_n, s_(-n)), inequality = Schur step for Psi, remainder by WH/(S2*); (3) one integer: c_j s_j < 0.1555 d + j/2 - (remainder), i.e. a trace-type bound for the single frequency j.

---------------------------------------------------------------------------------------------------

## 13. Sixth pass: the tree at the house radius. Result: NEGATIVE as a j-free tool; what it reduces to

Target given: the open strip j > d/18 (WEDGE-SCHUR 11), k < 0.2890 d (WEDGE-TRADEOFF 13), non-empty heads only (empty heads are closed by WEDGE-SCHUR 11.4). In between, WEDGE-SCHUR proved (S2) (their Theorem H2, Littlewood-Paley: sum_{0<n<j} Psi_n^2 <= G^2 sum l_m^2), so my conjecture (S2*) of 12.4 is open only for the constant.

### 13.1 The node inequality [P] and why the prefix tree does not prune [N]
Node: (d; u_1..u_N; v_1..v_N) with u_n = eps p_n, v_n = p_(d-n), N < d/2. Then Psi = U(Rz)/V(z/R) mod z^(N+1) and the node is alive iff some c < log B has || T_N(Psi) || <= e^c (R = e^(c/d)). This is exact (Schur's criterion) and tests G directly.
It does not prune. Psi_n = (known) + (u_n - v_n) R^n + v_n (R^n - R^(-n)): the difference c_n = u_n - v_n is an integer of weight 1, but the common part v_n has weight R^n - R^(-n) = 2 n c/d. The admissible window for Psi_n has width <= 2 (G - 1/G), so about 2d/n values of v_n survive, and they absorb any c_n.
[N] `tree_branch.py`: d = 34: 71 admissible heads h_1, 255 children at level 2 (every c_2 in -2..2, v_2 from -68 to 68), 167 to 226 at level 3. d = 60: 123, 449, 297 to 408. So the tree has about 5d children per node until second-order terms act, i.e. it is the exhaustive search of degree d organised from the outside in. For fixed d it adds nothing to the existing search; it is not j-free.
Reason in one line: at the house radius the integers enter as X_n = (s_n R^(-n) - s_(-n) R^n)/n, a lattice of mesh about 0.85/d in the direction of the symmetric part. Integrality is visible only in f = eps P/P* (the differences), which is WEDGE-TRADEOFF's tree; the symmetric part (the head) is a continuous parameter for every Schur inequality.

### 13.2 A head-free form of the house: zero-free h, worth 1.5 per cent [P, DEAD]
f = A/h with A, h Blaschke products (inside roots; reflected outside roots), both 1/M at 0. The house says: h has no zero in |w| < 1/R. Then K := -log h(z/R) has Re K >= 0 on the disc, K(0) = x = log M: a Caratheodory condition on the jets of log h, head-free and j-free (weights rho^(-m), rho = G^tau, after the Rotation Lemma). But its coefficient bound is 2x against Schur's M - 1/M = 2 sinh x: a gain of x/sinh x = 0.985 at M = 1.35. Zero-freeness is weak because h(0) = 1/M is close to 1. Not worth an SDP.

### 13.3 What the strip reduces to [P for the reduction]
A j-free tree at the house radius must treat the head as real parameters. Then a node is (integer prefix of f on the lattice of j) x (real numbers s_j/d, s_(2j)/d, ... and the head energy), and the only constraints on the real parameters are (i) the energy (sections 11.1, 11.5) and (ii) trace caps for beta = alpha^j by auxiliary functions (WEDGE-SCHUR 11.3).
At depth 1 this is exactly WEDGE-SCHUR's border j <= d/18. At depth 2 the inequality of 12.5 contains s_(2j) = Tr(beta^2), and with only the trivial relation 2 y^2/d - rho^2 d <= s_(2j) <= rho^2 d the term (s_(2j)/2j)(rho^2 - rho^(-2)) sweeps an interval of length about 1.7, the full width of the Schur window: depth 2 gives nothing unless the pair (Tr beta, Tr beta^2) is capped JOINTLY.
So the strip is now one question: joint caps for (Tr beta, Tr beta^2, ...)/d, beta an algebraic integer with all conjugates in |beta| <= rho, rho in (B^(1/18), B^0.289) = (1.024, 1.130), given the head energy. That is an auxiliary-function LP in two or more frequencies (WEDGE-SCHUR's planned extension), not a tree.
Lattice classes (stretches): for P = Q(x^n) the strip is deg Q <= 18 j_Q. j_Q = 1: empty head, closed. j_Q = 2: deg Q in 7..36, covered by the search up to 33 if that search is rigorous; degrees 34, 35, 36 with |s_1(Q)| >= 2 are the first uncovered lattice classes. j_Q = 3: degrees 34..54. These are finite but they are searches, not proofs for all j.

### 13.4 Small refinement of (S2) [P]
In WEDGE-SCHUR's H2 the constant G^2 can be replaced by G_<^2, G_< := || T_(j-1)(Psi) || = the least sup norm of an analytic function with the same jet as Psi below index j: the proof only uses Psi_i for i <= j - 2, so Psi may be replaced by any extension of that jet. G_< = 1 for an empty head and G_< <= G always. No upper bound for G_< in terms of sum l_m^2 alone was found (a hole of angular size 1/j in the root set makes |Psi| close to G at depth 1/j; the energy allows a few such holes).

### 13.5 Dead in this pass
- Prefix tree in (u_n, v_n) at the house radius (13.1). - Zero-free h as an extra SDP constraint (13.2). - Depth 2 with independent real s_j, s_(2j) (13.3). - M(r) = max_{|z|=r} |Psi| by Hadamard three circles or Schwarz-Pick: equals G at depth 1/j. - Dilation in H2: costs r^(-2j) as in Lemma Z2.

---------------------------------------------------------------------------------------------------

## 14. Seventh pass: the constant of the second-order bound, and branch (A) of WEDGE-SCHUR 12.4

Target: branch (A): s_j = c_j j (Boyd's value), so X = c_j R^(-j) exactly, and a counterexample needs Delta := |X| - (G - 1/G) >= R^(-j) - (G - 1/G) >= 0.3665 (1/3 - tau). With WEDGE-SCHUR's H2 (Delta <= G E ||l|| <= 1.52 lam^2, lam^2 := sum_{m<j} l_m^2) the branch dies only below tau = 0.1.
Result: NOT killed above 0.1 by a proof. Found: (1) a head-free exact criterion (Theorem D0) that kills the branch unless one inside root is much deeper than the others, and certifies every wedge polynomial in the data; (2) the true constant is about 0.17, not 1.52 [second-order expansion P, global value N]; (3) why the proof does not close.

### 14.1 The zero form of X and Theorem D0 (no condition on the head) [P]
With lam_i := log(R/|a_i|) >= 0 (depth below the house; sum lam_i = c) and phi_i the angle of a_i:
  j X = sum_i [ (a_i/R)^j - (R/conj a_i)^j ] = - sum_i 2 sinh(j lam_i) e^(i j phi_i),   so   |X| <= (2/j) sum_i sinh(j lam_i).
Put phi_c(y) := sinh y - (sinh c / c) y (convex, <= 0 on [0, c]) and Exc := (2/j) sum_i phi_c(j lam_i). Since sum j lam_i = j c:
  |X| <= (G - 1/G) + Exc.
Theorem D0. If every root has j lam_i <= c, then |X| <= G - 1/G. Outside roots always qualify (lam <= c/d). An inside root b qualifies iff |b|^j >= G^(-(1 - tau)), i.e. its depth w_b <= c (1 - tau)/j. Hence: if c_j s_(-j) <= 0 (so |X| >= R^(-j)) and no inside root is deeper than c (1 - tau)/j, then G - 1/G >= G^(-tau) and Boyd's guess holds, for every tau <= 1/3 and every head.
Tight at Boyd's family (all inside roots have j lam = c exactly; Exc = 0). The product of the j smallest moduli is always >= G^(-(1-tau)) (the roots multiply to 1), so D0 can fail only when the deepest inside root is deeper than the average of the j deepest; it holds automatically for stretches and whenever the j deepest roots have equal modulus.
[N] `depth_excess.py`: Exc <= 0 for all 363 data polynomials; D0's hypothesis holds for 348 of them and for ALL 83 wedge polynomials, where also c_j s_(-j) <= 0; median of j lam_max / c in the wedge 0.42, largest 0.98. So D0 alone certifies the whole wedge data with no head information.
Consequence for branch (A): it needs Exc >= 0.3665 (1/3 - tau): an inside root deeper than c(1 - tau)/j, by an amount that grows as tau falls. This replaces "the head must be large" by "the inside depths must be very unequal at scale 1/j".

### 14.2 The true constant [P to second order, N globally]
Write Psi = (1 + G u)/(1 + u/G), u a Schur function with u(0) = 0, eta^2 := sum_{0<n<j} u_n^2, S := G - 1/G. To second order in the head: l_n = -S u_n; X = S u_j - S ((G + 1/G)/2) (u^2)_j; and the Schur disc for u_j has radius 1 - eta^2 (rigorous: prod (1 - gamma_i^2) <= 1 - eta^2 by Jensen) and a centre of third order. So
  max |X| = S + S ( ((G + 1/G)/2) |(u^2)_j| - eta^2 ) + O(eta^3) <= S + (tanh(c/2)/2) lam^2 + O(lam^3),   tanh(c/2)/2 = 0.104 at G = B.
The head costs twice: it shrinks the room of Psi_j (the term -S eta^2, absent from H2 and from 12.3) and it shifts X (the term in (u^2)_j). The two nearly cancel (0.947 against 0.869 per unit eta^2). In zero language: perturbing Boyd's configuration by depths delta_i gains (jS/2) sum delta_i^2 in |X| and creates a head of energy >= 4 j sum delta_i^2, ratio S/8 = 0.109.
[N] `delta_opt.py`: maximising Delta / lam^2 over all jets of functions bounded by G (Schur parameters, zeros allowed): 0.104 (j = 2, the formula), 0.132, 0.154, 0.169, 0.170, 0.170, 0.170 for j = 3, 4, 6, 8, 12, 16 at G = B (0.158 at G = 1.35). The maxima sit at large heads (lam^2 between 1.4 and 5.7).
Conjecture (Delta). |[z^j] log Psi| <= (G - 1/G) + C lam^2 with C = 0.17 at G = B, for every Psi bounded by G with Psi(0) = 1. Compare: H2 gives 1.52, (S2*) of 12.4 would give 0.578.
What each constant buys for branch (A) (`branchA.py`; lam^2 bounded by Lemma T and Lemma D with all the energy in the head; needed C = margin / lam^2):

| tau | 0.10 | 0.12 | 0.15 | 0.18 | 0.20 | 0.23 | 0.25 | 0.27 | 0.289 |
|---|---|---|---|---|---|---|---|---|---|
| needed C (t = tau) | 1.69 | 1.20 | 0.75 | 0.48 | 0.35 | 0.22 | 0.16 | 0.105 | 0.067 |

So C = 1.52 kills (A) up to tau = 0.105, C = 0.578 up to 0.17, C = 0.17 up to 0.245. Above 0.25 no constant of this kind is enough: the bound for the head energy must improve as well.

### 14.3 Why the proof does not close [P for the reductions]
- Exact reduction: X = S (u_j - m) + X^0, |u_j - m| <= 1 - eta^2, where X^0 is the j-th log-coefficient of the maximal-entropy extension of the head (trailing Schur parameters 0). So Delta <= |X^0| - S eta^2, and one needs |X^0| <= (0.947 + small) eta^2. Any crude bound for the third-order terms (they come with sup-type norms: sup |u_<| or e^(j w_max)) is larger than the gap 0.078 eta^2 at the sizes that matter (eta about 0.4 to 0.5).
- In zero language the statement is: head energy >= (1/C) Exc. The extremal configurations are a few deep zeros on a balanced background; a deep zero at depth y/j costs head energy about 4 y^2 I(y)/j and gains 2 phi_c(y)/j, ratio bounded (0.107 at y = 2), but the background may cancel part of its head, and I have no lower bound for a sum of exponentials with cancellation.
- Inside-root route [P, too weak]: by a Polya kernel (weights (1 - m/j) e^(-2mW), W >= the deepest depth; cross terms then >= -2 w_b w_b') and Lemma D: sum_b sum_{m<j} (1 - m/j) e^(-2mW) (2 sinh(m w_b)/m)^2 <= Omega + 2 x^2, Omega := sum_{m<j} (O_m/m)^2. The damping e^(-2mW) needed for positivity removes exactly the deep roots: the linear programme over depth distributions is unbounded (`inside_lp.py`). Dead as it stands.
- So the obstruction is the same for the third time (12.3, 13.4, here): one inside root much deeper than 1/j. Soft tools see it only at order 1/j.

### 14.4 The statement that would finish branch (A)
(Depth) For an irreducible non-reciprocal unit with G < B and first asymmetric index j: (2/j) sum_i phi_c(j lam_i) < R^(-j) - (G - 1/G). Sufficient: every inside root has |b|^j >= G^(-(1 - tau)), i.e. house(P*) <= house(P)^((d - j)/j). True for j = 1 (product of the roots), for all 83 wedge polynomials of the data, and in Boyd's family with equality. It is a statement about moduli only: R^(2j) sum |a_i|^(-j) - sum |a_i|^j < j. Not proved.

---------------------------------------------------------------------------------------------------

## 15. Eighth pass: the depth statement

Statement tried: in a counterexample every inside root has |b|^j >= G^(-(1-tau)) (then Theorem D0 kills branch (A)). Result: NOT proved, and in this pointwise form it is false for general units; the correct target is the averaged form Exc < R^(-j) - (G - 1/G). Proved in this pass: Theorem D1 (the shallow threshold of D0 doubles), the proximity lemma (a deep inside root needs a cluster of outside roots), an unconditional depth bound of order 1/sqrt(j), and an identity for the cross terms of the energy.

### 15.1 What is true numerically [N]
`depth_test3.py`, 223,335 random units (degree 6 to 21, height <= 3, symmetric head imposed, reducible ones included):
- tau <= 0.2: no failure of the pointwise statement, Exc <= 0 always.
- 0.2 < tau <= 1/3: the pointwise statement fails 232 times (smallest G among the failures 1.968: d = 7, j = 2, deepest root 4.7 per cent too deep), but Exc <= 0 except 4 cases, all with G >= 7.4.
- tau > 0.42: both fail often (Exc > 0 from G = 3.18).
On the search data (G <= 2.1) and on all 812 height-1 units of degree 5 to 11 with G <= 3 (`depth_fail.py`): no failure of either; equality cases exist (ratio 1.00).
So the pointwise statement is not a theorem about all units; nothing found against it for G < B. The robust statement is Exc <= 0, i.e. (2/j) sum_i sinh(j lam_i) <= G - 1/G, for small G and tau <= 1/3.

### 15.2 Theorem D1 (shallow inside roots, twice the threshold of D0) [P]
If every inside root has j w_b <= Y, then (phi_c convex, the outside roots contribute <= 0, extreme distribution on {0, Y}):
  Exc <= 2 [ (x/Y) phi_c(Y + c tau) + (t/tau - x/Y) phi_c(c tau) ].
Hence branch (A) (and every case with c_j s_(-j) <= 0) is dead unless some inside root has j w_b > Y1(tau):

| tau | 0.06 | 0.10 | 0.15 | 0.20 | 0.25 | 0.289 | 0.32 |
|---|---|---|---|---|---|---|---|
| D0 threshold c(1 - tau) | 0.396 | 0.380 | 0.359 | 0.337 | 0.316 | 0.300 | 0.287 |
| D1 threshold Y1 | 0.936 | 0.870 | 0.779 | 0.677 | 0.556 | 0.444 | 0.336 |

(worst case t = tau, x = (1 - t) c, G = B). The mean of j w_b is x tau/t <= 0.42, so a counterexample in branch (A) has an inside root at least 1.5 to 2.4 times deeper than the mean.

### 15.3 Proximity lemma: a deep inside root needs a cluster of outside roots [P]
f = eps P/P* = A/h, A the Blaschke product of the inside roots, h that of the reflected outside roots 1/conj(a), A(0) = h(0) = 1/M. Since f = 1 mod w^j: A - h = w^j q with q analytic in the disc and |q| <= 2 (maximum principle). At an inside root A(b) = 0, so
  |h(b)| = |b|^j |q(b)| <= 2 |b|^j,   i.e.   j w_b <= log 2 + sum_{a out} log( |a - b| / |1 - conj(a) b| ).
Each term is about lam_a times the Poisson kernel of b at the angle of a, and lam_a <= c/d. So j w_b <= log 2 + c n_b, where n_b is the number of outside roots seen from b at angular scale w_b, divided by d (n_b = 1 - t for a uniform distribution). An inside root with j w_b = 2 needs three times the average density of outside roots in a window of width about 2/j around its direction.
Unconditional consequence (Harnack): j w_b <= log 2 + x coth(w_b'/2) with w_b' = w_b - c/d, so w_b <= about sqrt(2x/j): every inside root has depth O(1/sqrt(j)). With the energy bound on root counts this improves to j w_b = O(d^(1/4)). The statement needs O(1). The missing step is again a count of roots in a window of size 1/j, where the energy allows a surplus of order sqrt(d).
[N] `proximity_check.py`: 2369 inside roots of the data: the inequality holds with slack >= 0.38, and |q(b)| <= 1.37 (the bound 2 is crude; |q(0)| = 1/M).

### 15.4 The cross terms of the energy identity are the depths [P]
sum_{a out} log(|a - b|/|1 - conj(a) b|) = -log|h(b)|. So the term dropped in 11.1 is exactly -2 sum_b log|h(b)| = 2 j x - 2 sum_b log|q(b)|, and
  sum_{K>=1} sigma_K^2/K = 2 (d - j) x - log|Res(P, Q)| + 2 sum_{b in} log|q(b)|,
where eps P - P* = w^j Q(w), Q an integer polynomial of degree d - 2j ((anti)palindromic), and |Res(P,P*)| = |Res(P,Q)|. With |q| <= 2 this is weaker than 11.1 (2k log 2 against 2jx); with |q(b)| <= 1 it would lower the energy budget from 2dx to 2(d - j)x. Not proved; in the data |q(b)| exceeds 1 for some roots.

### 15.5 Where branch (A) stands
Dead if no inside root is deeper than Y1(tau)/j (15.2). Alive only with an inside root deeper than that, which needs a local cluster of outside roots (15.3). No proof that such a cluster is impossible for G < B: every soft bound for root counts at scale 1/j has an error of order sqrt(d), and the statement is an equality at Boyd's family. Two exact handles remain untested: (i) the function q = (A - h)/w^j, bounded by 2 with q(0) = +-1/M, whose values at the inside roots are the depths; (ii) Res(P, Q) with Q of degree d - 2j.
