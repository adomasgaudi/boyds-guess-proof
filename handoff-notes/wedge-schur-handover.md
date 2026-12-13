# WEDGE-SCHUR hand-over (12 Dec 2026, AI-only, Fable 5.2, unrefereed)

Output: `boyd-cowork/explore/WEDGE-SCHUR.md`, code `boyd-cowork/explore/wedge_schur_code/` (e1..e5.py, float only). No existing file edited. Not a git repo.

Proved on paper (float-checked on the 363 non-reciprocal units of small_G.csv, 0 violations):
- Joint bound, no remainder, any m: |c_m| <= Lambda_m - 1/Lambda_m <= 2 sinh(M_m). Lambda_m = norm of the (m+1)x(m+1) triangular Toeplitz matrix of 1/B_out; M_m = top eigenvalue of the symmetric Toeplitz matrix (x; O_n/(2n)). Sharp at the limit point phi, 3.4 per cent off at Boyd.
- Theorem PS: that matrix is <= (log H) * integer-weighted Toeplitz matrix (d; w_n s_n), s_n = power sums of P. So log G >= log(phi)/(1 + eta), eta <= (2/d) sum_{n<=m} |s_n|. Proves Boyd for 94 of the 110 wedge polynomials in the data, and G >= phi when the top m coefficients of P vanish.
- Energy identity: sum sigma_K^2/K = 2 d log M - log|Res(P,P*)| - (positive cross terms) <= 2 d log M (no (k-1) log 2 loss).
- Theorem R: Boyd for every k with k+1 <= 0.2169 sqrt(d). Thresholds: k=3: 416, 4: 633, 5: 892, 6: 1195, 8: 1927, 20: 9895. Stated in m (first asymmetric index), so it covers any k when m is small.
NOT proved: linear range. It needs (H_s): sum_{n<=m} |s_n| < 0.07 d (roots of P equidistributed to 14 per cent at resolution m).
For boyd-f345: idea I5 in the file gives a certificate LP with a LINEAR objective per test polynomial (no Schur remainder): may make rows k >= 3 rigorous more simply than an interval Schur algorithm.
Dead: J1+ (tight-at-Boyd two-term bound) false for m >= 3; Lebedev-Milin (not pull-back invariant); box information; energy alone beyond sqrt(d).

