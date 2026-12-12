Status: W7 constants audit, one full pass FINISHED (12 Dec 2026, one AI session, unrefereed). Every number in the eight explore files was traced to what it is, or listed as unexplained. Boyd's conjecture is NOT proved; nothing here changes that. New by-products: (i) Proposition 4 of BOYD-JK reads M - 1/M >= 1/(1 + M^(-r)), r = (d - 2k)/k, and this single curve passes through theta (r = 1), every reversed Pisot number of the family x^n (x^2 - x - 1) + x^2 - 1 (r = n), (1 + sqrt 17)/4 (r -> 0) and phi (r -> infinity); as a conjecture for ALL non-reciprocal units it has 0 violations and exact equality on that family in all enumerated data [N]; (ii) W2's main inequality at Boyd's family is literally the identity theta^-2 + theta^-3 = 1; (iii) seven decimals of the notes are one number, theta^-2 or theta^-3; (iv) six corrections to other files (section 6).

Labels: [A] derived: closed form or defining equation, value recomputed here to 30+ digits. [B] identified here: the source gave a decimal only; closed form found and re-derived from the source's definition. [C] unexplained (section 8). [D] arbitrary choice (section 7). [N] numerical. Sample sizes, run times and file counts are bookkeeping, not constants, and are not listed.
Code (mpmath 40 digits, sympy exact; each run under 10 s): `explore/const_code/c1_core.py` (closed forms), `c2_polys.py` (named polynomials: G, M, k, flatness, resultant, minimal polynomial of house^2), `c3_thresholds.py` (thresholds defined by equations, identification attempts), `c4_tradeoff.py` (tightness at Boyd's family; all height-1 units of degree <= 11), `c5_cstar.py` (test of the curve (i)), `c6_misc.py`.
I did not edit any other agent's file.

---------------------------------------------------------------------------------------------------

## 1. Named quantities

- theta: the real root of x^3 = x + 1 (1.32471795724474602596). Smallest Pisot number; Smyth's minimum of M over non-reciprocal P.
- phi: phi^2 = phi + 1. lambda: Lehmer's number, the real root > 1 of x^10 + x^9 - x^7 - x^6 - x^5 - x^4 - x^3 + x + 1 (1.17628081825991750654).
- d = degree, k = number of contracting roots, n = d - k = number of expanding roots, t = k/d, r = (d - 2k)/k = 1/t - 2 (expanding surplus per contracting root; in BOYD-JK's families r = N/k).
- M = Mahler measure, H = house, G = H^d. delta(M) := M - 1/M = 2 sinh(log M). This one function carries most constants below: for the inside Blaschke product g, delta(M) = (1 - |g(0)|^2)/|g(0)| is the Schur / Schwarz-Pick bound of BOYD-F Lemma 3 and the "M - 1/M" of the cows.
- Flat: all expanding roots on one circle; then and only then G = M^(d/n).
- Boyd's bound B = theta^(3/2) (1.52470257992985177016): the exponent 3/2 is d/n at k = d/3, the base is Smyth's minimum. B^2 = theta^3 = theta + 1; B is the positive root of y^6 - 3y^4 + 2y^2 - 1. log B = (3/2) log theta (0.42179936148444276977).
- Consequences of theta^3 = theta + 1 used repeatedly (all verified to 40 digits):
  theta^-2 = theta - 1/theta = delta(theta) (0.56984029099805326591);  theta^-3 = 1/(theta + 1) = 1/B^2 = 1 - theta^-2 (0.43015970900194673409);  theta^-2 + theta^-3 = 1;  delta(theta) = 1/(1 + 1/theta).

---------------------------------------------------------------------------------------------------

## 2. The statements, rewritten in named quantities only

Setting: P monic in Z[x], P(0) = +-1, non-reciprocal, no root on the unit circle (automatic if irreducible).

- Flat inequality [P]: G >= M^(d/n) = M^(1/(1 - t)), equality iff flat.
- Smyth [C2]: M >= theta. Theorem A: G >= theta^(1/(1 - t)), which is >= theta^(3/2) iff t >= 1/3.
- MAIN OPEN STATEMENT (the wedge): for 2/d <= t < 1/3, G >= theta^(3/2). Sufficient: the trade-off form (T) log M >= (1 - t) (3/2) log theta. (T) implies the wedge; the converse is not automatic (INTUITION sec. 1 writes "<=>": only "<=" is proved). (T) has no violation among all irreducible height-1 units of degree <= 11 nor in W1's lists (G <= 2.1, d <= 29); off the edge t = 1/3 the nearest case is x^4 - x - 1 and its images x^(4m) - x^m - 1 (t = 1/4), with log M/((1 - t) log B) = 8 log M_4/(9 log theta) (1.01876), M_4 the real root of x^4 = x^3 + 1 (second smallest Pisot number): margin 1.9 per cent [N].
- Top edge (BOYD-WEDGE R5, given [C2]): the wedge holds for t >= 1 - (2/3) log theta_2/log theta (0.33286751488913), theta_2 defined by theta_2^2 + theta_2^-2 = (5 + sqrt 185)/8.
- k = 2 (BOYD-F, W2b): holds for every d >= 41 by certificates; d <= 40 by W1's search.
- Five-term family (BOYD-JK Theorem 3): P = (z^N - c)(z^(2k) - 1) - c' z^k satisfies G >= theta^(3/2), equality iff r = N/k = 1 and c' = -1.
- BOYD-JK Proposition 4 in named form [P for the five-term family]: delta(M) >= 1/(1 + M^(-r)). At r = 1 this is delta(M) >= 1/(1 + 1/M), whose equality case is exactly x^3 = x + 1.
- CANDIDATE SHARP CURVE (C*) [N, new here; a conjecture, not a theorem]: for every non-reciprocal unit with k < d/2, delta(M) >= 1/(1 + M^(-r)), r = (d - 2k)/k. Evidence: all irreducible height-1 units, d <= 11, minimum of M for each (d, k): 0 violations, EQUALITY for every (d, 1) with d = 3..11 (the reversed Pisot polynomials x^(d-2)(x^2 - x - 1) + x^2 - 1) and for their images under x -> x^m; next-smallest ratio log M/log M*(r) is 1.068 (non-integer r). W1's 307 non-reciprocal units with G <= 2.1, d <= 29: 0 violations, equality exactly at (d, k) = (3m, m), (5m, m), (7m, m). For t > 1/3 (r < 1) (C*) is weaker than Smyth, hence true. For k = 1 it says "the smallest Pisot unit of degree d is the root of x^(d-2)(x^2 - x - 1) + x^2 - 1", which probably follows from the Dufresnoy-Pisot list [C2, from memory, not checked]. For non-integer r the curve is probably not sharp.
- What (C*) would give: with the flat inequality, G >= M*(r)^((r+2)/(r+1)), which is >= theta^(3/2) for r <= 1 and for r >= r_0 (1.54888801102410873938; root of M*(r)^((r+2)/(r+1)) = theta^(3/2)), i.e. for t <= 1/(2 + r_0) (0.28178). In the window 1/(2 + r_0) < t < 1/3 it misses by at most 0.00171204 in log G (at r = 1.25966). So under (C*) and R5 a counterexample to Boyd would need 0.28178 < t < 0.33287, be within 0.17 per cent of flat and within 0.12 per cent of the curve in log M. (C*) and (T) are not comparable: (C*) is the stronger one outside that window, (T) inside.
- Reciprocal side (s = share of roots off the circle): G >= M^(2/s) (equality iff flat). Boyd can fail only if log M < (3s/4) log theta; with Voutier, never when the number of roots off the circle is <= d (log log d/log d)^3/(3 log theta); under Lehmer, never when s <= 4 log lambda/(3 log theta) (0.76983337024).
- Scale d log H: Dimitrov (log 2)/4 < Smyth-via-flat log theta < Dimitrov Thm 6 (log 2)/2 < Boyd (3/2) log theta < Pritsker (1/2) log(1 + sqrt 2) = (1/2) arcsinh 1 < alternating hedgehog log((sqrt 17 - 1)/2) < log phi < (1/2) log 3 (Theorem F limit) < log 2.

---------------------------------------------------------------------------------------------------

## 3. The ledger

Files: WE = BOYD-WEDGE.md, RF = BOYD-REFEREE.md, JK = BOYD-JK.md, RJ = BOYD-REFEREE-JK.md, RC = BOYD-RECIP.md, F = BOYD-F.md, SE = BOYD-SEARCH.md, IN = INTUITION.md, ST = STATE.md.

### 3.1 theta, B and their disguises

| # | Constant as written | Where | What it is (decimal once) | Status |
|---|---|---|---|---|
| 1 | 1.3247... | all | theta, x^3 = x + 1 (1.32471795724474602596) | [A] |
| 2 | 1.5247..., exponent "1.5" | all | theta^(3/2); 3/2 = d/n at k = d/3; root of y^6 - 3y^4 + 2y^2 - 1 | [A] |
| 3 | 0.4218, 0.421799 | all | (3/2) log theta (0.42179936148444276977) | [A] |
| 4 | 0.2812, "L = 0.28" | IN 6, WE dead end 4 | log theta (0.28119957432296184651) | [A] |
| 5 | 0.5698, 0.56984, "0.57" | WE 4c (M - 1/M of Boyd; resonance at t = 1/3), RF 3 | theta^-2 = delta(theta) = \|inside root\|^n of Boyd's family. Two different definitions in WE 4c (M - 1/M and M^(-(1-t)/t)) give the same number because theta^-2 = theta - 1/theta | [B] |
| 6 | 0.43016, 0.4302 | F 4 (\|O_1\| of the cubic), WE dead end 4 (1 - M^-2 at M = theta) | theta^-3 = 1/B^2 = 1/(theta + 1) = 1 - theta^-2 | [B] |
| 7 | 0.86032, 1.29048 | F 4 (\|O_2\|, \|O_3\| at x^6 + x^4 - 1, x^9 + x^6 - 1) | 2 theta^-3, 3 theta^-3: in general \|O_m\| = m theta^-3 on Boyd's family | [B] |
| 8 | 1.13968 | F 4 (4 sinh x) | 2 theta^-2 = 2 delta(theta). With row 7: m = m theta^-2 + m theta^-3, the identity theta^3 = theta + 1 | [B] |
| 9 | 0.4245 | WE dead end 4 | 2 log(theta)/theta (0.42454255682896); the source's sinh x/x factor is 1 to 5 digits | [B] |
| 10 | 0.153, 0.1536 | WE R3, RF | 1 - 3 (sqrt theta - 1/sqrt theta) = 1 - 6 sinh((log theta)/2) (0.15361910972485) | [B] |
| 11 | "0.44 j" | RF 2 | 1 - 2 (sqrt theta - 1/sqrt theta) (0.43574607314990) | [B] |
| 12 | 0.8436 | WE R3 | 2 log B = 3 log theta | [A] |
| 13 | 0.849866, 0.8498663378 | JK Thm 3, RJ | 4 sinh((log B)/2) = 2 (theta^(3/4) - theta^(-3/4)) = 2 delta(sqrt B) (0.84986633778964145653) | [A] |
| 14 | 0.20783 | RJ | tanh((log B)/2) = (B - 1)/(B + 1) | [A] |
| 15 | 1.23479, 1.2348 | RC R1, ST | sqrt B = theta^(3/4) (1.23478847578435545187) | [A] |
| 16 | 1.1854; 4.7416 | RC R1' | 1/(3 log theta) = 1/(2 log B) (1.18539771667824); 4/(3 log theta) | [B] |
| 17 | 1.75488; 1.8391 | JK 5.4, RJ 6 | theta^2 = B^(4/3) and B^(13/9): house^d of (x +- 1)^m times Boyd's extremal, degree ratio d/d' (artifacts, not minima) | [B] |
| 18 | 0.57 (Szego floor, low end) | SE 2c | 1 - 1/1.5248^2 (0.56990), i.e. theta^-2 up to the search padding | [B] |
| 19 | 0.8688 (implicit) | F 9 corner x -> L_B | B - 1/B = delta(B) (0.86883696183271): the Schur term alone at the corner; budget left 1 - delta(B) (0.13116) | [A] |

### 3.2 Square-root and logarithm constants

| # | Constant | Where | What it is | Status |
|---|---|---|---|---|
| 20 | 1.1892; 1.4142; 1.297 | WE, ST | 2^(1/4) (Dimitrov); sqrt 2 (Dimitrov Thm 6, He, cow (b) at t -> 0: M^2 - 1 = 1); 2^(3/8) = 2^(1/(4(1-t))) at t = 1/3 | [A] |
| 21 | 1.5538, 0.440687 | WE, RC, ST | sqrt(1 + sqrt 2); (1/2) log(1 + sqrt 2) = (1/2) arcsinh 1 = (1/2) arccosh sqrt 2 | [A] |
| 22 | 0.1733, 0.3466 | RC, IN | (log 2)/4, (log 2)/2; RC R2: (log 2)/(2 (2 - s)) | [A] |
| 23 | 1.565, 1.56508 | WE R4 | 6^(1/4); 6 = 1 + 4 + 1 = sum of squared coefficients of (1 + z)^2 | [A] |
| 24 | 1.7321 | ST, WE 6 | sqrt 3 = sqrt(1 + 1 + 1): three unit Taylor coefficients force sup >= sqrt 3 | [A] |
| 25 | 1.284 | WE 5 | e^(1/4): from 2 log M >= 1/2 | [A] |
| 26 | sqrt5/2, sqrt(3/2) | WE dead end 7, JK dead end 5 | as stated in the source (not rechecked) | [A] |
| 27 | 1.618, 0.481212 | WE 4c, JK | phi, log phi; M(v^2 - v - 1) = phi | [A] |
| 28 | 1.707, 1.825, 1.989, 2.058 | WE 4c | phi^(1/(1-t)) at t = 0.1, 0.2, 0.3, 1/3; the last is phi^(3/2) (2.05817102727149) | [A] |
| 29 | 0.894427, 4/5 | JK Thm 3 | 2/sqrt 5 = max of \|(v^2-1)/(v^2-v-1)\| on the circle; \|q\|^2 = 4 sin^2/(1 + 4 sin^2) | [A] |
| 30 | 0.0854, 0.0854102 | JK P5, RJ | phi (1 - 2/sqrt 5)/2 = 1/(2 sqrt 5 phi^2) = (3 sqrt 5 - 5)/20 (0.08541019662497) | [B] |
| 31 | m_0 >= 17 | JK P5 | least odd m_0 with m_0 + 1 > 2 sqrt 5 phi^2 theta^(3/2) (17.8515) | [A] |
| 32 | 1.2808, 1.2807764 | JK dead end 3, P4; RJ | (1 + sqrt 17)/4 = 4/(sqrt 17 - 1): delta(M) = 1/2, i.e. 2M^2 - M - 2 = 0. ALSO cow (b) at t = 1/2 (new, row 45) | [A] |
| 33 | 1.5616; 0.44568; 0.22284 | RC R5, sec. 1 | y = (sqrt 17 - 1)/2 with y^2 + y = 4 (4 = length of the capacity-1 segment); log y; (1/2) log y from e^(4c) + e^(2c) = 4 | [A] |
| 34 | 1.2274; 1.3863; 1.156 | RC sec. 1 | 4 (1 - log 2); log 4 (Dubinin); pi/e (1.15572734979092). Derivations are the source's; values verified | [A] |
| 35 | 2.177586; (pi - 2)/4 | RC sec. 1 | pi log 2; forced by the form of the lost asymptote (see rows 81-83) | [A] |
| 36 | 0.4812 | RC R6 (s = 1/2) | arccosh(3/2)/2 = log phi exactly: the s = 1/2 symmetric model of R4 has G = phi | [B] |
| 37 | 5.7 per cent, 45 per cent | RC sec. 2 | log((sqrt17 - 1)/2)/log B - 1 (0.0566); 0.6105/log B - 1 (0.447, the 0.6105 is row 84) | [A] |

### 3.3 Thresholds of BOYD-WEDGE and its referee

| # | Constant | Where | What it is | Status |
|---|---|---|---|---|
| 38 | 0.899, 0.89902, 0.8990194 | WE R4, 6; RF | y* = sqrt(3 + theta^6) - 2 = sqrt((theta + 1)^2 + 3) - 2 (0.89901941710230440670): root of 1 + 4y + y^2 = B^4 = theta^6 | [B] |
| 39 | 0.94817; 0.0532 | WE R4, 6 | sqrt(y*) (0.94816634463701); -(1/2) log y* (0.05322532309363) | [B] |
| 40 | q^2 = 0.95, 0.99 | WE R6, 6 | sample points, no meaning; natural endpoints are y* and 1 | [D] |
| 41 | 0.0318, 0.0256; 0.056, 0.0050 | WE R6 | (1/4) log(1 + 4q^2 + q^4)/log B - 1 and -(1/2) log q^2 at the two sample points (0.031832, 0.025647; 0.056027, 0.0050252) | [A] |
| 42 | "2.6 per cent" | WE 2.2 last row (RF: "matches nothing") | 6^(1/4)/theta^(3/2) - 1 (0.02648): the ratio of the two G-values. Wrong quantity for a potential: on the log scale the margin is log 6/(6 log theta) - 1 (0.0619738, RF's 6.20 per cent) | [B] |
| 43 | 0.0099, s = 5.24, d/101 | RF | tangency (F = dF/ds = 0) of F(s,t) = log((M - q')/(1 - M q')) - (1/4) log(1 + 4q^2 + q^4), M = B^(1-t), q' = e^(-s(1-t)), q = e^(-st): t* = 0.00989912030487, s* = 5.24667358515, 1/t* = 101.019. Transcendental; no closed form expected | [A] |
| 44 | 0.0082, s = 6.36, d/122 | WE R6, 6 | the same system with the wrong sign (M + q'): 0.00820226371782, 6.35555041992, 121.918. An explained error, conservative | [A] |
| 45 | cow (b) table; 1.3602, 1.5864 | WE 4b | In named form: delta(M)^((r+2)/2) = M^(-r/2)/(1 + M^(-r)), r = 1/t - 2. t -> 0: sqrt 2. t = 1/3: root of (M^2 - 1)^3 (M + 1)^2 = M^4 (1.36021102056150), G = M^(3/2) (1.58638806493939). NEW: t = 1/4 gives delta^2 (M + 1/M) = 1, i.e. M^6 - M^4 - M^3 - M^2 + 1 = 0, the Salem number 1.40126836793985 (= M of x^4 - x + 1, row 58); t = 1/2 gives delta = 1/2, M = (1 + sqrt 17)/4 | [B] |
| 46 | 0.1418 / 0.1421 | WE 4b, R7; RF | root of M_cow(t) = B^(1-t): t_c = 0.14207376608854409321 (1/t_c = 7.0386). Transcendental; identify and findpoly (degree <= 8) found nothing | [A] |
| 47 | 0.332868, 0.3328675 | WE R5, RF | 1 - (2/3) log theta_2/log theta (0.33286751488913407728) | [A] |
| 48 | 1.32497..., 0.00026, 0.00026031 | WE R5, RF 4 | theta_2 = largest real root of 4X^8 - 5X^6 - 2X^4 - 5X^2 + 4 (1.32497826594767150396); NEW closed form theta_2^2 + theta_2^-2 = (5 + sqrt 185)/8, theta_2 = exp((1/2) arccosh((5 + sqrt 185)/16)); gap theta_2 - theta = 0.000260308702925478. Why 4Y^2 - 5Y - 10: not derived (Dixon-Dubickas not read) | [B] |
| 49 | 0.333154; "10^-4" | WE R5 | 1 - (2/3) log(theta + 10^-4)/log theta; Smyth's 10^-4 is cited [C2] | [A] |
| 50 | 0.2890; 1.3497 | WE R5 | 1 - (2/3) log M_2/log theta (0.28901201641696), M_2 = M(x^5 - x^4 + x^2 - x + 1) (1.34971610466969586530). The polynomial was not named in the source; it is Stankov's P_5 and the five-term member (N, k) = (1, 2), with k = 2 of 5 | [B] |
| 51 | 0.130, 0.13008 | WE 2.1, RF | 1 - (2/3) log M_5/log theta (0.13013017921476), M_5 = Pisot root of x^5 - x^4 - x^3 + x^2 - 1 (1.44326879127037310763). RF's 0.13008 used a rounded M_5 | [A] |
| 52 | 0.24, 0.013 | WE 4c | M^(-r) at t = 1/5 with M = M_5 (0.2305; the source used M about 1.43) and phi^-9 (0.01316) | [A] |
| 53 | ">= 1.92" | WE 4c | wrong as a description, true as a bound: the next orbit of a reversed Pisot polynomial after Q has G = 2.07456071310 (x^7 - x^5 - x^2 + x + 1, r = 5); the quartic x^4 - x - 1 gives 2.22074 [N, height 1, d <= 11] | [A] |
| 54 | k <~ d^(1/3), sqrt(d/log d) | WE R6, 6 | exponents of an estimate with no constants carried out | [C] |
| 55 | 0.3096, 1.3629 | WE, RF, IN | Dubickas 1997, cited second hand; e^0.3096. The defining expression has not been seen by anyone in the project | [C] |
| 56 | 1/(2d); exp(3 log(d/3)/d^2) | WE 1 | cited inequalities (Dubickas; Rhin-Wu), exponents read from a damaged layout | [C] |

### 3.4 Minima and named polynomials

| # | Constant | Where | What it is | Status |
|---|---|---|---|---|
| 57 | 1.7753, 1.77532, 1.775323367 (wedge minimum) | WE R8, RF, JK, RJ, SE, ST | G = house(Q)^5, Q = x^5 - x^3 - x^2 + x + 1 (k = 1 of 5; wedge members are Q(x^m), m >= 2). house(Q)^2 = xi, the root 1.25811... of x^10 + x^9 - x^8 - 3x^7 - 2x^6 + x^5 + 3x^4 - x^2 + x + 1 (exact: resultant, factored); G = xi^(5/2) (1.77532336703983951222). NOT flat: G = 1.12225989553 M^(5/4), M = M_5 = M*(3). NOT a power of a Pisot number: PSLQ finds no relation among log G, log M_5, log theta, log phi, log 2 with coefficients up to 200. Res(P,P*) = 1, W = -(x - 1)(x^2 + x + 1) | [B] |
| 58 | 1.963553 (d = 4) | RF 6, SE | (M of x^4 - x + 1)^2, flat with n = 2; M = sigma_6 = root of x^6 - x^4 - x^3 - x^2 + 1 (1.40126836793985491510), a Salem number (the smallest of degree 6, from memory). So G(4) = sigma_6^2 | [B] |
| 59 | 1.7917, 1.79173 | WE R8, RF, RJ, SE | house(x^8 - x^7 + x^4 - x^2 + 1)^8 = (root of an irreducible degree-28 integer polynomial, printed by c2_polys.py)^4 (1.79172969950825179906); M = 1.44577303759095, not flat (factor 1.0960), Res(P,P*) = 3 | [A] |
| 60 | 1.79191 | JK Thm 3 check | house(x^5 - x^4 + x^2 - x + 1)^5 = 1 + rho^-2 with rho^7 = rho^2 + 1 (1.79190642930793): the polynomial of row 50. A different number from row 59 | [B] |
| 61 | 1.861708 (d = 7, 14, 28) | RF 6, JK, RJ, SE | house(x^7 - x^6 + x^3 - x + 1)^7, the five-term member (N, k) = (1, 3), k = 3 of 7; house^2 is a root of an irreducible degree-21 polynomial (1.86170838664907190728); M = 1.39879919042665 | [A] |
| 62 | 1.842422 (d = 11, 22); 1.974367 (d = 13, 26) | RF, SE | house^d of Rhin-Wu's P11 and P13 (k = 3; M = 1.45460168273945 and 1.46584191453770; Res = 3 and 1) | [A] |
| 63 | 1.925798, 1.943841, 1.954825, 1.967526, 1.971528 (d = 17, 23, 29, 41, 47) | RF 6, SE, ST | Stankov's family (x^(d+2) - x^2 - 1)/(x^2 - x + 1): the house is the real root rho of rho^(d+2) = rho^2 + 1, so G = rho^d = 1 + rho^-2. Tends to 2 from below; k = (d + 1)/3; M tends to M(1 + x + y) = exp(3 sqrt 3 L(chi_-3, 2)/(4 pi)) (1.38135644451850) [limit by Boyd-Lawton, C2; M at d = 47 is 1.38081] | [B] |
| 64 | 2 (d = 1, 2, 31, 37) | SE, ST | \|P(0)\| of x^d - 2 (R0) | [A] |
| 65 | 1.972890 (d = 19); 2.0055, 2.07581, 2.16641, 2.0276 and the other listed minima | SE, JK 5, WE | house^d of the listed polynomials; not individually examined | [A] |
| 66 | 1.7742 (second row at d = 3) | SE csv | (root of x^3 = x^2 + 1)^(3/2), flat, k = 1 | [A] |
| 67 | 3.2680; 2.8 | RC R8 | M^5 = M^(2/s), s = 2/5, flat, M = M(x^10 + x^8 - x^7 - x^5 - x^3 + x^2 + 1) (1.26723385944022); log 3.268/log B = 2.80745 | [A] |
| 68 | 5.071; 1.17628; 0.3247; 0.7698 | RC | lambda^10; lambda; 2 log lambda (0.32471522401548); 4 log lambda/(3 log theta) | [A] |

### 3.5 BOYD-JK and its referee

| # | Constant | Where | What it is | Status |
|---|---|---|---|---|
| 69 | u*(r), table 1.28116 ... 1.61198 | JK P4, RJ | 1/u* = M*(r), the root of delta(M) = 1/(1 + M^(-r)). For integer r = n it is the Pisot root of x^n (x^2 - x - 1) + x^2 - 1 (verified n = 1, 2, 3, 5, 10; residual < 10^-38): theta, the root of x^4 = x^3 + 1, M_5, 1.54521564973276, 1.61198342124649. r -> 0: (1 + sqrt 17)/4; r -> infinity: phi | [B] |
| 70 | "1.6", 1.5485 | JK P4, RJ 5 | r_0 = 1.54888801102410873938 (root of M*(r)^((r+2)/(r+1)) = theta^(3/2)); RJ's 1.5485 is off in the fourth digit. Transcendental | [A] |
| 71 | 0.0012, 0.00171 | JK P4, RJ | worst miss of P4 + flat: 0.00171203917353 in log G = 0.00118681957213 in log M, at r = 1.25966351782 | [A] |
| 72 | 1.5819, 1.6615, 1.6863, 1.6864, 1.5703 | RJ 4 | M*(r)^((r+2)/(r+1)) at r = 3, 5, 7, 9, 1/3 | [A] |
| 73 | k >= 9; 0.430515 | JK Thm 3 | least k with log phi + (1/k) log(1 - (2/sqrt 5)^k) >= (3/2) log theta (values 0.39373, 0.41534, 0.43052 at k = 7, 8, 9) | [A] |
| 74 | rho = 0.9, 0.85, 0.8 | JK Thm 3 | arbitrary radii in (1/phi, 1]; any finite set works | [D] |
| 75 | mu = 0.899642, 0.907945, 0.926521 | JK Thm 3, RJ | max over \|v\| = rho of \|(v^2 - 1)/(v^2 - v - 1)\| (0.89964223117274, 0.90794472419547, 0.92652127948274); argmax angle moves from pi/2; mu^2 is not algebraic of degree <= 8 with coefficients <= 2000 | [A] |
| 76 | N >= 27, 15, 8, 4 (k = 1, 3, 5, 7) | JK Thm 3 | first N with (3.2) >= (3/2) log theta AT rho = 0.9 (confirmed). With rho optimised (grid 0.62..1) the thresholds are 11, 7, 5, 3: the printed ones are artefacts of row 74 | [D] |
| 77 | 0.0089; six pairs | JK Thm 3 | smallest margin of (3.2) over the remaining pairs at the four radii; depends on row 74 | [A] |
| 78 | 2.0745607131, 2.3962324621, 2.8654327185 | JK Thm 3 | house^d of the members (N, 1), N = 5, 7, 9 | [A] |
| 79 | sqrt 2 <= M_L; kappa | JK P5 | convexity of log(1 + e^x); kappa = max\|l\|/sqrt(4 + max\|l\|^2), equal to 2/sqrt 5 for pure L | [A] |
| 80 | G <= 2.1, d <= 26, boxes \|lam_i\| <= 3, 2, 1, 1, d <= 60, d <= 90, G < 3, G < 6 | JK 5 | cut-offs of the enumerations. Natural: G <= 2 (below it only units matter) | [D] |

### 3.6 BOYD-RECIP

| # | Constant | Where | What it is | Status |
|---|---|---|---|---|
| 81 | 0.2114, 1.2354; 0.3794, 1.4614 | RC, IN 6, ST | lost Theorem J; no derivation exists in the project | [C] |
| 82 | 0.379, 0.629, 1.170, 2.333; 1.876 | RC, ST | lost Theorem K table; the asymptote gives 0.2064, 0.6088, 1.1844, 2.3357 | [C] |
| 83 | 0.2112, "roughly 1/5" | RC sec. 2, IN 6 | (pi - 2)/theta^6 = (pi - 2)/B^4 (0.21123730822338): where the lost asymptote (1/4) log((pi - 2)/s) meets (3/2) log theta. Exact given the asymptote; the asymptote itself is row 82 | [A] |
| 84 | 0.4884, 0.5288, 0.6105, 0.6864, 0.7569 | RC R5 | optimiser output (ceilings.json: 0.488368246719, 0.528836674889, 0.610504608597, 0.686357081589, 0.756912381895) | [C] |
| 85 | 0.4141 (s = 2/3) | RC R6 | model value below Boyd; four digits, no code | [C] |
| 86 | 1.9940 to 1.9947 | RC R7 | optimiser output | [C] |
| 87 | "1/4", exponent 3 | RC R1' | Voutier's theorem, cited (abstract) | [C] |
| 88 | d >= 41; d >= 92; 26 at d = 1000 | RC R1' | d (log log d/log d)^3/(3 log theta) >= 2 holds from d = 38 (2.0152), >= 4 from d = 91 (4.0181); value 25.96 at d = 1000. "41" is the first degree outside the computed range, not the root of the formula; "92" is off by one | [D] |
| 89 | 0.052, 0.043, 0.026 | RC sec. 2 | row 88's bound divided by d at d = 41, 100, 1000 | [A] |
| 90 | 8.795, 7.571, 3.494, ... (reciprocal minima, height 1) | RC sec. 3 | house^d of height-1 palindromes; height 1 is a cut-off | [D] |
| 91 | shou 1.451 | ST | unverified preprint, not found by two agents | [C] |

### 3.7 BOYD-F, BOYD-SEARCH, STATE, INTUITION

| # | Constant | Where | What it is | Status |
|---|---|---|---|---|
| 92 | 2 sinh x, 4 sinh x, tanh(x/2) | F Lemma 3, 4 | delta(M), 2 delta(M), (M - 1)/(M + 1) with x = log M | [A] |
| 93 | L_B = 0.4218070; "0.421807..."; "0.42180696..." | F sec. 0; w2/core.py and f_code/flp.py comments | NOT log B (which is 0.4217994). As W2b's rational L0 = 4218070/10^7 it exceeds log B by 7.6e-6, so the proofs are safe; as a statement of log B it is wrong | [D] |
| 94 | 0.9785; 0.96591; 0.99158 | F status, sec. 9; ST | LP certificate ratios (first float pass; W2b g_1; W2b g_2/2 as d -> infinity, x -> L_B). Not identified | [C] |
| 95 | 0.86524, 1.30300, 0.43077 | F 4 | certified bounds for rows 7 and 6: above the true values by 0.57, 0.97 and 0.14 per cent | [C] |
| 96 | d >= 41; d = 20; d >= 100; q <= 120; 48 certificates; margins 1e-3 | F, ST | 41 = first degree beyond the search; the rest are design choices. The true least d_0 for k = 2 is not known | [D] |
| 97 | 9353 | ST | old border, never refereed, superseded by row 96 | [C] |
| 98 | 2.1, 2.0001, 1.5248 | SE 1 | search bounds; natural values 2 (the non-unit bound) and theta^(3/2) | [D] |
| 99 | 1 - 1/B^2; "0.57 to 0.77" | SE 2b, 2c | Szego floor; 1 - 1/2.1^2 = 0.77324 at the top bound, row 18 at the bottom | [A] |
| 100 | 1e-12, 1e-9, 1 per cent, 45 s, 60 digits, 1e-40, d <= 44, d <= 40 | SE | numerical tolerances and budgets | [D] |
| 101 | 2/3, 1/3, "1.5" | IN, ST | n/d, k/d and d/n at Boyd's family | [A] |
| 102 | theta^(-1/k) | IN 2 | exact inside radius of x^(3k) + x^(2k) - 1 | [A] |
| 103 | 1.7484 (second Smyth class) | ST | lost notes | [C] |
| 104 | "looseness 43 per cent at Boyd's cubic" (He) | ST | lost; conjecturally theta^-3 = 1 - delta(theta) (0.4302), the slack of "first coefficient >= 1" at the cubic. Cannot be verified | [C] |
| 105 | 1.0188 (new, sec. 2) | this file | 8 log M_4/(9 log theta), M_4^4 = M_4^3 + 1: nearest approach to the trade-off line off the edge | [B] |

---------------------------------------------------------------------------------------------------

## 4. Tight at Boyd's family x^(3m) + x^(2m) - 1? (each tool plugged in; c2_polys.py, c4_tradeoff.py)

| Tool | Tight? | Where the loss is; who attains it |
|---|---|---|
| Smyth M >= theta | yes | |
| Flat inequality G >= M^(d/n) | yes | strict at the wedge minimum Q (factor 1.1223) and at every non-flat P |
| Theorem A | yes | |
| R0 (\|P(0)\| >= 2 gives G >= 2) | not applicable to units | attained by x^d - 2 |
| R1 / F Lemma 2: j <= min(k, d - k) | yes (j = k = m) | |
| R2 / JK Thm 1, 2, 2'' (structure) | exact identities | Boyd: W = x^m + 1, m_0 = 1, masses 1/m |
| F Lemma 1: \|S_m\| >= m | yes (\|S_m\| = m) | |
| F Lemma 3 (Schur): \|[z^m] beta\| <= delta(M) | yes (= theta^-2) | the inside Blaschke product is a degree-1 Blaschke product in z^m |
| F Lemma 4: m <= m delta(M) + rem + \|O_m\| | YES, and it is the identity 1 = theta^-2 + theta^-3 | every step of W2's skeleton is an equality on the family |
| F "trivial bound" \|O_n\| <= sum 2 sinh(n t_j) | NO | gives 2 (sqrt theta - 1/sqrt theta) = 0.5643 per unit of m against the true theta^-3 = 0.4302: drops cos(n th_j) |
| F Lemma 5 (LP certificates) | not exactly | certified 0.43077, 0.86524, 1.30300 against theta^-3, 2 theta^-3, 3 theta^-3. Whether the supremum of the LP is exactly theta^-3 is open; an exact dual certificate there would be the sharp proof on the edge |
| R3: \|D_j\| <= sum 2 sinh(j \|lambda_i\|) | NO | right side/j = theta^-2 + 2 (sqrt theta - 1/sqrt theta) = 1.13409421785 for every m; the loss is again the dropped phases. No polynomial attains it |
| R4 fourth moment, and R6 built on it | NO | at the cubic, rho -> 1/H: (1/4) log(1 + 4/theta + theta^-2) = 0.3809 < (3/2) log theta. Equality needs f = eps +- z^j, which is not unimodular on the circle, so no P/P* attains it. Ceiling 6^(1/4) |
| R5 (gap above theta) | yes by construction | |
| \|Res(P, P*)\| >= 1 (the integer behind cow (b)) | YES: Res = 1 for m = 1, 2, 3 | the integer inequality is tight; the cow MODEL is not a lower bound: at t = 1/3 it gives 1.5864 while Boyd's family has 1.5247 (its outside roots are not equally spaced). Use the cow as a source of pseudo-examples only |
| Cow (c): delta(M) >= 1 | NO, false at Boyd (delta = theta^-2) | a model; its exact replacement is the next row |
| JK P4: delta(M) >= 1/(1 + M^(-r)) | YES at r = 1 | tight on all reversed Pisot members; with the flat inequality it is a sharp proof at Boyd, but P4 + flat fails for 1 < r < r_0 |
| JK Thm 3 case (i): (x^N - c)(x^k - x^-k) <= 4 sinh((log B)/2) < 1 | NO (0.8499 < 1) | Boyd's member is not in this case |
| JK Thm 3 case (ii), estimate (3.2) | NO | at N = k = 1, rho = 1 it gives log phi + log(1 - 2/sqrt 5) = -1.767 against log theta; Boyd's member is one of six exact exceptions. Theorem 3 is true and has the right equality case, but its proof is not the sharp mechanism |
| JK P5: M >= M_L (m_0 + 1)(1 - kappa)/2 | NO | 0.1708 against theta |
| Szego floor of the search, sum (1 - \|beta_i\|^2) >= 1 - 1/B^2 | m = 1 only | cubic: both sides equal theta^-2. For m >= 2 the sum is m (1 - B^(-2/m)) (0.6883, 0.7354): strict. A pruning rule, not a proof step |
| Theorem 2 (Pisot list) | yes at the cubic | |
| Theorem F limit sqrt 3; Dimitrov; Dubinin; Voutier; Pritsker | NO | asymptotic or different class; Dimitrov's loss factor on the log scale is 6 log theta/log 2 (2.434) |
| RC R1: G >= M^(2/s) | reciprocal only; tight iff flat | Lehmer's polynomial; row 67 |
| (T) and (C*) of section 2 | yes | conjectures |

Reading: the tools that are equalities on the family are exactly Smyth, flatness, the index lemma, Schur for the inside product, Res(P,P*), and P4. Everything that takes absolute values of the outside terms (R3, the trivial bound), truncates the series (R4) or uses a Cauchy estimate (3.2) is strict there. The outside term is the only place where the wedge is still open, and on the family its exact value is m/(theta + 1).

---------------------------------------------------------------------------------------------------

## 5. Coincidences

Proved (same number, verified to 30+ digits and by algebra):
1. theta^-2 = delta(theta) = \|inside root\|^n on Boyd's family = Szego floor at the cubic = F's \|I_m\|/m (rows 5, 8, 18). One number because theta^3 = theta + 1.
2. theta^-3 = 1/B^2 = 1 - theta^-2 = F's \|O_m\|/m = "1 - M^-2 at M = theta" (rows 6, 7). So \|O_m\|/m = 1/G^2 on the family.
3. (1 + sqrt 17)/4 (JK's Schur comparison and u* at r -> 0) = cow (b) at t = 1/2. Both are delta(M) = 1/2.
4. (1 + sqrt 17)/4 times (sqrt 17 - 1)/2 = 2: the Schur number and the alternating-hedgehog number satisfy y = 2/M, because 2M^2 - M - 2 = 0 becomes y^2 + y - 4 = 0. Algebraically exact; a structural reason linking the hedgehog to the Schur comparison was not found (section 8, item 9).
5. Cow (b) at t = 1/4 = sigma_6 = M(x^4 - x + 1) = sqrt(G(4)) (rows 45, 58): both are the root of x^6 - x^4 - x^3 - x^2 + 1. The quartic has t = 1/2, not 1/4; reason unknown (section 8, item 9).
6. log phi = (1/2) arccosh(3/2): RC's s = 1/2 model value is the same log phi that carries JK's Theorem 3 (rows 27, 36).
7. 1.79191 = G of the polynomial with the second smallest known non-reciprocal measure = Stankov's P_5 = JK's five-term member (1, 2) (rows 50, 60).
8. 1.75488 = theta^2 = B^(4/3) (row 17).
9. The exceptional G-values of JK's Theorem 3, 1.7753 and 1.8617, are the degree-5 and degree-7 minima of the search (rows 57, 61).

Refuted (different numbers):
1. 2 log lambda (0.3247152) against theta - 1 = theta^-4 (0.3247180): differ in the sixth digit.
2. 1.79173 (row 59) against 1.79191 (row 60).
3. e^(1/4) (1.28403) against (1 + sqrt 17)/4 (1.28078).
4. Lost J 0.2114 against (pi - 2)/theta^6 (0.21124), (3/4) log theta (0.21090) and (1/2) log((sqrt 17 - 1)/2) (0.22284).
5. Lost 0.3794 against (1/4) log(4 (pi - 2)) (0.37968).
6. Deck's 1.7484 against B^theta (1.74851), theta^2 (1.75488) and the row-66 value 1.7742.
7. Wedge minimum against any product of powers of M_5, theta, phi, 2 (PSLQ, coefficients <= 200).
8. RC's 0.4141 against sqrt 2 - 1 (0.41421).

---------------------------------------------------------------------------------------------------

## 6. Corrections for the owners of the other files (not applied by me)

1. BOYD-F sec. 0, w2/core.py, f_code/flp.py: "L_B = 0.4218070", "0.421807...", "0.42180696..." are not log theta^(3/2), which is 0.4217993615. Safe direction (row 93).
2. STATE 05:52 line: "(house of x^5 - x^3 - x^2 + x + 1)^10" equals 3.1518. The wedge minimum is house(Q)^5 = house(Q(x^2))^10.
3. BOYD-REFEREE-JK sec. 5: window end 1.5485 should be 1.5489 (row 70). BOYD-REFEREE sec. 3: 0.13008 should be 0.13013 (row 51).
4. BOYD-RECIP R1': the count bound is >= 2 from d = 38 and >= 4 from d = 91 (row 88).
5. BOYD-WEDGE 2.2: "2.6 per cent" is a ratio of G-values; the margin for the potential is log 6/(6 log theta) - 1 (row 42). BOYD-WEDGE 4c: "then >= 1.92" should read 2.0746 (row 53).
6. INTUITION sec. 1: "Boyd <=> trade-off" should be "trade-off => Boyd".
7. BOYD-JK Theorem 3: N >= 27, 15, 8, 4 are thresholds at rho = 0.9 only (row 76).

---------------------------------------------------------------------------------------------------

## 7. Arbitrary choices [D] and their natural replacements

| Choice | Where | Natural value |
|---|---|---|
| G <= 2.1 | SE, JK, RJ | G <= 2: below 2 only units occur (R0) |
| 2.0001, 1.5248 | SE | 2 and theta^(3/2), with the rounding margin stated separately |
| d <= 40, hence "d >= 41" in F and RC | ST, F, RC | reach of the search; the formulas themselves start at d = 38 (RC) and at an unknown d_0 (F) |
| d <= 26, d <= 60, d <= 90, d <= 11, boxes, height 1 | JK, RJ, RC, here | compute budgets |
| q^2 = 0.95, 0.99 | WE | y* and 1 |
| rho = 0.9, 0.85, 0.8 and thresholds 27, 15, 8, 4 | JK | optimise rho: 11, 7, 5, 3 |
| L0 = 4218070/10^7 | F | any rational just above (3/2) log theta, with the true value stated |
| q <= 120, 48 certificates, margins 1e-3, 1e-12, 1e-9, 1e-40, 60 digits, 45 s | F, SE | none |

---------------------------------------------------------------------------------------------------

## 8. Unexplained constants = open questions (most suspicious first)

1. Lost Theorem J: 0.2114 and 0.3794 (rows 81). RC's remark "J at s = 1 would give 2 x 0.2114 = 0.4228 > (3/2) log theta" has margin 0.0010, i.e. it rests on the fourth digit of a number with no derivation. Tried: (pi - 2)/theta^6, (3/4) log theta, half the alternating-hedgehog value, (1/4) log(4 (pi - 2)) for 0.3794: none fits to four digits. Needs the Lean file or fedja's argument.
2. LP ratios 0.99158, 0.96591, 0.9785 (row 94) and certified bounds (row 95). The k = 2 theorem for d >= 41 has 0.84 per cent of slack, and 0.8688 of the 0.9916 is delta(B), fixed by Schur. Open: the exact supremum of \|O_1\| and \|O_2\| under the certificate constraints at the corner log M -> log B; whether it is expressible in theta; the least d_0. Tried: nothing beyond locating the floor delta(B).
3. RC R6, 0.4141 at s = 2/3 (row 85): the only evidence that the Pritsker route cannot reach Boyd near s = 2/3, 1.8 per cent below (3/2) log theta, given to four digits with no code. Its neighbours are exact: (1/2) arccosh sqrt 2 at s = 1 and (1/2) arccosh(3/2) = log phi at s = 1/2, so it should be (1/2) arccosh of an algebraic number near 1.3630. Tried: sqrt 2 - 1; arccosh sqrt(13/7)/2 (0.41400). Not identified.
4. Hedgehog ceilings at s = 4/5, 2/3, 1/2, 2/5, 1/3 (row 84). In reduced form (short spike X, long spike X^2, the others <= 1) X = 1.47800705724, 1.42270186172, 1.35696732851, 1.31592893757, 1.28698738577 against (sqrt 17 - 1)/2 at s = 1. Tried: integer polynomials of degree <= 6, coefficients <= 8, for X; degree <= 4, coefficients <= 12, for X^2 + X; the linear guess X^2 + X = 4/s (gives 0.4858, 0.5199, 0.5759: too small by 0.5 to 6 per cent). Only 11 digits available. A closed form would state Conjecture H's three-level version.
5. RC R7: 1.9940 to 1.9947 (row 86): how far the linear guess fails. Not examined.
6. Lost Theorem K table and asymptote (row 82): the constant pi - 2 and the value pi log 2 are forced only by the assumed form.
7. Deck numbers with no source: 1.7484 (row 103), "43 per cent" (row 104; conjecture theta^-3), 9353 (row 97), shou 1.451 (row 91).
8. Cited constants whose defining expression nobody here has seen: Dubickas 0.3096 (row 55); Voutier's 1/4 and exponent 3 (row 87); Dubickas's 1/(2d) and Rhin-Wu's exponents (row 56); and the reason for sqrt 185 in theta_2 (row 48).
9. Two exact coincidences without a reason (section 5, proved items 4 and 5): why cow (b) at t = 1/4 lands on the Salem number of x^4 - x + 1, and whether y = 2/M between the hedgehog and Schur numbers means anything.
10. Exponents d^(1/3) and sqrt(d/log d) in BOYD-WEDGE sec. 6 (row 54): estimates without constants.
11. Transcendental thresholds with a defining equation but no closed form (rows 43, 46, 70): t*, t_c, r_0. Listed for completeness; none is expected.
12. New question raised by the audit: is (C*) true, and is its k = 1 case in the Dufresnoy-Pisot list? If so, what is the sharp curve for non-integer r, where the data sit at least 6.8 per cent above (C*)?
