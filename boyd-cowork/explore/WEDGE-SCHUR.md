Status: PAUSED after the ELEVENTH PASS (12 Dec 2026). Section 18: the head enters the depth-2 tree only through two coherences C_1 = [z^j] exp(-l), C_2 = [z^(2j)] exp(-l); to second order they are integer autoconvolutions of the head power sums, and with a weighted bound the regular branch is closed for tau <= 0.16 [floating point]. It does NOT close rigorously: the remainder needs a bound for the SUP of the head symbol (no inside root or cluster much deeper than 1/j), the same open statement as WEDGE-LENSES 9.3 / 15.5. Section 18.6 lists what is proved, what is numerical and what is open. Unrefereed. Boyd's guess is NOT proved. Earlier status: TENTH PASS DONE (12 Dec 2026) -- section 17 is NEGATIVE: no head-energy bound that improves with tau was found. The energy identity, flatness and the caps stop at Poisson size, while the thresholds of sections 15-16 need far less for tau > 0.1. The head of a counterexample is the angular Fourier transform of the depth-weighted inside roots; the open statement is their equidistribution up to frequency 2j (same as WEDGE-LENSES 10.4/15.5). Unrefereed. Boyd's guess is NOT proved. Earlier status: NINTH PASS DONE (12 Dec 2026) -- NEW in section 16: irregular branches (asymmetric coefficient at j + r) treated at the house radius by a 4 x 4 two-generator compression (Lemma P-irr, proved): they die unless the symmetric part has l^2 size above 0.15 to 0.2, for every r and tau <= 0.288 [floating-point grid]. Dold residue adds nothing to the perturbed trees. The strip is reduced to heads of l^2 size above 0.04 to 0.21 (depending on tau). Unrefereed. Boyd's guess is NOT proved. Earlier status: EIGHTH PASS DONE (12 Dec 2026) -- NEW in section 15: Lemma P2 (depth-2 perturbation, second-order errors, proved) and the perturbed empty-head tree for every j at once: if f has no asymmetry strictly between j and 2j, a counterexample needs an off-lattice symmetric part of l^2 size above lam_0(tau) (0.24 at tau = 1/18, 0.14 at 0.2, 0.04 at 0.288), and above 0.32 unless f starts with Boyd's series [floating-point grid]. Open: larger heads, irregular branches, exact arithmetic. Unrefereed. Boyd's guess is NOT proved. Earlier status: SEVENTH PASS DONE (12 Dec 2026) -- NEW in section 14: combined tree at the house radius (Schur parameters + single caps + joint cap at every node). On a floating-point grid, lattice nodes with n = 2, 3, 4, 5 (first asymmetric index j = n delta, coefficients on the lattice delta up to 2j) all die by depth 2n, for d/18 < j and tau <= 0.288. Not exact arithmetic; off-lattice coefficients, n >= 6 and non-lattice heads open. Unrefereed. Boyd's guess is NOT proved. Earlier status: SIXTH PASS DONE (12 Dec 2026) -- NEW in section 13: joint cap for lattice heads (linear programme in gamma = alpha^(j/n)); with the exact test it leaves 2 heads at n = 2 (tau in [0.156, 0.164]), 7 at n = 3, 17 at n = 4, all slivers [floating point]. Energy and harmonics add nothing to the cap. Open: those slivers, larger n, non-lattice heads; d/18 < j <= k < 0.289 d. Unrefereed. Boyd's guess is NOT proved. Earlier status: FIFTH PASS DONE (12 Dec 2026) -- NEW in section 12: gap heads (a, a+1) excluded for every a by 11 explicit trace-cap certificates (floating point with Lipschitz bounds; exceptions P | Q(x^j) and exact arithmetic owed); split lemma moves the first-order cap to tau = 0.148; hybrid W + l^2 remainder checked; Dold window: s_j is fixed by the head up to two values. Open: non-empty heads, d/18 < j <= k < 0.289 d. Unrefereed. Boyd's guess is NOT proved. Earlier status: FOURTH PASS DONE (12 Dec 2026) -- NEW in section 11: Theorem H2 (the head acts at second order, absolute constant; proved on paper) gives Boyd's bound for first asymmetric index j <= d/21 (any k <= d/3), given WEDGE-LENSES Lemma T. A cap for the single trace Tr(alpha^j) by auxiliary functions [floating-point LP] closes all empty (gap) heads on the whole wedge and moves the border to d/18. Open: non-empty heads with d/18 < j < d/3. Unrefereed. Boyd's guess is NOT proved. Earlier status: THIRD PASS DONE (12 Dec 2026) -- NEW in section 10: Lemma C (cap lemma) and Theorem L: Boyd's bound for first asymmetric index j <= d/53 (so k <= d/53), a range LINEAR in d, proved on paper given WEDGE-LENSES Theorem H* and Lemma E here; unrefereed, floating-point checks only. The strip d/53 < k < d/3 is open. Boyd's guess is NOT proved. Earlier status: SECOND PASS DONE (12 Dec 2026, one AI session, Fable 5.2, unrefereed). Pass 1 (sections 1-8): the missing joint Schur bound is replaced by a proved Toeplitz chain; Theorem PS (integer power sums); Theorem R: Boyd's bound for every k with k + 1 <= 0.2169 sqrt(d), on paper. Pass 2 (section 9, attack on (H_s)): PROVED Theorem W: R^m |c_m| <= 2 sinh(L(1 + q/d)) + 2 sinh(L p/d) whenever the head of P agrees to order m with a quotient A/B of polynomials (degrees p, q) without zeros in the open unit disc; it is an EQUALITY at Boyd's family. With the Witt (necklace) factorisation of the head it gives: PROVED Corollary Q: if |s_n| <= 1 for n <= m then Boyd holds for every d >= 21 in the WHOLE wedge (|s_n| <= C: d >= 7.1 K(C), K(2) = 19, K(3) = 58); the missing lemma shrinks from (H_s) 'sum |s_n| < 0.1456 d' to (H_pi) 'sum over delta <= m of |pi_delta| < 0.14 d', pi_delta the primitive power sums, each a multiple of delta. Theorem W + Witt head alone certifies 109 of the 110 wedge polynomials of small_G.csv [N]. A LINEAR range is still NOT proved; the remaining statement is conjecture (E-quantum) in 9.6. Boyd's guess is NOT proved.

Labels: [P] proved on paper here (one AI session); [N] numerical (float, method stated); "sounds good" / "looks good (numbers)" / "proved" per idea; DEAD with reason.
Code: explore/wedge_schur_code/ (lib.py, e1.py .. e5.py, e7.py). All runs < 3 min, 1 core.
Missing inputs: the brief names explore/BOYD-N2.md and explore/BOYD-F-EFFECTIVE.md; they are in the LOCAL tree (godel-monodromy/explore/), not in boyd-cowork/explore/. Both were read.

---------------------------------------------------------------------------------------------------

## 0. Notation (as BOYD-F.md)

P in Z[x] monic, irreducible, non-reciprocal, P(0) = eps = +-1, degree d, no root on the circle. Outside roots a_j = exp(t_j + i th_j), 0 < t_j <= tau := log H (H = house), inside roots a_i, |a_i| = exp(-u_i). L := d tau = log G. x := log M(P) = sum t_j = sum u_i <= (1 - k/d) L.
theta: x^3 = x + 1. L_B := (3/2) log theta (0.42180). phi: phi^2 = phi + 1; log phi = asinh(1/2) (0.48121).
f := eps P/P* = beta_in / beta_out in Z[[z]], beta = B/B(0) for the inside / outside Blaschke products. f = 1 + c_m z^m + ..., c_m a nonzero integer, m <= min(k, d-k).
O_n := sum_out (a_j^n - conj(a_j)^(-n)) = sum_out 2 sinh(n t_j) cos(n th_j) (real). e(z) := 1/beta_out = exp(sum_{n>=1} O_n z^n / n), so f = beta_in * e.
T_N(g) := the (N+1) x (N+1) lower triangular Toeplitz matrix of the Taylor coefficients g_0..g_N. T_N is an algebra homomorphism on power series mod z^(N+1). ||.|| = spectral norm.
s_n := sum over ALL roots of a_i^n (an integer; Newton: determined by the top n coefficients of P).
Balayage: b_j := 1/conj(a_j) for outside roots, b_i := a_i for inside roots (all in the open disc); mu := sum of the harmonic measures of the b's (a positive measure on the circle, mass d); sigma_n := sum_i Re(b_i^n) = its n-th Fourier coefficient. Then s_n = sigma_n + O_n.

---------------------------------------------------------------------------------------------------

## 1. The joint bound: a chain J0 => J1 => J2   [proved]

**J0 (exact).** T_m(f) = T_m(beta_in) T_m(e) and ||T_m(beta_in)|| <= e^x (compression of multiplication by a function bounded by e^x). This is the exact Schur condition; for m = 1 it reads |c_1 - O_1| <= 2 sinh x (equality at Boyd's cubic: (theta - 1/theta) + 0.43016 = 1).

**J1 (Lambda form).** Put Lambda_N := e^x ||T_N(e)|| = ||T_N(1/B_out)||. Then ||T_N(f)|| <= Lambda_N for every N, and
  |c_m| <= Lambda_m - 1/Lambda_m.
Proof. First claim: J0. T_m(f) = I + c_m E_{m0}; its compression to rows and columns {0, m} is [[1,0],[c_m,1]], whose norm s satisfies s - 1/s = |c_m|. QED
So a counterexample to anything needs Lambda_m >= phi (|c_m| >= 1).

**J2 (Toeplitz form).** Let TT_N be the symmetric Toeplitz matrix with diagonal x and n-th off-diagonal O_n/(2n), and M_N := lambda_max(TT_N). Then Lambda_N <= exp(M_N), hence
  1 <= |c_m| <= 2 sinh(M_m).
Proof. T_N(e) = exp(X), X := T_N(sum O_n z^n/n) (homomorphism). For any real matrix ||exp(X)|| <= exp(lambda_max((X + X^T)/2)) (logarithmic norm: d/ds |e^{sX} v|^2 <= 2 mu |e^{sX} v|^2). (X + X^T)/2 + x I = TT_N. QED

**Meaning.** For a real polynomial p of degree <= N with autocorrelations r_n = sum_i p_i p_(i+n):
  p^T TT_N p = sum over outside roots of Theta(a_j)[p],  Theta(e^{t+i th})[p] = t r_0 + sum_n r_n (2 sinh(nt)/n) cos(n th) = (1/2) int_{-t}^{t} Re[p(e^{s+i th}) conj(p(e^{-s+i th}))] ds.
For n t small this is t |p(e^{i th})|^2. So M_N = sup over windows |p|^2 (deg <= N, mean 1) of the height-weighted mass of the outside roots seen through the window: a LARGE-SIEVE constant for the outside roots at resolution N. Uniform roots give M_N = x.

Why this answers BOYD-F 10.3(d)(i): the growth "0.15 (m-1) beta^2" came from knowing only a box |O_n| <= n beta. The chain uses the vector (O_1..O_m) through one eigenvalue. J1 also gives at once the limit lemma asked for in BOYD-F 10.7(3): if log(1/|B_out|) <= L' in the disc (strip class) then Lambda_m <= e^{L'} and |c_m| <= 2 sinh L' for EVERY m [proved].

**Tightness at Boyd's family [N].** J0 is exact. J1: Boyd's cubic has Lambda_1 = 1.640 against the needed phi = 1.618; J2: 2 sinh(M_1) = 1.034 against 1 (3.4 per cent loss). J1 and J2 are sharp (ratio 1.0004) on the reversed Pisot family x^n + x^(n-2) + ... - 1 (measures -> phi). So the chain is sharp at the limit point phi and 3.4 per cent off at theta^(3/2): it cannot prove d0(k) <= 3k as it stands.
Check [N] (e1.py): 363 polynomials, 0 violations, min of (Lambda - 1/Lambda)/|c_m| = 1.00037.

---------------------------------------------------------------------------------------------------

## 2. Theorem PS: the Toeplitz matrix is dominated by an INTEGER one   [proved]

**Theorem PS.** Let w_n := (1 - H^(-2n))/(2 n tau) in (0,1) and let SS_N be the symmetric Toeplitz matrix with diagonal d and n-th off-diagonal w_n s_n. Then TT_N <= tau SS_N (matrix order) for every N >= 1. Hence, with eta_m := lambda_max(SS_m)/d - 1 <= (2/d) sum_{n<=m} w_n |s_n|,
  M_m <= L (1 + eta_m),   and   log G >= log(phi) / (1 + eta_m).
Proof. Fix p, r_n as above. Let KK(q) := 1 + 2 sum_{n>=1} w_n cos(nq) = (1/(2 tau)) int_0^{2 tau} (Poisson kernel of radius e^{-s}) ds >= 0, and U(z) := r_0 + 2 sum_{n<=N} r_n w_n Re z^n, a harmonic polynomial with U(e^{iq}) = (|p|^2 * KK)(q) >= 0. So U >= 0 on the closed disc: inside roots contribute U(a_i) >= 0.
On the annulus 1 <= |z| <= e^tau the function D(z) := tau U(z) - Theta(z)[p] is harmonic (Theta is a combination of log|z|, Re z^n, Re conj(z)^(-n)). On |z| = 1: Theta = 0, D = tau U >= 0. On |z| = e^tau: D = 0 identically, because tau w_n e^{n tau} = sinh(n tau)/n. Minimum principle: Theta(a_j)[p] <= tau U(a_j) for every outside root. Summing over all roots: p^T TT_N p <= tau sum_all U(a_i) = tau (d r_0 + 2 sum r_n w_n s_n) = tau p^T SS_N p. Then J2. QED

