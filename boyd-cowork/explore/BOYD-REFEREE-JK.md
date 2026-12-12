Status: DONE (independent referee of BOYD-JK.md, one AI session, 12 Dec 2026). Theorems 1, 2, 2', 2'', 3 and Propositions 4, 5: proofs CORRECT (no gap found; 0 failures in my own tests). Item 6 and the data section built on it are WRONG: the "new wedge minimum 1.75488 at d = 16, k = 5" is (x+1)^4 (x^12 - x^8 + 1), reducible, with a 4-fold root ON the unit circle; 38 of the 156 "wedge polynomials" are such artifacts. Boyd's conjecture is NOT proved; nothing here changes that.

Labels: [P-ref] I re-derived the proof by hand and found it correct / [N-ref] checked by my own code / [not rechecked].
My code (independent of jk_code; each run < 15 s): `explore/refjk_code/` (`t6.py`, `audit156.py`, `t3.py`, `t3b.py`, `t12.py`, `t45.py`, `t7.py`).
The only file of theirs I read as data is `jk_code/data/w1_wedge_d26.json` (their extract of W1's survivors); everything about it was recomputed.

## Verdict table

| # | Item | Verdict | Remark |
|---|---|---|---|
| 1 | Theorem 1 (signed Hermite-Biehler, k = j + #negative masses) | correct | turn count right; [N-ref] 2,611 random real signed data sets (non-integer C, j = 1..4, c != 1), 8,512 integer cases: 0 failures |
| 2 | Theorem 2 (even l_i, integer moments, odd m_0) | correct | parity step right; [N-ref] exact power-series check on 8,512 + 118 polynomials: 0 failures |
| 2' | "Which data occur" | correct | [N-ref] all 3,248 data with d <= 13: the 1,376 allowed ones each produced a class member by the proof's construction, the 1,872 excluded ones violate (a) or (b) |
| 3 | m_0 = 1 classification (Theorem 2'') | correct | [N-ref] 76 built members with m_0 = 1 all have the stated form; converse: 4,000 random (lam, N, signs), k inside roots every time |
| 4 | Theorem 3 (five-term family) | correct; complete for all N, k, signs | constants all confirmed; the six small cases are [N] in their text but follow rigorously from their own Proposition 4 (see below), so the theorem can be labelled [P] + constants |
| 5 | Propositions 4, 5 | correct | small wording slips only (below) |
| 6 | "Exhaustive wedge minimum 1.75488 at d = 16, k = 5" | WRONG | polynomial is (x+1)^4 (x^12 - x^8 + 1); see section 6 |
| D1, 5.4 | Data table "156 wedge polynomials, 92 primitive" | WRONG counts | 38 of 156 are (x +- 1)^m Q with m = 3, 4, 5: not wedge polynomials. Correct: 118 (54 primitive) |

## 1. Theorem 1  [P-ref: correct]
Checked line by line.
- Lemma 1.1: (z^j C)* = z^j C* needs d - j - N = j: true. C(0) = -eps follows.
- Lemma 1.2: local form (zeta+z)/(zeta-z) = i cot(tau/2) ~ 2i/tau at z = zeta e^(i tau), so psi ~ 2 m/tau: right. l_0 = 0 follows from oddness.
- Turn count: T(cot(x/2)) = e^(-ix) is right (i cos + sin = i e^(-ix/2), i cos - sin = i e^(ix/2)); psi increasing means one anticlockwise turn.
  Arc from zeta_1 to zeta_2: psi starts at sign(m_1)(+inf), ends at sign(m_2)(-inf). The path of psi lives on a line, so the number of turns of T(psi) depends only on the end points: (+,+) -> -1, (-,-) -> +1, mixed -> 0. Right.
  2p = 2x + m, 2q = 2y + m; winding of P/P* = y - x = q - p = 2 k_in - d; with p + q = d - 2j: k_in = j + q. Right.
  Works also for N = 1 (one arc from the pole to itself).
- Only remark: the statement uses P real; integrality is not used. No gap.

## 2. Theorem 2 and 2'  [P-ref: correct]
- Parity step: S = U + 2 eps P* = sigma z^j C mod 2; C(0) = +-1 so S/C in Z[[z]] and S/C = z^j mod 2. Comparing with the expansion of L + sum m (1 + 2 sum zeta^-i z^i): l_i = -sigma [z^(j-i)] even, mu_0 = sigma [z^j] odd, l_i + 2 mu_i = sigma [z^(j+i)] even and l_i even, hence mu_i integer. Right. l_j = -sigma 2 eps / C(0) = 2 sigma since C(0) = -eps. Right.
- Squarefreeness of C is not needed for the integrality of S/C, only for "masses" to make sense.
- Theorem 2': necessity is a two-line parity/symmetry statement; sufficiency: I re-derived D* = eps D for D = 2zC' - NC and the uniform mass shift -2K/sigma. Right. The construction was run for every datum with d <= 13 (above).
- Finiteness under G <= G_0 is for fixed d (fixed datum); fine as stated.

## 3. m_0 = 1 (Theorem 2'')  [P-ref: correct]
|mu_i| <= mu_0 = 1, periodicity, least i_0 with mu_(i_0) = +-1, support in {zeta^(i_0) = c}, vanishing of mu_i for 0 < i < i_0 gives uniform measure on that coset (Fourier inversion on Z/i_0): right. Converse recomputed by hand: P - cP* = c c' z^k (z^N - c), S(zeta) = -2 c' zeta^k, mass = 1/N. Right. (c = eps, sigma = c c'.)

## 4. Theorem 3  [P-ref: correct and complete]
- Step 0 and (3.1): right.
- Step 1: sign bookkeeping under z -> -z recomputed: (z^N - (-1)^N c)(z^(2k) - 1) - (-1)^(N+k) c' z^k. After dividing out g = gcd(N,k): c' = -1 with N + k odd goes to c' = +1; c' = -1 with N + k even forces N, k both odd, and z -> -z flips c. So cases (i) and (ii) exhaust everything.
- Are even k covered? YES. Case (ii) has k odd by construction; every coprime pair with k even has N odd, N + k odd, and lands in case (i) (any c'), which needs no restriction on k or N. Non-coprime pairs reduce first.
- Case (i): Y'(t)/(2b) formula right; tanh(b/2) = 0.20783 < 1/2; Y(1/2) = 4 sinh(b/2) = 0.8498663378 [N-ref]. P < 0 on [1, B^(1/d)], P(1) = -1, so a real root beyond B^(1/d). Strict. Right.
- Case (ii): factorisation P = -E (1 - z^N q(z^k)) right; |q|^2 = 4 sin^2/(1 + 4 sin^2) on the circle right; M(E) = phi right; termwise mean is legitimate (|z^N q| <= 2/sqrt5 < 1, uniform convergence); only m = k m' contributes when gcd(N,k) = 1; Cauchy on |v| = rho in (1/phi, 1] gives |q_(km',-Nm')| <= (rho^N mu(rho)^k)^m'. (3.2) right.
  [N-ref] Laurent coefficients by FFT: max |coef| / bound = 0.544 <= 1 over 34 pairs, 59 terms each; log M(P) = log phi + series to 6e-12.
- Monotonicity: log phi + (1/k) log(1 - a^k), a < 1, is increasing in k (both factors move the right way): right. For fixed k and rho < 1 the right side of (3.2) is increasing in N: right.
- Constants [N-ref]: mu(1) = 0.8944272 (= 2/sqrt5 exactly), mu(0.9) = 0.8996422, mu(0.85) = 0.9079447, mu(0.8) = 0.9265213 (grid 4e5 + local refinement; crude Lipschitz upper bounds 0.8944429, 0.8996676, 0.9079798, 0.9265745 change nothing). k = 9, rho = 1: 0.430515 > b = 0.421799 (k = 7 gives 0.3937, k = 8 gives 0.4153, so 9 is the first that works). Thresholds N >= 27, 15, 8, 4 for k = 1, 3, 5, 7 at rho = 0.9: confirmed (tightest: k = 5, N = 8: 0.42268 vs b = 0.42180). Below the thresholds exactly six pairs fail (3.2): (1,1), (3,1), (5,1), (7,1), (9,1), (1,3); smallest margin of the others 0.00892. A wider scan (all odd coprime pairs, k <= 41, N < 400) finds the same six and no others.
- Six cases [N-ref, 40 digits]: G = 1.5247025799, 1.7753233670, 2.0745607131, 2.3962324621, 2.8654327185, 1.8617083866 (their last one is printed ...867; the value is 1.86170838664907, a last-digit slip).
- IMPROVEMENT: the five non-trivial small cases need no root finding. Their Proposition 4 with (3.1) gives G >= (1/u*)^((N+2k)/(N+k)) = 1.5819, 1.6615, 1.6863, 1.6864 for (3,1), (5,1), (7,1), (9,1) and 1.5703 for (1,3), all > B; and (1,1) is the equality case, known exactly. So Theorem 3 is [P] up to the verified constants.
- Equality statement: right (after reduction only the pair (1,1) in case (ii) gives equality; all other bounds are strict).
- [N-ref] all 3,968 members with d <= 64 (every N, k, all four signs, coprime or not): exactly k roots inside, none within 1e-7 of the circle, G >= B, and G = B (to 1e-7) exactly for the 42 members with N = k, c' = -1.
- Extra check of mine: Boyd's conjecture is about irreducible polynomials, and house^d of a reducible P says nothing about its factors. All 976 family members with gcd(N,k) = 1 and d <= 40 are irreducible over Q, so the theorem is not vacuous there. Irreducibility for all (N,k) is not proved (nor claimed) in BOYD-JK.md; Theorem 3 should be read as a statement about P itself.

## 5. Propositions 4 and 5  [P-ref: correct]
- P4: algebra beta = c z^N = 1 + 2/L at an inside root, s = 1/(1-w) on the circle with diameter [1/(1+r), 1/(1-r)], confocal-ellipse argument (level sets of Re arcsinh(s/2); the open ellipse through s_0 lies in Re s < s_0): right. The u*-equation has exactly one root in (0,1) for every N/k on my grid, so "largest root" is harmless.
  [N-ref] 3,480 members (d <= 60): no violation of |alpha|^k <= u* nor of M >= 1/u*. Table of 1/u*: 1.28116, 1.30132, 1.32472, 1.35110, 1.38028, 1.44327, 1.54522, 1.61198 confirmed; limits 1.2807764 = 4/(sqrt17 - 1) and phi.
  Wording: "sharp for k = 1" holds for one sign pattern only (N odd: c' = -1; N even: c = -1), e.g. (N,k) = (1,1), c' = +1 has M = 2.247, not 1.3247. The window where P4 + (3.1) fails is 1 < N/k < 1.5485 (they say 1.6: safe); the worst miss is 0.00171 in log G = 0.00119 in log M (their "0.0012" is the log M figure).
- P5: identity re-derived; "1 - beta has positive real part, hence is outer" is the right reason for mean log|1 - beta| = log(2/(m_0+1)). M_L >= sqrt2 via convexity and M(A_L) >= 1: right. Pure L: M_L = phi, kappa = 2/sqrt5, constant 0.0854102; 0.0854102 * 18 = 1.5374 > B, 0.0854102 * 16 = 1.3666 < B, so "m_0 >= 17" is exactly right.
  [N-ref] 400 random class members (real masses, m_0 arbitrary, pure and non-pure L): identity to 3e-6 (quadrature), bounds hold.

## 6. The d = 16 "wedge minimum"  [WRONG]
P = x^16 + 4x^15 + 6x^14 + 4x^13 - 4x^11 - 6x^10 - 4x^9 - x^8 + x^4 + 4x^3 + 6x^2 + 4x + 1 = (x + 1)^4 (x^12 - x^8 + 1)  (exact, sympy).
- Roots: -1 four times (ON the circle); the 12 roots of x^12 - x^8 + 1, i.e. fourth roots of the roots of Boyd's z^3 - z^2 + 1: 4 of modulus 0.93211 inside, 8 of modulus 1.03578 outside.
- A double-precision root finder splits the 4-fold root into four roots of modulus 0.99974, 1.0000002, 1.0000002, 1.00026; that is the source of "k = 5, no root on the circle, defect 1".
- house = 1.0357750083, house^16 = 1.75488 = B^(4/3). True k is 4 (plus 4 roots on the circle).
- Irreducible factors: x + 1 (cyclotomic, G = 1) and x^12 - x^8 + 1 (irreducible; d = 12, k = 4 = d/3, non-reciprocal, G = 1.5247025799 = theta^(3/2) exactly). This is Boyd's known extremal on the EDGE k = d/3, not a wedge polynomial.
- So the statement "exhaustive wedge minimum for d <= 26 is 1.75488" is false. Among the 156 listed polynomials exactly 38 are reducible, every one of them (x - 1)^m Q or (x + 1)^m Q with m in {3, 4, 5} and Q irreducible; these 38 are precisely the "38 cases where W has repeated cyclotomic factors". Lower multiplicities were (rightly) rejected by their on-circle test; multiplicity >= 3 slips through because the float roots move by about 1e-16^(1/m).
- After removing them: 118 genuine irreducible wedge polynomials with G <= 2.1, d <= 26 (54 primitive). Their minimum is 1.77532 (the quintic x^5 - x^3 - x^2 + x + 1 at x^2..x^5 and mirrors), then 1.79173 (x^8 + x^7 + x^4 - x^2 + 1 and compositions), 1.84242 (d = 11). So W3's 1.7753 stands and Conjecture W is NOT contradicted by this datum.
- Corrected per-degree wedge minima: d = 13: 1.97437 (not 1.8391 = B^(13/9) from (x+-1)^4 Boyd(x^3)); 16: 1.79173 (not 1.7549); 18: 2.04902 (not 1.9913); 23: 2.05790 (not 1.9349). Other degrees in their list agree with mine (8: 1.79173, 10: 1.77532, 11: 1.84242, 14: 1.99328, 15, 20, 25: 1.77532, 19: 1.97289, 21: 2.00552, 22: 1.84242, 24: 1.79173, 26: 1.97437).
- Corrected table 5.4 (genuine only): wedge 118 / primitive 54; class (defect 0) 44 (37%) / 2; defect 1..7: 8, 18, 18, 18, 6, 4, 2 / primitive 8, 12, 12, 10, 6, 2, 2; class members m_0 = 1: 16, m_0 = 3: 28.
- What survives of D1, and is now cleaner: for ALL 118 genuine wedge polynomials |c_j| = 1 and W is a SQUAREFREE product of cyclotomic polynomials (118 of 118); defect = number of negative masses (118 of 118); m_0 = 1 for all 74 with defect >= 1. The "higher-order poles" item of section 4 ("Simple roots ... Not done") is an artifact of the 38 bad rows and can be dropped for this data range.
- Consequence for W1: the float survivor lists contain products (x +- 1)^m Q, m >= 3; they must be factored exactly before being called survivors of the wedge (STATE says W1 does certify by PARI; the JK session read the uncertified lists).
- Consequence for STATE.md: the W5 log line "Exhaustive wedge minimum seen: 1.75488 at d = 16, k = 5 (defect 1), below W3's 1.7753" is false, and "44/156 ... 2/92 primitive ... ALL 156 ... (118 squarefree ...)" should read 44/118, 2/54, all 118 squarefree.

## 7. Smaller points
- Section 4 example x^8 + x^7 + x^4 - x^2 + 1: confirmed (j = 1, k = 2, masses 0.2 on the primitive 5th roots, 0.5 at -1, -0.3 at 1; moments [5|i] + [2|i] - 1).
- Not rechecked: tables 5.1-5.3 (box enumerations), the six survivors with G just above 2.1, dead ends 3-9, the d = 11 period-12 example.
- The status line and section 6 of BOYD-JK.md are otherwise honest: thin family, class not proved, wedge not closed. The share figures there (28%, 2 of 92) should become 37% and 2 of 54.

## 8. Most serious problem
Item 6: a reducible polynomial with a 4-fold root on the unit circle was reported as a new exhaustive wedge minimum (and 37 more like it were counted as wedge polynomials), because roots were located in floating point without exact factoring. No theorem of BOYD-JK.md depends on it; the data table, D1's counts and one STATE.md log line do.
