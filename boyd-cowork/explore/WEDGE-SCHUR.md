Status: FIFTH PASS DONE (12 Dec 2026) -- NEW in section 12: gap heads (a, a+1) excluded for every a by 11 explicit trace-cap certificates (floating point with Lipschitz bounds; exceptions P | Q(x^j) and exact arithmetic owed); split lemma moves the first-order cap to tau = 0.148; hybrid W + l^2 remainder checked; Dold window: s_j is fixed by the head up to two values. Open: non-empty heads, d/18 < j <= k < 0.289 d. Unrefereed. Boyd's guess is NOT proved. Earlier status: FOURTH PASS DONE (12 Dec 2026) -- NEW in section 11: Theorem H2 (the head acts at second order, absolute constant; proved on paper) gives Boyd's bound for first asymmetric index j <= d/21 (any k <= d/3), given WEDGE-LENSES Lemma T. A cap for the single trace Tr(alpha^j) by auxiliary functions [floating-point LP] closes all empty (gap) heads on the whole wedge and moves the border to d/18. Open: non-empty heads with d/18 < j < d/3. Unrefereed. Boyd's guess is NOT proved. Earlier status: THIRD PASS DONE (12 Dec 2026) -- NEW in section 10: Lemma C (cap lemma) and Theorem L: Boyd's bound for first asymmetric index j <= d/53 (so k <= d/53), a range LINEAR in d, proved on paper given WEDGE-LENSES Theorem H* and Lemma E here; unrefereed, floating-point checks only. The strip d/53 < k < d/3 is open. Boyd's guess is NOT proved. Earlier status: SECOND PASS DONE (12 Dec 2026, one AI session, Fable 5.2, unrefereed). Pass 1 (sections 1-8): the missing joint Schur bound is replaced by a proved Toeplitz chain; Theorem PS (integer power sums); Theorem R: Boyd's bound for every k with k + 1 <= 0.2169 sqrt(d), on paper. Pass 2 (section 9, attack on (H_s)): PROVED Theorem W: R^m |c_m| <= 2 sinh(L(1 + q/d)) + 2 sinh(L p/d) whenever the head of P agrees to order m with a quotient A/B of polynomials (degrees p, q) without zeros in the open unit disc; it is an EQUALITY at Boyd's family. With the Witt (necklace) factorisation of the head it gives: PROVED Corollary Q: if |s_n| <= 1 for n <= m then Boyd holds for every d >= 21 in the WHOLE wedge (|s_n| <= C: d >= 7.1 K(C), K(2) = 19, K(3) = 58); the missing lemma shrinks from (H_s) 'sum |s_n| < 0.1456 d' to (H_pi) 'sum over delta <= m of |pi_delta| < 0.14 d', pi_delta the primitive power sums, each a multiple of delta. Theorem W + Witt head alone certifies 109 of the 110 wedge polynomials of small_G.csv [N]. A LINEAR range is still NOT proved; the remaining statement is conjecture (E-quantum) in 9.6. Boyd's guess is NOT proved.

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