**Corollaries [P].**
(a) Lacunary top. If s_1 = ... = s_m = 0 (P = x^d + terms of degree < d - m) then G >= phi. More generally Boyd's bound holds whenever lambda_max(off-diagonal part of SS_m) < (2 log phi/(3 log theta) - 1) d = 0.14085 d, in particular whenever sum_{n<=m} w_n |s_n| < 0.0704 d.
(b) m = 1: log G >= log(phi)/(1 + w_1 |trace|/d).
(c) Conditional linear range: if |s_n| <= C for n < m and |s_m| <= C m (true with C = 1 for Boyd's family, pulled-back families and 101 of the 110 wedge polynomials in the data), then Boyd holds for k <= d/(29 C).
Boyd's family itself: s_n = 0 (n < k), s_k = -k, eta = w_k/3 = 0.29: bound log G >= 0.373, true value 0.4218. The loss is exactly the dropped inside term tau U(a_in) (0.048 for the cubic): keeping it makes PS an identity for flat outside roots.

**Checks [N]** (e2.py). min eigenvalue of tau SS_N - TT_N over 363 polynomials and N <= 14: +0.0141 (never negative). log G >= log(phi)/(1 + eta_m): 0 violations. Theorem PS ALONE proves Boyd's bound for 94 of the 110 wedge polynomials in small_G.csv and 279 of all 363 (the others have G far above the bound). eta_m quantiles on the wedge: 0, 0, 0, 0.116, 0.198.

---------------------------------------------------------------------------------------------------

## 3. Theorem R: Boyd for k + 1 <= 0.2169 sqrt(d), every k, on paper   [proved]

**Lemma E (energy identity).** sum_{K>=1} sigma_K^2 / K = 2 d x - log|Res(P,P*)| - 2 sum_{i inside, j outside} log|(a_j - a_i)/(1 - conj(a_i) a_j)| <= 2 d x.
Proof. For b, c in the disc the mutual logarithmic energy of their harmonic measures is log|1 - conj(b) c| (apply the Poisson formula twice). With log|e^{iq} - e^{iq'}| = -sum cos(K(q - q'))/K this gives sum sigma_K^2/K = -sum_{i,l} log|1 - conj(b_i) b_l|. Insert b_j = 1/conj(a_j): out-out terms give log|1 - a_j conj(a_l)| - t_j - t_l, in-out terms give log|a_j - a_i| - t_j. Res(P,P*) = prod_{i,l} (1 - a_i a_l) is a nonzero integer (P irreducible, P* != +-P). Subtracting, the cross terms are -log of |Moebius(a_i)(a_j)| > 1 (a disc automorphism maps the exterior to the exterior). QED
Remark: no "(k-1) log 2" cross-term loss as in BOYD-F-EFFECTIVE Step A; the constant 2 d x is uniform in k. Check [N] (e3.py): identity to 1e-14; 2dx - energy >= 0.089 on all 363.

**Lemma B (balayage domination).** TT_N <= tau D Toe_N(mu) D, D = diag(e^{2 j tau}), Toe_N(mu) = [sigma_|i-l|] (diagonal d). Hence M_N <= tau e^{4 N tau} lambda_max(Toe_N(mu)).
Proof. Theta(a)[p] <= (1/2) int_{-t}^{t} |p(e^{s+i th})|^2 ds (|Re(A conj B)| <= (|A|^2+|B|^2)/2). Let h be harmonic in |z| < e^{2 tau} with h = |p|^2 on the boundary; |p|^2 is subharmonic, so |p|^2 <= h there and h >= 0. Write h = sum eta_n r^n cos(n th); (1/2) int_{-t}^{t} h = t eta_0 + sum eta_n (sinh(nt)/n) cos(n th) =: F(t, th). Put V(z) := sum eta_n om_n |z|^n cos(n th), om_n = (e^{2 n tau} - 1)/(2 n tau), so V(e^{i th}) = (1/(2 tau)) int_0^{2 tau} h(e^{s + i th}) ds >= 0. On the annulus e^{-tau} <= |z| <= 1, z = e^{-t + i th}, tau V(z) - F is harmonic, = tau V >= 0 on |z| = 1 and = 0 on |z| = e^{-tau}. So Theta(a_j)[p] <= tau V(1/conj(a_j)); inside roots give V(a_i) >= 0. Sum: p^T TT_N p <= tau int V d mu. V on the circle is a nonnegative trigonometric polynomial of degree <= N with mean eta_0 = sum p_j^2 e^{4 j tau} <= e^{4 N tau} |p|^2; Fejer-Riesz: V = |q|^2, so int V d mu <= lambda_max(Toe_N(mu)) eta_0. QED
Check [N] (e3.py): min eigenvalue of tau D Toe D - TT_N, N <= 14, 363 polynomials: +0.074.

**Theorem R.** For every non-reciprocal irreducible unit P of degree d with first asymmetric index m:
  M_m <= L e^{4 m L/d} (1 + (m+1) sqrt(x/d)),   so   2 sinh( L e^{4mL/d} (1 + (m+1) sqrt(L/d)) ) >= 1.
Proof. Off-diagonal part A of Toe_m(mu): ||A|| <= ||A||_F, ||A||_F^2 = 2 sum_{n<=m} (m+1-n) sigma_n^2 <= 2 max_n n(m+1-n) sum sigma_n^2/n <= (m+1)^2 d x by Lemma E. So lambda_max(Toe_m(mu)) <= d (1 + (m+1) sqrt(x/d)). Lemma B, J2. QED
**Corollary.** If L < L_B then L_B e^{4 m L_B/d}(1 + (m+1) sqrt(L_B (1 - k/d)/d)) > log phi for some m <= k. For large d this fails as soon as (k+1)/sqrt(d) < (2 log phi/(3 log theta) - 1)/sqrt((3/2) log theta) = 0.21688. Exact thresholds d0(k) (smallest d from which the inequality excludes L < L_B for all m <= k; e5.py):

| k | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 10 | 12 | 15 | 20 | 30 | 50 | 100 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| d0(k) | 110 | 241 | 416 | 633 | 892 | 1195 | 1540 | 1927 | 2830 | 3903 | 5831 | 9895 | 21213 | 56606 | 219498 |

d0(k)/(k+1)^2 decreases from 27.5 to 1/0.21688^2 = 21.26. Previous certified values: k = 3: 5750 (BOYD-N2), k = 4, 5, 6, 8: 108371, 234226, 447135, 1239249 (BOYD-F-EFFECTIVE). No computer certificate is used; the theorem is stated in m, not k, so it also covers every P with small m and any k.
What Theorem R does NOT do: it does not reach d = 41 for k >= 3 (rows 3-5 still need the certificate route), and it is a sqrt(d) range, not a linear one. The wedge left: 0.2169 sqrt(d) - 1 < k < d/3.
Cheap improvements not done: Frobenius -> H^(1/2) duality (constant about sqrt(2/3), d0(3) = 301, d0(6) = 845 [N, conjectural constant]); the factor e^{4m tau}; keeping the cross term of Lemma E.

---------------------------------------------------------------------------------------------------

## 4. What a linear range now needs (the named gap)

By J2 + PS, a counterexample with G < theta^(3/2) must have a polynomial window |p|^2 of degree <= m <= k that sees 14.085 per cent more than its share of ALL roots (smoothed): lambda_max(SS_m) >= 1.14085 d. Sufficient to exclude it:
  **(H_s)** sum_{n<=m} w_n |s_n| < 0.0704 d,   or the sharper   lambda_max(off-diagonal of SS_m) < 0.14085 d.
Equivalent readings of the same data [P]: s_n = -n [z^n] log P* (top coefficients of P); s_n = sigma_n + O_n; sum_K sigma_{qK}/K = q x - log|Res(P, z^q - 1)| (count of q-periodic points of the companion toral map). So low-frequency equidistribution of the roots, small power sums, and "periodic-point counts close to M^q" are one statement.
What is proved about it: Lemma E gives |sigma_n| <= sqrt(2 d x n); this is exactly the sqrt(d) range. Res(P, z^q -+ 1) >= 1 gives one-sided |sigma_q| <~ q x, which also sums to sqrt(d) (l^1 loss). Heuristics [not proved]: if the signs of sigma_q are random the symbol has sup about N^(3/2), giving k <~ d^(2/3) (the BOYD-F 10.3 guess); if |sigma_q| ~ sqrt(q) (unitary-ensemble statistics) eta ~ 2 t sqrt(log k): linear up to a logarithm.
Obstruction to proving (H_s) outright: polynomials near a product of many cyclotomic polynomials Phi_q, q <= Q (Farey-like root sets) would have local root density 1.64 times the mean on the arc (1/Q, 2/Q) [P for the Farey set], so (H_s) is false for such root sets; one must show they cannot have small house and be non-reciprocal, or use a better window than power sums (idea I5).

---------------------------------------------------------------------------------------------------

## 5. Ideas, with labels