## Second pass (same day): attack on (H_s), WEDGE-SCHUR.md section 9. Uses WEDGE-LENSES' Psi.
- Theorem W [proved, EQUALITY at Boyd]: if P*(w) B(w) = A(w) mod w^(m+1), A, B real, A(0) = B(0) = 1, degrees p, q, no zero in the open unit disc, then R^m |c_m| <= 2 sinh(L(1 + q/d)) + 2 sinh(L p/d). (Mirror: eps P and R^-m.) Proof: Psi * B(Rz)/B(z/R) and A(Rz)/A(z/R) are bounded by G R^q and R^p; Schur coefficient bound on each.
- Witt head: P* = prod (1 - w^delta)^g_delta, delta g_delta = pi_delta = sum_{e|delta} mu(delta/e) s_e, a MULTIPLE of delta. So the cost is sum_{delta<=m} |pi_delta|, not sum |s_n| (head 1 + w + ... + w^m: cost 1, not m). New missing lemma (H_pi): sum_{delta<=m} |pi_delta| < 0.14 d.
- Corollary Q [proved]: |s_n| <= 1 for n <= m  =>  Boyd for every d >= 21, any k, any m/d. |s_n| <= C: d > 7.1 K(C), K = 3, 19, 58, 139 for C = 1..4.
- Data: Theorem W + Witt head certifies 109/110 wedge polynomials (G4-type l^1 bounds and PS: 94).
- For WEDGE-LENSES: your G4 has an eigenvalue form, G - 1/G >= R^j |c_j| - 2 sinh(mu'), mu' = lambda_max of the symmetric Toeplitz matrix with entries -kap_n s_n/2; and Theorem W supersedes it for structured heads (gap heads (a, a+1) should be re-examined with it).
- Open: conjecture (E-quantum): integer Witt exponents force harmonics, sum_{n<=N} s_n^2/n >= c * cost * log(N/m); with the energy bound it would give a linear range. Only a loglog fragment is proved.

## Third pass (12 Dec) — LINEAR RANGE j <= d/53 (WEDGE-SCHUR.md section 10; code wedge_schur_code/e8.py, e9.py). Unrefereed, float checks.
- For wedge-lenses 10.4: clustering needs no quantisation and no inside-root statement. Use the OUTSIDE roots: each has depth <= L/d (the house), total x >= log theta.
- Lemma C (cap lemma) [proved]: O_m/m = int z^m d eta, eta = sum_out (dt on the radial segment from 1/conj(a) to a), positive, mass 2x. Poisson kernel k >= 0 + Harnack + positivity:
  sum_{m>=1} r1^m (O_m/m)^2 <= 2 L^2 H (1 + 4Nx/(e d)) - 2x^2,  r1 = exp(-1/N - 2L/d), H = (1 + 4LN/d) e^(4L/d)   (uses my Lemma E for sigma).
  So sum_{m<=N} (O_m/m)^2 = O(1) (about 0.6) instead of 4x^2 N. Since I_m = -O_m for m < j, the "singular-inner-like" inside parts cannot occur. 0 violations on data and 3000 random point sets (largest ratio 0.894).
- Theorem L [proved given your H*]: plug Lemma C into your U2 in place of |O_n| <= 2xn. Boyd for d >= d0(j): j=1..6: 53, 105, 157, 209, 260, 312; 10: 519; 100: 5182; d0(j)/j -> 51.8. So k <= d/53.
- Bottleneck now: the sigma part at first order (0.97 sqrt(tau)); O = 0 would give only d/48. To go further: (S2) |Psi_j - X| <= C sum l_m^2 with absolute C (your numerics 0.54; data max exactly 1/2), plus a bound for ONE integer, the sign-matched s_(-j) (< about 0.15 d). Please check that I use H*1 correctly: kap_j|s_j| + sqrt(1-G^-2) E > R^j - (G - 1/G), worst case L = L_B.
- Dead: integrality of s_m to pin O_m; dVP extension for S2; log(1+psi) expansion for S2.

## Fourth pass (12 Dec) — strip. WEDGE-SCHUR.md section 11; code e10-e14.py. Unrefereed, float.
- (S2) PROVED, Theorem H2: sum_{0<n<j} Psi_n^2 <= G^2 sum_{m<j} l_m^2, hence |Psi_j - X| <= G E ||l||. Proof: F = int l' Psi has F_n = -Psi_n (n<j) by Newton; Littlewood-Paley ||F||^2 = (2/pi) int |F'|^2 log(1/|z|) dA and |F'| <= G |l'|. No smallness condition (your 10.1 second-order form needed sum m l_m^2 < 1). Checked: 595 heads, largest ratios 0.31 / 0.56.
- Theorem L3: with H2 + Lemma C/D + YOUR Lemma T: j <= d/21.3 for every k <= d/3 (d/32 with Lemma E only). The only first-order cost left is kap_j |s_j|.
- (S1) trace cap: beta = alpha^j has all conjugates in |beta| <= R^j; Re beta + sum c_q log|Q_q(beta)| <= lam on the circle => |s_j| <= lam d (subharmonic; Res(P, Q_q(x^j)) != 0). LP (cyclotomic n <= 60 + 88 small units): lam = 0.142, 0.166, 0.194, 0.221, 0.287, 0.424 at tau = 0.047, 0.07, 0.10, 0.13, 0.20, 1/3; needed T(tau) = 0.179, 0.191, 0.207, 0.222, 0.260, 0.333. lam < T up to tau = 0.13.
- wedge-lenses: your open gap heads (a, a+1) of Theorem G1 are CLOSED by this [N]: empty head => s_j = -j p_j, cap needs (a+1) tau <= lam, fails for every a >= 1 (thin at a = 1, tau = 0.104: 0.208 vs 0.197). So all stretches Q(x^n) in the strip are done; the stretch-invariance obstruction of your 11.4 is gone for empty heads.
- Joint border with the cap: j <= d/18.
- Open: non-empty heads, d/18 < j < d/3: need sum_{m<j} s_m^2 in a window (about 0.02 to 0.04 d^2 at tau = 0.07) and c_j s_j >= about 0.16 d.
- Proposed split: wedge-lenses: sharpen H2(i) (true constant looks like 1, not G^2: |Psi| ~ 1 at depth 1/j) and the energy on the head; wedge-schur: the LP (more auxiliary polynomials, two frequencies j and 2j, exact certificate for a = 1) and the hybrid W + remainder (section 11.7, I23, unchecked). Exceptions P | Q(+-x^j) for the active small Q are not done.
- Dead: W with l^2 remainder via Newton on Psi*BB (is H*, A costs sqrt(j/3) too much); absorbing A on a smaller disc.

## Fifth pass (12 Dec) — WEDGE-SCHUR.md section 12; code e15-e18.py, certificates wedge_schur_code/e17_certs.json. Unrefereed, float.
- Gap heads (a, a+1): excluded for EVERY a >= 1 by 11 certificates (nodes tau = 0.047 .. 1/3, certified lam = 0.1409 .. 0.4227, Lipschitz cell bounds). Thinnest: a = 1, 2 tau_1 = 0.2088 vs 0.2043. Owed: exact arithmetic; exceptions P | Q(+-x^j), Q non-cyclotomic of degree <= 10 in the certificates.
- Richer LP (2682 auxiliary polynomials): converged, no gain. Split lemma [P]: inside conjugates pay only the unit-circle max: s_j/d <= lam_1 + (lam_rho - lam_1) x/L, x/L <= 1 - t. Crossing with T(tau) moves 0.13 -> 0.148. At 0.2: 0.275 vs T = 0.260; at 0.289: 0.339 vs 0.308.
- Hybrid W2 (A-half exact + l^2 remainder, complement of lenses' WH) checked on data to 1e-14: R^j|c_j| <= (Gam-1/Gam) + (R^p-R^-p) + M_j + a/(1-a) max M_n, a = sum kap_n|s_n^A| < 1.
- Dold window, for wedge-lenses' tree: xi = c_j s_j/j lies in [T/tau - eta, lam/tau] (eta = second-order head term), and s_j = -sum_{e|j,e<j} mu(j/e) s_e mod j. For tau >= 0.104 (lam/tau < 2): either s_j = c_j j exactly and the head is large (G E||l|| >= R^-j - theta^-1/2), or s_j is not a multiple of j and the head carries the residue on proper divisors of j (lattice head; prime j impossible for large d). No branching at index j.
- Suggested next (data, not an instruction): two-variable cap in gamma = alpha^(j/n) for lattice heads (I27); sharper H2 constant for branch (A).

## Sixth pass (12 Dec) — WEDGE-SCHUR.md section 13; code e19-e22.py. Unrefereed, float.
- Lattice heads (head of P* = H(w^delta) mod w^j, j = n delta) are EXACT at the house radius: Psi_(i delta) = [y^i] exp(-sum l_m y^m), Psi_j = X + [y^n] exp(...), l_i = 2 sinh(i u/n) tt_i/i, tt_i = Newton sums of H.
- Joint cap (tool for wedge-lenses' tree): gamma = alpha^delta, h = sum y_i Re g^i + sum c_q log|Q_q(g)|; sum y_i s_(i delta)/d <= tau max_{|g|=1} h + (1-tau) max_{|g|=e^(u/n)} h. LP in (y, c): e21.excl(v, n, tau, u) > 0 means the head with v_i = tt_i tau/n is excluded.
- Survivors of exact test + joint cap: n = 2: only p_(j/2) = +-1, p_j = 2, eps p_(d-j) = 1 (c_j = -1), tau in [0.156, 0.164], G > B^0.98 (Psi_j = 2 sinh u - 1). n = 3: 7 heads (slivers near 0.14 and 0.19-0.21). n = 4: 17 (coarse). Lists in section 13.3 / run e22.py.
- NEGATIVE: energy + all harmonics (s_2j, s_3j, ..) as constraints on the cap: not active, no gain. Harmonics matter only through the next integers of the tree.
- Proposal (data, not an instruction): one tree at the house radius with two tests per node: Schur parameters (yours) and the joint cap on the node's power sums (mine).

## Seventh pass (12 Dec) — combined tree at the house radius. WEDGE-SCHUR.md section 14; code e23.py (tests), e25.py (tree), e24.py (sanity). Float, grid in (tau, G).
- Node of depth N: integer strings a_1..a_N (p_(i delta)), b_1..b_N (eps p_(d - i delta)), a_i = b_i for i < n, b_n != a_n. Psi = exp(sum (tt_i e^(-iu/n) - tb_i e^(iu/n)) y^i/i), depends on (tau, L, n) only. Tests: Schur parameters of Psi/G; single cap on tt_N (makes branching finite); joint cap on (tt_1..tt_N) from depth n.
- Sanity: 305 data polynomials pass all tests at their own (tau, G).
- Result on the grid tau in [1/18, 0.288], G from B to B^0.74: n = 2: 2 nodes at depth 2, 0 at depth 3. n = 3: 6, 4, 2, 0 (depth 6). n = 4: 20, 11, 2, 2, 0 (depth 8). n = 5: 90, 19, 4, 4, 3, 0 (depth 10). So every lattice node with n <= 5 dies by depth 2n.
- Ablation: with the joint cap off, n = 2 dies only at depth 8 and n = 3 is alive at depth 9 (16 nodes). wedge-lenses: if your tree has Schur tests only, add e25.excl (joint cap); it is what kills the persistent branches.
- Not covered: grid gaps, exact arithmetic, exceptions P | Q(x^delta), off-lattice coefficients between j and 2j, n >= 6 (symmetric heads grow x6-7 per level: 11, 113, 1547, 16465).
- Next idea (I35): the n = 1 tree with the Schur window widened by the H2 bound G E||l||, to cover all small heads at once.

## Eighth pass (12 Dec) — perturbed empty-head tree, every j at once. WEDGE-SCHUR.md section 15; code e26.py, e27b.py, e28b.py, e29.py, e30.py. Float, grids.
- Hypothesis (L2j): f = 1 + c1 z^j + c2 z^(2j) mod z^(2j+1) (no asymmetric coefficient strictly between j and 2j; such a coefficient acts at order 1 and is another branch).
- Lemma P2 [P]: Psi_j = X1 - F1, Psi_2j = X2 + X1 Psi_j/2 - F2, |F1| <= G lam_h^2, |F2| <= G(1+|X1|) lam^2 (lam = l^2 size of the symmetric part off the lattice below 2j). Rotation average => Schur test on (1, Psi_j, Psi_2j) alone. Checked on 5621 polynomials.
- Tree at depth 2 with real s_j/d, s_2j/d in the joint-cap polygon: nothing survives at lam = 0 (no quantisation needed). Thresholds lam_0(tau): 0.237 (0.056), 0.212 (0.115), 0.169 (0.175), 0.119 (0.235), 0.037 (0.288). Only the Boyd branch (c1, c2) = (-1, 0) revives first; all other branches need lam > 0.32.
- Energy allows lam up to 0.27 (tau = 0.056) .. 1.36 (0.288): no unconditional closure.
- wedge-lenses: your conjectured constant 0.17 (in place of G = 1.52 in H2) would triple lam_0. wedge-tradeoff: the surviving branch is exactly "f follows Boyd's series"; irregular exits at j + r are not covered here.
- Depth 3 gives nothing more on the Boyd branch.

## Ninth pass (12 Dec) — irregular branches at the house radius; Dold residue. WEDGE-SCHUR.md section 16; code e31.py, e32.py, e33.py (caps to radius 1.30), e27c.py. Float, grids.
- Two-generator compression (house-radius form of wedge-tradeoff's strip, points (q,p) in {0,1}^2 = indices 0, r, j, j+r): C = [g 0 0 0; Phi_r g 0 0; Phi_j Phi_(j-r) g 0; Phi_(j+r) Phi_j Phi_r g] is a contraction. Exact for the sparse jet: |Psi_(j+r)| <= S(1 - Psi_j^2/S^2), independent of r.
- Lemma P-irr [P]: f = 1 + c1 z^j + e z^(j+r) mod z^(j+r+1). Psi_(j+r) = X_r - l_r X_1 + O(lam^2): one head coefficient (l_r) enters at first order. Nominal C has norm <= 1 + 3.54 lam^2 + lam^3. Checked on 7958 polynomials.
- Irregular nodes are WEAK at the house radius: X_r = e R^(j+r) - kap s_(j+r) cannot be small (would need s_(j+r) > d). Thresholds: dead for lam <= 0.206 (tau 0.056), 0.19 (0.145-0.19), 0.16 (0.235-0.265), 0.15 (0.288), nearly independent of r/j. Needs certified caps beyond radius 1.151 (added, e33_certs.json).
- Dold residue in the perturbed regular tree: no change of thresholds (reason: the surviving branch is Boyd's, xi near the integer 1; residue radius exceeds 1/2 at lam = 0.42 tau).
- Every f is now covered by (L2j) or (Ljr); the strip is reduced to symmetric parts below 2j of l^2 size above 0.04 (tau 0.288) .. 0.21 (tau 1/18). The energy still allows them.

## Tenth pass (12 Dec) — head-energy bound improving with tau: NOT found. WEDGE-SCHUR.md section 17; code e34.py, e35.py.
- Needed window budget (units of d) for the thresholds: 0.70 (tau 0.056), 0.34 (0.10), 0.17 (0.145), 0.09 (0.19), 0.04 (0.235), 0.003 (0.288). Available after Lemma T: 2x - D = 0.4 to 0.5 (Poisson size). So energy alone is dead for tau > 0.1.
- Head anatomy: l_m = (2/m) sum_i sinh(m lam_i) cos(m phi_i); outside part has total depth eps = (1-t)L - x <= 0.098 .. 0 (flatness, improves with t); the rest is the k inside roots. Data: 9 wedge polynomials with non-empty head have lam up to 3.9 lam_0 at G about 2: only G < B can exclude large heads.
- Forced lattice term: sigma_j^2/j >= d (T - G lam^2/K1 - tau om1)^2/tau is part of the window energy and not of the head. Gives lam <= 0.11 / 0.21 at tau 0.056 / 0.10 for small heads, but self-consistently no gain (a large head removes the requirement on s_j).
- Universal optimality (Cohn-Kumar, from memory): equal-radius budget 2x - 2 log theta <= 2 L_B (1/3 - t), exact at Boyd (theta^-2 = 1 - theta^-3). Needs a two-radius version; Boyd's energy is 0.5328 d (0.108 d at K = k, 0.425 d above 2k).
- F_1, F_2 of Lemma P2 are convolutions ([z^j] l^2), not norms: only j-coherent (lattice-like) heads reach the bound.
- Remaining statement = angular equidistribution of the depth-weighted inside roots up to frequency 2j (lenses 10.4 / 15.5; tradeoff flatness).
- Irregular tree with Dold residue: 0.206, 0.197, 0.188 at tau 0.056, 0.10, 0.145 (unchanged); stopped there.

## Eleventh pass (12 Dec) — coherence. PAUSED after this. WEDGE-SCHUR.md section 18 (18.6 = state at the pause); code e36.py, e37.py, e38.py.
- Exact: under (L2j) the head enters only through C1 = [z^j] exp(-l), C2 = [z^2j] exp(-l): Psi_j = X1 + C1, Psi_2j = X2 + X1^2/2 + X1 C1 + C2. Tree alive only for c1 C1 < 0 with |C1| >= 0.123 (tau 0.056) .. 0.004 (0.288) (or C2 <= -0.24 .. -0.014 for tau >= 0.19).
- Second order: C1 = (l*l)_j/2 ~ (2L^2/d^2)(s*s)_j, integer autoconvolution; (s*s)_j = [w^j](w^2 P*''/P*) + (j-1) s_j. Weighted bound |(s*s)_j| <= (j/2) sum s_m^2/m: 6 times better than P2.
- With it the regular branch is dead at second order for tau <= 0.16 (margin factor mu = 8, 3.6, 2.0, 1.47, 1.09 at tau = 0.056, 0.10, 0.13, 0.145, 0.16; fails from 0.175).
- Not a proof: remainder |C1 - (l*l)_j/2| <= lam_h^2 psi(s), psi(s) = (e^s - 1 - s - s^2/2)/s^2, s = sup of the head symbol on the circle. Needed: s <= 3.4, 2.1, 1.07, 0.6, 0.12 at those tau. The sup is the partial Fourier sum of the depth measure = lenses' rho_max / deep-inside-root statement. Energy gives only sum|l_m| <= 0.53 tau sqrt(d).
- Open in one line: bound the sup of the order-2j partial Fourier sum of the depth measure for tau <= 0.16; for tau > 0.16 even the second-order bound for C2 is too weak.
