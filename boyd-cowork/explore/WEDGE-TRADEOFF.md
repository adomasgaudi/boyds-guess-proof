Status: NINTH PASS IN PROGRESS (12 Dec 2026, one AI session, model Fable 5.2, AI-ONLY, unrefereed, floats uncertified). (T), (S1) and the joint flatness statement are NOT proved. Section 17: the (S1) tree at 1.3793 is complete for j = 1 to index 30 (only Boyd's paths and nine polynomials, one of them, x^6 - x^5 - 1, new to the lists) and clean for j = 2 to index 21 (j = 3, 4, 5 still running); off-lattice deviations from the alive j = 1 nodes are dead except along the limit path 1 + z^g in its first blocks, so (S1) for all j is reduced to the j = 1 and j = 2 trees plus the two-generator classes f = 1 +- z^g + e z^(m g + r), m <= 5 (17.4). The two-variable measures below theta^(3/2) are at least 27, not 18 (17.2). The series cannot bound the head of the Schur session's hypothesis; in the pool the head size is at most 1.68 j/d and exceeds their threshold for 31 to 87 per cent of the polynomials with j/d above 0.15 (17.5). Settled so far, modulo certification and a referee: floor M >= 1.349716 for every j (Theorem F, section 13), hence Boyd for k/d >= 0.2890; floor 1.359914 for j = 2..7 only. Sections 11-16: Late Deviation Theorem, Rotation Lemma, weak depth law, limit series (L1, L2), limit form of Boyd (L3), lattice relaxations, flatness, two-variable limit table with Lemma N. A usage note for the relaxations is in the shared notes folder (wedge-tradeoff-relaxation-howto.md).

Labels: [P] proved here on paper (unrefereed) / [N] numbers only / [S] sounds good, not tested beyond what is said / [DEAD] with reason / [C] cited from our own files.
Code: `explore/tradeoff_code/` (tlib.py and one script per check; python 3.12, numpy). Data: `curve_code/exact_table.pkl` (1258 entries) plus `search/small_G.csv` (317), merged: 1332 distinct polynomials, degree <= 33.

Notation (as BOYD-CURVE): theta = real root of x^3 = x + 1, B = theta^(3/2), phi^2 = phi + 1. P monic in Z[x], irreducible, P(0) = eps = +-1, non-reciprocal, degree d, k roots inside the circle and n = d - k outside, oriented so that k < n; t = k/d; M = Mahler measure; mu = 1/M; delta(M) = M - 1/M; Delta = d - 2k = n - k.
A = Blaschke product of the inside roots, h = Blaschke product of the reflected outside roots, A(0) = h(0) = mu, f = eps P/P* = A/h in Z[[z]], f = 1 + c_j z^j + ..., g = 1/f. W = (P - eps P*)/z^j, V = P + eps P*.
(T): log M >= (1 - t) log B. (S1): k < d/3 implies M >= M(x^7 - x + 1).

---------------------------------------------------------------------------------------------------

## 0. Ideas at a glance

| # | Idea | Label | Tight at Boyd's family | At x^4 - x - 1 | Sees k or t? |
|---|---|---|---|---|---|
| 1 | Agreement Lemma: f = f_0 mod z^N forces N <= min(k + n_0, n + k_0) | [P], 0 violations in 1332 x 4 tests | does not apply (N infinite) | equality (N = 3) | yes: k >= N - n_0 |
| 2 | Proximity Lemma: long agreement puts roots of P next to the model's roots | [P], checked on 4 examples | exact | holds, far from sharp at N = 3 | through the product over the k inside roots |
| 3 | Symmetry propagation; (T) when the inside roots are a regular k-gon | [P] given the Dufresnoy-Pisot list | equality | 1.88 per cent | class result |
| 4 | Phase identity log M = log M(W) - mean log abs(1 - g); winding of g is d - 2k | [P] identity | exact | exact | winding only; no inequality yet |
| 5 | Excess winding omega = (d - 2k - j)/k and (T_omega) | [N] | equality | 1.88 per cent | yes |
| 6 | Isolation route: a gap above theta gives (T) and Boyd for t >= t_0 | [P] as an implication; the gap is [S] | n/a | n/a | yes |
| 7 | Cloud picture: M is about theta times the measure of a non-reciprocal cloud | identity [P] (10.2); the first-order inequality is [DEAD] | identity | identity | yes |
| 7b | Depth law: agreement beyond 4 blocks forces M >= 1.4755 | [N] (10.3); for j = 1, 2 reduced to float SDP (11.3) | excluded | N = 3j | no, but it makes the descent finite |
| 13 | Late Deviation Theorem (11.1): late deviation from Boyd's series costs a factor X, X - 1/X = 1/(2 theta^2) | [P]; limit constant sharp [N] | excluded (it is the model) | N = 3: no information | no; uniform in j |
| 18 | Two-variable strip relaxation; floor M >= 1.349716 for every j; Boyd for t >= 0.2890 (13.1) | [P] + float SDP | excluded (Boyd is the floor's exception) | 1.3803 > floor | gives a range of t |
| 19 | Theorem L3: lim inf house^d >= sup abs(U/V); limit points of house^d for bounded j are >= 1.5268 (14.1) | [P sketch] (Bilu) | Boyd's family is the excluded constant sequence | n/a | acts on G directly |
| 20 | Lattice relaxation of any rank; third generator >= 1.41; pattern rho -> 0 valid for all large j (14.3, 14.4) | [P] as bounds + float, sampled | n/a | n/a | no |
| 21 | Joint flatness: k < d/3 and M <= B imply log M/((1-t) log G) <= 0.843 (15) | [N] exhaustive to degree 13; limit for bounded j [P sketch]; finite-degree routes [DEAD] | n/a (M = theta, t = 1/3) | n/a | yes: it is a bound on G |
| 22 | Two-variable limit: P = Pi(x^N, x), M, G, t, flatness from the branches; Lemma N (explicit 1/N error) (16) | [P sketch] + table [N] | Boyd's cubic is a row without xi | n/a | yes |
| 15 | Rotation Lemma and j-free relaxations: weak depth law 1.429 for every j (12.1-12.3) | [P] + float SDP | excluded | N = 3j: no information | no; uniform in j |
| 16 | Limit j -> infinity of an irregular node = geometric mean of complex j = 1 nodes (12.4) | [P sketch], 5 digits at m = 1 | n/a | n/a | no |
| 17 | Limit series: class bound of U/V is M(U + yV); dichotomy for sequences (12.5) | [P], one citation from memory | exact (M(P)) | exact | limit form of (T) has ratio >= 1.14 [N] |
| 14 | Smyth descent as a semidefinite programme (11.2) | method; reproduces Theorem S2 and the third-order table to 6 digits | exact (theta) | exact (class minimum) | no |
| 8 | Third-order Smyth classes in the class j = k | [N], needs a certificate | Boyd is the excluded class | would be the class minimum | yes, through 1 |
| 9 | M increases with the masses of the poles of (1 + g)/(1 - g) | [DEAD]: false, 46 of 317 | | | |
| 10 | Dirichlet energy sum m a_m^2 = k | [DEAD]: not tight, needs index > k | no | no | |
| 11 | 4 abs(P)^2 = abs(V)^2 + abs(W)^2 and superadditivity of geometric means | identity [P]; bound [DEAD]: gives sqrt(5)/2 | no | no | |
| 12 | Auxiliary functions, exterior powers, power-sum triangle inequality | [DEAD], reasons in section 6 | | | |

---------------------------------------------------------------------------------------------------

## 1. What (T) says

(T) is Boyd's bound for the geometric mean of the outside roots: (T) <=> (prod over outside roots of abs(beta))^(1/(d-k)) >= B^(1/d). The house is at least that geometric mean, so (T) implies Boyd. [P, one line.]
(T) holds for k = 1: the five Pisot units below B have degrees 3, 4, 5, 3, 6 and ratios log M/((1 - 1/d) log B) = 1, 1.0188, 1.0873, 1.3593, 1.1566 [N, `checks.py`; list is [C] BOYD-LIT-FIRSTHAND].

---------------------------------------------------------------------------------------------------

## 2. Proved on paper [P, unrefereed]

### 2.1 Agreement Lemma (a model-relative index lemma)
Let P_0 be a second polynomial of the setting (k_0 inside, n_0 outside, f_0 = eps_0 P_0/P_0*), P_0 not +-P. If f = f_0 mod z^N then
   N <= min(k + n_0, n + k_0).
Proof. A h_0 and A_0 h are finite Blaschke products of degrees k + n_0 and k_0 + n. f = f_0 mod z^N says A h_0 = A_0 h mod z^N (multiply by h h_0, both units of C[[z]]). If N exceeded the degree D of one of them, the two would share Schur parameters gamma_0 ... gamma_D; the D-th is unimodular for the product of degree D, so the Schur algorithm stops for both and they are equal; then f = f_0, so P P_0* = +-P* P_0 and P = +-P_0 (P irreducible, prime to P*). QED
P_0 = 1 gives the index lemma j <= min(k, n).
Use. Agreement to order N with Boyd's cubic in z^l (k_0 = l, n_0 = 2l) forces k >= N - 2l, n >= N - l, d >= 2N - 3l. So a polynomial close to Boyd's family in the sense of Smyth's series has many roots on both sides. In the class j = k (take l = k): N <= 3k, so f cannot follow Boyd's series beyond the third block.
Numbers [N, `agree.py`]: 1332 polynomials against the four models (cubic, reversed cubic, each with x -> -x) at l = j: 0 violations. The bound is attained by x^4 - x - 1 (N = 3 = k + 2j), x^7 - x + 1 (N = 4 = k + 2j), x^5 - x^4 + x^2 - x + 1 (N = 5), the sextic x^6 - x^5 + x^3 - x^2 + 1 (N = 4).
Limit: it bounds k and n from below separately; it does not bound the ratio k/d.

### 2.2 Proximity Lemma
Same hypothesis. D := (A h_0 - A_0 h)/z^N is analytic in the disc and abs(D) <= 2 on the circle, so abs(D) <= 2 inside. At a zero z_0 of A_0 and at a zero e_0 of h_0:
   abs(A(z_0)) <= 2 abs(z_0)^N / abs(h_0(z_0)),      abs(h(e_0)) <= 2 abs(e_0)^N / abs(A_0(e_0)).
abs(A(z_0)) is the product of the pseudo-hyperbolic distances from z_0 to the k inside roots of P. For Boyd's cubic in z^l: abs(z_0) = theta^(-1/l), abs(e_0) = theta^(-1/(2l)); for l = 1, h_0(1/theta) = c (1 + c)^2/(3 - c^2) with c = 1/theta (0.95661).
So agreement to order N pins roots of P to the model's inside roots within theta^(-N/l) and to its outside roots within theta^(-N/(2l)), in the product sense.
Numbers [N, `proximity.py`]: degree-30 example of BOYD-S-SMYTH section 5 (N = 8, k = 9): abs(A(1/theta)) = 0.046 against the bound 0.220; a root at distance 0.0245 from 1/theta; abs(h(e_0)) = 0.208 against 0.664. Also checked on x^7 - x + 1, x^4 - x - 1 and the sextic.

### 2.3 Symmetry propagation, and (T) for regular k-gons
Lemma. Let M < phi. If the set of inside roots is invariant under multiplication by exp(2 pi i/m), then P(x) = R(x^m).
Proof. A is a power series in z^m. Let i be the first index not divisible by m with h_i != 0. Then [z^i] f = [z^i](A/h) = -h_i/mu, because below index i the series 1/h has only terms of index divisible by m, its term at i is -h_i/mu^2, and A has only terms of index divisible by m. This is an integer and abs(h_i) <= 1 - mu^2 (Schwarz-Pick), so abs(h_i/mu) <= delta(M) < 1 and h_i = 0. So h, hence f, is a series in z^m: P(zx)/P*(zx) = P(x)/P*(x) for z = exp(2 pi i/m); P is prime to P*, so P(zx) = z^d P(x). QED
Corollary (T in one class). If the inside roots of P are the k-th roots of one real number, then (T) holds, with equality only for Boyd's family. Proof: if M >= phi then M > B. Otherwise P = R(x^k), R has one root inside, so M is a Pisot unit of degree d/k and section 1 applies. (C*) holds in this class too.
Numbers [N, `checks.py`]: 446 data polynomials have a rotation-invariant inside set with m > 1; all are of the form R(x^m).
The mechanism is quantisation: an integer equals delta(M) times a Schur-bounded number. It is the same mechanism as "abs(c_j) >= 2 implies M >= phi" (BOYD-CURVE 4.2). It needs exact symmetry; for a nearly regular k-gon the impure part of h is slaved to that of A (A_impure = f_pure h_impure up to the first impure index of f) but no gap follows without a bound on the coefficients of f. [S]

### 2.4 Phase identity
On the circle g = eps P*/P is unimodular with winding number d - 2k, and 1 - g = z^j W/P. Jensen gives
   log M(P) = log M(W) - mean over the circle of log abs(1 - g) = log M(W) + (1/2) mean log((1 + tau^2)/4),
tau = -i V/(z^j W) real on the circle, tau = cot(psi/2), psi = arg g. Also 4 abs(P)^2 = abs(V)^2 + abs(W)^2 on the circle (V/(z^j W) is purely imaginary there). M(W) includes the leading coefficient abs(c_j).
tau = -(4/c_j) sin(j theta) + (lower trigonometric terms) + sum over the circle roots z of W of m_z cot((theta - theta_z)/2), with m_z = -P(z)/(z^(j+1) W'(z)).
Two limits fall out [P]:
- no poles (W constant): (1/2) mean log((1 + 16 sin^2)/4) = log((1 + sqrt 17)/4). This is Lemma S1's constant (1.28078).
- poles on a fine comb (cot(n theta/2), n large): averaging the fast variable gives (1/2) mean log(1 + 4 sin^2) = log phi. This is the frequency-separated cow.
So log M is a functional of a real function tau with at least Delta poles, and (T) asks how it grows with the number of poles per period of the sine term. No inequality is derived from this yet.
Numbers [N, `checks.py`]: identity and the 4 abs(P)^2 formula hold to 1e-5 and 1e-13 at Boyd's cubic, x^12 + x^8 - 1, x^4 - x - 1, x^7 - x + 1; winding = d - 2k in all four. For Boyd's cubic: tau = 4 sin(theta) + cot((theta - pi)/2), one pole of mass 1.

### 2.5 Winding comparison
Two unimodular functions on the circle with abs(u - v) < 2 everywhere have the same winding number. So if abs(f - f_0) < 2 on the whole circle then d - 2k = n_0 - k_0; for Boyd's model in z^j that gives d - 2k = j <= k, i.e. k >= d/3. Equivalently: if Delta != j, the integer polynomial P P_0* + eps eps_0 P* P_0 has at least abs(Delta - j) roots on the circle. [P]
This is the exact place where k/d enters Smyth's method: closeness of f to the model INSIDE the disc (a prefix) says nothing about k/d; closeness ON the circle forces k >= d/3. The gap between the two is the hugging roots of section 4.

### 2.6 Isolation implies a range of t
If no polynomial of the setting has theta < M < m_0, then (T) and Boyd hold for all t >= t_0 = 1 - log m_0/log B. [P; M = theta only for Boyd's family, t = 1/3.] More generally it is enough that every P with M < m_0 has k >= d/3.

| m_0 | what it is | t_0 | status of the gap |
|---|---|---|---|
| theta + 0.00026031 | Dixon-Dubickas theta_2 | 0.33287 | [C], this is R5 |
| 1.3497161 | M(x^5 - x^4 + x^2 - x + 1), second smallest in all data | 0.28901 | open; 0 data points in between |
| 1.3793672 | M(x^7 - x + 1) = (S1) | 0.23749 | open; 33 distinct values strictly between theta and it in data, all with t >= 1/3 (`checks.py`) |

---------------------------------------------------------------------------------------------------

## 3. Looks good (numbers)

### 3.1 Excess winding and (T_omega)
omega := (d - 2k - j)/k. It is invariant under x -> x^m. k omega = Delta - j is the winding number of f_0/f for Boyd's model f_0 in z^j, i.e. how many more times P winds than the model it starts like.
Boyd's family: omega = 0. All trinomials x^(3m+1) - x +- 1 (k = m, j = 1): omega = 1, and so do x^4 - x - 1 and x^7 - x + 1. The family d = 3m, k = m, j = 1: omega = (m - 1)/m.
(T_omega): if omega >= 0 then log M >= ((2 + omega)/(3 + omega)) log B, i.e. log M >= ((d - j)/(d - j + k)) log B.
- (T_omega) implies (T) (because 1 - t <= (2 + omega)/(3 + omega), with equality when j = k). At omega = 0 it is Smyth's theorem.
- [N, `tomega.py`] 1117 data polynomials have Delta >= j. No violation. Smallest ratios: 1 (Boyd), 1.0167 (x^7 - x + 1), 1.0182 (x^10 - x - 1), 1.0188 (x^4 - x - 1), then the trinomials up to 1.0207, then 1.0204 (sextic, omega = 1/2).
- [N, `omega.py`] smallest M with omega >= x: x = 0: theta. 1/2: 1.359914. 2/3: 1.370227. 3/4: 1.374571. 1: 1.379367. 2: 1.443269. 8/3: 1.481785. 3: 1.501595. 7/2: 1.518419. 9/2: 1.544434. 5: 1.573679. 7: 1.601756. 27: 1.618033. Monotone by construction; the values at integer omega = 1, 2, 3 are x^7 - x + 1 and the reversed Pisot numbers of degree 5 and 6.
- Related, weaker: (S0) Delta > j implies M >= M(x^6 - x^5 + x^3 - x^2 + 1) (1.359914). In data the only values below it are theta (Delta = j) and 1.3497161 (Delta < j).
Caveat: (T_omega) is stronger than (T), so it is more likely to be false. It is listed because omega, not t, is the variable in which the near-extremal polynomials line up (all trinomials on omega = 1), and because section 4 explains why omega should cost.

### 3.2 The class j = k at third order
In the class j = k the Agreement Lemma gives N <= 3k. So if f is a series in z^k up to z^(3k) (regular to third order), its class (b, e) in BOYD-S-SMYTH section 4 is not Boyd's. By that table (grid, NOT certified) every other class has minimum at least M(x^4 - x - 1), attained. So, given a certificate for the third-order table:
   j = k and f regular to third order imply M >= M(x^4 - x - 1), hence (T) and Boyd for t >= 0.23593 in that sub-class, with x^4 - x - 1 extremal.
Not covered: irregular f (data: the (C*) counterexample 1 is irregular with j = k), and j < k, where N may reach k + 2j > 3j (x^7 - x + 1 does).

---------------------------------------------------------------------------------------------------

## 4. Sounds good

### 4.1 The cloud picture (why winding should cost)
By 2.2, if f follows Boyd's series to order N >> l, then l inside roots of P sit next to the model's and 2l outside roots next to the model's. The other roots form a cloud: k - l inside, n - 2l outside, both at least N - 3l by 2.1. Then M is about theta times the Mahler measure X of the cloud, and M < m_0 forces X < m_0/theta, e.g. X < 1.0189 for m_0 = 1.3497161: the cloud hugs the circle.
The winding number of the cloud is (n - 2l) - (k - l) = Delta - l = k omega. So omega != 0 says the cloud is non-reciprocal in the winding sense, and Smyth's theorem says a non-reciprocal integer polynomial costs at least theta. The cloud is not an integer polynomial, so this is only a picture. A proof would need a Smyth inequality for the quotient f/f_0, which is an integer series 1 + c z^N + ... equal to (A h_0)/(A_0 h).
What is missing, precisely: a lower bound for the measure of the cloud in terms of its winding number, using the integrality of f/f_0. The first-coefficient bound applied to f/f_0 gives nothing (it bounds M theta from below by 1.2808).

### 4.2 Isolation by machine
Target: no measure in (theta, 1.3497161), which by 2.6 gives Boyd for t >= 0.28901. Plan: (a) certified Smyth descent (interval branch and bound on the Schur systems of BOYD-S-SMYTH sections 3-4) to a depth N_0; all branches except Boyd's prefix should die; (b) for the side branches of Boyd's prefix at depth N > N_0, use 2.1 and 2.2 (roots pinned, cloud of at least N - 3l roots on each side) and Parseval for A h_0 - A_0 h, whose N-th coefficient is c mu/theta. Smyth's thesis did (b) by hand for a gap of 0.00029. Not started. Risk: (b) may need the cloud bound of 4.1.

### 4.3 Limit pairs
(L) of BOYD-CURVE in the present language: for a limit family the outside product h tends to a Schur function that is not inner. For such pairs (Bg, Sm) with abs(Sm) <= abs(Bg) on the circle, abs(Bg)^2 - abs(Sm)^2 is a non-negative integer Laurent polynomial, so its geometric mean is >= 1, and superadditivity of the geometric mean gives M(Bg) >= sqrt 2 [P, three lines; same constant as BOYD-JK Prop. 5]. Reaching phi needs a Dufresnoy-Pisot argument; not found.

---------------------------------------------------------------------------------------------------

## 5. Tightness table

| Tool | Boyd's family | x^4 - x - 1 (t = 1/4) |
|---|---|---|
| Agreement Lemma | not applicable | equality, N = 3 |
| Proximity Lemma | exact (distance 0) | true, loose (0.067 against 0.899) |
| Symmetry propagation / k-gon class | equality in (T) | in the class; ratio 1.0188 |
| Phase identity | identity | identity |
| (T_omega) | equality | 1.0188; nearer case x^7 - x + 1 at 1.0167 |
| Superadditivity bound | sqrt(5)/2 against theta: dead | same |
| Dirichlet energy | not tight (0.396 against 1 at index 2k) | not tight |

---------------------------------------------------------------------------------------------------

## 6. Dead ends

1. Mass monotonicity. In the class j = k all poles of tau have positive mass; scaling the masses by s and following the k inside zeros, M_s is NOT monotone in s: 46 of 317 tested polynomials (`massmono.py`), e.g. x^15 - x^9 + 1: M_s = 1.3741 at s = 0, 1.3642 at s = 1. At s = 0 the value is (1 + sqrt 17)/4 only for the Boyd-like ones.
2. Dirichlet energy. For a Blaschke product of degree k, sum m a_m^2 = k. It is the only analytic identity that carries the degree, but it constrains coefficients only beyond index k (a_m^2 <= k/m), while Smyth's argument lives at indices j and 2j with j <= k. At Boyd's cubic the truncated sum at index 2 is 0.396 against the bound 1.
3. Superadditivity. From 4 abs(P)^2 = abs(V)^2 + abs(W)^2: M(P)^2 >= (M(V)^2 + M(W)^2)/4 = 5/4 when W is cyclotomic. A one-integer argument; cannot be tight.
4. Auxiliary functions (Smyth, Flammang-Rhin-Wu style) for log M with a weight on t: they give bounds proportional to d, and any pointwise inequality log+ abs(z) >= c + ... fails near the circle. They cannot see a statement that is flat in d.
5. Exterior powers. The polynomial with roots a_i a_j has measure theta at Boyd's cubic (tight), but for general d its measure grows like G^(n^2/d); Smyth's bound for it is empty. Any construction that is not invariant under x -> x^m dies this way.
6. Power sums with the triangle inequality (D_m = s_m - s_(-m), first non-zero at m = j): gives about delta(M) >= 1 - 2(1 - t) log G (0.16 at t = 0 under G < B), weaker than the Schur bound 1/2. Same failure as BOYD-CURVE dead end 3 (phases dropped).
7. A monotone law in sigma = Delta/j: the infimum over sigma >= x stays below 1.38136 for every x (family d = 3m, k = m, j = 1). omega is the variable that separates; sigma is not.
8. Reading k/d from a prefix plus the Agreement Lemma alone: the lemma bounds k and n from below, never the ratio.

---------------------------------------------------------------------------------------------------

## 7. Constants

- 0.95661 = c (1 + c)^2/(3 - c^2), c = 1/theta: value of Boyd's outside Blaschke product at 1/theta (2.2). Derived.
- 1.28078 = (1 + sqrt 17)/4; sqrt(5)/2; phi: derived in 2.4 and section 6.
- 1.3497161 = M(x^5 - x^4 + x^2 - x + 1); 1.3599141 = M(x^6 - x^5 + x^3 - x^2 + 1); 1.3793672 = M(x^7 - x + 1); 1.3802776 = M(x^4 - x - 1). Identified.
- t_0 values 0.28901, 0.27117, 0.23749, 0.23593: 1 - log m_0/log B for the four measures above. Derived.
- 1.0167 = 4 log M(x^7 - x + 1)/(3 log B). Derived.
- 46 of 317, 1117, 1332, 446: counts from the scripts named.

## 8. Next steps, in order of value per hour

1. Referee 2.1-2.3 (short proofs). Check whether the Agreement Lemma is in Dixon-Dubickas or Smyth's thesis.
2. Extend the data for (T_omega) where it is nearest: omega = 1 with j < k, degrees 31-45, by a Smyth-tree search on f (not height enumeration). One counterexample kills it; none found raises it above (T) as the target.
3. Certify the third-order table (3.2). Then try the same argument for j < k with the bound N <= k + 2j, i.e. depth 2 + k/j.
4. The cloud inequality of 4.1 for the smallest case: l = 1, cloud winding 1. If it gives any constant above 1, isolation (4.2) follows for the Boyd branch.

## 9. Files

`explore/tradeoff_code/`: stress.py, stress6.py, stress2.py (10.1; pickles stress_stage1*.pkl, stress_stage2*.pkl), cloud.py (10.2); tlib.py (series, models, agreement, loaders); agree.py (2.1); proximity.py (2.2); checks.py (2.3, 2.4, section 1, list of measures below 1.3795); omega.py, tomega.py (3.1); wedge_tab.py (wedge polynomials sorted by the (T) ratio, with N and the bound); massmono.py (dead end 1). Each runs in under a minute on one core from that folder.

---------------------------------------------------------------------------------------------------

## 10. Second pass (same day): stress test of (T_omega), and the cloud inequality

### 10.1 Stress test, degrees 31-45 [N]
Pool (`stress.py`, `stress6.py`): every monic polynomial with coefficients +-1, constant term +-1 and 3, 4 or 5 terms, degree 31-45; every x^n A(x) + C(x) with A monic of degree <= 5 and C of degree <= 5, both of height 1, total degree 31-45; every 6-term +-1 polynomial of degree 31-33. Float sieve M < 1.53 (companion eigenvalues): 88924 + 23044 survivors. Then (`stress2.py`) exact factorisation with python-flint; every irreducible non-reciprocal unit factor is kept, whatever its degree: 22718 distinct factors, 15902 of degree >= 31.
Result: 0 violations of (T_omega), 0 violations of (T). Nothing new comes near: at degree >= 31 the smallest ratios of (T_omega) are 1.0167 (x^7 - x + 1 in x^5), 1.0182 (x^10 - x - 1 in x^4), 1.0188 (x^4 - x - 1 in x^8), then the trinomials with omega = 1 (1.0192 to 1.0209) and the sextic in x^7 (1.0204). Smallest M in the wedge: M(x^7 - x + 1). Smallest G in the wedge: 1.7753, from x^5 - x^4 - x^3 + x^2 - 1 and its images.
Limits of the test: (a) a small factor hidden behind a non-cyclotomic cofactor is lost by the sieve M(P) < 1.53; (b) the pool is sparse polynomials and two-block families, not all polynomials; (c) roots are floating point, the smallest distance from the circle is not certified (factors with a root within 1e-7 of the circle would have been reported; none was). The planned Smyth-tree search on f was not written; this pool is its cheap substitute.

### 10.2 The cloud identity (CORRECTED in 11.1: the first-order inequality is alive with 1/(2 theta^2) in place of 1/2)
Let f = f_0 mod z^N and f/f_0 = 1 + e z^N + ..., e a non-zero integer (f/f_0 is an integer series). Put x = mu/mu_0 = M_0/M (for Boyd's model x = theta/M; 1/x is the measure of the cloud of 4.1).
Identity [P]. e x = [z^N](A/A_0 - h/h_0), the Taylor coefficient at 0.
Proof. A h_0 - A_0 h = A_0 h_0 (A/A_0 - h/h_0) and A/A_0 - h/h_0 = O(z^N), A_0(0) h_0(0) = mu_0^2; on the other side A h_0 - A_0 h = (f - f_0) h h_0 = e mu mu_0 z^N + ... QED
Move the contour from a small circle to the unit circle:
   e x = (I_A - I_h) - R,
I_A - I_h = N-th Fourier coefficient on the unit circle of the function A conj(A_0) - h conj(h_0) (a difference of two unimodular functions: the cloud part), R = sum of the residues of z^(-N-1)(A/A_0 - h/h_0) at the zeros of A_0 and h_0 (the displacement part: it is A(z_0)/z_0^N and h(e_0)/e_0^N up to fixed factors, i.e. exactly the quantities bounded in the Proximity Lemma, which are of size 1, not small).
The hoped-for inequality was "the cloud part is at most about 2(1 - x^2), so x <= 2(1 - x^2), M >= theta (1 + sqrt 17)/4". It fails because the integer e is carried by the displacement part, not by the cloud [N, `cloud.py`; identity confirmed to 4 digits in all 11 cases]:

| polynomial | N | e x | cloud part | displacement part |
|---|---|---|---|---|
| x^4 - x - 1 | 3 | 0.9597 | +0.3091 | +0.6506 |
| x^7 - x + 1 | 4 | 0.9604 | -0.2745 | +1.2348 |
| sextic 1.3599 | 4 | 0.9741 | -0.3634 | +1.3375 |
| quintic 1.3497 | 5 | -0.9815 | -0.1406 | -0.8408 |
| degree-30 example | 8 | -0.6819 | -0.0641 | -0.6178 |
| stress, N/j = 9 (d = 38, k = 14, j = 2) | 18 | 0.8745 | +0.2904 | +0.5841 |

In words: a root of P sitting within theta^(-N) of the model's root produces an integer at index N by itself; the cloud need not pay for it. So no bound on M comes from the first deviating coefficient. What is left is a Pisot-type problem: the coefficients of f/f_0 at indices m >= N are (cloud part, square-summable in m) minus (rho_0 theta^(m/l) + oscillating terms of size theta^(m/(2l))), and all of them are integers. Smyth's isolation of theta must come from there. Not attempted.

### 10.3 Depth law [N]
In the 22718 factors: every polynomial other than Boyd's family that agrees with one of Boyd's four models beyond 4 blocks (N > 4j) has M >= 1.475517 (attained at d = 10, k = 4, j = 1, N = 6); in the wedge, N > 4j forces M >= 1.502345 (d = 10, k = 3, j = 1, N = 5). 134 distinct factors have N > 4j, 34 of them in the wedge. The first data set (1332 polynomials) agrees: its smallest M with N > 4j is the same 1.502345. So every measure below 1.4755 in the pool has N <= 4j: the quintic 1.3497 has N = 5j/2, the sextic 1.3599 and x^7 - x + 1 have N = 4j.
If true, a certified Smyth descent of depth 4 blocks sees every wedge polynomial with M < 1.5023. The two constants are unexplained (not identified).
This is the opposite of what 4.1 guessed for small N, and consistent with it for large N: late deviation is expensive.

### 10.4 Updated next steps
1. Prove the depth law in the simplest case j = 1: f = f_0 mod z^5 and P not the cubic imply M >= some constant above theta. By 2.1 this needs k >= 3 and n >= 4, so it is a statement about degree >= 7; by 10.2 it must use at least two consecutive integers e_N, e_(N+1) of f/f_0, not one.
2. Certify the third-order table and run the descent to depth 4 with interval arithmetic (4.2 (a)); the depth law says where to stop.
3. A real Smyth-tree search on f for omega = 1, j < k, degrees 31-45, to replace the sparse pool of 10.1.

---------------------------------------------------------------------------------------------------

## 11. Third pass (same day): the Late Deviation Theorem, the descent as an SDP, the depth law for j = 1, 2

### 11.1 Late Deviation Theorem [P, unrefereed]
Setting. P_0 a model (here Boyd's cubic in z^l, l = j; c = 1/theta, A_0(0) = h_0(0) = c). f = f_0 mod z^N and f/f_0 = 1 + e z^N + ..., e a non-zero integer. S := A h_0, T := A_0 h (finite Blaschke products, S(0) = T(0) = mu c). x := mu/c = theta/M.

Step 1 (Schur). S = T mod z^N, so S and T share the Schur parameters gamma_0 .. gamma_(N-1), and S_N - T_N = (gamma_N(S) - gamma_N(T)) prod_{i<N} (1 - gamma_i^2). The left side is e mu c (10.2). Hence
   abs(e) x c^2 <= 2 prod_{i<N} (1 - gamma_i^2).
Step 2 (Schur's inequality). prod_{i<N} (1 - gamma_i^2) <= 1 - sum_{i<N} S_i^2. (The product is the minimum of norm(p)^2 - norm(P_+(conj(S) p))^2 over polynomials p of degree N - 1 with leading coefficient 1; take p = z^(N-1).) So
   (star)   abs(e) x c^2 <= 2 (1 - sum_{i<N} S_i^2).
Step 3 (the prefix carries mass x^2). Let Sig be the common prefix of S and T (degree < N) and psi := the prefix of A_0 h_0, norm(psi) <= 1. Then <Sig, psi> = <A h_0, A_0 h_0> - <A h_0, tail of A_0 h_0> >= <A, A_0> - t_N, t_N := norm of the tail of A_0 h_0 from index N on. And <A, A_0> = mean over the circle of A/A_0 = x + sum over the zeros z_0 of A_0 of A(z_0)/(z_0 A_0'(z_0)). By the Proximity Lemma abs(A(z_0)) <= 2 c^(N/l)/kappa_0, kappa_0 = c(1 + c)^2/(3 - c^2); abs(z_0 A_0'(z_0)) = l c/(1 - c^2); l zeros. So
   sum_{i<N} S_i^2 >= (x - eps)^2,   eps = eps(N/l) := 2 (1 - c^2) c^(N/l - 1)/kappa_0 + t_ceil(N/l),
t_n = tail norm of the degree-3 Blaschke product of the cubic (t_10 = 0.21236, t_20 = 0.04678, t_30 about 0.011, decays like c^(n/2)).

Theorem. abs(e) x / theta^2 <= 2 (1 - (x - eps(N/j))^2) whenever x > eps(N/j).
Nothing is assumed about regularity, about k, or about j. Consequences (`late.py`):

| N/j at least | 14 | 16 | 20 | 23 | 24 | 28 | 32 | 40 | 46 | 60 | limit |
|---|---|---|---|---|---|---|---|---|---|---|---|
| M at least (abs(e) = 1) | 1.3462 | 1.3883 | 1.4534 | 1.4755 | 1.4873 | 1.5038 | 1.5131 | 1.5218 | theta^(3/2) | 1.5266 | 1.526812 |

- Limit: M >= theta X, X - 1/X = abs(e)/(2 theta^2). For abs(e) = 1 this is 1.526812; for abs(e) = 2 it is X = theta, M >= theta^2.
- Corollary A [P]. If N >= 46 j then M > theta^(3/2), so Boyd's bound holds for P whatever k is.
- Corollary B [P]. If N >= 23 j then M >= 1.4755 (the constant of the depth law).
- Corollary C (isolation mechanism) [P]. A sequence of distinct polynomials whose series converge coefficientwise to Boyd's series has lim inf M >= 1.526812. So below 1.5268 the measures cannot accumulate along Boyd's branch of the descent tree; accumulation needs a limit series that is not the series of a polynomial (for the trinomials it is 1 + z).
- The same proof works for any model P_0 with simple inside roots: the limit is M >= M_0 X, X - 1/X = abs(e)/(2 M_0^2). [P, constants not worked out.]
Tightness: the model is Boyd's family itself, which is excluded (f = f_0). At x^4 - x - 1 (N = 3) the theorem says nothing. The limit constant is sharp for the relaxation: the semidefinite bounds of 11.2 converge to 1.526813 (N = 52..54: 1.526737, 1.526692, 1.526709 and 1.526886, 1.526934, 1.526916 for e = -1, +1).
Numbers: (star) checked on 3000 stress factors and four named examples: 0 violations; S_N - T_N = e mu c to 4 digits.
Why 10.2 was wrong: there the cloud part was compared with 2(1 - x^2) through A/A_0 and h/h_0 separately, and the displacement term looked uncontrolled. Working with the products A h_0 and A_0 h, which are genuine Schur functions, the displacement is paid for by the factor c^2 = A_0(0) h_0(0) on the left side: the true first-order inequality is x/theta^2 <= 2(1 - x^2), not x <= 2(1 - x^2).

### 11.2 The Smyth descent as a semidefinite programme
For a prefix (1, c_1, .., c_N) the class bound is m = 1/max{mu : there are real h_1..h_N with norm(T_N(h)) <= 1 and norm(T_N(c) T_N(h)) <= 1, h_0 = mu}, T_N the lower triangular Toeplitz matrix. (Schur's criterion for both h and A = f h; the feasible set is convex, so real h suffices and the problem is an SDP.) `sdp.py` (cvxpy + Clarabel, float, accuracy about 1e-6).
- It reproduces Theorem S2 (theta, 1.465571, 1.748417 against the certified 1.748405) and replaces the uncertified grid of BOYD-S-SMYTH section 4: third-order class minima are 1.380278 = M(x^4 - x - 1) and 1.401268 exactly as in the data, and theta for Boyd's two classes.
- The bound is quasi-convex in the last coefficient, so the children of a node are an interval of integers (`side.py`).
- The full tree for j = 1 below 1.4755 has 4, 8, 16, 28, 44, 65, 94 nodes at depths 2..8 (`tree.py`); it does not die, because every polynomial with smaller M is an infinite path.

### 11.3 Depth law for j = 1 and j = 2 [P for N >= 23 j; float SDP below]
First-deviation bounds (prefix = Boyd's series up to index N - 1, then Boyd's coefficient +- 1), j = 1 (`firstdev.py`):
N = 2: theta. 3: 1.380278. 4: 1.352399. 5: 1.448946. 6: 1.429034. 7: 1.447168. 8: 1.485633. 9: 1.460383. 10: 1.502757. 11: 1.497415. 12: 1.491353. 13: 1.503158. 14: 1.498869. 15..26: between 1.509 and 1.524. Deviations by +-2: at least 1.569588 for N >= 5 (N = 4: 1.409872).
Side branches at threshold 1.475 (`side.py`, `sidej.py`): for j = 1 only N = 5, 6, 7, 9 survive their first node; their subtrees have 2, 11, 6, 5 nodes and are dead at depths 7, 12, 13, 14. For j = 2 (regular and irregular N from 9 to 46): only N = 9, 10, 11, 12, 13, 14, 18 survive the first node; all subtrees are dead, the deepest at index 28.
So, for j = 1 and j = 2: if f follows Boyd's series beyond 4 blocks (N > 4j) and P is not in Boyd's family, then M >= 1.475. Proof status: N >= 23 j by Corollary B; 4j < N < 23j by the float SDP runs above (not certified; smallest margin is the gap between 1.475 and the true minimum 1.475517).
For j = 3 only first-deviation bounds were computed (N = 13..36): all at least 1.429034, the minimum again at N = 6j; irregular N give 1.4508 to 1.4786.
Open: all j at once for 4j < N < 23j. The first-deviation bound seems to be at least 1.429034 for every j and N > 4j (j = 1, 2, 3 checked), which would give the weaker uniform law M >= 1.429 without any subtree.

### 11.4 What this does for Boyd and for the wedge
- New unconditional class [P]: Boyd's bound for every P with N >= 46 j. It is a thin class (it contains no polynomial of the data), but it is the first statement here that closes Boyd's branch of the descent uniformly in j.
- (S1) and the isolation gap. With 11.1 the descent along Boyd's branch is finite for each j. What remains for "no measure in (theta, 1.3497)" is (a) the irregular classes at depth N <= 4j for all j, and (b) 4j < N < 23j for all j. For j = 1 both are finite SDP computations and (b) is done in float.
- Visibility. For j = 1, 2: a polynomial outside Boyd's family with M < 1.475 leaves Boyd's series within 4 blocks. The wedge value 1.5023 of 10.3 is not reachable this way: being in the wedge is not a property of a prefix, and below 1.5023 there are non-wedge polynomials with N > 4j.

### 11.5 Constants
- 1.526812 = theta X, X = 1/(4 theta^2) + sqrt(1 + 1/(16 theta^4)). Derived (11.1).
- 23, 28, 46: least N/j at which the closed form of 11.1 exceeds 1.4755, 1.5023, theta^(3/2). Derived (`late.py`).
- 1.448946, 1.429034, 1.447168, 1.460383, 1.352399: first-deviation SDP bounds at N = 5, 6, 7, 9, 4 (j = 1). Unexplained (not identified as measures).
- 1.401268: third-order class minimum; equals the data value 1.40127 of BOYD-S-SMYTH. Not identified here.

### 11.6 Next steps
1. Referee 11.1 (one page). Then work out the constants for a general model P_0; the statement "M_0 X(M_0) is the least accumulation value along the branch of P_0" is the analogue of the Dufresnoy-Pisot description of limit points.
2. Certify the float SDP runs of 11.3 (rational dual certificates; 8 + 13 subtrees, matrices up to 30 x 30).
3. Uniform j for 4j < N < 23j: sharpen Step 3 (the loss is all in eps; the SDP values show the truth is above 1.429 already at N = 5j), or find the scaling limit of the SDP in N/j.
4. Limit series that are not polynomial series (1 + z and its relatives): the only place where measures below 1.5268 can accumulate. (S1) lives there.

### 11.7 Files added
`tradeoff_code/`: sdp.py (class bound), tree.py (full tree, j = 1), side.py, sidej.py (side branches), firstdev.py, firstdev2.py, firstdevj.py (first-deviation bounds), late.py (closed form of 11.1 and checks of (star)); logs side_1.475.log, sidej2_13_18.log; pickles tree_1.4755.pkl, side_*.pkl. cvxpy 1.9.4 was installed with pip for this.

---------------------------------------------------------------------------------------------------

## 12. Fourth pass (12 Dec 2026): all j at once, and the limit series

Asked: (item 3) the depth law for all j in the range 4j < N < 23j; (item 4) limit series that are not polynomial series. Ideas first; nothing here is refereed and no semidefinite run is certified.
Vocabulary. w = z^j. A deviation at index N is REGULAR if j divides N, HALF-REGULAR if N is an odd multiple of j/2, IRREGULAR otherwise. Write N = m j + r, 0 <= r < j (m = number of full blocks). "First-node bound" = class bound of the prefix (Boyd's series up to index N - 1, then Boyd's coefficient + e), as in 11.3.

### 12.1 Rotation Lemma: prefixes in z^j cost exactly what they cost for j = 1 [P]
Lemma. Let c = (1, c_1, .., c_N) with c_i = 0 unless j divides i. Then the class bound of c equals the class bound of the j = 1 prefix (1, c_j, c_2j, .., c_(j floor(N/j))).
Proof. If h is feasible for c (11.2), so is h(zeta z) for every j-th root of unity zeta, because c(zeta z) = c(z); the feasible set is convex, so the average over zeta is feasible, has the same h_0, and is a series in w. For a series in w both Toeplitz conditions split into j copies of the conditions for j = 1 (one copy per residue class of the index), the longest being the class of 0. QED
Consequences. (a) Every regular first node has the j = 1 value of 11.3: at N = m j the bound is 1.448946, 1.429034, 1.447168, 1.485633, 1.460383 for m = 5..9, and at least 1.4913 for m >= 10. Checked: j = 3, N = 18 gave 1.429034 in the third pass. (b) The same averaging over the subgroup of order g = gcd(j, N) shows that the node (j, N) has the value of the node (j/g, N/g). So only gcd(j, r) = 1 matters, and the half-regular nodes of every j are the nodes of j = 2.

### 12.2 Irregular nodes: two relaxations that do not depend on j or r [P as bounds; values float]
Split h by residues: h = sum over s of z^s h_s(w). The compression of the contraction T_N(h) to a set of coordinates is a contraction, and the coefficients of A = f h below index N are those of a(w) h, a = Boyd's j = 1 prefix; at index N the term e h_0 is added.
First relaxation (inputs z^(qj), outputs in the residues 0 and r). Unknowns u = h_0, v = h_r, series in w of order m: the column (u, v) and the column (a u, a v + e u_0 w^m) are Schur prefixes. Maximise u_0. (`vec.py`.)
Second relaxation (inputs z^(qj) and z^(qj+r), outputs in the residues 0, r, 2r). Unknowns u = h_0, v = h_r, v_2 = h_(2r), v_- = h_(j-r). The block matrix
   [ T(u)  S T(v_-) ; T(v)  T(u) ; T'(v_2)  T'(v) ]
(S = shift by w; third row cut at order m - 1 if 2r < j, replaced by [T(v_2)  S T(v)] if 2r > j) is a contraction, and so is the same matrix built from a u, a v + e u_0 w^m, a v_2, a v_-. Valid for gcd(r, j) = 1 and j >= 3 (the residues 0, r, 2r are then distinct; if v_2 and v_- happen to be the same function, treating them as independent only weakens the bound). The substitution v -> lambda v, v_2 -> lambda^2 v_2, v_- -> conj(lambda) v_- shows that the value depends on abs(e) only, so one number covers all four of Boyd's models and both signs of e. (`vec2.py`.)

| m (blocks before the deviation) | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| first relaxation | 1.364069 | 1.365870 | 1.368591 | 1.370811 | 1.371478 | 1.374844 | 1.375118 | 1.375179 | 1.375789 | 1.376221 | 1.376786 |
| second relaxation (2r < j; the case 2r > j agrees to 4 digits) | 1.438407 | 1.443860 | 1.463838 | 1.470726 | 1.471823 | 1.493999 | 1.495193 | 1.498775 | 1.502478 | 1.504578 | 1.512145 |
| true first node, j = 3..7, one sign model, both e (`irreg.py`) | 1.4508 to 1.4625 | 1.4591 to 1.4726 | | | | | | | | | |

Second relaxation for m = 15..18: 1.512458, 1.512917, 1.515519, 1.517156. The first relaxation saturates at 1.3774 (m = 26) and is [DEAD] as a route to 1.475; with abs(e) = 2 it tends to theta^(3/2) (1.524627 at m = 26), see 12.7. The second relaxation loses about 0.02 against the true values and is the working tool.

### 12.3 Uniform depth law, weak form [P + float SDP, uncertified]
Statement. For every j: if f agrees with one of Boyd's four models in z^j up to order N > 4j and P is not in Boyd's family, then M >= 1.429 (the value 1.429034 of the regular node N = 6j).
Proof. Regular N: 12.1 (a) and the j = 1 table of 11.3 for 5 <= m <= 18. Irregular N with j/gcd(j, N) >= 3: second relaxation, at least 1.438406 for 4 <= m <= 18. Half-regular N: the j = 2 nodes at odd N for both inequivalent sign models (`half.py`, `firstdev_j2_all.log`): 1.452561, 1.473568, 1.499826, 1.496280, 1.491241, 1.507483 (model with series 1 + z^2 + z^4 + ..) and 1.461096, 1.458751, 1.464184, 1.481701, 1.498456, 1.512399 (model 1 + z^2 - z^8 ..) for m = 4..9, and at least 1.475 for 10 <= m <= 18 (third pass). N >= 19 j: the closed form of 11.1 gives 1.4439. QED (modulo certification of about 90 small semidefinite programmes, matrices up to about 60 x 40.)
So, for every j, a polynomial outside Boyd's family with M < 1.429 leaves Boyd's series within four blocks. All known measures below 1.429 do (quintic 1.3497: N = 5j/2; sextic 1.3599 and x^7 - x + 1: N = 4j; x^4 - x - 1: N = 3j).
The strong form (1.475, section 10.3) is open for j >= 3: irregular first nodes with m = 4, 5 have true values 1.45 to 1.47 and survive, so their subtrees are needed, and for large j those are two-variable trees (12.4).

### 12.3b The gap (theta, 1.349716) for every j: reduced to one family of classes [P + float SDP + N] (the family is closed in 13.1; the range of t stated at the end of this section was wrong and is corrected there)
Run the same case list at the threshold 1.349716 = M(x^5 - x^4 + x^2 - x + 1) (d = 5, k = 2; called theta_2 below, which is NOT the theta_2 of BOYD-CURVE), starting from f = 1 + c_j z^j + ..:
- abs(c_j) >= 2: the prefix (1, 2) has bound 1.618034 (11.2), and 12.1 carries it to every j.
- regular deviation from Boyd's two series at N = m j: m = 2: 1.465571; m = 3: 1.380278; m = 4: 1.352399; m >= 5: at least 1.429 (11.3, 12.1).
- half-regular: m = 1: 1.363957; m = 2: 1.397387 for one sign model and 1.349716 for the other; m = 3: 1.379536, 1.384237; m >= 4: at least 1.4525.
  The value at m = 2 is theta_2 itself to 6 digits: the quintic is the exact minimum of its first-node class. The relaxation is sharp there, as it is at theta, at x^4 - x - 1 and along the path to 1 + z.
- irregular with j/gcd >= 3: m = 2: second relaxation 1.356014; m = 3: 1.368910; m >= 4: 1.4384. All above theta_2, for every j.
- irregular with m = 1, i.e. f = 1 +- z^j + e z^(j+r) + .., 0 < r < j, j/gcd(j, r) >= 3: the second relaxation gives only 1.332922. True first nodes, all sign models, j = 3..10 (`irreg_m1.py`): at least 1.351536, except the class j = 3, r = 2 (and its copies in z^2, z^3), 1.341627, which dies at the next index (1.371940). For j -> infinity with r fixed the limit is 1.354398 (12.4).
So: "for every j there is no measure strictly between theta and theta_2" is reduced to the classes 1 +- z^j + e z^(j+r) with j >= 11 (plus certification). This family is the two-coefficient situation of Smyth's own proof; a j-free bound above 1.3497 for it is the missing piece. For the wedge the gap gives (T) and Boyd for t >= 0.2890 (CORRECTED in 13.1: an earlier version of this line said 0.3329, which belongs to a different constant); it is the first test of the all-j machinery against a known sharp constant, and it passes.

### 12.4 The limit j -> infinity of an irregular node is a geometric mean of j = 1 nodes with a complex coefficient [P sketch + N]
Take r fixed and j -> infinity (order by index = lexicographic order on monomials w^q xi^p, xi = z^r). A function analytic for this order is, for almost every xi on the circle, analytic in w, and its value at w = 0 is analytic in xi. The series f restricted to a fixed xi is the j = 1 prefix (a_0, .., a_(m-1), a_m + e xi + psi(xi)), psi = the unknown later coefficients c_p xi^p, p >= 2. So h_0(xi) <= 1/m_1(a_m + e xi + psi(xi)) for each xi, m_1 = j = 1 class bound with a complex last coefficient (`cplx.py`), and by Jensen in xi
   limit bound = inf over psi of exp( mean over the circle of log m_1(a_m + e xi + psi(xi)) ).
Check at m = 1, where m_1(c) = X with X - 1/X = abs(c)/2 in closed form: the infimum over psi is 1.354398 (psi = -0.301 xi^2 + 0.035 xi^3 - ..; psi = 0 gives 1.363664), and the true first nodes for r = 1 are 1.356585, 1.354787, 1.354476, 1.354414, 1.354401 for j = 3..7. Five digits.
With psi = 0 (an upper estimate of the limit): 1.363974, 1.378467, 1.380993, 1.460762, 1.465143, 1.478163, 1.489046, 1.493018 for m = 1..8; the true values for j = 5..7 are 1.4561 to 1.4574 (m = 4) and 1.4627 to 1.4671 (m = 5).
Meaning: for large j the subtree of an irregular node is a Smyth tree in the second variable xi, with cost function log m_1. The depth law at 1.475 for all j is a statement about that two-variable tree. For r/j bounded away from 0 the order is archimedean, not lexicographic; the numbers are the same to 3 digits, the proof is not written.
Not uniform: the smallest true irregular first nodes are at small j (m = 1: 1.341627 at j = 3, r = 2; m = 4: 1.450806 at j = 3), below the limit. No monotonicity in j.

### 12.5 Limit series [P; one citation from memory]
Class bound of an infinite series: m(F) = 1/sup{h(0) : h and F h in the Schur class}; the bounds of the prefixes of F increase to m(F) (normal families).
Theorem L1 [P]. Let F = U/V, U and V coprime in Z[z], U(0) = V(0) = 1. Then m(F) = exp(mean over the circle of log max(abs(U), abs(V))) = M(U(x) + y V(x)), the two-variable Mahler measure.
Proof. h must vanish at the zeros of V in the disc and abs(h) <= min(1, abs(V/U)) on the circle. The largest h(0) is reached by (Blaschke product of the zeros of V in the disc) times (outer function of modulus min(1, abs(V/U))): h(0) = prod abs(v) exp(-mean log+ abs(U/V)), product over the zeros v of V in the disc. Now mean log+ abs(U/V) = mean log max(abs(U), abs(V)) - log M(V), and M(V) prod abs(v) = abs(V(0)) = 1. Jensen in y gives the two-variable measure. QED
For a polynomial series U = eps P, V = P* this is M(P), as it must be. U + yV is reciprocal as a two-variable polynomial exactly when abs(U) = abs(V) on the circle, i.e. when U/V = eps Q/Q* for a monic Q in Z[z] with Q(0) = +-1 and no reciprocal factor.
Theorem L2 [P given Salem-Chamfy]. Let P_n be distinct irreducible non-reciprocal units with bounded measure whose series converge coefficientwise to F. Then F is rational (an integer power series which is a quotient of two bounded analytic functions is rational: Salem 1945, Chamfy 1958; quoted from memory, to be checked first-hand), F = U/V as in L1, and
 (a) F = 1: lim inf M >= (1 + sqrt 17)/4. (This is Smyth's Lemma S1.)
 (b) F = eps Q/Q*, Q not 1: lim inf M >= g(M(Q)), g(m) = 1/(4m) + sqrt(m^2 + 1/(16 m^2)), increasing; g(theta) = 1.526812 > theta^(3/2). Boyd's bound holds for all large n.
 (c) otherwise: lim inf M >= M(U + yV), a non-reciprocal two-variable polynomial of degree 1 in y.
Proof of (b), which is 11.1 without the Proximity Lemma: A_n, h_n have weak limits A, h with A h_Q = A_Q h; A_Q and h_Q are coprime inner functions, so A = A_Q phi, h = h_Q phi, phi(0) = x := lim M(Q)/M(P_n). Steps 1 and 2 of 11.1 give abs(e_n) x_n/M(Q)^2 <= 2(1 - sum over i < N_n of S_i^2) with S = A_n h_Q, and the sum is at least (<A_n, A_Q> - tail)^2 -> phi(0)^2 = x^2. So x/M(Q)^2 <= 2(1 - x^2). QED. No assumption on the roots of Q. (a) is the case Q = 1, where the inequality is exact for each n.
So the constants (1 + sqrt 17)/4 = g(1) and 1.526812 = g(theta) are one function at two points, and 11.6 item 1 is done in the limit form.

Numbers [N] (`twovar.py`, `twovar_t.py`; U, V of height 1 and degree <= 6, reduced to lowest terms, 16-bit quadrature).
- Non-reciprocal values of M(U + yV) below theta^(3/2): 18. The smallest are 1.3813564 = M(1 + x + y) (24 pairs, all of them 1 + z up to z -> +-z^a and U <-> V), then 1.4583592 ((1 + z)/(1 + z + z^2)), 1.4751326 (1/(1 - z + z^2)), 1.4874587, 1.4984555, 1.5017714. Nothing between 1.3813564 and 1.4583592.
- The prefix bounds of 1 + z are 1.324718, 1.359914, 1.374571, 1.378894, 1.380242, 1.380825 at 2, 5, 10, 20, 30, 45 zeros (`sdp.py`); the first four are, to 6 digits, the measures of (x^(3m+2) + x + 1)/(x^2 + x + 1) for m = 1, 2, 4, 7 (degree 3m, k = m, t = 1/3 exactly: the cubic, the sextic 1.3599, ..). At 30 zeros the SDP value is 6e-5 below M of the m = 11 member (1.380306); solver accuracy or a real gap, not resolved. So along the path to 1 + z the relaxation is exact or nearly exact, and its extremal polynomials sit on the edge t = 1/3 of the wedge.
- Wedge trinomials x^(3m+1) - x +- 1 (k = m or m - 1): M = 1.379367 (degree 7), 1.380031 (10), 1.380460 (13), 1.380719 (16), .. increasing to 1.3813564 with (M - limit) n^2 -> about -0.19. The other sign class goes down to the limit with (M - limit) n^2 -> +0.41.
- Limit form of (T): with t := the smaller share of the circle where abs(U) > abs(V) or abs(U) < abs(V), the smallest ratio log M(U + yV)/((1 - t) log B) in the pool is 1.1408 (U = 1, V = 1 - z - z^2, t = 0, M = golden ratio), then 1.1487 (1 + z, t = 1/3). No pair below 1.14. The near-equality cases of (T) (1.0167 at x^7 - x + 1) are low-degree accidents, not limits.
- Primitive polynomials (gcd of exponents 1) with M < 1.3813 in the stress pool: every j from 1 to 22 occurs (41, 21, 25, 19, 27, .. polynomials), all approaching 1.3813564 from below. So "finitely many below 1.3813" can only be true for bounded j.

### 12.6 What this does for (S1), for Boyd, for the wedge
- Conditional finiteness [P given L2 and the claim C2: 1.3813564 is the least non-reciprocal M(U + yV)]. For every J and every T < M(1 + x + y) there are finitely many irreducible non-reciprocal units with j <= J and M <= T. (A sequence of distinct ones has a convergent subsequence of series, the limit is not 1 because j <= J, and L2 (b), (c) give lim inf M >= 1.3813564.) C2 is [N] in the pool above; I do not know whether it is in the literature (Boyd's question on the least limit point of non-reciprocal measures; to be checked).
- (S1) in this language: M(x^7 - x + 1) = 1.3793672 lies 0.002 below the limit point 1.3813564, and x^7 - x + 1 is the first member of a wedge sequence that climbs to the limit point like -0.19/n^2. So (S1) = (finitely many exceptions away from the limit point, for bounded j: above) + (second-order asymptotics at 1 + x + y for wedge sequences) + (the same for j -> infinity, where the limit objects have one more variable: 12.4). None of the three is done.
- Boyd's bound for sequences: by L2 (b) a sequence of counterexamples with bounded j cannot converge to a polynomial series; it must converge to one of the non-reciprocal limit series with M(U + yV) <= theta^(3/2) (18 in the pool). Each of these is a concrete two-variable problem.
- The wedge: still no new range of t. What changed is the map: uniformly in j, everything below 1.429 is within four blocks of the start (12.3); for bounded j everything below 1.3813 is finite (conditional); the only infinite phenomena are the limit series, and they have Mahler measures one can compute.

### 12.7 Dead ends and curiosities of this pass
- First relaxation of 12.2: saturates at 1.3774. [DEAD] for 1.475; alive only as the statement "N > 4j implies M >= 1.364" with matrices of size 2m + 2.
- Comparing f with f(zeta z), zeta^j = 1 (both follow Boyd's series up to N, their difference at N is e(1 - zeta^N)): the method of 11.1 with S = A h(zeta z) gives abs(e) abs(1 - zeta^N) x^2/theta^2 <= 2(1 - (x^2 - eps)^2). When -1 is among the zeta^N the limit is x^2 <= 1/theta, i.e. M >= theta^(3/2) EXACTLY (because 1/theta^3 = 1 - 1/theta^2). Boyd's constant as a limit constant of the relaxation; it is weaker than 1.526812, so it proves nothing new. [P sketch; the first relaxation with abs(e) = 2 reproduces 1.5246.] Recorded because the number is the one we are after.
- Monotonicity in j of irregular nodes: false (12.4).

### 12.8 Constants
- 1.429034: regular first node N = 6j (11.3); not identified.
- 1.438406, 1.356014, 1.368910, 1.332922: second relaxation at m = 4, 2, 3, 1; relaxation values, not identified.
- 1.349716 (half-regular node at 2.5 blocks) = theta_2, the measure of the quintic. Identified numerically, 6 digits.
- 1.354398: lexicographic limit of the irregular node m = 1; = inf over psi of exp mean log X(abs(-1 + xi + psi)), X - 1/X = c/2. Derived, not in closed form.
- 1.3813564 = M(1 + x + y) = exp(mean log+ abs(1 + x)). 1.4583592 = M(1 + x + y(1 + x + x^2)). 1.4751326 = M(1 + y(1 - x + x^2)). Derived (L1).
- g(m) = 1/(4m) + sqrt(m^2 + 1/(16 m^2)): g(1) = (1 + sqrt 17)/4, g(theta) = 1.526812. Derived (L2).
- 1.1408 = log(golden ratio)/log B.

### 12.9 Next steps
1. Half-regular and irregular subtrees at threshold 1.475: for j = 2 done in the third pass; for j >= 3 use the second relaxation at each alive node of the j = 1 tree (the relaxation takes any j = 1 prefix a, not only Boyd's), then the xi-tree of 12.4.
2. A j-free bound above 1.3497 for the classes 1 +- z^j + e z^(j+r) (12.3b): either a third relaxation (inputs z^(qj), z^(qj+r), z^(qj+2r)), or the limit formula of 12.4 with an error term in 1/j. Then extend 12.3b from theta_2 to 1.3793672, where the j = 1 tree has side branches to follow.
3. C2: prove or find in the literature that 1.3813564 is the least non-reciprocal M(U + yV); in tree language, every infinite path of the j = 1 tree below 1.3813 is a polynomial path.
4. Second-order asymptotics at 1 + x + y with the root share t as a parameter: the place where (S1) and the factor (1 - t) of (T) should come from.
5. Referee 11.1, L1, L2; check the Salem-Chamfy citation; certify the SDP runs.

### 12.10 Files added
`tradeoff_code/`: vec.py, vec2.py (relaxations of 12.2), irreg.py (true irregular nodes), cplx.py (complex last coefficient, geometric mean), twovar.py, twovar_t.py (limit series); half.py (j = 2 at odd N), irreg_m1.py (classes 1 +- z^j + e z^(j+r)), onetree.py (expand one node); logs irreg_4_5.log, irreg_1_3.log, vec2_4_22.log, vec2_1_3.log, half_B.log, firstdev_j2_all.log (partial).

---------------------------------------------------------------------------------------------------

## 13. Fifth pass (12 Dec 2026): a floor for M that holds for every j, the first slice of the wedge, and (S1) as a finite tree

Asked: support the strip d/38 < k < d/3 (the two sibling sessions prove Boyd for k <= d/38 and say their house-radius method needs the exact head once j > d/7), and pursue (S1) through the limit point 1.3813564. Unrefereed; all semidefinite values are float.

### 13.1 The two-variable strip relaxation, and the floor M >= 1.349716 for every j
Tool (`strip2d.py`) [P as a bound]. For an irregular node N = m j + r with gcd(j, r) = 1 write the index as q j + p r, i.e. the monomial w^q xi^p (w = z^j, xi = z^r), value q + p rho, rho = r/j. Take as inputs and outputs all lattice points (q, p) with abs(p) <= Pmax and 0 <= q + p rho <= m + rho, and as unknowns the coefficients of h at all lattice points with abs(p) <= 2 Pmax in the same strip. The compression of T_N(h) and of T_N(f h) to these coordinates are contractions. If j > 2 Pmax the points are distinct indices, so the bound is valid; it depends on rho only through which lattice points lie in the strip, i.e. it is constant on finitely many intervals of rho. It has the two symmetries xi -> lambda xi and w -> -w, so one run covers all four models and every phase of e. It also accepts later coefficients (argument `extra`), so it can run subtrees.
Quality: at m = 4, Pmax = 2 it gives 1.4552 to 1.4555 (true values for j = 7: 1.4561 to 1.4574; the second relaxation of 12.2: 1.4384). At m = 1, Pmax = 2 it gives 1.351536 for rho < 1/2, 1.353224 for 1/2 < rho < 2/3, 1.354724 for rho > 2/3 (12 intervals, matrices of size 7 to 10); the first value is attained at j = 5, r = 2. Pmax = 3: 1.3533 to 1.3574.
Consequence. The family left open in 12.3b (f = 1 +- z^j + e z^(j+r)) has first node >= 1.351536 for every j >= 5; j = 3, 4 were done directly (12.3b). The one class below the floor at its first node (j = 3, r = 2 and its copies in z^g: 1.341627) is dead one step later in every direction: on its lattice 1.371940, at half-lattice indices 1.432731, off the lattice 1.408055 (second relaxation with a = (1, 0, 0, 1, 0, +-1)). With the case list of 12.3b:

Theorem F (floor, every j) [P + float SDP, uncertified]. Every irreducible non-reciprocal unit P outside Boyd's family has M >= 1.349716 = M(x^5 - x^4 + x^2 - x + 1), with equality only in the class of that quintic.
This is the statement 'there is no measure strictly between theta and 1.349716' for all j at once. I do not know whether it is in the literature (Smyth's isolation of theta is; the exact second value I cannot vouch for). To be checked first-hand.

Corollary (first slice of the wedge). G >= M^(1/(1 - t)), so Boyd's bound holds for every P with t = k/d >= 1 - log 1.349716/log B = 0.2890. This is the first range of t inside the wedge (0.2890 <= t < 1/3) that this file settles, modulo certification of the SDP values and a referee.
Ladder (each threshold T gives Boyd for t >= 1 - log T/log B):

| floor T | 1.349716 | 1.351536 | 1.359914 | 1.3793672 | 1.3813564 | 1.429034 |
|---|---|---|---|---|---|---|
| t at least | 0.2890 | 0.2858 | 0.2712 | 0.2375 | 0.2341 | 0.1536 |
| what it needs beyond Theorem F | | the quintic's path isolated (done on its lattice) | + second level of the classes 1 +- z^j + e z^(j+r) | (S1) | everything below the limit point listed | false as a floor: wedge polynomials exist below |

The quintic's path is isolated in its own lattice: deviations from its series at N = 6..26 cost at least 1.420965 (`quintic.py`; the limit value is g(1.349716) = 1.5476). Off-lattice deviations in the block right after its node cost at least 1.4425 (five sample ratios; later blocks and the small ratios 2, 3, 4 not run). So for the floor 1.359914 the only classes not yet closed are f = 1 +- z^j + e z^(j+r) + .. at their second level.

### 13.2 What a counterexample in the strip must look like in the series f
A counterexample to Boyd with share t has M < B^(1 - t). Reading 12.3, 12.3b and 13.1 at that ceiling:

| t | ceiling B^(1-t) | consequence for f (every j) |
|---|---|---|
| >= 0.2890 | <= 1.3497 | impossible (Theorem F) |
| 0.2712 .. 0.2890 | 1.3497 .. 1.3599 | f = 1 +- z^j + .. and the first deviation from Boyd's two series is: an irregular one in the second block (first node >= 1.3515), or the regular one at N = 4j with the sextic's sign (1.352399) (and then a further nonzero coefficient that is not on the lattice of the first two: see 13.3). Everything else is closed: irregular nodes of the third and fourth block cost at least 1.372851 and 1.377410 (strip relaxation, all patterns, j >= 5; j = 3, 4 directly 1.3710, 1.3771); the node N = 4j dies at its next lattice index (1.359914, the sextic) and off the lattice (1.3786); the quintic's node costs 1.4210 on its lattice and 1.4425 off it (five sample ratios, first block after the node only) |
| 0.1536 .. 0.2712 | 1.3599 .. 1.429 | f leaves Boyd's series within 4 blocks, N <= 4j (weak depth law 12.3) |
| 1/38 .. 0.1536 | 1.429 .. 1.508 | no restriction from M alone beyond 11.1 (N < 23 j below 1.4755, N < 46 j always) |

Translation for the house-radius sessions. Their head is the symmetric part of P (power sums s_m, m < j); f does not see it at all: f = eps P/P* = 1 + c_j z^j + .., and eps p_i - p_(d-i) = sum over l of c_l p_(d-i+l). So the two methods are complementary: the class bounds control the asymmetric part and M with no head hypothesis and no dependence on j/d; the house-radius bounds control G given the head. What the class bounds give them in the regime j > d/7 (where t > 1/7 and the ceiling is below 1.4355): (i) nothing to do for t >= 0.2890; (ii) c_j = +-1 always (abs(c_j) >= 2 costs the golden ratio); (iii) for t >= 0.1536 the asymmetric coefficients c_l are those of Boyd's series up to a first deviation at N <= 4j < d, a short explicit list; (iv) a nearly flat outside part: log M >= log 1.349716 against the ceiling (1 - t) log B means the outside roots have mean depth at least 0.711/(1 - t) of the maximal depth L/d (at t = 0.25: 94.8 per cent), while their Theorem R forbids exact flatness in the wedge. A quantitative Theorem R (how far from flat when n > 2d/3) would close a range of t below 0.2890 by itself. [S]

### 13.3 (S1) as a finite tree below the limit point
Observation [P given C2 of 12.6]. Fix T < 1.3813564. The path of the limit series 1 + z is dead at finite depth at threshold T (its prefix bounds increase to 1.3813564: 1.378894 at 20 zeros, 1.380242 at 30). Every other infinite path of the j = 1 tree at threshold T is a polynomial path, and polynomial paths are isolated (L2 (b): side branches cost g(M(Q)) >= 1.5268 in the limit). So by compactness the j = 1 tree at threshold T is finitely many polynomial paths plus a finite set of nodes: 'the list of j = 1 polynomials with M <= T is complete' is a finite computation, and the computation itself would find a non-polynomial limit series below T if there were one.
Run [N] (`tree_s1.py`, threshold 1.3793, c_1 = 1): 2, 2, 4, 6, 6, 8, 10, 10, 12, 12, 12, 14, 14, 14, 16, 16, 16, 18 nodes at depths 2..19 (stopped there to free the machine). The 18 nodes at depth 19 are: Boyd's two paths; the path of 1 + z and of its inverse 1/(1 + z) (both die at about 22 zeros, where the prefix bound passes 1.3793); and 14 polynomial paths, among them the members m = 2..6 of the family (x^(3m+2) + x + 1)/(x^2 + x + 1), which branch off the path of 1 + z one every three steps, each with its inverse series. No other kind of node. The tree has the predicted shape; closure (no new branch after the member m = 7 at depth 20, and death of all side branches) is not yet verified.
For all j the same holds with three more ingredients, all available as tools now: regular children by the Rotation Lemma, half-regular ones in the j = 2 tree, irregular ones by `strip2d.py` at each alive node. The data say the list below 1.3793672 has 33 values, with j up to 11 (families of degree 2j + 1 that climb to 1.3813564), and x^7 - x + 1 is the only one with t < 1/3 at the threshold. So (S1) = completeness of that list = a finite all-j tree computation. Not run beyond j = 1.
New difficulty found: an irregular subtree is not a two-variable tree. After z^j and z^(j+r) a third nonzero coefficient can sit at an index that is not a small combination of j and r: a third generator. Each new generator is a new variable of the limit object (M(1 + x + y) = 1.3814 becomes M(1 + x + y + z) = 1.5314 with one more). Conjecture [S]: below 1.3813564 the support of f, up to the depth that matters, lies in a lattice with at most two generators; a third generator costs at least about 1.45 at its first node. If true the all-j tree below 1.3813564 is a finite union of two-variable trees.

### 13.4 Constants
- 0.2890 = 1 - log 1.349716/log B. 0.2858, 0.2712, 0.2375, 0.2341, 0.1536: same formula at 1.351536, 1.359914, 1.3793672, 1.3813564, 1.429034.
- 1.351536, 1.353224, 1.354724: strip relaxation at m = 1, Pmax = 2, on rho < 1/2, 1/2 < rho < 2/3, rho > 2/3. Relaxation values; 1.351536 is also the true node j = 5, r = 2.
- 1.420965: least side-branch node of the quintic, N = 6..26 (at N = 7).
- 1.5476 = g(1.349716).

### 13.5 Next steps
1. Certify Theorem F: about 30 first nodes below 1.36 need a rational dual certificate; the rest have margins of 0.002 or more. Ask the literature session whether the second value 1.349716 is known.
2. Floor 1.359914 (t >= 0.2712): off-lattice side branches of the quintic; subtree of the node N = 4j; second level of the irregular nodes of the second and third block (strip relaxation with `extra`).
3. Third-generator nodes: write the three-generator compression and test the conjecture of 13.3.
4. The all-j tree at 1.3793672 ((S1), t >= 0.2375).
5. Quantitative Theorem R with the sibling sessions (13.2 (iv)).

### 13.6 Files added
`tradeoff_code/`: strip2d.py (two-variable strip relaxation), quintic.py, tree_s1.py; logs quintic.log, tree_s1.log.

---------------------------------------------------------------------------------------------------

## 14. Sixth pass (12 Dec 2026): the limit form of Boyd's bound, third generators, the floor 1.359914, flatness

Asked: the three-generator relaxation for the floor 1.359914, the all-j tree for (S1), quantitative flatness with the sibling sessions. Unrefereed; all semidefinite values float; certification deferred by instruction.

### 14.1 Theorem L3: Boyd's bound in the limit [P sketch; uses Bilu's equidistribution theorem and L2]
Setting of L2 (12.5): P_n distinct irreducible non-reciprocal units, bounded M, series f_n -> F = U/V coefficientwise, U and V coprime, U(0) = V(0) = 1. G = house^d, G' = the same for the reversed polynomial.
Theorem L3. lim inf G(P_n) >= sup over the closed unit disc of abs(U/V), and lim inf G'(P_n) >= sup of abs(V/U).
Proof. Assume G(P_n) stays bounded, L := lim inf log G. The zeros of h_n are the reflected outside roots, each at depth at most log G/d from the circle. For z fixed in the disc, -log abs(h_n(z)) = sum over outside roots of (depth) x (Poisson kernel of z at the angle of the root) + O(1/d) <= (log G/d) x (sum of the Poisson kernel over the angles of ALL d roots) + O(1/d). M bounded and d -> infinity give height -> 0, so by Bilu's theorem the roots equidistribute in angle and the last sum is d(1 + o(1)). Hence abs(h(z)) >= 1/G in the limit, at every z of the disc, for the limit h of h_n; and A = F h is bounded by 1, so abs(F(z)) <= 1/abs(h(z)) <= G. Same with A and G'. QED
Corollary 1 (Kronecker). If V is not 1 it has a zero in the closed disc (otherwise its reverse would be monic with all roots inside the disc and a non-zero integer constant term), U does not vanish there, so G(P_n) -> infinity. If V = 1 and U is not 1 then sup abs(U) >= norm_2(U) >= sqrt 3 when U has three or more terms, and = 1 + abs(c) >= 2 when U = 1 + c z^a.
Corollary 2 (limit points of G) [P sketch]. Fix J. Among irreducible non-reciprocal units with first asymmetric index j <= J, every limit point of G = house^d is at least 1.526812 = g(theta) (L2 (b), since G >= M) or at least sqrt 3 (Corollary 1). So Boyd's bound theta^(3/2) = 1.524703 fails for at most finitely many of them, and the values of G below 1.5268 are isolated. (Ineffective. The sibling sessions' Theorem L, Boyd for j <= d/47, is effective and stronger as a statement about Boyd; what is new here is the mechanism and the isolation: Boyd's family is the only way to stay at theta^(3/2).)
Check on data: the trinomial families with limit 1 + z have G -> 2 (2.016 at degree 43).
The same proof gives the profile: the depth of the outside roots at angle phi tends to log+ abs(U/V)(phi)/d when M(P_n) -> M(U + yV).

### 14.2 Flatness [N + the limit statement]
Flatness := log M/((1 - t) log G), 1 when all outside roots have the maximal modulus. A counterexample to Boyd needs flatness >= log M/((1 - t) log B) >= 0.711/(1 - t) (Theorem F).
- Limit: flatness -> (mean of log abs(U/V) over the set where it is positive)/(its maximum), strictly below 1 because the profile is a real-analytic bump. For 1 + z: 0.699.
- Data (3111 polynomials with k < d/3 in the two pools): among those with M < 1.44 the largest flatness is 0.683 (t = 0.326, M = 1.3813, G = 2.016, the trinomial limit); among those with M < theta^(3/2) it is 0.843 (d = 33, t = 0.273, M = 1.4546, G = 1.842); over all of them 0.973 (a quintic with M = 1.674, G = 1.938, t = 0.2). The least G in the wedge pool is 1.7753.
- So a universal bound 'flatness <= 1 - c' is [DEAD] (0.973 occurs); the true statement is joint in (M, flatness). Conjecture [N]: k < d/3 and M < theta^(3/2) imply flatness <= 0.85. With Theorem F it would give Boyd for t >= 0.164.
- For the sibling sessions (data, not an instruction): the effective form of the proof of L3 is abs(h(z)) >= G^-(1 + eta(z)), eta(z) = (2/d) abs(sum over m of s~_m z^m) with s~_m the power sums of the root angles; so abs(f(z)) <= G^(1 + eta) in the disc. The error is again the head (power sums), as in their Psi. I see no way around the head on this route; the limit theorem avoids it only because Bilu kills it.

### 14.3 Third generators cost at least 1.41 [relaxation, sampled]
Tool `lat.py`: the strip relaxation on a lattice of any rank (generators 1, rho, sigma, ..; optional sublattice filter for half-lattice points). Correction found while writing it: with later coefficients (`extra`) the unknown set of `strip2d.py` was one row too small in p; fixed (first nodes, i.e. everything quoted in section 13, were not affected). Also corrected: the zero-continuation of the class 1 +- w + e w xi does NOT tend to 1.3813564 (I said so in 13.3); its limit series has bound M(1 + x + y + z)-type 1.5317.
First node of a generic third generator after f = 1 - z^j + z^(j+r) (a nonzero coefficient at an index N' with no relation a j + b r + c N' = 0, abs(b) <= 4, abs(c) <= 2): 1.416972 (rho = 3/11, N'/j = 1.619), 1.419987 (3/11, 1.887), 1.414141 (7/11, 1.845). Three samples of the two-parameter pattern space, P = (2, 1).
So below 1.3813564 a third independent generator is not available after an irregular second-block node: the support of f stays on the lattice of j and r, or on a double of it. This supports the conjecture of 13.3 with 1.41 in place of 1.45.

### 14.4 Floor 1.359914: what is done
The classes still open after 13.2 were f = 1 +- z^j + e z^(j+r) + .. at their second level. Next nonzero coefficient at index N', value sigma = N'/j in (1 + rho, 2]:
- generic N': >= 1.414 (14.3).
- rho = 3/11, all lattice points with abs(p) <= 2, all half-lattice points with abs(b) <= 4 (`level2.py`): the least child is 1.371644 (the coefficient at 2j equal to Boyd's 0 or 1); all others are between 1.3840 and 1.4702. Not seen by this relaxation: the lattice points (1, 3) and (3, -4) (abs(p) = 3, 4; they need P = 3, 4). Zeros up to just below 2j: 1.3538 (relaxation), so the class dies only at index 2j if nothing happens before.
- lexicographic limit (r fixed, j -> infinity; `lexblock.py`): with f = 1 + w phi_1(xi) + .. the first block costs inf over the unknown tail of exp mean log X(abs(phi_1)), X - 1/X = abs(phi_1)/2. After -1 + xi: one known zero gives 1.360844, a coefficient +1 gives 1.4770, -1 gives 1.3888. The whole first block: 1.363664 for phi_1 = +-1 +- xi^a and at least 1.409094 for every other non-constant integer phi_1 (height <= 2, degree <= 5).
- exact trees for single j (`alltree.py`, threshold 1.3599, depth 6 blocks, alive nodes matched against the known polynomials): j = 2 and j = 3 close: after index 5j the only alive nodes are prefixes of Boyd's series and (j = 2) of the quintic. j = 5 closes as well: its irregular second-block nodes (1.3515 to 1.3595) all die at or before index 2j = 10. j = 4 closes too (only Boyd's paths and the quintic's remain after index 5j). j = 6 and j = 7 close too (finished after the eighth pass): after index 5j only Boyd's paths are alive, plus the quintic's for j = 6; the only other nodes alive beyond 2j are the node N = 4j (sextic class), dead at 5j.
- the passage from the limit to finite j exists (`lexlat.py`) [P as a bound + float]: the lattice relaxation with second generator z itself (pattern rho -> 0) and inputs p in [-P, P] is valid for EVERY j > 4P + 2 + 2r, does not depend on j, and converges to the lexicographic values with tiny matrices:

| class f = 1 - z^j + z^(j+r) .. | node | + 1 zero | + 2 zeros | + 3 zeros | next coefficient +1 / -1 |
|---|---|---|---|---|---|
| r = 1, P = 6 (all j > 28) | 1.354390 | 1.360540 | 1.361568 | | |
| r = 1, P = 16 (all j > 68) | 1.354398 | 1.360844 | 1.362326 | | (P = 8) 1.4770 / 1.3887 |
| r = 2, P = 8 (all j > 38) | 1.354242 | 1.354242 | 1.359473 | 1.359474 | 1.4252 / 1.4252 |
| r = 3, P = 8 (all j > 40) | 1.353006 | 1.353006 | 1.353005 | 1.356295 | 1.4216 / 1.4217 |

  So for r = 1 the classes 1 +- z^j +- z^(j+1) are dead at 1.359914 one index later, for every j > 28 at once (P = 6). For r >= 2 a nonzero coefficient at an index that is not a multiple of r costs about 1.42 (the third generator of 14.3 again), and the zero continuation crosses 1.3599 at the second multiple of r (needs P about 2r + 10).
Status of the floor 1.359914 (t >= 0.2712): true for j = 2, 3, 5 (float, exact tree); for r = 1 and every j > 28; for small r and large j by the same relaxation with larger P (not all run); at one sample ratio r/j = 3/11 by `level2.py`. Not a theorem for all j: missing are a uniform treatment of r comparable to j (pattern scan of `level2.py` with P up to 4, generic third generator over the whole pattern space) and the exact trees for the middle range of j.

### 14.5 What the small polynomials with large j look like [N]
Listing f for the primitive polynomials with M < 1.3794 and j >= 3 (stress pool): they are of three shapes,
 f = 1 + z^j - z^(j+3) - z^(2j+3) + z^(2j+6) .. (degree 2j + 1, k = j; j = 4, 5, 7, 8, 10, 11, 13),
 f = 1 +- z^j -+ z^(3j+1) .. or 1 - z^j + z^(2j+1) - z^(3j+1) .. (degree 3j + 3 or so),
 the trinomials x^(2j+1) - x^(j+1) - 1 and x^(2j+2) - x^j - 1 (f = 1 + z^j + z^(j+1) + ..).
In every case the second generator is r = 1 or r = 3, fixed, while j grows: the lexicographic regime of 12.4, where the letters of the tree are integer polynomials phi_q(xi) and the cost is the geometric mean over xi of the j = 1 cost. The first family is f = (1 + w)/(1 + w xi^3) exactly in the limit. So for (S1) the all-j tree below 1.3813564 is, for large j, a tree over pairs of small integer polynomials, and its infinite paths are two-variable rational functions U(w, xi)/V(w, xi).

### 14.6 (S1): where it stands
Not proved. The plan of 13.3 is now concrete: (a) j = 1: finite tree, shape verified to depth 19; (b) each fixed j: `alltree.py` (j = 2, 3 done at 1.3599; 1.3793 not run); (c) j -> infinity: the lexicographic tree of 14.5, whose first block already costs 1.363664 or >= 1.409; (d) the passage from (c) to finite j: found, see the table of 14.4 (`lexlat.py`): a compression valid for all j > 4P + 2 + 2r that converges to the lexicographic value. What remains is organisation: the list of classes, P for each, and exact trees for the finitely many j below the validity bound.

### 14.7 Constants
- sqrt 3: least sup norm on the circle of an integer polynomial with constant term 1 and at least three terms (norm_2). Derived.
- 1.363664 = exp mean log X(abs(1 - xi)), X - 1/X = c/2; 1.409094: next value of the same functional (phi_1 = 1 - xi^2 + xi^4). Derived, not in closed form.
- 1.360844, 1.3888, 1.4770: lexicographic first block after -1 + xi with second coefficient 0, -1, +1.
- 1.414 to 1.420: generic third generator, relaxation values.
- 0.683, 0.843, 0.973: flatness maxima in data (14.2). 0.699: limit flatness of 1 + z = (3/2) log 1.3813564/log 2.

### 14.8 Next steps
1. Organise the all-j tree with `lexlat.py` (large j, small r), `strip2d.py`/`level2.py` (r comparable to j) and `alltree.py` (small j), first at 1.3599, then at 1.3793 ((S1)).
2. Full pattern scan of the second level (`level2.py`, P up to 4) and of the generic third generator; exact trees for j = 4..12 at 1.3599 and 1.3793 when the machine is free (they are slow: one process per j, matrices up to 6j).
3. Referee L3 (Bilu's hypothesis: distinct algebraic numbers with height -> 0; here height = log M/d).
4. The joint flatness conjecture of 14.2 with the sibling sessions.

### 14.9 Files added
`tradeoff_code/`: lat.py (lattice relaxation of any rank), level2.py, lexblock.py, lexlat.py, alltree.py, twovar_G.py (sup norms on the circle only; superseded by Corollary 1); logs alltree_1.3599_a.log, level2_3_11.log.

---------------------------------------------------------------------------------------------------

## 15. Seventh pass (12 Dec 2026): the joint flatness statement

Asked: prove 'k < d/3 and M <= theta^(3/2) imply flatness <= 0.843' (flatness = log M/((1 - t) log G)); with Theorem F it would give Boyd for k/d >= 0.164. Result: NOT proved, and I do not have a route to it at finite degree. What follows is what the statement is, where it is true, what kills the obvious routes, and one new picture for the regime j proportional to d. Unrefereed.

### 15.1 What the statement is
It is the inequality G >= M^(1.186/(1 - t)) on the set {k < d/3, M <= B}: a Boyd-type lower bound for the house in terms of M, 18.6 per cent better than the trivial G >= M^(1/(1 - t)). It is not a statement about roots 'failing to be flat' in any soft sense; see 15.4.

### 15.2 Where it is true [N]
- Exhaustive small degrees (`flatsearch.py`): all monic integer polynomials with constant term +-1, coefficients in [-2, 2] for d <= 9 and in [-1, 1] for d <= 13. Polynomials with k < d/3 and M < B are rare (2, 2, 2, 4, 14, 4, 14, 24, 8, 56 for d = 4..13, reducible ones included). Largest flatness among the irreducible ones: 0.8432 (x^11 - x^10 + x^7 - x^6 + x^4 - x^2 + 1, k = 3, M = 1.45460, G = 1.8424), 0.8428 (x^8 + x^7 + x^4 - x^2 + 1, k = 2, M = 1.44577, G = 1.7917), 0.7990 (x^5 - x^3 - x^2 + x + 1, k = 1, M = 1.44327, G = 1.7753, the least G of the wedge).
- Pools of sections 10 and earlier (1989 polynomials with k < d/3 and M < B, degree up to 45): the same three at the top. By primitive degree the maximum is 0.843 at d = 8 and 11, at most 0.78 for d >= 12, at most 0.75 for d >= 24, 0.70 to 0.72 for d >= 36.
- So the constant 0.8432 is the flatness of one polynomial of degree 11 (not identified further), and the large-degree value is about 0.70.

### 15.3 The limit for bounded j [P sketch, from L2 and L3]
Let P_n be distinct, j <= J, M <= B. A limit series of polynomial type is excluded (it costs M >= 1.5268 > B). So the limit is U/V non-reciprocal; if V is not 1 then G -> infinity and flatness -> 0; if V = 1 then lim inf G >= sup abs(U) and M(U + y) <= B.
- Which U have M(U + y) = exp mean log+ abs(U) <= B? In the pool of 12.5 only 1 +- z^a and the cyclotomic quotients (1 - z^(am))/(1 - z^a), m = 3..7, with z -> -z (values 1.3814, 1.4751, 1.4985, 1.5112, 1.5171, 1.5208, 1.5211). Their sup norms are m >= 2. So lim inf G >= 2 for bounded j and M <= B (given this list; without it, sqrt 3 by 14.1).
- Hence lim sup flatness <= log B/((1 - t) log 2) = 0.6085/(1 - t) for bounded j: below 0.843 for t <= 0.278 and below 0.913 on the whole wedge. Among integer polynomials U of height 1 and degree <= 10 (`limflat.py`), none has share{abs(U) < 1} < 1/3 together with M(U + y) <= B except 1 +- z^a, which sits exactly on the edge t = 1/3 with flatness 0.699: the wedge with M <= B has no interior limit point for bounded j.
- This is why the large-degree data sit at 0.70: they are sequences tending to 1 + z from the wedge side.

### 15.4 Why the obvious routes fail
- Soft limit analysis cannot forbid flatness [P]. In the limit the depth measures satisfy nu_out = log+ abs(F) + kappa, nu_in = log- abs(F) + kappa with a free common part kappa >= 0 (roots just inside and just outside at the same angles cancel in f). With F = 1 and kappa uniform one gets an exactly flat picture for any t. Only integrality at the scale 1/d excludes it, and that scale is not seen by coefficientwise limits. [DEAD as a route]
- Robust version of 'at most (2d - r)/3 roots of maximal modulus' (Theorem R of WEDGE-LENSES). Two roots with moduli within exp(eta) of each other give a unit gamma = a conj(a)/(a' conj(a')) within eta of 1; the product of its conjugates minus 1 is a non-zero integer, but the orbit has up to d^4 elements, so the bound is eta >= exp(-C d^4), useless at the scale 1/d. [DEAD]
- Effective L3 with Harnack in place of Bilu: log G >= ((1 - r)/((1 + r)(1 - t))) log sup over abs(z) = r of abs(f) >= ((1 - r)/(2 (1 + r)(1 - t))) log(1 + sum c_m^2 r^(2m)). Valid for every polynomial, no head, but the Harnack factor loses everything (0.07 against the needed 0.42 in the best case). [P, DEAD as a tool]
- Effective L3 with an effective Bilu bound (power sums of size sqrt(d log d)): abs(f) <= G^(1 + eta) on abs(z) <= r with eta of order sqrt(log d/d)/(1 - r)^2; since r^j must not be small this needs j below about (d/log d)^(1/4). The sibling sessions' Lemma C/D and Theorem L do much better (j <= d/47) with the same input. Nothing to add there.
- Data against a universal defect: flatness 0.973 occurs in the wedge at M = 1.674. Any proof must use M <= B.

### 15.5 New picture for j proportional to d: P is a two-variable polynomial, and G is the top of its amoeba edge [N, one example; S as a programme]
In the open strip the siblings need j > d/47, so d/j =: D is bounded: P has at most 47 blocks. Write P(x) = Pi(x^j, x), w = x^j, xi = x (when the fine structure inside the blocks stays bounded, as in every family of 14.5). For large j the roots near angle phi are the j-th roots of the solutions w_i(xi) of Pi(w, xi) = 0 at xi = exp(i phi). Therefore
   M -> M(Pi) (two-variable measure),   G -> (sup over abs(xi) = 1 of max_i abs(w_i(xi)))^D,   t -> (1/D) mean number of i with abs(w_i(xi)) < 1,
and the depth profile is log abs(w_i(xi))/j: flatness is a property of the algebraic function w(xi) on the unit circle.
Check: Pi = xi w^2 - xi w - 1 (x^(2j+1) - x^(j+1) - 1): limit M = 1.38136, G = 2.6180, t = 1/2, flatness 0.671; at j = 40: 1.38131, 2.6321, 0.494, 0.659.
Consequences. (a) Exact flatness would need every outside branch w_i(xi) to have constant modulus on the circle; for an irreducible integer Pi that is impossible unless Pi is a binomial in w (a function-field version of Theorem R, and a robust one: branches are analytic in xi). (b) Boyd's bound in this regime is the statement sup max abs(w_i(xi)) >= B^(1/D) for every non-reciprocal integer Pi with M(Pi) <= B; the two-variable polynomials with measure below 1.5247 are a short known-looking list (12.5 found 18 values among those linear in one variable), so this is a finite check per D, and the joint flatness statement in this regime is a finite table of numbers like 0.671. (c) What is missing is again the passage to finite j, and the case where the fine structure is not bounded (exponents in general position: three or more generators, which 14.3 says cost at least 1.41 in M each, so they may simply not occur below B after the first two).
This is the natural joint object with the sibling sessions: their head is the symmetric part of Pi, my series f is U(w, xi)/V(w, xi), and G is read off Pi directly.

### 15.6 Constants
- 0.8432, 0.8428, 0.7990: flatness of three explicit polynomials (15.2). Unexplained.
- 1.186 = 1/0.8432. 0.164 = 1 - log 1.349716/(0.8432 log B).
- 0.6085 = log B/log 2. 0.699 = limit flatness of 1 + z. 0.671 and 2.6180 = golden ratio squared: limit flatness and limit G of x^(2j+1) - x^(j+1) - 1.

### 15.7 Next steps
1. Table of 15.5 (b): for each non-reciprocal two-variable Pi with M(Pi) <= B and w-degree D <= 47 compute G, t and flatness in the limit; see whether min G stays above B with room (expected: yes, the data minimum is 1.7753) and whether flatness stays below 0.85.
2. Passage to finite j for a fixed Pi: P_j = Pi(x^j, x) is an explicit one-parameter family; G(P_j) -> G(Pi) with an error O(1/j) that can be made explicit by Rouche on the branches.
3. Then back to the all-j tree for (S1) (14.8).

### 15.8 Files added
`tradeoff_code/`: flatsearch.py (exhaustive small degrees), limflat.py (limit polynomials U); logs flatsearch_h2.log, flatsearch_h1.log.

---------------------------------------------------------------------------------------------------

## 16. Eighth pass (12 Dec 2026): the two-variable limit table and the explicit 1/N error

Asked: items 1 and 2 of 15.7. Notation: Pi(w, xi) = sum over q <= D of w^q pi_q(xi) with integer polynomials pi_q; P_N(x) = Pi(x^N, x); G = house^degree. Unrefereed; floats.

### 16.1 Which Pi can have a bounded house [P]
The D N roots of P_N near the circle are the N-th roots of the branches w_i(xi), abs(xi) = 1. The remaining roots stay near the roots of pi_D (if any lies outside the closed disc, G -> infinity geometrically) and of pi_0. A monic integer pi_D with no root outside the open disc is a power of xi (Kronecker). So a bounded house forces pi_D = xi^a: the leading block of P is a single monomial.

### 16.2 The table [N] (`pitable.py`)
Pool: D = 2 with xi-degree E <= 4; D = 3 with E <= 2; D = 4 and D = 5 with E = 1; coefficients of pi_0 .. pi_(D-1) in {-1, 0, 1}, pi_0(0) = +-1, pi_D = xi^a; reciprocal Pi and Pi with a branch on the unit circle removed; limits by quadrature on 1536 points of the circle. Kept: M(Pi) <= B.
- 1840 genuinely two-variable rows (xi really occurs), with only 18 distinct values of M: 1.381356, 1.458359, 1.475133, 1.4875, 1.4985, 1.5018, 1.5057, 1.5085, 1.5096, 1.5099, 1.5112, 1.5151, 1.5171, 1.5187, 1.5196, 1.5205, 1.5208, 1.5211 and nothing else. These are exactly the 18 values of 12.5 (polynomials linear in one variable): raising the w-degree to 5 produced no new measure below B. (CORRECTED in 17.2: the list of 18 is not complete; it was cut by the degree of the pools. There are at least 27.)
- Least limit house over all genuinely two-variable rows: G = 2.0000 (the trinomial limit 1 + z). So Boyd's bound holds in the two-scale limit with the factor 2/1.5247 to spare, for every Pi of the pool.
- Wedge rows (limit share t < 1/3): 7 distinct (M, G) pairs; least G = 2.1547 = 1 + 2/sqrt 3 (M = 1.475133, t = 1/4: x^(2N) +- x^N + 1 - x^3 and its relatives), largest limit flatness 0.6752 (the same family). The joint flatness statement holds in the limit with 0.675 against 0.843.
- Rows in which xi does not occur are ordinary one-variable polynomials in w = x^N: Boyd's cubic (G = 1.5247), w^3 + w - 1 (1.7742), w^5 - w^3 - w^2 + w + 1 type (1.7753, flatness 0.799), etc. They are the 'stretches', not limits.

### 16.3 Finite N: first-order formula and a lower bound [P sketch + N] (`pierr.py`)
Let w(x) be a branch of Pi(w, x) = 0, analytic and non-zero near the arc, rho(phi) = abs(w(e^(i phi))), alpha(phi) = Re(x w'/w) = d arg w/d phi.
First order: a root of P_N near angle phi has log abs(x) = log rho(phi)/(N - alpha(phi)) up to higher order in 1/N, so
   log G(P_N) = max over phi of (D N + a) log rho(phi)/(N - alpha(phi)) + O(1/N^2) = D log rho_0 (1 + (alpha_0 + a/D)/N) + O(1/N^2).
Lemma N (lower bound). Let phi_0 be a maximum of rho on the circle, rho_0 = rho(phi_0) > 1, and on the region {e^(s + i phi): abs(phi - phi_0) <= pi/(N - A), 0 <= s <= log rho_0/(N - A)} let A >= abs(x w'/w) and K_1 >= abs((log rho)''). If N > A then P_N has a root x* there with
   log abs(x*) >= (log rho_0 - K_1 pi^2/(2 (N - A)^2))/(N + A),   so   log G(P_N) >= ((D N + a)/(N + A)) (log rho_0 - K_1 pi^2/(2 (N - A)^2)).
Proof. u + i v := N log x - log w(x). u_s = v_phi = N - Re(x w'/w) lies in [N - A, N + A]. u < 0 on the circle (rho > 1) and u increases in s at rate >= N - A, so u = 0 is a graph s = S(phi) inside the region. Along it dv/d phi = u_s + u_phi^2/u_s >= N - A, so v gains at least 2 pi over the arc and takes a value in 2 pi Z: a root. At the root N s = log abs(w(x*)) >= log rho(phi*) - A s. QED
(For a reducible P_N the bound is for house^(D N + a); the factor carrying x* has a smaller degree. In the pool the lost degree is bounded.)
Numbers:

| family | G limit | alpha_0 | N = 6 | 12 | 24 | 48 | 96 |
|---|---|---|---|---|---|---|---|
| x^(2N+1) - x^(N+1) - 1, true | 2.6180 | -0.276 | 2.7108 | 2.6647 | 2.6414 | 2.6298 | 2.6239 |
| first order | | | 2.7094 | 2.6643 | 2.6413 | 2.6297 | 2.6239 |
| Lemma N | | | 2.6295 | 2.6465 | 2.6371 | 2.6287 | 2.6236 |
| x^(2N+1) + x + 1, true | 2.0000 | -0.250 | 2.0401 | 2.0244 | 2.0133 | 2.0069 | 2.0035 |
| Lemma N | | | 1.9696 | 2.0095 | 2.0098 | 2.0061 | 2.0033 |
| x^(2N) + x^N + 1 - x^3, true | 2.1547 | -0.268 | 2.4212 | 2.2537 | 2.1961 | 2.1795 | 2.1680 |
| Lemma N | | | n/a | n/a | 2.0558 | 2.1168 | 2.1384 |

The first-order formula is within 0.002 from N = 12 on for regular branches; it blows up when N - alpha is small near a branch point (the maximum must then be taken away from it). Lemma N is below the truth in every case tried. Since the limits are at least 2, Lemma N gives Boyd's bound for each family from a small explicit N on (N >= 6 in the first two rows; N >= 24 in the third, where K_1 is large).

### 16.4 The families at finite N, exactly [N] (`pifamily.py`)
For the 25 distinct genuinely two-variable rows with limit G < 3.2, P_N was factored over Z for N = 3..40 and every irreducible non-reciprocal unit factor recorded (about 38 per family).
- Least G over everything: 1.5247, Boyd's family, which appears as a factor at N = 3, 5, 6 in three families. Next: 1.7118 (the sextic 1.3599, t = 1/3), 1.7742, 1.7917, 1.7919 (the quintic 1.3497). All at N <= 11. No factor has G below theta^(3/2).
- Largest flatness among wedge factors with M < B: 0.8428, at N = 11 in the family x^(2N) - x^(N+1) + x^2 - 1 (degree 16 = the degree-8 polynomial of 15.2 in x^2), whose limit flatness is 0.675. So the extremal polynomials of the joint flatness statement are small-N members of two-scale families whose limits are far inside; the constant 0.843 is a finite-N effect, the limit constant is 0.675.
- In every family the minimum of G over N is at N <= 11 or is approached monotonically from above as N grows.

### 16.5 What this gives and what it does not
- In the regime 'P = Pi(x^N, x) with Pi from a finite pool, N large', Boyd's bound and the joint flatness statement both hold with explicit margins, and Lemma N makes 'N large' explicit per family. Together with exact factorisation for small N this is a complete verification for the 25 families up to N = 40, not for all N (Lemma N constants were computed for three families only).
- It is not a theorem about all polynomials in the strip: (a) the pool is finite (height 1, D <= 5, small E); (b) nothing shows that a polynomial with d/j bounded and M <= B is of the form Pi(x^N, x) with Pi small. The evidence for (b) is the 18 values: larger D gave no new measure, i.e. all small two-variable measures found are those of 12.5 in other coordinates.
- For the sibling sessions (data, not an instruction): in this picture a counterexample to Boyd with many blocks would have to be a new two-variable (or more) polynomial with measure below 1.5247 and top branch below B^(1/D) on the whole circle. The known ones have top branch at least 2^(1/D).

### 16.6 Constants
- 2.1547 = 1 + 2/sqrt 3 (numerical identification, 4 digits). 2.6180 = golden ratio squared. 2.0000 = sup abs(1 + z).
- 0.6752: limit flatness of x^(2N) +- x^N + 1 - x^3. 0.8428: its member N = 11 after factoring.
- alpha_0 = -0.276, -0.250, -0.268: d arg w/d phi at the maximum of the top branch, computed.

### 16.7 Next steps
1. (Done numerically in 16.9.) Make Lemma N rigorous for the 36 families: A and K_1 on the full region, interval arithmetic.
2. Is the list of 18 complete? A two-variable Smyth tree (letters = integer polynomials in xi, cost = geometric mean, 12.4/14.5) would decide it below B; the j = 1 part is the tree of 13.3.
3. Back to (S1): the all-j tree at 1.3793672.

### 16.8 Files added
`tradeoff_code/`: pitable.py, pierr.py, pifamily.py; logs pitable_D_E.log, pifamily.log; tables pitable_D_E.pkl.

### 16.9 Addendum: Lemma N for every family; the families are closed for all N up to 2000 [N] (`pilemma.py`)
With the D = 5 table included there are 36 distinct genuinely two-variable families with M(Pi) <= B and limit house below 3.2.
- Exact factorisation, N = 3..40, all 36 (`pifamily.py`, rerun): the least house^degree of an irreducible non-reciprocal factor is 1.5247, attained only by members of Boyd's own family (N = 3, 5, 6 in three families); the next values are 1.7118 (the sextic 1.3599) and 1.7742. Largest wedge flatness with M < B: 0.8428 (unchanged).
- Lemma N, all 36, N = 3..2000, with the degree lost to reciprocal and cyclotomic factors taken into account (measured at N = 30..40: between 0 and 8): the bound is at least theta^(3/2) for every N >= N_0, with N_0 between 3 and 25 (25 for two families; 12 to 15 for five; at most 9 for the other 29). At N = 41 the bound is between 1.99 and 3.19.
- Since N_0 <= 25 < 40, the two checks overlap: for each of the 36 families Boyd's bound holds for every N from 3 to 2000, with equality only at Boyd's family. Beyond 2000 the bound increases to the limit (its two error terms are of order 1/N and 1/N^2).
Limits of this statement: the constants A and K_1 of Lemma N were measured on the arc of the unit circle only, not on the thin region of the lemma (it has radial width log rho_0/(N - A)); floating point; the lost degree is assumed to stay at its value for N <= 40.

---------------------------------------------------------------------------------------------------

## 17. Ninth pass (12 Dec 2026): the all-j tree for (S1), and the list of two-variable measures

Asked: the all-j tree for (S1); then whether the list of 18 measures is complete; keep the hand-over note usable for the Schur session (done: `wedge-tradeoff-relaxation-howto.md` in the shared folder, with API, validity conditions, reference values and pitfalls). Unrefereed, floats.

### 17.1 The tree at 1.3793, one j at a time [N] (`alltree2.py`, `ident.py`)
Improvements: every semidefinite programme is contracted by the Rotation Lemma (a prefix supported on multiples of g is solved at size N/g); alive nodes are matched against the known polynomials and against the limit paths 1 + z^j and 1/(1 + z^j); unknown nodes are identified by rational reconstruction of their series (Berlekamp-Massey), which returns the polynomial, or the limit series U/V.
j = 1 (to index 20 so far): 18 alive nodes = Boyd's two paths, the limit path and its inverse, and seven polynomials with both orientations: 1.359914, 1.370227, 1.370957, 1.374571, 1.376796, 1.377364, 1.378083, with 1.378894 entering at depth 20.
- 1.370957 was NOT in my lists: it is x^6 - x^5 - 1 (and x^6 + x - 1 etc.), d = 6, k = 3. The pools drop polynomials with k = d/2. The tree found it by itself and `ident.py` named it; this is the mechanism working as intended. It has t = 1/2, so it does not touch (S1), but the count '33 values below 1.3793672' of earlier sections is a count of the pools, not of all polynomials.
- No node of any other kind up to index 20.
j = 2..5: running when this was written (two processes, the machine is shared); results will be appended as 17.4.

### 17.2 The list of 18 two-variable measures is not complete [N]
- Seventeen of the eighteen values are members of one family, M(a, b) := M((1 - x^a) + y(1 - x^b)), a < b coprime (in the pools they appear as quotients of cyclotomic polynomials). The family increases to the three-variable measure M((1 - u) + y(1 - v)) = 1.531546 = M(1 + x + y + z), which is above B, so only finitely many members are below B: exactly 26 for b <= 80, all with b <= 11:
  (1,2) 1.3814, (2,3) 1.4584, (1,3) 1.4752, (3,4) 1.4875, (1,4) 1.4985, (4,5) 1.5018, (3,5) 1.5086, (2,5) 1.5097, (5,6) 1.5100, (1,5) 1.5112, (6,7) 1.5151, (1,6) 1.5172, (7,8) 1.5186, (5,7) 1.5188, (4,7) 1.5196, (3,7) 1.5206, (2,7) 1.5208, (8,9) 1.5210, (1,7) 1.5212, (5,8) 1.5222, (9,10) 1.5228, (3,8) 1.5232, (7,9) 1.5233, (1,8) 1.5236, (10,11) 1.5242, (5,9) 1.5246.
  Nine of them have degree above the pools of 12.5 and 16.2 and were missed there.
- The eighteenth value, 1.5056886 = M((1 - x) + y(1 - x + x^3)), is not in the family.
- So the list has at least 27 values. Height 2 adds nothing up to degree 5 (`twovar_h.py`: 12 values, all in the list). Degree 8, height 1: 25 values (`twovar_h.py 8`), namely the 24 family members with b <= 9 and the sporadic one; no second sporadic value. With (9,10) and (10,11) the list is 27 values: 26 in the family, 1 outside. [N: complete for height 1 and degree <= 8, and for the family with b <= 80.]
- Consequences for sections 15 and 16: none for the houses. For every member of the family the limit series U/V = (1 - x^a)/(1 - x^b) has a pole on the circle in one orientation and is a polynomial with sup norm b/gcd-type >= 2 in the other, so the limit house is infinite or at least 2 (L3). The statement 'least limit house 2.0000' stands; the statement 'raising D produced no new measure' was true of the pool and says nothing about completeness.
- Why the family is natural: these are the limits of polynomials of the form (x^a - 1) x^N +- (x^b - 1) divided by cyclotomic factors, i.e. quotients of four-term polynomials. Everything found below B is of this shape or the one sporadic value.

### 17.3 What the tree must still do for all j
At 1.3793 the first nodes that are alive for every j are (from 12.3b, 13.1, 13.2): the regular node N = 4j; the half-regular nodes at 1.5 blocks (1.363957) and at 2.5 blocks in one sign model (1.349716); the irregular nodes of the second, third and fourth block (at least 1.3515, 1.3729, 1.3774). Everything else is dead at its first node. Their subtrees:
- regular node: the j = 1 tree of 17.1, plus an off-lattice check at each of its alive nodes (`strip2d.py` with a = the node);
- half-regular nodes: the j = 2 tree;
- irregular nodes with r small and j large: the lexicographic tree (`lexlat.py`), where the families of 14.5 live; they have members below 1.3793 exactly for j <= 12, so the uniform statement can only start at j = 13 or so;
- irregular nodes with r comparable to j: `level2.py` over all patterns; third generators cost 1.41.
None of this beyond 17.1 has been run at 1.3793.

### 17.4 j = 1 complete to index 30; off-lattice checks at its alive nodes [N] (`offlat.py`)
- j = 1 at threshold 1.3793, index 30: 18 alive nodes. `ident.py` names 12 of them: Boyd's cubic, the sextic 1.359914, 1.370227 (d = 9), 1.370957 (x^6 - x^5 - 1), 1.374571 (d = 12), 1.377364 (d = 9, k = 4), each in both orientations; the other 6 are matched to 1.376796, 1.378083, 1.378894 (degrees 15, 18, 21; too long for reconstruction from 31 coefficients). The limit path 1 + z and its inverse died between index 20 and 30, as predicted. Nothing else is alive.
- Off-lattice deviations. For every prefix a of an alive j = 1 node and every lattice step g and offset r with g/gcd(g, r) >= 3, the second relaxation bounds the class f = a(z^g) + e z^(m g + r) + .. from below. Result for m = 1..12 (at m = 10 the limit path still gives 1.379287; at m = 11 and 12 no prefix at all is below 1.3793): at every m the only prefixes with a bound below 1.3793 are those of the limit path 1 + z and of its inverse: 1.332922, 1.356014, 1.368910, 1.372543, 1.374340, 1.376672, 1.377633, 1.378101, 1.378903 for m = 1..9. Every polynomial path, once it has left the limit path, and Boyd's paths beyond three blocks, are dead off the lattice.
- With the sharper strip relaxation the limit-path values are 1.3515 (m = 1), 1.3729 (2), 1.3774 (3), 1.3786 to 1.3790 (4) (sections 13.1, 13.2), so the off-lattice nodes that are really alive at 1.3793 sit in the first four or five blocks of the limit path.
- Limits: the prefixes are those of the nodes alive at index 30, not of every node that was alive at some depth and died later (a few short side branches are not checked); half-lattice deviations (ratio 2) belong to the j = 2 tree.

Reduction [N]. (S1) for all j now consists of: (a) the j = 1 tree, done to index 30 (a list of lattice polynomials); (b) the j = 2 tree for half-lattice deviations; (c) the two-generator classes f = 1 +- z^g + e z^(m g + r) + .. with m <= 5, which are exactly where the families of 14.5 live (members below 1.3793 for g <= 12).

### 17.5 The head: what the series picture can and cannot say (for the Schur session's hypothesis)
Their remaining hypothesis: the symmetric part of P below 2j, off the lattice, has l^2 size lam above lam_0(tau), lam_0 = 0.237, 0.212, 0.169, 0.119, 0.037 at tau = j/d = 0.056, 0.115, 0.175, 0.235, 0.288; lam^2 = sum over 0 < m < 2j, j not dividing m, of (2 sinh(m L/d) s_m/m)^2.
(a) f does not bound it [P]. log f = sum (s_m - s_(-m)) z^m/m: the series sees only the antisymmetric power sums. The head enters f only through f - 1 = (eps P - P*)/P*, i.e. c_n = sum over j <= i <= n of alpha_i q_(n-i) (alpha = coefficients of eps P - P*, q = coefficients of 1/P* = exp(sum s_m z^m/m)), always multiplied by unknown asymmetric coefficients. Under their hypothesis (L2j) (f has no coefficient strictly between j and 2j) this gives the exact dictionary p_(d-i) = c_j (eps p_(j+i) - p_(d-j-i)) for 0 < i < j: the head equals the asymmetric part of the second block. A relation, not a bound.
(b) In the two-scale picture the head is quantised [P for the families]. For P = Pi(x^N, x) with pi_D = xi^a: s_m = 0 for 0 < m < N, and s_(N+a-i) = -(N + a - i) c_i for the coefficients c_i of pi_(D-1). So lam = 2 sinh(L N/d) norm_2(off-monomial part of pi_(D-1)), up to O(1/N): either 0 or at least 2 sinh(L N/d), about 0.84 N/d. If instead P times a cyclotomic polynomial is sparse (the other way small measures arise), the power sums below the first gap are bounded by the degree C of the cyclotomic factor and lam <= 1.19 C sqrt(tau/d), which is below lam_0 once d >= (1.19 C/lam_0)^2 tau (about 300 C^2 at tau = 0.288, 9 C^2 at tau = 0.175).
(c) Data [N] (`headsize.py`, the 1989 pool polynomials with k < d/3 and M < B, lam computed with L = log B):

| tau = j/d | n | share with lam = 0 | median lam | max lam | lam_0 | share above lam_0 |
|---|---|---|---|---|---|---|
| below 0.056 | 482 | 0.98 | 0 | 0.065 | 0.237 | 0 |
| 0.056 - 0.10 | 464 | 0.76 | 0 | 0.128 | 0.218 - 0.237 | 0 |
| 0.10 - 0.15 | 404 | 0.61 | 0 | 0.248 | 0.187 - 0.218 | 0.02 |
| 0.15 - 0.20 | 275 | 0.36 | 0.099 | 0.285 | 0.148 - 0.187 | 0.31 |
| 0.20 - 0.25 | 200 | 0.32 | 0.184 | 0.380 | 0.096 - 0.148 | 0.61 |
| 0.25 - 1/3 | 164 | 0.13 | 0.293 | 0.443 | 0.037 - 0.096 | 0.87 |

  360 of the 1989 are above the threshold; all of them have G >= 1.9933 and M >= 1.4580. In the whole pool lam <= 1.68 tau, and 1.68 = 4 log B is what a single coefficient +-1 just below 2j contributes: the heads that occur are one or two unit coefficients, weighted by their position.
(d) Reading. The hypothesis is not exotic: for tau above 0.15 it holds for a third to nine tenths of the small-measure polynomials, simply because with few blocks one unit coefficient in the head already has size 0.84 tau. An empirical law lam <= 1.68 tau would close their strip only for tau <= 0.12. What the head hypothesis leaves is the regime 'few blocks (d/j below about 8) and a non-empty quantised head', which is the regime of the two-variable table of section 16 (done for w-degree up to 5 in a pool, with houses at least 2). So the two methods are complementary there too, but the table is a pool, not a theorem.

### 17.6 j = 2 (interim)
At index 21 (10.5 blocks): 44 alive nodes: Boyd's family, the quintics 1.349716 and 1.3642, the further j = 2 polynomials 1.37291, 1.377543, 1.378672, 1.379199 of the pools, the inflations of the j = 1 polynomials (including x^12 - x^10 - 1), and the limit paths 1 +- z^2 and their inverses. `ident.py` finds no node of another kind. j = 3, 4, 5 are queued behind it.