I1. Toeplitz / Caratheodory-Fejer joint bound J0-J2. **proved** (section 1). Tight at phi, 3.4 per cent off at Boyd.
I2. Integer power-sum domination, Theorem PS. **proved** (section 2). Linear range conditional on (H_s).
I3. Energy identity + balayage: Theorem R, sqrt(d) range. **proved** (section 3).
I4. Truncated Parseval ("integrality of several coefficients at once"). For any N and any u in Z[z]: sum_{j<=N} ([z^j] f u)^2 <= ||T_N(u) T_N(e)||^2 e^{2x} <= int |u|^2 e^{2 v} d th/2 pi for every real v with the Fourier coefficients (x, O_n/(2n)) up to N. **proved** (one line from J0; no radius r < 1 and no rho^(2j) loss as in BOYD-WEDGE R4 or BOYD-F-EFFECTIVE). Consequence: at resolution N the roots must satisfy lambda_max(SS_N)/d >= log(1 + #{nonzero f_1..f_N})/(2L). Tight at Boyd? No: 2 <= 2.08 for the cubic at N = 1. Needs exponential moments of the local density; **sounds good**, nothing closed.
I5. Optimised windows (dual LP over all m at once). In PS the majorant U may be any harmonic polynomial with U >= 0 on the disc and tau U >= Theta[p] on the annulus; minimising sum u_n s_n over such U is a linear programme in which the integers s_n (and Res(P, Phi_q) through log|Phi_q|, as in BOYD-F Lemma 5) are the data. This unifies the certificate method with PS and removes the Schur remainder from rows k >= 3: one certificate per test polynomial p, objective linear. **sounds good**; not run.
I6. Sharp form M <= x(1 + eta) instead of L(1 + eta): keep the inside term tau sum_in U(a_i) in PS and use B_in = B_out mod z^m (the depth-weighted inside measure equals the height-weighted outside one below resolution m). Exact at Boyd for flat roots [N: 0.048 = the whole gap for the cubic]. Needs a lower bound for the inside Toeplitz form when inside roots have unequal depths. **sounds good**.
I7. W-arc law (BOYD-WEDGE R2(c)) as the source of microscopic equidistribution: on each arc between unit roots of W = (eps P - P*)/z^m the outside minus inside harmonic counts differ by -1, 0, 1, so outside density = W-root density + inside density +- 1. Reduces (H_s) to root density of an integer self-reciprocal W (cyclotomic in all data) plus shallow inside roots. **sounds good**; the Farey example above shows cyclotomic W alone does not give 14 per cent.
I8. Averaging over z -> omega z (m-th roots of unity): used inside J1 only implicitly; as a stand-alone tool it needs sup or L^1 of 1/|B_out| on a circle |z| = r. DEAD as a route to a linear range (it is BOYD-WEDGE section 6: even a crystal gives t <= 0.0099), superseded by J1, which truncates instead of shrinking the radius (a crystal passes J1 for every t).

## 6. Dead ends (with the reason)

D1. Conjecture J1+: |c_m| <= 2 sinh x + 2 sinh(log Lambda_m - x) (would be tight at Boyd). Proved for m = 1, 2 (Schur discs); FALSE for m >= 3 in the two-contraction model (e4.py: constrained maximisation finds c = 1.0345 against 1.0117 at x = 0.3, delta = 0.2, m = 3; similar m = 4, 6, 9). Holds on all 363 data polynomials, with equality at Boyd, but not a theorem.
D2. Column-norm refinement |c_m| <= |e_m| + sqrt(4 sinh^2 x + (e^{2x} - 1) xi): correct [P] but weaker than J1 once xi is bounded by the operator norm (square-root loss).
D3. Lebedev-Milin for 1/B_out: not invariant under z -> z^n (a single frequency n with O_n/n = beta costs n beta^2 instead of log I_0(2 beta)); this, not the energy bound, is why BOYD-F-EFFECTIVE stops near d^(1/3.5). The logarithmic-norm bound J2 is pull-back invariant.
D4. Box information |O_n| <= n beta_n: Schur test gives M_N <= x + sum |O_n|/n, growing linearly in N. This is the remainder growth of BOYD-F 10.3(d); dead by design.
D5. Energy alone for a linear range: Lemma E allows a cluster of about sqrt(d) roots; cannot pass sqrt(d). Bilinear variants from Res(P_r*, P_s) add nothing at r = s.
D6. Integrality of s_n to "round" the energy bound: s_n = sigma_n + O_n with |O_n| up to 2n(M - x) >> 1; no quantisation gain.
D7. Sup-norm strip interpolation L'_m (minimal sup of a density with the given first m Fourier coefficients): correct [P] but weaker than J2 (L' = 0.718 at Boyd's cubic against M_1 = 0.496).

## 7. Unexplained constants
None new: 0.14085 = 2 log phi/(3 log theta) - 1; 0.0704 = half of it; 0.21688 = 0.14085/sqrt((3/2) log theta); 1/29 = 0.0704/2 rounded down; 1.64 = (1/2)/(3/pi^2) (Farey count Q/2 on an arc of length 1/Q against mean density 3 Q^2/pi^2). The 3.4 per cent loss of J2 at Boyd is 2 sinh(log theta + 0.21508) - 1, not identified further.

## 8. Next steps, in order
1. Referee sections 1-3 (four short proofs; e1-e3 re-run in seconds). If they stand, Theorem R replaces BOYD-F-EFFECTIVE for every k and MERGED.md rows k >= 6 change from 447135.. to the table above.
2. I5: run the window LP with cyclotomic terms for k = 3..8 at d = 41..400; it has no Schur remainder, so it should make the float rows of BOYD-F 10.2 rigorous and extend them to k >= 6.
3. Attack (H_s): bound lambda_max(off-diagonal SS_m) using Res(P, Phi_q) for all q <= m jointly (a sieve problem with one-sided data), or show that Farey-like root sets force G >= theta^(3/2) by PS applied to P(x^r) / divisors.
4. I6 for the top of the wedge (t near 1/3), where only a Boyd-tight statement can work.

===================================================================================================
## 9. SECOND PASS: attacking (H_s) directly (after reading WEDGE-LENSES.md and its hand-over)

Sibling input used: the house-radius Schur function Psi(z) = eps P(Rz)/P*(z/R) of WEDGE-LENSES section 2 (|Psi| <= G on the disc, Psi(0) = 1, |Psi_n| <= G - 1/G), and its Theorem G4 / Corollary G5 (a wedge counterexample needs sum_{n<=m} |s_n| > 0.1456 d). R = house, G = R^d, L = log G, m = first asymmetric index (their j), c = c_m.
Two orientations throughout: (+) uses the head of P* (power sums s_n, n <= m) and the factor R^(+m); (-) uses the head of eps P (power sums s_(-n)) and the factor R^(-m). The heads agree below order m.

### 9.1 The two routes are one inequality   [proved]
Psi(z) = f(Rz) E(z), E(z) := P*(Rz)/P*(z/R) = exp(-sum kap_n s_n z^n), kap_n = (R^n - R^-n)/n. So for every N
  || D T_N(f) D^-1 exp(-Y_N) || <= G,   D = diag(R^j),  Y_N = T_N(sum kap_n s_n z^n).
At N = m this contains both my Theorem PS (take the norm: R^m|c| <= 2 sinh(L + mu), mu = lambda_max of the symmetric Toeplitz matrix with entries kap_n s_n / 2, upper sieve) and an eigenvalue form of their G4 (take the corner entry: G - 1/G >= R^m|c| - 2 sinh(mu'), mu' = the same with -s_n, lower sieve; replaces their e^Lam - 1, Lam = sum kap_n |s_n|, and is tight at Boyd like G4). So a counterexample needs BOTH a window of degree <= m seeing >= 1.14 of its share of roots and one seeing <= 0.845.

### 9.2 Theorem W: only the cyclotomic-rational complexity of the head counts   [proved; tight at Boyd]
**Theorem W.** Let A, B be real polynomials with A(0) = B(0) = 1, degrees p, q, no zero in the open unit disc, and P*(w) B(w) = A(w) mod w^(m+1). Then
  R^m |c_m| <= 2 sinh(L (1 + q/d)) + 2 sinh(L p/d).
(Orientation (-): the same with eps P in place of P* and R^(-m) on the left.)
Proof. For |zeta| <= 1 put F(z) = (1 - zeta R z)/(1 - zeta z/R). It is analytic on the closed disc and |F| <= R there: on |z| = 1 the quotient is at most max((1 + R r)/(1 + r/R), |1 - R r|/(1 - r/R)) with r = |zeta|, and both are <= R because (R - 1)(1 - r) >= 0 and (R + 1)(1 - r) >= 0. Hence AA(z) := A(Rz)/A(z/R) and BB(z) := B(Rz)/B(z/R) satisfy |AA| <= R^p, |BB| <= R^q, AA(0) = BB(0) = 1, and E = AA/BB mod z^(m+1). So Psi BB = (1 + c R^m z^m) AA mod z^(m+1), i.e. [z^m](Psi BB) = c R^m + [z^m] AA. A function bounded by Gam on the disc with value 1 at 0 has all Taylor coefficients <= Gam - 1/Gam in modulus (Schur). Apply it to Psi BB (Gam = G R^q) and to AA (Gam = R^p). QED
Tightness. Boyd's P = x^(3k) + x^(2k) - 1: head of P* to order k is 1 + w^k = A, p = k, q = 0: R^k = theta^(1/2) = 1.15096 and 2 sinh(L_B) + 2 sinh(L_B/3) = 0.86884 + 0.28212 = 1.15096. Equality.
Consequence. Boyd's bound holds when 2 sinh(L_B (1 + q/d)) + 2 sinh(L_B p/d) < 1, roughly p + 1.1 q < 0.155 d; q alone: q < (2 log phi/(3 log theta) - 1) d = 0.14085 d.
Remarks. (i) A and B need not have integer coefficients, and deg A may exceed m: the question is the cheapest zero-free extension of the head. (ii) Zeros of A, B strictly outside the unit disc cost less than 1 each (sup |F| = (1 + R r)/(1 + r/R)). (iii) Most general form of the method: write the m-jet of E as AA/BB with AA, BB bounded analytic; the cost is log sup|AA| + log sup|BB|.

### 9.3 Witt coordinates and quantisation   [proved]
Every integer head has the formal factorisation P*(w) = prod_{delta >= 1} (1 - w^delta)^(g_delta) with INTEGER g_delta (necklace / Dold congruences for traces of powers of an integer matrix):
  delta g_delta = pi_delta := sum_{e | delta} mu(delta/e) s_e   ("primitive power sum"),   s_n = sum_{delta | n} pi_delta.
So pi_delta is a multiple of delta: pi_delta = 0 or |pi_delta| >= delta. Taking A = prod_{g > 0} (1 - w^delta)^g, B = prod_{g < 0} (1 - w^delta)^|g| over delta <= m in Theorem W: p = sum of the positive pi_delta, q = sum of the |negative pi_delta|.
**(H_pi), the new form of the missing lemma:** sum_{delta <= m} |pi_delta| < 0.14 d implies Boyd.
It is much weaker than (H_s): the head 1 + w + ... + w^m (s_n = -1 for all n) has sum |s_n| = m but cost 1.
For a window p: sum_all u_p(a_i) = d |p|^2 + sum_{delta <= N} g_delta (sum_{zeta^delta = 1} |p(zeta)|^2 - delta |p|^2): to order N the roots look like d uniform points plus g_delta copies of the delta-th roots of unity.

**Corollary Q (bounded heads, whole wedge).** If |s_n| <= C for 1 <= n <= m, then pi_delta = 0 for every delta > 2^(omega(delta)) C, and p + q <= K(C) := sum over delta <= 2^(omega(delta)) C of delta floor(2^(omega(delta)) C / delta). Hence Boyd's bound holds for d > K(C)/0.14085. K(1..8) = 3, 19, 58, 139, 213, 361, 452, 612; K(100) = 291835 (about 29 C^2).
C = 1 in full: g_delta = 0 for delta >= 3, the head is (1-w)^(g_1) (1-w^2)^(g_2) with (g_1, g_2) in {(0,0), (+-1,0), (1,-1), (-1,1)}, so (p, q) is one of (0,0), (1,0), (0,1), (1,2), (2,1) and the inequality of Theorem W fails for every L < L_B once d >= 21 (d = 21: 0.9974 < 1; d = 20: 1.0038).
  **So: a non-reciprocal unit with |s_n| <= 1 for all n <= m has G >= theta^(3/2) for every d >= 21, with no condition on k or on m/d.** (WEDGE-LENSES G5 needed j <= 0.1456 d for this class.)
Necessary condition for a counterexample [P]: some n <= m has |s_n| > C_0(d), K(C_0) = 0.14 d, i.e. |s_n| >= about 0.07 sqrt(d). Lemma E allows |s_n| up to about sqrt(2 d x n): no contradiction, but the gap is now between 0.07 sqrt(d) and sqrt(0.84 d n), for a single n.

**Checks [N]** (e7.py): Dold divisibility holds on all heads; Theorem W with the Witt head: 0 violations on 363 polynomials (both orientations); it proves Boyd's bound from the head alone for 326 of 363 and for 109 of the 110 wedge polynomials (the exception: d = 21, k = 5, head 1 - w^2 - w^3, cost 5, G = 2.07). Theorem PS alone gave 94 of 110.

### 9.4 Ideas for the remaining gap, with labels
I9. Cheaper approximants than the Witt product (Remark (i)-(iii)): minimise p + 1.1 q over all zero-free extensions; a convex relaxation is the two-sided Nevanlinna-Pick problem for the m-jet of E. **sounds good**; the Witt product is only one feasible point.
I10. Energy plus quantisation. cost = sum |pi_delta| <= sum pi_delta^2/delta (because |pi_delta| >= delta) <= sum_e (s_e^2/e) 2^(omega(e)) sum_{j <= m/e} 2^(omega(j))/j by Cauchy-Schwarz on the squarefree divisors. With Lemma E this gives cost <= const d log^2 d m^(o(1)) [P]: the right scale in d, a power of log too many. **looks good as a scale check; not a theorem below 0.14 d.**
I11. Conjecture (E-quantum): integer Witt exponents radiate harmonics. If g_delta != 0 for a delta <= m then s_(j delta) cannot vanish for j = 2, 3, ... unless other divisors of j delta carry compensating quanta (2 delta g_(2 delta) cannot cancel delta g_delta when g_delta is odd; in general s_(p n) = s_n mod p for primes p). Conjecture: sum_{n <= N} s_n^2/n >= c (sum_{delta <= m} |pi_delta|) log(N/m). With Lemma E (budget 2 d x for N about d/L) this would give Boyd for k <= d exp(-6/c)/0.42: a LINEAR range. **sounds good.** Proved fragment [P]: for a prime p > 2|s_n|, p not dividing n, |s_(pn)| >= |s_n|, so sum_p s_(pn)^2/(pn) >= (s_n^2/n)(loglog(N/n) - loglog(2|s_n|)); useful only for small |s_n| and it double counts when N/m is bounded. Not enough as it stands.
I12. Farey-like root sets (the obstruction named in section 4) are probably excluded by Lemma E itself: their Witt exponents are Mertens values g_e = M(Q/e), cost about 1.2 d, and their harmonics give energy of order d log d > 2 d x [heuristic count, not checked]. So section 4's obstruction is likely void.
I13. Use the freedom of orientation and of the radius: Theorem W holds for any radius r >= R with G replaced by r^d; extensions A with zeros in |w| >= 1/r' are then allowed. **sounds good**, small gain only (r^d <= G^1.14).

### 9.5 Dead in this pass
D8. Per-frequency bounds |s_n| <= psi d (auxiliary functions for the trace of alpha^n in a thin annulus; on the unit circle the optimum with Phi_1 alone is 1/2, attained by Phi_6): correct but box-type; summed over n <= m they give nothing. Same failure as D4.
D9. Certifying the LOWER sieve by cyclotomic auxiliary functions on |z| = R for a localised window p: impossible, sum c_q log|Phi_q| has mean >= 0 on the circle and cannot be <= -0.85 on most of it. A measure may have a gap; only the specific corner entry [z^m] E matters.
D10. "Low-degree zero-free extension exists because P* is one of degree d" via de la Vallee-Poussin smoothing of the Caratheodory function d/2 + sum s_n R^-n z^n: returns cost d (the trivial bound density >= 0). Circular.
D11. Parseval for Psi on the head: sum_{n<m} ([z^n] E)^2 < theta gives only sum_{n<m} s_n^2 < 1.86 d^2.

### 9.6 Where the wedge stands after pass 2
A counterexample must have a head of P whose every representation A/B by zero-free polynomials costs p + 1.1 q >= 0.155 d; in Witt terms sum_{delta <= m} |pi_delta| >= 0.14 d with each nonzero |pi_delta| >= delta; and a power sum |s_n| >= 0.07 sqrt(d) for some n <= m. All 110 wedge polynomials in the data have cost <= 5. The linear range would follow from (E-quantum) or from any bound cost <= 0.14 d; unconditional results remain Theorem R (sqrt(d) range) and Corollary Q (bounded heads, all k).
Next: (1) referee Theorem W and Corollary Q (half a page); (2) test (E-quantum) by integer optimisation on small models (m <= 40, N <= 400) before trying to prove it; (3) I9 as a computation on the hardest heads of the d <= 40 search.

---------------------------------------------------------------------------------------------------

## 10. THIRD PASS (12 Dec): the cap lemma and a linear range j <= d/52

Asked: does quantisation exclude the angular clustering of the inside roots (WEDGE-LENSES 10.4)? Answer: quantisation is not needed. Clustering is excluded by the house itself plus the energy identity (Lemma E, section 3). All of this section is one AI session, unrefereed; numbers are floating point [N].

### 10.1 Lemma C (cap lemma) [P]
Why it should be true. WEDGE-LENSES 10.4 bounds O_m through the k inside roots (O_m = -I_m for m < j), whose depths are free, so they can cluster. Use the outside roots instead. Each outside root has depth w_a = log|a| <= L/d (this IS the house bound), and the depths add up to x >= log theta (Smyth). So the outside depth is spread over at least d x/L >= 0.66 d roots, each carrying at most L/d. A measure with capped atoms can only concentrate if the atoms themselves concentrate, and the roots cannot: Lemma E.

Setting: any finite point set, d points, none on the unit circle; outside points a = e^(w_a + i phi_a), 0 < w_a <= L/d; x = sum_out w_a; O_m = sum_out (a^m - conj(a)^(-m)); sigma_m = sum over all points reflected into the disc of (point)^m. Parameter N > 0; r1 := exp(-1/N - 2L/d), H := (1 + 4LN/d) e^(4L/d).

Lemma C.   sum_{m>=1} r1^m (O_m/m)^2 <= (1/2) [ H (2L/d)^2 ( d^2 + 2 sum_{m>=1} r1^m |sigma_m|^2 ) - 4x^2 ].       (C-a)
If the points are the roots of a non-reciprocal integer unit (Lemma E: sum sigma_m^2/m <= 2dx):
  sum_{m>=1} r1^m (O_m/m)^2 <= Omega(N) := 2 L^2 H (1 + 4Nx/(e d)) - 2x^2.       (C-b)

Proof. (1) O_m/m = integral of z^m d eta(z), where eta := sum over outside roots of the measure dt on the radial segment { e^(t + i phi_a) : |t| <= w_a } (from the reflected point 1/conj(a) to a). eta is positive, mass 2x.
(2) k(v) := Re (1+v)/(1-v) = 1 + 2 Re sum_{m>=1} v^m is positive harmonic in |v| < 1. So  double integral of k(r1 z conj(zeta)) d eta d eta = 4x^2 + 2 sum_{m>=1} r1^m (O_m/m)^2.
(3) For z on the segment of a and zeta on the segment of a': v = r1 z conj(zeta) and v0 = r1 a~ conj(a'~) (a~ = 1/conj(a)) have the same argument, |v0| <= |v| <= e^(-1/N), |v|/|v0| <= e^(4L/d). Harnack along a radius: k(v) <= k(v0) (1+|v|)(1-|v0|)/((1-|v|)(1+|v0|)) <= H k(v0).
(4) Hence the double integral is <= H sum_{a,a' out} (2w_a)(2w_a') k(v0) <= H (2L/d)^2 sum over ALL pairs of reflected points of k(r1 p conj(p')) (every term is >= 0) = H (2L/d)^2 (d^2 + 2 sum r1^m |sigma_m|^2). This is (C-a).
(5) sum r1^m sigma_m^2 <= max_m (m e^(-m/N)) sum sigma_m^2/m <= (N/e) 2dx. QED

Tight at Boyd's family? No: there O_m = 0 for m < k and the right side is about 2(L^2 - x^2) = 0.198. The slack does not matter below because the O part enters at lower order than the sigma part. (C-a) is close to sharp in general: ratio 0.894 on random clustered configurations.
Reading: sum_{m<=N} (O_m/m)^2 <= e Omega, a constant about 0.6, where the trivial bound is 4x^2 N. For m < j this is also a statement about the inside roots (I_m = -O_m): sum_{m<j} hhat_in(m)^2 = O(1). **The "singular-inner-like" inside parts of WEDGE-LENSES 10.4 cannot occur.**
[N] `e8.py`: (C-a), (C-b) on the 363 data polynomials with N in {1, 2, 4, 8, d/3, d}: 0 violations, largest ratio 0.167 / 0.132. (C-a) on 3000 random point sets (uniform, clustered, mixed; flat or random depths): 0 violations, largest ratio 0.894, least slack 0.0008.

### 10.2 Theorem L (linear range) [P given WEDGE-LENSES Theorem H*; table N]
**If P is an irreducible non-reciprocal unit with first asymmetric index j and d >= d0(j) (table; d0(j) <= 53 j, d0(j)/j -> 51.8), then house(P)^d >= theta^(3/2). In particular for k <= d/53, since j <= min(k, d-k).**
Proof. Suppose G < B. WEDGE-LENSES H*1 with |X| >= |c_j| R^j - kap_j |s_j|: kap_j |s_j| + sqrt(1 - G^(-2)) E > R^j - (G - 1/G), E^2 = sum_{m<j} (m/j)^2 kap_m^2 s_m^2, kap_m = 2 sinh(mL/d)/m <= kap_j. The right side decreases in L and every bound below increases in L, so take L = L_B: right side e^(j L_B/d) - theta^(-1/2), factor 0.75488.
s_m = sigma_m + O_m. Minkowski and Cauchy-Schwarz (1.25293 = sqrt(1 + 0.75488^2)):
  |s_j| + 0.75488 (sum_{m<j} (m/j)^2 s_m^2)^(1/2) <= 1.25293 [ (sum_{m<=j} (m/j)^2 sigma_m^2)^(1/2) + (sum_{m<=j} (m/j)^2 O_m^2)^(1/2) ].
Sigma part (as in WEDGE-LENSES U2): (m/j)^2 m <= j, Lemma E: <= sqrt(2 j d x).
O part: (m/j)^2 O_m^2 = j^2 (m/j)^4 (O_m/m)^2, Lemma C: <= j ( max_{m<=j} (m/j)^4 r1^(-m) * Omega(N) )^(1/2).
So a counterexample needs, for every N and its own x in [log theta, L_B]:
  kap_j * 1.25293 * [ sqrt(2 j d x) + j sqrt( max_{m<=j} (m/j)^4 r1^(-m) Omega(N) ) ] > e^(j L_B/d) - theta^(-1/2).
With tau = j/d and N = 4j the left side is at most 0.971 sqrt(tau) + 0.61 tau (hand computation, large d), the right side at least 0.13116: false for tau <= 1/64. Optimising N and the worst x numerically gives the table. QED

| j | 1 | 2 | 3 | 4 | 5 | 6 | 8 | 10 | 20 | 30 | 50 | 100 | 300 | 1000 | 10^4 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| Theorem L | 53 | 105 | 157 | 209 | 260 | 312 | 416 | 519 | 1037 | 1555 | 2592 | 5182 | 15542 | 51805 | 518036 |
| WEDGE-LENSES U2 | 69 | 141 | 215 | 290 | 366 | 443 | 600 | 761 | 1605 | 2502 | 4414 | 9707 | 35432 | 156747 | 3.23e6 |

Inputs: Smyth (x >= log theta), Lemma E of section 3 (Res(P, P*) is a non-zero integer), Schur's coefficient bound and Parseval for Psi (WEDGE-LENSES Facts 2-4, Theorem H*), Lemma C. No certificates, no search.
Tight at Boyd's family? H* is (E = 0). The range is not: the family sits at j = d/3. Honest status: **first range linear in d for the wedge; the strip d/53 < k < d/3 stays open, and rows k = 3, 4, 5 still start at 157, 209, 260, not 41.**
[N] `e9.py`: H* re-checked on the 363 data polynomials, 0 violations.

### 10.3 What limits the constant: the sigma part, at first order
At tau = 1/52 the sigma part is 0.135 of the 0.139 available; the O part is 0.6 tau. Even O = 0 gives only about d/48. The loss is structural: H*1 charges the head at FIRST order (E, and the single term kap_j |s_j|), and Lemma E allows sigma_m^2 of size 2 d x m/j for m near j (Poisson-size fluctuations of the root angles at scale 1/j). Three statements, any of which moves the constant:
- (S2) second-order head: |Psi_j - X| <= C sum_{m<j} l_m^2 with an absolute C. [N] data: largest ratio exactly 1/2 (`e9.py`, 64 non-zero heads); WEDGE-LENSES random Blaschke products: 0.54. With Lemma E and Lemma C, sum l_m^2 <= about (0.77 sqrt(tau) + 0.65 tau)^2, so the E term would cost about 0.35 tau for small tau instead of 0.55 sqrt(tau) (hand estimates).
- (S1) one power sum: kap_j (c_j s_(-j))^+ < B^(-j/d) - theta^(-1/2) - (S2 term). Only the sign-matched part of the single integer s_(-j) = s_j - j c_j matters. With (S2), Lemma E and Lemma C alone: d/43. If c_j s_(-j) <= 0: about tau < 0.13 (conditional on S2 with C = 0.54; hand estimate).
- (S3) sub-Poisson block energy: sum_{m<=j} (m/j)^2 sigma_m^2 <= eps j d with eps small.
So after this pass the wedge reads: **(S2) + a bound for ONE integer, the sign-matched s_(-j), below about 0.15 d (shrinking to 0 at j = d/3).** The dead end D8 (trace bounds for alpha^n are box-type) is alive again for this single n = j; the optimum 1/2 found there (Phi_6-like angles) is excluded for small tau by Lemma E, which is what gives d/43.

### 10.4 Ideas of this pass, with labels
I14. Cap lemma (10.1): **proved**. Uses the house as a density cap on the outside depth measure, a positive kernel (Poisson, so no truncation problem) and Lemma E.
I15. Theorem L: **proved given H***; constant 51.8 [N].
I16. (S2) as an extension problem: Psi_j - X = [z^j] g(v), g(t) = e^(-t) - 1 + t, v = -log Psi, Re v >= -L, and only v_1..v_(j-1) matter. So (S2) follows if the jet (l_1..l_(j-1)) has an extension with Re >= -C and L^2 norm <= C' (sum l_m^2)^(1/2); the true v has the first property, the truncation has the second. **sounds good**; equivalent to a positive-measure extension with small L^2 norm (trigonometric moment problem). When sum l^2 > 3 the claim is trivial (|Psi_j| <= G - 1/G, |X| <= 2L).
I17. Quantisation for (S1): s_j large forces s_(pj) = s_j mod p (Dold), hence energy at pj; only loglog (section 9, I11). (E-quantum) is no longer needed for a linear range, only for the strip. **sounds good, weak.**
I18. Cap lemma at radius 1 for section 1-3: the Toeplitz symbol of M_m is x + sum (O_n/n) cos n phi = partial sum of eta/2. Lemma C gives it in L^2, the chain J2 needs sup. **nothing new** (Theorem R already has this content).

### 10.5 Dead in this pass
D12. "s_m integer pins O_m": sigma_m is of size sqrt(d), not < 1/2; integrality of s_m says nothing about O_m alone.
D13. (S2) by de la Vallee-Poussin extension of the jet: the lower bound of the real part becomes -L - F_j * p, and F_j * p is small only in L^2, not in sup (same obstruction as rho_max, WEDGE-LENSES 9.3).
D14. (S2) by expanding log(1 + psi): the series [z^j] psi^q/q has no decay (sup |psi| = G + 1 > 1).
D15. Bounding the sigma part by positivity (as in Lemma C): the reflected-root measure has atoms of mass 1, no cap; only Lemma E applies.

### 10.6 Unexplained constants (new)
51.8: limit of d0(j)/j, root of the explicit inequality in 10.2 with the optimal N/j (numerical, not identified). 0.894: largest observed ratio in (C-a). 1/2 in (S2): attained when a single l_(j/2) is non-zero ([z^j] exp(-l z^(j/2)) = l^2/2).

---------------------------------------------------------------------------------------------------

## 11. FOURTH PASS (12 Dec): the strip. (S2) proved; j <= d/21; gap heads closed [N]; one integer left

Read first: WEDGE-LENSES section 11 (their Lemma D is my Lemma C found independently; their Lemma T sharpens the energy; their Theorem L2: j <= d/47, k <= d/38). Notation of WEDGE-LENSES 9-10: l_m = kap_m s_m (m < j), X = c_j R^j - kap_j s_j, Psi = exp(-sum_{m<j} l_m z^m + X z^j + ...), |Psi| <= G on the disc. One AI session, unrefereed, floating point only.

### 11.1 Theorem H2: the head acts at second order, with an absolute constant [P]  ((S2) of 10.3)
**Theorem H2.**  (i) sum_{0<n<j} Psi_n^2 <= G^2 sum_{m<j} l_m^2.   (ii) |Psi_j - X| <= G * E * ||l||_2 <= G sum_{m<j} l_m^2,  E = ( sum_{m<j} (m/j)^2 l_m^2 )^(1/2).
Proof. Put l(z) = sum_{m<j} l_m z^m and F(z) := integral from 0 to z of l'(w) Psi(w) dw, analytic in the disc, F(0) = 0. Newton's identity n Psi_n = -sum_{i<=n} i l_i Psi_(n-i) (n < j) says F_n = -Psi_n for n < j. Littlewood-Paley: for analytic F with F(0) = 0, sum |F_n|^2 = (2/pi) * integral over the disc of |F'|^2 log(1/|z|) dA (check on z^n: n^2 * 2 pi/(4 n^2) * 2/pi = 1). Here |F'| = |l'| |Psi| <= G |l'| pointwise, so sum_n F_n^2 <= G^2 sum_m l_m^2. This is (i). (ii): WEDGE-LENSES 10.1 has |Psi_j - X| <= E (sum_{0<n<j} Psi_n^2)^(1/2); insert (i). QED
No condition on the size of the head (WEDGE-LENSES 10.1 needed sum m l_m^2 < 1), no sup of the head symbol, no zero-free region. The derivative sits on l, so only sup |Psi| = G is needed, not BMO.
Tight at Boyd's family: yes (l = 0, both sides 0). Constant: the truth for small heads is 1/2 (data, 10.3); G = 1.52 is lossy by about 3.
[N] `e10.py`: 64 data heads and 531 random integer polynomials with a symmetric head (degree 8 to 60): largest ratio 0.31 in (i), 0.56 in (ii).

### 11.2 Theorem L3: j <= d/21 for every k <= d/3 [P given H2, Lemma C, WEDGE-LENSES Lemma T; border N]
A counterexample needs kap_j |s_j| + G E ||l|| > R^j - (G - 1/G) (worst case L = L_B as in 10.2). Split s = sigma + O. With a := sigma_j^2 and the energy budget sum_{m<=j} sigma_m^2/m <= A: sum_{m<j} sigma_m^2 <= jA - a. O by Lemma C in both weights. So, in units of d (tau = j/d, K = 2 sinh(tau L)/tau, B = tau A/d, alpha = a/d^2):
  max over alpha in [0, B] of  K (sqrt(alpha) + tau om1) + G K^2 (sqrt(B - alpha) + tau om1)(sqrt(B - alpha) + tau om0)  >  e^(tau L) - theta^(-1/2),
om1, om0 the Lemma C constants for weights (m/j)^2 and 1. [N] `e11.py` (d -> infinity form, worst x and t = k/d <= 1/3):
- with Lemma E only (A <= 2dx): false for tau <= 1/31.9;
- with WEDGE-LENSES Lemma T: false for **tau <= 1/21.3**.
So Boyd's bound holds for first asymmetric index j <= d/21.4 (large d; finite-d table not made), any k <= d/3. Before: d/47 (WEDGE-LENSES L2), d/52 (10.2).
What changed: the l^2 mass of the head now costs tau, not sqrt(tau). The whole remaining cost is ONE number, kap_j |s_j| (at the border sigma_j takes all the energy).

### 11.3 (S1): a cap for the single trace s_j = Tr(alpha^j) by auxiliary functions [P for the method, N for the values]
The d numbers beta_i = a_i^j lie in the disc |beta| <= rho := R^j <= e^(tau L_B). If c_q >= 0 and Q_q are integer polynomials with
  Re beta + sum_q c_q log|Q_q(beta)| <= lam   on |beta| = rho,
then the same holds in the disc (the left side is subharmonic), and summing over i: s_j <= lam d - sum c_q log|Res(P(x), Q_q(x^j))| <= lam d, provided P does not divide any Q_q(x^j). Same for -s_j (use -beta). This is dead end D8 revived: D8 failed because the bounds were summed over n; after H2 only n = j is needed.
[N] `e13.py`: linear programme, Q_q = Phi_n (n <= 60) and the 88 monic polynomials of degree <= 8, coefficients in [-2,2], constant +-1, roots in |b| <= 1.16. T(tau) := tau (e^(tau L_B) - theta^(-1/2))/(2 sinh(tau L_B)) is what a counterexample needs for c_j s_j/d at first order.

| tau | 0.02 | 0.047 | 0.06 | 0.07 | 0.08 | 0.10 | 0.12 | 0.13 | 0.15 | 0.20 | 0.25 | 0.30 | 1/3 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| lam(rho) | 0.107 | 0.142 | 0.156 | 0.166 | 0.176 | 0.194 | 0.212 | 0.221 | 0.239 | 0.287 | 0.337 | 0.387 | 0.424 |
| T(tau) | 0.166 | 0.179 | 0.186 | 0.191 | 0.196 | 0.207 | 0.217 | 0.222 | 0.233 | 0.260 | 0.287 | 0.315 | 0.333 |

lam < T up to tau = 0.13. The programme is not converged for large tau (at 1/3 the true value is at least 1/3, Boyd's cubic; the list of auxiliary polynomials is small). Tight at Boyd: T(1/3) = 1/3 exactly; lam is not.
Exceptions to settle: P dividing Q(+-x^j) for an active non-cyclotomic Q (then tau >= 1/8 and P is a factor of a stretch of a polynomial of degree <= 8): finitely many Q, not done.

### 11.4 Lacunary (gap) heads: closed on the whole wedge [N: uses the LP values]
If p_i = 0 for 0 < i < j (so s_m = 0 for m < j, the head is empty): Psi_j = X exactly, X = eps p_(d-j) R^j - p_j R^(-j), s_j = -j p_j, so the trace is quantised in units of j. |X| < theta^(-1/2) forces (p_(d-j), p_j) = +-(a, a+1) with a >= 1 and tau >= tau_a = 0.311/(2a+1) (0.104, 0.062, 0.044, ...); these are the open "gap heads b = a +- 1" of WEDGE-LENSES Theorem G1. The trace cap needs (a+1) tau <= lam(rho): a = 1: 0.208 against lam = 0.197 at tau = 0.104, and 2 tau - lam grows after that; a = 2: 0.187 against 0.158; a = 3: 0.178 against 0.139; a >= 4: at least 0.155 against at most 0.125. All excluded.
**So a non-reciprocal unit with empty head has house^d >= theta^(3/2) for every j < d/3** (given the LP values and the exceptions of 11.3). The margin at a = 1, tau = 0.104 is thin (5 per cent): first thing to certify in exact arithmetic.

### 11.5 Joint border with the cap: j <= d/18 [N]
`e14.py`: 11.2 with the extra constraint |s_j| <= lam(rho) d: no counterexample for tau <= 0.056 (Lemma T) or 0.046 (Lemma E only).

### 11.6 What a counterexample in the strip d/18 < j < d/3 must look like
(1) c_j s_j > 0 and c_j s_j >= d (T(tau) - (tau/K) G E ||l||): the trace of alpha^j is at least about 0.16 d + j/2, of the sign of c_j.
(2) |s_j| <= lam(rho) d. So G E ||l|| >= K (T - lam)/tau: 0.021 at tau = 0.07, 0.011 at 0.10, 0.001 at 0.13; beyond 0.13 nothing yet (LP not converged).
(3) So for tau <= 0.13 the head is NOT empty and not small: sum_{m<j} s_m^2 >= about 0.02 d^2 at tau = 0.07, while the energy allows at most about 0.04 d^2. Root-mean-square of s_m (m < j) about 0.5 sqrt(d).
(4) Stretch invariance (WEDGE-LENSES 11.4): Q(x^n) has the same tau. For stretches the head is empty, so 11.4 applies: the low-degree problem inside the strip is the gap-head problem and is closed [N].
The strip is thereby reduced to non-empty heads of l^2 size in a window, with s_j near its cap.

### 11.7 Ideas, with labels
I19. Theorem H2: **proved**.
I20. Trace cap by auxiliary functions for the single frequency j: **looks good (numbers)**; method proved, values float.
I21. Better constant in H2(i). Observed 0.31 G^2 = 0.7; with constant 1 in place of G^2 the E term halves. Route: |Psi| is about 1, not G, at depth 1/j inside the disc (the Littlewood-Paley weight of l' sits there), because log|Psi| = -Re l + ... is itself small in l^2. **sounds good**; my bootstrap attempt was circular.
I22. Richer LP: more auxiliary polynomials (degree 9-14, found by the usual iteration on the worst points), and the two-frequency version Re(beta) + mu Re(beta^2) to use s_(2j) (c_(2j) is an integer too). **sounds good**: lam(1/3) = 0.424 against the true 1/3 shows large room.
I23. Hybrid of Theorem W and H2 (asked for): write s_n = s_n^A - s_n^B + u_n (n <= j), Theta = Psi BB, W := AA e^(-mu) (jet), mu_n = kap_n u_n. Then
  c R^j = Theta_j - AA_j - (W_j - AA_j),   W_j - AA_j = -sum_{n<j} (n/j) kap_n s_n^A (W - AA)_(j-n) - sum_{n<=j} (n/j) mu_n Theta_(j-n),
and by induction |W_j - AA_j| <= M_j + (a/(1-a)) max_{n<j} M_n, a := sum_{n<j} kap_n |s_n^A| < 1, M_n <= kap_n |u_n| + sqrt(Gam^2 - 1) (sum_{i<n} (i/n)^2 mu_i^2)^(1/2), Gam = G R^q. u = 0 gives Theorem W, A = B = 1 gives H*. **sounds good; derivation on paper, NOT checked numerically.** Use: small-delta Witt quanta are cheaper in A/B (cost delta|g|), large-delta quanta and noise cheaper in u (cost in quadrature); crossover delta about j/5. It is a tool for structured heads, not a range: a noise-like head gains nothing.
I24. Quantisation for non-empty heads: s_j = -j p_j + N_j(p_1..p_(j-1)); no quantum of size j. The integer that matters is p_j (through c_j = eps p_(d-j) - p_j). **sounds good, nothing done.**

### 11.8 Dead in this pass
D16. Theorem W with an l^2 remainder by Newton's identity on Theta = Psi BB alone: it is H* for Theta, and A then costs in l^2 with weights (worse than W for A = 1 - w: sqrt(j/3) instead of 1). The exact additive treatment of A is what makes W sharp; hence I23.
D17. Absorbing A multiplicatively on a smaller disc |z| < 1/R: the inverse factor has a pole at distance R - 1/R, cost log(d/delta) per quantum instead of L delta/d.
D18. "With all cyclotomic constraints the LP value tends to 0 at rho = 1": wrong. The constraint is the average of the potential over the primitive n-th roots, not its value at each root; Boyd's cubic measure has negative potential at points of the unit circle.
D19. Lebesgue-plus-cosine test measures for a lower bound of the LP: not pursued; the true lower bound for lam(rho) is the largest Tr/deg among units with house <= rho, unknown beyond the search data.

### 11.9 Unexplained constants (new)
21.3 and 17.9: numerical borders (e11.py, e14.py; grids of 41 x-values, 9 t-values, 11 kernel parameters). lam(rho): LP values on a grid of 2500 points, re-evaluated on 40001. 0.31 and 0.56: observed maxima in H2.

---------------------------------------------------------------------------------------------------

## 12. FIFTH PASS (12 Dec): the trace cap pushed, gap heads certified, hybrid checked, the Dold window

Context: WEDGE-TRADEOFF Theorem F closes k >= 0.2890 d; WEDGE-LENSES section 12 has the B-half hybrid (Theorem WH) and (S2) by another route. Open strip: d/18 < j <= k < 0.289 d. One AI session, unrefereed, floating point.

### 12.1 The richer programme, and the inside/outside split [P for the method, N for values]
(a) Richer list: 2682 auxiliary polynomials (Phi_n, n <= 90; all primitive integer polynomials of degree <= 6 with small coefficients and a root in |b| <= 1.25, any leading coefficient; monic units of degree <= 10 in the disc 1.16). The disc value barely moves (tau = 0.13: 0.2205 against 0.2208 with 148 polynomials). **The programme is converged for low-degree auxiliary polynomials; the gap to T(tau) beyond 0.13 is not a matter of a longer list.**
(b) Split lemma [P]. Let h = Re b + sum c_q log|Q_q(b)|, lam_1 = max of h on |b| = 1, lam_rho = max on |b| = rho. Inside conjugates of beta = alpha^j: h <= lam_1 (subharmonic in the unit disc). Outside conjugates: h - c' log|b| <= max(lam_1, lam_rho - c' tau L) in the annulus (the extra term is harmonic there). Summing, with sum_out log|beta_i| = j x and c' tau L = lam_rho - lam_1:
  s_j/d <= lam_1 + (lam_rho - lam_1) x/L,    x/L <= 1 - k/d <= 1 - tau.
The k inside roots only pay the unit-circle value. New programme: minimise (1 - w) lam_1 + w lam_rho, w = 1 - tau.

| tau | 0.047 | 0.07 | 0.10 | 0.13 | 0.15 | 0.175 | 0.20 | 0.25 | 0.289 | 1/3 |
|---|---|---|---|---|---|---|---|---|---|---|
| disc only | 0.141 | 0.164 | 0.192 | 0.221 | 0.239 | 0.262 | 0.287 | 0.336 | 0.374 | 0.423 |
| split (t = tau) | 0.140 | 0.163 | 0.189 | 0.216 | 0.234 | 0.255 | 0.275 | 0.311 | 0.339 | 0.366 |
| needed T(tau) | 0.179 | 0.191 | 0.207 | 0.222 | 0.233 | 0.246 | 0.260 | 0.287 | 0.308 | 0.333 |

The crossing moves from tau = 0.13 to about 0.148. Not tight at Boyd (0.366 against 1/3). With t = k/d larger than tau the split bound is smaller (weight 1 - t).
Why it stalls: the programme does not know that beta is non-reciprocal with few inside roots beyond the weight t, nor the head. Limit measures with mean real part 0.3 to 0.4 pass all low-degree resultant tests.

### 12.2 Gap heads (a, a+1): certificates for every a >= 1 [N+: Lipschitz cell bounds in floating point, not grid sampling]
`e17.py`, certificates in `e17_certs.json` (coefficients rounded to 1e-5; 10 to 18 polynomials each; bound certified by adaptive bisection with |Q(b)| <= |Q(mid)| + sup|Q'| rho (half width), tolerance 2e-4):

| node tau | 0.047 | 0.06 | 0.075 | 0.09 | 0.113 | 0.128 | 0.155 | 0.19 | 0.23 | 0.28 | 1/3 |
|---|---|---|---|---|---|---|---|---|---|---|---|
| certified lam | 0.1409 | 0.1546 | 0.1688 | 0.1822 | 0.2043 | 0.2188 | 0.2436 | 0.2768 | 0.3166 | 0.3648 | 0.4227 |

A certificate at a node holds for every smaller radius. A gap head (eps p_(d-j), p_j) = +-(a, a+1) needs tau >= tau_a (root of a y - (a+1)/y = -theta^(-1/2), y = e^(tau L_B); worst case G = B) and (a+1) tau <= lam. Chains: a = 1: tau_1 = 0.10439, 2 tau_1 = 0.2088 > 0.2043 (node 0.113), then 0.226 > 0.2188, 0.256 > 0.2436, 0.31 > 0.2768, 0.38 > 0.3648 (node 0.28), 0.56 > 0.4227. a = 2: 0.1870 > 0.1822, then nodes 0.155, 1/3. a = 3, 4, 5: first node 0.075. All a up to 399 checked by the script; a >= 400: (a+1) tau_a >= 0.1555 > 0.1409 and then (a+1) * 0.047 > 18.
**So Theorem G1 of WEDGE-LENSES has no open case left: an empty head gives Boyd's bound for every j < d/3.** Thinnest margin 2.2 per cent (a = 1, first step). Still owed: exact rational arithmetic; the exceptions P | Q(+-x^j) for the non-cyclotomic Q in the certificates (degree <= 10, so tau >= 1/10 and P is a factor of a stretch).

### 12.3 Hybrid W2 = Theorem W + l^2 remainder: checked [P, N]
Statement (11.7, I23). s_n = s_n^A - s_n^B + u_n for n <= j, A and B zero-free in the open disc of degrees p, q, Gam = G R^q, mu_n = kap_n u_n, a := sum_{n<j} kap_n |s_n^A| < 1. Then
  R^j |c_j| <= (Gam - 1/Gam) + (R^p - R^(-p)) + M_j + (a/(1-a)) max_{n<j} M_n,   M_n <= kap_n |u_n| + sqrt(Gam^2 - 1) ( sum_{i<n} (i/n)^2 mu_i^2 )^(1/2).
[N] `e16.py`, A/B = Witt quanta of order <= 1, 2, 3 (or 4), remainder = the rest: on the 208 data cases the identity holds to 3e-14, the induction bound to 2e-15, and the inequality has least slack 0 (equality cases of Theorem W). On 3724 random cases the same up to float noise (one polynomial of degree 59 with errors 2e-4).
Use: the complement of WEDGE-LENSES Theorem WH (their B-half). Limit: a < 1 means about 0.84 tau * (number of A-quanta) < 1.

### 12.4 The Dold window [P for the statement, N for the numbers]
Put xi := c_j s_j / j. From H2 and the cap, a counterexample has
  T(tau)/tau - eta <= xi <= lam/tau,     eta := G E ||l|| / (2 sinh(tau L)) (second-order size of the head),
and Dold's congruence at j (9.3) says  s_j = - sum_{e | j, e < j} mu(j/e) s_e  (mod j): the residue of s_j mod j is a function of the head alone.

| tau | 0.07 | 0.10 | 0.13 | 0.15 | 0.20 | 0.25 | 0.289 |
|---|---|---|---|---|---|---|---|
| T/tau (empty head) | 2.73 | 2.07 | 1.71 | 1.55 | 1.30 | 1.15 | 1.07 |
| lam/tau (split) | 2.33 | 1.89 | 1.66 | 1.56 | 1.375 | 1.25 | 1.17 |

Consequences for a counterexample with tau >= 0.104 (where lam/tau < 2):
(A) either xi = 1, i.e. s_j = c_j j exactly (Boyd's value), and then the head is large: G E ||l|| >= R^(-j) - theta^(-1/2) >= 0.3665 (1/3 - tau);
(B) or 1 < xi < 2 is not an integer: the head has sum_{e | j, e < j} mu(j/e) s_e not divisible by j, of absolute value at least j * dist(xi, Z). By Cauchy-Schwarz this needs sum over squarefree n > 1 dividing j of 1/n >= dist^2 * j / (sum_{e<j} s_e^2/e), and the energy bounds the last sum by about 0.7 d. So j has a small prime factor, the head lives on a lattice j/n, and a prime j is impossible once j > sqrt(0.7 d)/dist.
(C) In both cases s_j is determined by the head up to at most two values (the window has length < 1 in xi unless eta > 1): **no branching at index j in a tree over heads.**
For WEDGE-LENSES' tree at the house radius: prune a node (head) at index j by (i) the cap window, (ii) the residue, (iii) H2. Lattice heads are stretch-like, so the tree is the tree of small first asymmetric index n = j/gcd.
[N] `e18.py`: with ALL the energy in the head (Lemma T) eta can reach T/tau - 1 only for tau >= about 0.1; so for tau < 0.1 case (A) is impossible and xi is 2 (tau near 0.07 to 0.1) or non-integer.

### 12.5 Ideas, labels
I25. Split lemma (inside roots pay the unit-circle value): **proved** (method); values N.
I26. Dold window: **proved** as stated; the corollaries about prime j are sketches.
I27. Feed the cap with the head: a two-variable programme in gamma = alpha^(j/n) for a lattice head (Re gamma^n + y Re gamma + sum c log|Q(gamma)|) bounds s_j jointly with s_(j/n). **sounds good**: it is exactly what case (B) needs, and Res(P, Q(x^(j/n))) gives more constraints than Res(P, Q(x^j)).
I28. Make the cap know non-reciprocity: add Smyth-type functionals (the integer series eps P/P*) to the programme. **sounds good, no formulation yet.**
I29. Case (A) is the Boyd-like branch (s_j = c_j j, large head). Target: E ||l|| < 0.24 (1/3 - tau) from the energy; needs the sharper constant of H2 (WEDGE-LENSES: 0.578 conditional) and Lemma T. With my constants (A) dies only below tau = 0.1.

### 12.6 Dead / negative
D20. A longer list of low-degree auxiliary polynomials: converged, gains in the third decimal.
D21. Extra harmonic terms (log|b|, log+|b|) in the disc programme: zero gain when all outside roots sit on |b| = rho; the gain exists only through the split (12.1 b).
D22. First-order cap alone for non-empty heads beyond tau = 0.148: lam > T there; the cap must be combined with the residue (12.4) or the head (I27).

### 12.7 Unexplained constants (new)
0.148 (crossing of the split cap with T), the certified lam values, 2.2 per cent margin: numerical.

---------------------------------------------------------------------------------------------------

## 13. SIXTH PASS (12 Dec): the joint cap for lattice heads; harmonics and energy add nothing

Asked: the two-variable cap in gamma = alpha^(j/n) for the lattice branch of 12.4, and joint bounds for s_j, s_2j. One AI session, unrefereed, floating point. Exact arithmetic deferred on instruction.

### 13.1 Lattice heads are exact [P]
Let j = n delta and suppose the head of P* is H(w^delta) mod w^j, H = 1 + a_1 v + ... + a_(n-1) v^(n-1), a_n := p_j. Then s_(i delta) = delta tt_i (i <= n), tt_i the Newton sums of H (integers), and with u = tau L, l_i = 2 sinh(i u/n) tt_i / i:
  Psi_(i delta) = [y^i] exp(-sum_{m<n} l_m y^m) (i < n),   Psi_j = X + [y^n] exp(-sum_{m<n} l_m y^m),   X = c_j e^u - 2 sinh(u) tt_n/n.
No remainder term: a lattice head is tested exactly by |Psi_(i delta)| <= G - 1/G, as the empty head was (n = 1). xi = c_j tt_n/n, so the residue of 12.4 is the residue of tt_n mod n.

### 13.2 The joint cap [P for the method, N for the values]
gamma = alpha^delta has all d conjugates in |g| <= e^(u/n). For real y_1..y_n and c_q >= 0 put h(g) = sum_i y_i Re g^i + sum_q c_q log|Q_q(g)|. h is subharmonic, so with the split lemma (12.1 b, w = 1 - tau):
  sum_i y_i s_(i delta)/d <= (1 - w) max_{|g|=1} h + w max_{|g|=e^(u/n)} h,   provided P does not divide Q_q(x^delta).
A head with v_i = tt_i tau/n is excluded at (tau, L) when some (y, c) makes the left side larger than the right. This is a linear programme in (y, c) (`e21.py`, 80 auxiliary polynomials, values re-evaluated on a fine grid). It is stronger than the caps of 11.3 for the single frequencies: Res(P, Q(x^delta)) carries more than Res(P, Q(x^j)), and the y_i couple the frequencies.

### 13.3 Results [N] (`e20.py`, `e21.py`, `e22.py`)
Search box: a_i in [-3, 3] (n <= 3) or [-2, 2] (n = 4), p_j in [-6, 6], c_j in {+-1, +-2}; tau from 0.056 to 0.289; G from B down.

| n | heads passing the exact test and the single caps | alive after the joint cap | where |
|---|---|---|---|
| 1 | 0 | 0 | (gap heads, 12.2) |
| 2 | 6 | 2 | tau in [0.156, 0.164], G within 2 per cent of B in the exponent |
| 3 | 30 | 7 | slivers near tau = 0.136-0.144 and 0.184-0.208 (grid step 0.008) |
| 4 | 54 | 17 | slivers, grid step 0.012, only G = B tried |

n = 2 in full. The two survivors are p_(j/2) = +-1, p_j = 2, eps p_(d-j) = 1 (c_j = -1, xi = 3/2). For them Psi_j = 2 sinh(u) - 1 exactly, so the exact test needs tau >= 0.1554 at G = B; the joint cap removes tau > 0.164 and every G below B^0.98. The mirror heads with c_j = +1 and the heads with |p_(j/2)| = 2 are gone.
So the lattice branch at n = 2 is a sliver of width 0.008 in tau. A stretch cannot sit in it (it would need degree 2/tau between 12.2 and 12.8).
Not searched: larger coefficients (the caps bound them: |tt_i| <= n lam/tau), n >= 5, non-lattice remainders.

### 13.4 Joint s_j, s_2j and the energy: negative [N]
`e19.py`: the full convex relaxation at frequency j with all harmonics: a measure of the conjugates of beta in the disc (mass t inside, unit and Mahler constraints, 80 resultant constraints, M >= 1.349716 from WEDGE-TRADEOFF), plus the energy identity on the multiples of j (Lemma E for the whole sum, WEDGE-LENSES Lemma T for the partial sums). Maximising s_j/d:

| tau | 0.07 | 0.10 | 0.13 | 0.15 | 0.175 |
|---|---|---|---|---|---|
| without energy | 0.1603 | 0.1855 | 0.2112 | 0.2276 | 0.2469 |
| with energy and harmonics | 0.1602 | 0.1855 | 0.2112 | 0.2276 | 0.2469 |
| needed T(tau) | 0.1910 | 0.2065 | 0.2222 | 0.2327 | 0.2461 |

The energy constraint is not active: the extremal measures of the cap are smooth enough. So coupling s_j with s_2j, s_3j, ... through the energy gives nothing, and the crossing stays near tau = 0.17 in this (primal, discretised, hence optimistic) form, 0.148 in the dual form of 12.1. The harmonics matter only through integers: c_2j, p_2j at the next node of a tree.
(Primal discretisation gives lower estimates of the relaxation; these numbers are for orientation only.)

### 13.5 What this means for the strip
- Lattice branch: with the joint cap as a pruning test, the heads of small n die except for slivers of tau, each attached to one integer head. A sliver is a node of the tree at the house radius (WEDGE-LENSES) with tau confined to an interval: the next integers (p at j + delta, ..., c at 2j) are again exact and again capped (same programme with n replaced by the depth).
- The cap is a test on power sums only; the tree is a test on Schur parameters only. Neither sees what the other sees. Proposal: one tree, both tests at every node.
- Non-lattice heads (noise off the lattice): the remainder enters through H2 (second order) and through W2 (12.3); not combined with the joint cap yet.

### 13.6 Ideas, labels
I30. Joint cap in gamma: **looks good (numbers)**; method proved.
I31. Depth beyond j inside a sliver (indices j + delta .. 2j) with the same programme: **sounds good**, not run.
I32. Schur parameters instead of |Psi_i| <= G - 1/G in the exact test of 13.1 (e.g. gamma_2 for n = 2): changes the n = 2 threshold only at relative order 1e-3. **weak.**
I33. Dual (rigorous) form of the programme with energy: not worth building, by 13.4.

### 13.7 Dead
D23. Energy plus harmonics as extra constraints on the cap (13.4).
D24. The disc-of-beta discriminant as a further convex constraint: on a ring of width tau L it gives only (s_j/d)^2 <= about tau L, weaker than the cap.

### 13.8 Unexplained constants
Sliver ends 0.1554 (root of 1 - 2 sinh(tau L_B) = theta^(-1/2), identified) and 0.164 (numerical, from the joint cap).

---------------------------------------------------------------------------------------------------

## 14. SEVENTH PASS (12 Dec): the combined tree at the house radius; lattice nodes with n <= 4 die by depth 2n [N]

Asked: one tree with power-sum caps and Schur tests at every node, run on the slivers of 13.3 for indices j + delta .. 2j, then a wider box and larger n. One AI session, unrefereed, floating point on a grid of (tau, G); exact arithmetic deferred.

### 14.1 The tree [P for the tests, N for the runs]
Lattice delta, j = n delta, y = z^delta, u = tau L. A node of depth N is a pair of integer strings a_1..a_N (a_i = p_(i delta), top coefficients) and b_1..b_N (b_i = eps p_(d - i delta), bottom coefficients), with a_i = b_i for i < n and b_n != a_n. Then s_(i delta) = delta tt_i and s_(-i delta) = delta tb_i (Newton sums of 1 + sum a_i v^i and 1 + sum b_i v^i), and exactly
  Psi(z) = exp( sum_{i<=N} (tt_i e^(-i u/n) - tb_i e^(i u/n)) y^i / i )  mod y^(N+1):
the node depends on (tau, L, n) only, not on d or delta. Tests at a point (tau, L):
 (S) the Schur parameters gamma_0 = 1/G, gamma_1, .., gamma_N of Psi/G are in [-1, 1] (|gamma| = 1 stops the algorithm: finite Blaschke product);
 (C1) |tt_N| tau/n <= lam(e^(N u/n)) (certified single caps of 12.2; the trivial cap e^(N u/n) beyond the table). This makes the branching finite: without a cap a_N is unbounded;
 (C2) from depth n on: the joint cap of 13.2 on (tt_1, .., tt_N) tau/n.
Children: a_N in the cap range, b_N in the Schur window (at most a few values); for N < n, b_N = a_N. The box is therefore complete, not chosen by hand. Assumption carried by a node of depth N: the coefficients p_m and p_(d-m) with m <= N delta vanish off the lattice. Stretches satisfy it at every depth.
Code `e23.py` (tests), `e25.py` (tree from the root; `python e25.py n depth tau_lo tau_hi step`).
Sanity [N] `e24.py`: 305 polynomials of the search data (delta = 1, n = j, depth up to 6, their own tau and G) pass all three tests; Boyd's family and the trinomials sit at |gamma| = 1.

### 14.2 Runs [N]
Grid: tau from 0.056 (= 1/18) to 0.288, nine values of G from B down to B^0.74 (kept when G >= 1.349716^(1/(1-tau))).

| n | tau step | nodes at depth n (first asymmetric index) | n+1 | n+2 | n+3 | 2n | linear programmes |
|---|---|---|---|---|---|---|---|
| 2 | 0.0005 | 2 | 0 | | | | 785 |
| 3 | 0.001 | 6 | 4 | 2 | 0 | 0 | 1590 |
| 4 | 0.004 | 20 | 11 | 2 | 2 | 0 | 882 |
| 5 | 0.004 | 90 | 19 | 4 | 4 | 0 (3 at depth 9) | 4225 |

So within the grid: **no lattice node with n <= 5 survives to depth 2n; the n = 2 slivers of 13.3 die at index j + delta, the n = 3 slivers by index 2j.** At depth n the survivors are the slivers of 13.3 (now in the complete box: 2, 6, 20, 90 heads).
Without the joint cap (C2 off, single caps only): n = 2 dies only at depth 8; n = 3 is still alive at depth 9 with 16 nodes (10 at depth 6). The Schur tests kill most candidates, the joint cap removes the persistent ones; neither test alone closes n = 3 by 2n.

### 14.3 What is and is not shown
- Shown [N, grid]: for n <= 5 there is no pair of integer strings of length 2n passing (S), (C1), (C2) at any grid point. For a polynomial this means: j = n delta with n <= 5, d/18 < j, and coefficients on the lattice delta up to index 2j at both ends, contradicts house^d < theta^(3/2).
- Not shown: thin regions between grid points (step 0.0005 to 0.004 in tau; nine values of G); the exceptions P | Q(x^delta); off-lattice coefficients between j and 2j (they open new branches: the lattice becomes finer and n larger); n >= 6; tau < 1/18 is covered on paper (Theorem L3).
- The number of symmetric heads grows by a factor 6 to 7 per level (11, 113, 1547, 16465 at depth n - 1 for n = 2..5). The tree is a finite computation for each n but not a method for all n. For large n the head must be handled in bulk (H2: a head of small l^2 norm is a perturbation of the empty head; W2 for structured heads).

### 14.4 Ideas, labels
I34. Combined tree: **looks good (numbers)** for n <= 5.
I35. Perturbed-empty-head tree: run the n = 1 tree (no head) with the Schur window widened by the H2 bound G E ||l||, uniformly in the head. If it still dies by depth 2 for heads below a threshold l^2 norm, all n are covered at once for small heads. **sounds good; the natural next step.**
I36. Order of tests matters for cost only; (C2) is needed at depth n and n + 1, rarely later.

### 14.5 Unexplained constants
None new; grid choices listed above.

---------------------------------------------------------------------------------------------------

## 15. EIGHTH PASS (12 Dec): the perturbed empty-head tree, every j at once

Asked: the empty-head tree with the Schur window widened by H2, to cover all heads of small l^2 norm for every n. One AI session, unrefereed, floating point on grids. Read: WEDGE-LENSES 14-15 (D0, D1; not used below, they concern branch (A)).

### 15.1 What can be done uniformly in j, and what cannot [P]
Index j alone is the Dold window of 12.4 (nothing new). Depth 2 needs the coefficients between j and 2j. Their symmetric part is small in l^2 like the head; their asymmetric part is not: for j < m < 2j the log-coefficient of Psi is c_m R^m - kap_m s_m with c_m = [z^m] f an integer, an effect of size 1. So the uniform statement has a hypothesis:
  (L2j)  f = eps P/P* = 1 + c_1 z^j + c_2 z^(2j) mod z^(2j+1)   (no asymmetry strictly between j and 2j).
Stretches, and every f that follows a series in z^j for two blocks (WEDGE-TRADEOFF: for k >= 0.1536 d the series is Boyd's for at least one block), satisfy it. An asymmetric coefficient at j + r, 0 < r < j, is a different branch and is not covered.

### 15.2 Lemma P2 (depth-2 perturbation) [P]
Assume (L2j). Let l_m = kap_m s_m for m < 2j, m != j (the symmetric part off the lattice: head and second block), lam^2 := sum l_m^2, lam_h^2 := sum_{m<j} l_m^2, and
  X_1 = c_1 R^j - kap_j s_j,   X_2 = (c_2 - c_1^2/2) R^(2j) - kap_(2j) s_(2j).
Then  Psi_j = X_1 - F_1,   Psi_(2j) = X_2 + X_1 Psi_j / 2 - F_2,   with   |F_1| <= G lam_h^2,   |F_2| <= G (1 + |X_1|) lam^2.
Proof. Psi = exp(g), g_j = X_1, g_(2j) = X_2 ([z^(2j)] log f = c_2 - c_1^2/2 exactly, no cross terms), g_m = -l_m otherwise. Newton: N Psi_N = sum m g_m Psi_(N-m). With F := integral of l' Psi (l = sum l_m z^m), F_N = (1/N) sum m l_m Psi_(N-m), this gives the two formulas, and Psi_N = -F_N for off-lattice N < j, Psi_N = -(j/N) X_1 F_(N-j) - F_N for off-lattice j < N < 2j. Littlewood-Paley as in H2: ||F||_2 <= G lam (and <= G lam_h on the coefficients below j). In F_j and F_(2j) every Psi-factor is off the lattice, so Cauchy-Schwarz gives |F_j| <= lam_h * G lam_h and |F_(2j)| <= lam * G lam (1 + |X_1|). QED
The errors are of SECOND order. (My first version used |F| <= G lam; the thresholds below were 3 times smaller.)
Rotation average [P]: (1/j) sum over zeta^j = 1 of Psi(zeta z) = sum_i Psi_(ij) z^(ij) is bounded by G. So the Schur test applies to (1, Psi_j, Psi_(2j)) alone, whatever lies between.
[N] `e30.py`: 347 data polynomials and 5274 random integer polynomials satisfying (L2j): both formulas, the bounds (largest ratios 0.28 and 0.11) and the Schur test hold.

### 15.3 The perturbed tree at depth 2 [N]
Unknowns: integers c_1, c_2; reals sg_1 = s_j/d, sg_2 = s_(2j)/d (not quantised: the head may shift them); F_1, F_2 in their box. Tests at (tau, G): Schur parameters of (1, Psi_j, Psi_(2j))/G; (sg_1, sg_2) in the joint-cap polygon of beta = alpha^j (40 directions, split lemma). `e26.py` (search), `e27b.py`, `e28b.py` (thresholds by bisection); tau from 0.056 to 0.288, G from B to B^0.8, c_1 in {+-1, +-2}, c_2 in [-8, 8].
Result. With lam = 0 nothing survives at any tau, even though sg_1, sg_2 are real: **the depth-2 test with caps kills the empty head without using quantisation.** With a head:

| tau | 0.056 | 0.085 | 0.115 | 0.145 | 0.175 | 0.205 | 0.235 | 0.25 | 0.265 | 0.288 |
|---|---|---|---|---|---|---|---|---|---|---|
| lam_0: everything dead for lam <= | 0.237 | 0.225 | 0.212 | 0.187 | 0.169 | 0.144 | 0.119 | 0.106 | 0.081 | 0.037 |
| lam_1: all but the Boyd branch dead for lam <= | 0.34 | 0.34 | 0.34 | 0.32 | 0.34 | 0.34 | 0.34 | | 0.34 | 0.34 |
| largest lam the energy allows (Lemma T + Lemma C) | 0.27 | 0.38 | 0.50 | 0.63 | 0.76 | 0.91 | 1.06 | 1.14 | 1.23 | 1.36 |

- The first branch to revive is always (c_1, c_2) = (-1, 0): Boyd's series 1 - y - y^4 ... (and its mirror). Every other branch needs lam > 0.32. The threshold of the Boyd branch tends to 0 as tau -> 1/3, as it must (Boyd's family is an equality case there).
- In power sums: everything is dead when sum_{m<2j, m != j} s_m^2 <= (lam_0/K)^2 d^2, K = sinh(2 tau L)/tau: 0.079 d^2 at tau = 0.056, 0.049 d^2 at 0.145, 0.029 d^2 at 0.205, 0.016 d^2 at 0.25, 0.002 d^2 at 0.288. For bounded power sums (|s_m| <= C, m < 2j) this holds once d >= 2 tau C^2 (K/lam_0)^2, e.g. d >= 116 for C = 3, tau = 0.2.
**So, on the grid: under (L2j), a counterexample with d/18 < j has an off-lattice symmetric part of size lam > lam_0(tau), for every j; and unless f starts with Boyd's series, lam > 0.32.** The energy does not exclude such heads (third row), except for non-Boyd branches below tau = 0.07.
Tight at Boyd? The threshold vanishes at Boyd's family; no slack there.

### 15.4 Depth 3 [N, coarse]
`e29.py`, hypothesis (L3j), first-order error ball, cap polytope with 146 directions: on the Boyd branch (c_1, c_2, c_3) = (-1, 0, 0) the threshold is the same as at depth 2 within the grid (0.100, 0.075, 0.056, 0.044, 0.031, 0.019 at tau = 0.056 .. 0.235 against 0.089 .. 0.021 with the same first-order ball). Depth does not help on the Boyd branch. Not redone with the second-order box.

### 15.5 What remains in the strip after this pass
(1) Heads with lam > lam_0(tau) on the Boyd branch; lam > 0.32 on the others (hypothesis (L2j)).
(2) Irregular branches: an asymmetric coefficient at j + r, 0 < r < j. WEDGE-TRADEOFF treats them in terms of M; the house-radius version needs the tree with a two-generator lattice (j, r).
(3) Lattice trees with n >= 6 are now covered for small heads by (1) only under (L2j).
(4) Exact arithmetic, grid gaps, the exceptions P | Q(x^j).

### 15.6 Ideas, labels
I37. Lemma P2 and the rotation average: **proved**.
I38. Perturbed depth-2 tree: **looks good (numbers)**.
I39. Sharpen P2 by the true constants: observed |F_1| <= 0.28 G lam_h^2, |F_2| <= 0.11 G (1+|X_1|) lam^2. With WEDGE-LENSES' conjectured constant (0.17 in place of G = 1.52) lam_0 would grow by a factor of about 3, to the size the energy allows for tau up to about 0.1. **sounds good.**
I40. Use the Dold residue inside the perturbed tree (sg_1 is quantised up to the residue carried by the head, 12.4): not used here; it can only raise lam_0. **sounds good.**
I41. Irregular branches by the same lemma with lattice generated by j and r. **sounds good, not started.**

### 15.7 Dead
D25. First-order error ball |F| <= G lam in the perturbed tree: three times weaker than the second-order box; superseded.
D26. Depth 3 on the Boyd branch: no gain (15.4).
D27. A uniform-in-j tree beyond index j without a hypothesis on the asymmetric coefficients between j and 2j: impossible, they act at order 1.

### 15.8 Unexplained constants
lam_0(tau), lam_1 = 0.34: numerical (bisection, grids of 241 x 15 points, 7 values of G). 0.28 and 0.11: observed.

---------------------------------------------------------------------------------------------------

## 16. NINTH PASS (12 Dec): irregular branches at the house radius; the Dold residue in the perturbed tree

Asked: the irregular branches (an asymmetric coefficient at j + r, 0 < r < j), reusing WEDGE-TRADEOFF's two-generator strip relaxation (their 13-14), and the Dold residue in the perturbed tree of section 15. One AI session, unrefereed, floating point on grids.

### 16.1 The two-generator compression at the house radius [P]
WEDGE-TRADEOFF's strip relaxation compresses the Toeplitz contractions of h and f h to the lattice points q j + p r. The same compression applies to the single contraction T(Psi/G). With the four points (q, p) in {0,1}^2, i.e. the indices 0, r, j, j + r, the compressed matrix is

  C = [ g 0 0 0 ; Phi_r g 0 0 ; Phi_j Phi_(j-r) g 0 ; Phi_(j+r) Phi_j Phi_r g ],   g = 1/G, Phi = Psi/G,   and ||C|| <= 1.

For the sparse jet (Phi_r = Phi_(j-r) = 0) this is exact: ||C|| <= 1 iff |Psi_j| <= S and |Psi_(j+r)| <= S (1 - Psi_j^2/S^2), S = G - 1/G [N: bisection, four values of Psi_j]. The condition does not depend on r. (Derivation of the exact condition: one Schur step and division by z^(j-1) turn the jet into a two-term jet in z^r.)

### 16.2 Lemma P-irr (irregular node with a small head) [P]
Hypothesis (Ljr): f = 1 + c_1 z^j + e z^(j+r) mod z^(j+r+1), e != 0, 0 < r < j. Let l_m = kap_m s_m for m < j + r, m != j (symmetric part), lam^2 = sum l_m^2, y := l_r, y' := l_(j-r), X_1 = c_1 R^j - kap_j s_j, X_r = e R^(j+r) - kap_(j+r) s_(j+r) ([z^(j+r)] log f = e exactly). Then
  |Psi_j - X_1| <= G lam^2,  |Psi_r + y| <= G lam^2,  |Psi_(j-r) + y'| <= G lam^2,  |Psi_(j+r) - (X_r - y X_1)| <= G (1 + 2|X_1|) lam^2 + G lam^3,
and therefore sigma_max of C with the nominal entries (X_1, -y, -y', X_r - y X_1)/G is at most 1 + 3.54 lam^2 + lam^3.
Proof. Newton's identity and F = integral of l' Psi as in Lemma P2. New: Psi_(j+r) contains the head at FIRST order, through the single coefficient y = l_r (the product g_j g_r): Psi_(j+r) = X_r + (j/(j+r)) X_1 Psi_r - F_(j+r), Psi_r = -y + O(lam^2), F_(j+r) = (r/(j+r)) y Psi_j + O(lam^2). The slack is the Frobenius norm of the entry errors. QED
[N] `e32.py`: 16 data and 7942 random integer polynomials with (Ljr): the true 4 x 4 compression is a contraction (largest norm 1.0000000000000033), the four error bounds hold, the nominal matrix obeys the slack.

### 16.3 Why irregular nodes are weak at the house radius [P for the mechanism]
Psi_(j+r) is about X_r = e R^(j+r) - kap_(j+r) s_(j+r). To make it small one needs s_(j+r) of size d/(2L) > d, far above any cap; so |X_r| >= R^(j+r) - K cap, about 0.6 to 0.8. The Schur room S (1 - Psi_j^2/S^2) is that large only if |Psi_j| <= about 0.3 S, and that needs s_j far above its cap. Hence an irregular node dies at index j + r unless the head is large, for every r and every tau. (In terms of M the same nodes are the hardest ones of WEDGE-TRADEOFF: first node 1.3515. The two methods are complementary here.)

### 16.4 Thresholds [N] (`e31.py`; caps extended to radius 1.30 by `e33.py`)
Unknowns: c_1 = +-1, e in +-{1,2,3}, real s_j/d and s_(j+r)/d within the certified single caps, y, y' with y^2 + y'^2 <= lam^2. Grid: 101 x 7 x 3 points, G = B and B^0.94.

| tau | 0.056 | 0.10 | 0.145 | 0.19 | 0.235 | 0.265 | 0.288 |
|---|---|---|---|---|---|---|---|
| irregular branch dead for lam <= (rho = 1/3) | 0.206 | 0.197 | 0.188 | 0.188 | 0.169 | 0.169 | 0.150 |
| same, rho = 1/2 and 2/3 | 0.206 | 0.197 | 0.188 | 0.178 | 0.159 | 0.159 | 0.150 |
| regular Boyd branch (section 15), for comparison | 0.237 | 0.219 | 0.187 | 0.156 | 0.119 | 0.081 | 0.037 |

So under (Ljr): **an irregular branch needs an off-lattice symmetric part of size lam > 0.15 to 0.2, for every r and every tau up to 0.288.** For tau above 0.19 the irregular branches are harder to realise than the Boyd branch; they are not the bottleneck. The threshold is nearly independent of rho, as the exact condition is.
Certified caps added (`e33_certs.json`): lam = 0.469, 0.512, 0.548, 0.604, 0.664, 0.727 at radius 1.17, 1.19, 1.21, 1.24, 1.27, 1.30. Without them (trivial cap beyond radius 1.151) the thresholds at tau >= 0.235 collapse: the cap on s_(j+r) is what kills.

### 16.5 The Dold residue in the perturbed tree: no gain [N + P for the reason]
Dold at j: s_j = -sum_{e | j, e < j} mu(j/e) s_e mod j, and all these e are in the head. With D = 2^omega(j) - 1 terms and |s_e| <= |l_e| d/(2L): s_j lies within sqrt(D) lam d/(2L) of a multiple of j. Likewise s_(2j) - s_j mod 2j and s_(j+r) mod (j + r) (their other divisors are below j).
- Regular tree (`e27c.py`, omega = 1): thresholds unchanged (0.2375, 0.219, 0.1875, 0.156, 0.119, 0.081 at tau = 0.056 .. 0.265; 0.044 against 0.037 at 0.288, grid noise).
- Reason: the surviving branch is Boyd's, where c_j s_j/j is near the integer 1 anyway; and the residue radius sqrt(D) lam/(2 L tau) exceeds 1/2 already at lam = 0.42 tau, below the thresholds for tau < 0.3.
- Irregular tree with omega = 1: first row (tau = 0.056) unchanged at 0.206; the rest of the run was not finished when this was written (output in `e31b.txt`); it can only raise the thresholds of 16.4.
So the residue matters only for very small heads (the gap heads of 12.2, the lattice trees of 14), not at the thresholds of the perturbed trees.

### 16.6 Where the strip stands
Under the hypotheses "first two asymmetric coefficients at j and 2j" (L2j) or "at j and j + r" (Ljr), which together cover every f whose second asymmetric coefficient is at an index <= 2j: a counterexample with d/18 < j needs lam > min(lam_0(tau), 0.15). Not covered: second asymmetric coefficient beyond 2j (then f = 1 + c_1 z^j mod z^(2j+1), which IS (L2j) with c_2 = 0: covered) - so the only hypothesis left is on the SIZE of the symmetric part. **The strip is reduced to heads (symmetric part below 2j) of l^2 size above 0.04 (tau = 0.288) to 0.21 (tau = 1/18)** [N, grids, float; irregular runs with c_1 = +-1, |e| <= 3 only].
The energy still allows such heads (15.3). What would close it: the constant of H2 / P2 (observed 0.28 and 0.11 of the proved ones), or a bound for the head energy that improves with tau.

### 16.7 Ideas, labels
I42. Two-generator compression at the house radius: **proved**; exact for sparse jets.
I43. Lemma P-irr: **proved**; thresholds **looks good (numbers)**.
I44. Second level of an irregular branch (next coefficient on the lattice of j and r, larger strip as in `strip2d.py`): not needed at these thresholds. **sounds good, low priority.**
I45. The first-order term y X_1 in Psi_(j+r) is the only place where a single head coefficient acts at first order. It is an integer multiple of kap_r: quantised. **sounds good, not used.**

### 16.8 Dead
D28. Dold residue in the perturbed trees (16.5).
D29. Irregular nodes as an obstruction at the house radius: they are weaker than the Boyd branch for tau > 0.19.

### 16.9 Unexplained constants
3.54 = sqrt(2 + 2 + 1 + (1 + 2 * 0.87)^2) (Frobenius count of the entry errors, |X_1| <= 0.87). Thresholds: numerical.

---------------------------------------------------------------------------------------------------

## 17. TENTH PASS (12 Dec): a head-energy bound that improves with tau — NOT found; what the head is, and why the energy cannot do it

Asked: bound the l^2 size lam of the symmetric part below 2j by something that improves with tau, so that it falls under the thresholds of 15.3 / 16.4 (0.24 at tau = 1/18 down to 0.04 at 0.288). Result: negative. The energy identity, flatness and the caps stop at Poisson size; the needed bound is far below it for tau > 0.1. Recorded: what the head is exactly, the accounting, two partial ideas, and the statement that remains. One AI session, unrefereed, floating point.

### 17.1 What the head is [P]
With lam_i = log(R/|a_i|) >= 0 (depth below the house, sum = L) and phi_i the angle (WEDGE-LENSES 9.2), for m < j:
  l_m = kap_m s_m = (2/m) sum_i sinh(m lam_i) cos(m phi_i) = l_m^in + l_m^out.
Outside roots have lam_a <= L/d and total depth eps := (1 - t) L - x. A counterexample has x >= log 1.349716 (WEDGE-TRADEOFF Theorem F), so eps <= (1 - t) L_B - 0.29995: 0.098 at t = 0.056, 0.037 at 0.2, 0.016 at 0.25, 0 at 0.289. The inside roots carry depth x + t L, about 0.4, on k atoms.
So the outside part of the head improves with tau (flatness), and **the head of a counterexample is, up to eps, the angular Fourier transform of the depth-weighted inside roots.** In the flat limit Psi is G times a Blaschke product of degree k: all the data sit in the k inside roots. This is the statement of WEDGE-LENSES 10.4 and 15 again, reached from the energy side.
[N] `e34.py`, the 77 wedge polynomials of the data with j >= 2: 68 have an empty head. The 9 others have lam between 0.09 and 0.27, up to 3.9 times the threshold lam_0(tau), with G about 2.0 to 2.08 and flatness 0.71 to 0.77 (a counterexample needs at least 0.95). So heads above the threshold exist for real polynomials; only G < B (through flatness) can exclude them. No bound in terms of d, j alone is true.

### 17.2 The accounting, and the Poisson barrier [P for the identities, N for the numbers]
Budget: sum_K sigma_K^2/K <= 2 d x <= 2 d (1 - t) L. Forced spending above the window (Lemma T of WEDGE-LENSES): D d. What the thresholds need for the off-lattice part of the window [1, 2j] (sigma part only, ignoring O): budget <= (lam_0/K_2)^2 d/(2 tau), K_2 = sinh(2 tau L)/tau.

| tau | 0.056 | 0.10 | 0.145 | 0.19 | 0.235 | 0.265 | 0.288 |
|---|---|---|---|---|---|---|---|
| 2x at most | 0.796 | 0.759 | 0.721 | 0.683 | 0.645 | 0.620 | 0.601 |
| D (Lemma T, N = 4d) | 0.303 | 0.274 | 0.251 | 0.235 | 0.225 | 0.223 | 0.224 |
| needed budget (units of d) | 0.704 | 0.336 | 0.169 | 0.089 | 0.042 | 0.017 | 0.003 |

Poisson-size fluctuations of the root angles (sigma_K^2 about d times a constant for K below d) cost about 2x - D = 0.4 to 0.5 in the window. The need drops below that at tau = 0.1 and is 100 times smaller at 0.288. **No argument that only bounds the energy can reach the thresholds for tau > 0.1**: one would need the roots to be far more regular than Poisson (sigma_K^2 <= eps d on K < 2j with eps = 0.09, 0.04, 0.003 at tau = 0.19, 0.235, 0.288).
With the actual tools (Lemma T with its denominator 1 - 8 tau/N', Lemma C for O) the bound is lam <= 0.27 (tau = 0.056) .. 1.36 (0.288), as in 15.3.

### 17.3 Partial idea 1: the forced lattice term [P for the term, N: no gain]
A counterexample has c_j s_j >= d (T(tau) - G lam^2/K_1) (Lemma P2 and the Schur bound), and sigma_j = s_j - O_j with |O_j| <= j om_1 (Lemma C). So sigma_j^2/j, which is part of the window energy but not of the head, is at least d (T - G lam^2/K_1 - tau om_1)^2/tau: 0.35 d at tau = 0.056 for a small head. Subtracting it would give lam <= 0.11 at tau = 0.056 and 0.21 at 0.10 (below the thresholds) IF the head were already known to be small.
[N] `e35.py`: solved self-consistently (the forced term depends on lam), the largest admissible lam is unchanged: 0.272, 0.440, 0.626, 0.832, 1.062, 1.362 at tau = 0.056 .. 0.288. A large head removes the requirement on s_j, hence the forced term. **Dead as a closing argument; alive as a dichotomy: either lam < about 0.11-0.2 or lam > about 0.27 at small tau** (two fixed points), which is not enough.

### 17.4 Partial idea 2: universal optimality [S; the theorem is quoted from memory, not checked]
For d points on one circle of radius e^(-L/d) the energy sum sigma_K^2/K is least for the regular d-gon (Cohn-Kumar universal optimality on the circle; the kernel -log|1 - rho^2 e^(i theta)| is completely monotone in the squared chord), with value -d log(1 - e^(-2L)), and the proof gives a deficit form: sum_K h_K |S_K|^2 <= E - E_min with h_K >= 0 the coefficients of the interpolating auxiliary function. At L = L_B: -log(1 - e^(-2 L_B)) = 2 log theta exactly (theta^(-2) = 1 - theta^(-3)), which is 2x for Boyd's family. So for equal radii the budget left for the low frequencies would be 2x - 2 log theta <= 2 L_B (1/3 - t): it vanishes linearly at t = 1/3.
But the reflected inside roots are not on that circle. [N] Boyd's family: total energy 0.5328 d (not 0.5624 d), of which 0.108 d sits at K = k (the lattice term) and 0.425 d above 2k; nothing off the lattice. A two-radius version of the optimality statement is what would be needed; I do not have it. **sounds good, not proved, and even the optimistic budget 2 L_B (1/3 - t) = 0.07 at t = 0.25 is above the need 0.02.**

### 17.5 Why the error terms are not really the energy [P]
F_1 of Lemma P2 is, to second order, -(1/2) sum_{m<j} l_m l_(j-m) = -(1/2) [z^j] l(z)^2: a convolution, not a norm. It reaches lam^2/2 only for heads with l_(j-m) = +-l_m (coherent with frequency j: lattice heads). For an incoherent head it is of size lam^2/sqrt(j). Observed on 5621 polynomials: |F_1| <= 0.28 G lam_h^2, |F_2| <= 0.11 G (1 + |X_1|) lam^2 (15.2). So the right quantity is the j-coherence of the head, [z^j] l^2 and [z^(2j)] l^2, not its energy; the coherent part is a lattice head (handled exactly by the trees of 14), the rest contributes at a lower order. I have no proof that splits a head this way: the third-order terms are of size G lam^3 and are not small at lam = 0.3 to 0.5.

### 17.6 The statement that remains, in one line
For a non-reciprocal unit with G < theta^(3/2), first asymmetric index j > d/18 and k < 0.289 d inside roots:
  sum over m < 2j, m != j, of ( (2/m) sum_{b inside} sinh(m lam_b) cos(m phi_b) )^2 < lam_0(tau)^2 - (outside part, at most about 4 L eps),
i.e. the depth-weighted inside roots are equidistributed in angle up to frequency 2j, except at j. Equality-type case: Boyd's family (regular k-gon, zero). This is the same open statement as WEDGE-LENSES 10.4 / 14.4 / 15.5 and as the "flatness" of WEDGE-TRADEOFF 14.2: the three routes meet at the angular regularity of the k inside roots.

### 17.7 Irregular tree with the Dold residue (16.5): finished rows
omega = 1: 0.206, 0.197, 0.188 at tau = 0.056, 0.10, 0.145, identical to the run without the residue. I stopped the run there (about 5 minutes per tau). No gain expected or seen.

### 17.8 Ideas, labels
I46. Forced lattice term in the energy budget: **proved as an inequality, no gain** (17.3).
I47. Two-radius universal optimality with deficit: **sounds good**, not proved, insufficient alone (17.4).
I48. j-coherence instead of energy (17.5): **sounds good**; needs control of the third-order terms.
I49. Use Theorem R (exact flatness is impossible in the wedge) quantitatively: the relation a conj(a) = R^2 holds only for roots of exactly maximal modulus and is not stable; a near-flat counterexample need not have many such roots. **dead as stated.**

### 17.9 Dead
D30. Head energy from the energy identity alone, for tau > 0.1 (Poisson barrier, 17.2).
D31. Bounding the outside part of the head by flatness with a Bessel inequality: the cross term with the root-count fluctuations is again of Poisson size (about 0.57 sqrt(tau)); it helps only for t within 0.004 of 0.289.
D32. Self-consistent use of the forced lattice term (17.3).

### 17.10 Unexplained constants
0.5328, 0.108, 0.425: energy of Boyd's family per degree (numerical, k = 4, 8, 16 give the same values; not identified in closed form). 3.9: largest observed ratio lam/lam_0 in the data.

---------------------------------------------------------------------------------------------------

## 18. ELEVENTH PASS (12 Dec): the coherence idea. Closes the regular branch at second order for tau <= 0.16; does NOT close: the remainder needs the sup of the head symbol. PAUSED here.

Asked: treat the error terms of the perturbed tree as convolutions and bound them by the coherence of the head with frequency j instead of its energy; pause if it does not close. One AI session, unrefereed, floating point.

### 18.1 Exact form: the head enters through two numbers [P]
Under (L2j) of 15.1, with l(z) = sum_{m<2j, m != j} l_m z^m:
  Psi_j = X_1 + C_1,   Psi_(2j) = X_2 + X_1^2/2 + X_1 C_1 + C_2,   C_1 := [z^j] exp(-l),   C_2 := [z^(2j)] exp(-l).
(F_1 = -C_1 and F_2 = -C_2 - X_1 C_1/2 in Lemma P2.) So the perturbed tree is a statement about a region of the (C_1, C_2) plane.
[N] `e37.py`: exact to 3e-13 on 42 data and 2447 random polynomials with (L2j) and a non-empty head.
[N] `e36.py`, where the tree comes alive (least |C| on the axes; the branch is always Boyd's (c_1, c_2) = (-1, 0) or its mirror):

| tau | 0.056 | 0.10 | 0.145 | 0.19 | 0.235 | 0.265 | 0.288 |
|---|---|---|---|---|---|---|---|
| C_1 >= (with c_1 = -1, C_2 = 0) | 0.123 | 0.104 | 0.078 | 0.055 | 0.031 | 0.016 | 0.004 |
| C_1 <= - (with c_1 = +1, C_2 = 0) | 0.129 | 0.111 | 0.098 | 0.086 | 0.076 | 0.068 | 0.065 |
| C_2 <= - (C_1 = 0) | none below 0.5 | none | none | 0.240 | 0.143 | 0.066 | 0.014 |

A counterexample needs c_1 C_1 < 0: a SIGN condition on the head, besides a size. (This is why only the c_j = -1 lattice heads survived in 13.3.)

### 18.2 Second order: integer autoconvolutions, and a sharper bound [P]
C_1 = (1/2)(l*l)_j - (1/6)(l*l*l)_j + ..., and (l*l)_j = sum_{a+b=j} kap_a kap_b s_a s_b: to leading order (2L/d)^2 times the integer (s*s)_j = sum_{a+b=j} s_a s_b. Identity: (s*s)_j = [w^j](w^2 P*''/P*) + (j - 1) s_j (from (P'/P)^2 = P''/P - (P'/P)'); equivalently sum_i (2i - j)^2 p_i u_(j-i) = 4 (s*s)_j with 1/P* = sum u_n w^n.
Weighted Cauchy-Schwarz with the weights of the energy identity (sqrt(a b) <= j/2):
  |(s*s)_j| <= (j/2) sum_{m<j} s_m^2/m,   so   |(l*l)_j| <= kap_j^2 (j/2) sum_{m<j} s_m^2/m,   and the same at 2j.
Against Lemma P2 (|C_1| <= G lam_h^2 <= G kap^2 j sum s_m^2/m) this is a factor 4G = 6 better: 1/2 from the exact coefficient, 1/2 from the weights, G from not using the sup of Psi. [N] sharp: ratio 1.000 on lattice heads.

### 18.3 Result at second order [N] (`e38.py`)
b_1, b_2 := the bounds of 18.2 for |C_1|, |C_2| with the energy from Lemma T and Lemma C (d -> infinity form, L = L_B, worst x and t). mu := largest factor such that the box |C_1| <= mu b_1, |C_2| <= mu b_2 is dead in the tree.

| tau | 0.056 | 0.07 | 0.085 | 0.10 | 0.115 | 0.13 | 0.145 | 0.16 | 0.175 | 0.19 | 0.22 | 0.25 | 0.288 |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| b_1 | 0.007 | 0.010 | 0.012 | 0.016 | 0.020 | 0.024 | 0.028 | 0.033 | 0.039 | 0.044 | 0.057 | 0.072 | 0.093 |
| b_2 | 0.019 | 0.027 | 0.037 | 0.049 | 0.063 | 0.079 | 0.098 | 0.120 | 0.145 | 0.174 | 0.242 | 0.327 | 0.465 |
| mu | 7.97 | 7.12 | 5.03 | 3.62 | 2.66 | 1.97 | 1.47 | 1.09 | 0.81 | 0.59 | 0.31 | 0.12 | 0.00 |

**To second order in the head, the regular branch is closed for tau <= 0.16 (j <= d/6.25), with no hypothesis on the size of the head.** For comparison: sections 15-16 needed lam below 0.18 to 0.24 there, which the energy does not give.

### 18.4 Why it does not close: the remainder [P for the lemma]
Lemma (remainder). If |l(e^(i phi))| <= s on the circle, then |[z^n] l^q| <= ||l||_2^2 s^(q-2), hence
  |C_1 - (1/2)(l*l)_j| <= lam_h^2 psi(s),   |C_2 - (1/2)(l*l)_(2j)| <= lam^2 psi(s),   psi(s) = (e^s - 1 - s - s^2/2)/s^2.
Since lam_h^2 <= 4 b_1 and lam^2 <= 4 b_2 (same energy), the tree stays dead when psi(s) <= (mu - 1)/4:

| tau | 0.056 | 0.10 | 0.13 | 0.145 | 0.16 |
|---|---|---|---|---|---|
| allowed sup of the head symbol, s | 3.4 | 2.1 | 1.07 | 0.60 | 0.12 |

[N] `e37.py`: on the 2447 random cases the remainder is at most 0.41 of this bound; sup |l_h| has median 0.72 and maximum 3.06 (at large G).
What is missing is therefore a bound for the SUP of the head symbol l = sum l_m z^m on the circle, i.e. of the order-j partial Fourier sum of the depth measure: no cluster of depth at scale 1/j, no inside root much deeper than 1/j. This is the "rho_max" of WEDGE-LENSES 9.3 and their depth statement 14.4 / 15.5 once more. The l^2 norm is under control (Lemma C); the sup is not: the energy allows sum_{m<j} |l_m| up to about 0.53 tau sqrt(d).
Conditional statements obtained [N]:
 (a) Under (L2j), if the head symbol is bounded by s(tau) (table), there is no counterexample with tau <= 0.16.
 (b) Unconditional in the head for bounded degree, from sum |l_m| <= 0.53 tau sqrt(d): tau <= 0.056 and d <= 13000; tau <= 0.10 and d <= 1500; tau <= 0.13 and d <= 240; tau <= 0.145 and d <= 60. (Asymptotic constants used at finite d: indicative only.)
At index j alone the exact version of this is WEDGE-LENSES' zero form: X_1 = -(2/j) sum_i sinh(j lam_i) e^(i j phi_i) depends on depths and angles only, and their Theorem D1 with my cap requirement |X_1| >= e^u - K cap says: for tau < 0.148 a counterexample has an inside root deeper than a threshold of order 1/j. Same wall, stated without the head.

### 18.5 What the data say about coherence [N]
`e37.py`: among the random (L2j) cases with j >= 8 the median of |(l*l)_j| / lam_h^2 is 0 and the 90th percentile is 1: a head is either incoherent with j or a lattice head. The 42 data cases are all fully coherent (stretch-like). So in practice the coherent part is a lattice head (trees of section 14) and the rest contributes nothing at second order; but I have no theorem that splits a head this way.

### 18.6 State of the strip at the pause
- Proved on paper (unrefereed): H2, P2, P-irr, Lemma C, split lemma, the exact (C_1, C_2) form, the weighted bound 18.2, the remainder lemma.
- On floating-point grids: caps and certificates (12, 16.4), lattice trees n <= 5 (14), perturbed trees (15, 16), second-order closure up to tau = 0.16 (18.3).
- Open, in one line: a bound for the sup of the order-2j partial Fourier sum of the depth measure (equivalently: no inside root, or cluster of inside roots, deeper than about 1/j), for tau <= 0.16; and for tau > 0.16 the second-order terms themselves, where even mu < 1.
- Not done at all: exact arithmetic, grid gaps, the exceptions P | Q(x^j), finite-d forms of the asymptotic constants.

### 18.7 Ideas, labels
I50. (C_1, C_2) form and the sign condition c_1 C_1 < 0: **proved**.
I51. Weighted autoconvolution bound: **proved**; second-order closure to tau = 0.16 **looks good (numbers)**.
I52. Remainder through the sup of the head symbol: **proved as a conditional lemma**; the sup bound itself is the open statement.
I53. Use the SIGN of (s*s)_j: a counterexample on the Boyd branch needs (s*s)_j > 0 of size 0.35 d^2 (tau = 0.056) to 0.01 d^2 (0.288) when C_2 = 0. A palindromic-type condition on the head power sums; not exploited. **sounds good.**
I54. For tau > 0.16: the bound b_2 for C_2 is what fails first (it carries the window 2j). A cap-type bound for (s*s)_(2j) (it is a trace-like integer, see the identity in 18.2) instead of the energy. **sounds good, not tried.**

### 18.8 Dead
D33. Third-order terms from the l^2 norm alone: the worst case is lam^3 sqrt(j) (all coefficients coherent at one angle), unbounded in d.
D34. L^4 (additive energy) in place of the sup: sum_n (l*l)_n^2 is of order d under the energy bound; no better.

### 18.9 Unexplained constants
mu(tau) and s(tau): numerical. 0.53 = K_1 sqrt(1.3 * 0.6)/sqrt 2 (hand estimate of sum |l_m| / (tau sqrt d)).
