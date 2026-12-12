Status: FINISHED (independent referee of explore/BOYD-RECIP.md, 12 Dec 2026, one AI session, AI-checked only). R1, R1', R1'', R2, R3 correct; R4 correct given the cited theorems, with one wording gap; all tabulated numbers reproduced by independent code. ONE SERIOUS ERROR: the negative conclusion of R6 ("R4 alone cannot give Boyd near s = 2/3", value 0.4141) comes from a model in which every needle was given the long length 4 log H; with the lengths that R4's own set E has, the same symmetric model needs c >= 0.5325, above Boyd. Smaller problems: the R5 "ceiling" at s = 4/5 is not the minimum over periods <= 10 (a period-6 arrangement gives less); several constants were left as bare decimals although they have closed forms; thresholds 41 and 92 in R1' are true but not sharp.

Referee code (all mine, none of theirs; every run under 2 minutes): explore/refrecip_code/
t1_constants.py, t2_enum.py, t2b_enum_fast.py, t2c_height2.py, t3_identify.py, capint.py, t4_R4_salem.py, t5_cows.py, hog.py,
t6_ceilings.py, t6b_verify08.py, t7_identify_cows.py, t8_R7_misc.py, t9_cows_honest.py, t10_voutier_cor2.py.

Named constants used below.
theta = real root of x^3 = x + 1. B = theta^(3/2) (Boyd's bound), log B = (3/2) log theta (0.421799).
lambda = Lehmer's number = largest real root of x^10 + x^9 - x^7 - x^6 - x^5 - x^4 - x^3 + x + 1 (1.176281).
phi = golden ratio, phi^2 = phi + 1. s = (number of roots off the unit circle)/d. c = d log(house) = log G.
V(d) = (1/4)(log log d / log d)^3 (Voutier's function, natural logarithms).

---------------------------------------------------------------------------------------------------

## 0. Verdict table

| Item | Verdict | Where the problem is |
|---|---|---|
| R1: G >= M^(2/s); counterexample needs M < sqrt(B) and s > 2 log M / log B | CORRECT | none. sqrt(B) = theta^(3/4) (1.234788); 2 log M / log B = 4 log M / (3 log theta) |
| R1': Voutier and the threshold | CORRECT (statement of Voutier read first hand, hypotheses fit, constant right) | "1.1854" is 1/(3 log theta) = 1/log(theta^3); "4.7416" is 4/(3 log theta). ">= 2 for d >= 41" and ">= 4 for d >= 92" are true but not sharp: the exact first degrees are 38 and 91 (92 for even d). Voutier's own Corollary 2 gives more for d < 185 (sec. 2) |
| R1'': Lehmer-conditional | CORRECT | threshold "0.7698" is 4 log(lambda) / (3 log theta) (0.769833); "0.3247" is 2 log(lambda) |
| R2: c >= log 2 / (2(2 - s)) | CORRECT given Dimitrov Prop. 2.2, Lemma 2.3, Bertrandias (his Cor. 5), Dubinin (his Thm 3) | none; at s = 1 it is Dimitrov's Theorem 6, at s -> 0 his Theorem 1. Never reaches Boyd: it would need s >= 2 - log 2/(3 log theta) (1.178) |
| R3: t_w(E)^2 = cap(E) exp(-g_G(0,inf)) = 2 cap(J(E)) | CORRECT (proof checked; Pritsker's Lemma 5 read; two asymmetric numerical cases agree to 15 digits) | none |
| R4: 2 cap(J(E)) >= 1 for every admissible cut system | CORRECT given Robinson's theorem and Saff-Totik III.1.8-1.9 (not read); 278 Salem polynomials tested, 0 violations | wording gap: false as literally stated when P_2 is a perfect square (P(x) = R(x^2)); the proof sketch has the reduction, the table line does not. Not tested numerically for non-real needles |
| R5: hedgehog ceilings | NUMBERS REPRODUCED; claim "minimum over periods <= 10" WRONG at s = 4/5 | period-6 arrangement (0,2,2,4,0,4) gives 0.487784 < 0.488368. Only one arrangement per s < 1 was in their data file. All values are upper bounds for the infimum, so "all above Boyd" proves nothing about the method |
| R6: perturbed-Pritsker cows | s = 1/2 value correct (it is log phi); s = 2/3 value reproduced (0.414057) but the CONCLUSION IS WRONG | sec. 5 below: the model lengthens the a^2-needles to 4 log H. With honest lengths: 0.5325 (s = 2/3) and 0.6174 (s = 1/2), both above Boyd |
| R7 | CONFIRMED numerically (N = 3..6: minimum of the mean between 1.9941 and 1.9949) | bare decimals, unidentified |
| R8 and Lehmer's G | CONFIRMED exactly | minimum G is (house)^10 = M^5 of x^10 + x^8 - x^7 - x^5 - x^3 + x^2 + 1; Lehmer G = lambda^10 (5.071193123911648) |
| e^(4c) + e^(2c) = 4 | CORRECT | c = (1/2) log((sqrt 17 - 1)/2) (0.2228403595); the reciprocal twin e^(2c) + e^c = 4 gives c = log((sqrt 17 - 1)/2) (0.4456807190) |

---------------------------------------------------------------------------------------------------

## 1. R1 [correct]

P reciprocal, irreducible, not cyclotomic, degree d. The map a -> 1/a is a bijection between roots outside and roots inside the circle, so exactly s d/2 roots lie outside, each of modulus <= house. Hence M <= house^(s d/2) and G = house^d >= M^(2/s). (s > 0 by Kronecker.)
If G < B then M^(2/s) < B; since s <= 1, M^2 <= M^(2/s) < B, so M < sqrt(B) = theta^(3/4) (1.234788); and s > 2 log M / log B = 4 log M / (3 log theta).
Equality G = M^(2/s) iff all roots outside have the same modulus ("flat"). Automatic when the roots off the circle are one real pair or one complex quadruple.

## 2. R1' [correct; constant identified; thresholds not sharp; a better input exists]

Voutier, "An effective lower bound for the height of algebraic numbers", Acta Arith. 74 (1996), arXiv 1211.3110, read first hand (p. 3):
"Theorem. Suppose alpha is a non-zero algebraic number of degree d which is not a root of unity. If d >= 2 then d h(alpha) = log M(alpha) > (1/4)(log log d / log d)^3."
Natural logarithms; M includes the leading coefficient, so the statement is for algebraic numbers, in particular for our algebraic integers. The inequality is in the log M form the note uses (not the weaker M > 1 + ...). Hypotheses fit. I did not check Voutier's proof.

Derivation of the threshold. By R1, G >= M^(2/s) > exp(2 V(d)/s), and this is >= B as soon as s <= 2 V(d)/log B, i.e.
(number of roots off the circle) = s d <= 2 d V(d)/log B = d (log log d/log d)^3 / (3 log theta).
So the constant "1.1854" IS 1/(3 log theta) = 1/log(theta^3) (1.185398), and "4.7416" IS 2/log B = 4/(3 log theta) (4.741591).
Checked values of f(d) = d (log log d/log d)^3/(3 log theta): f(41) = 2.1432, f(92) = 4.0524, f(1000) = 25.960; shares f(d)/d: 0.0523 (41), 0.0432 (100), 0.0260 (1000). All as claimed.
Not sharp: f is increasing on 16 <= d <= 20000 (checked) and f(37) = 1.9718 < 2 <= f(38) = 2.0152; f(90) = 3.9838 < 4 <= f(91) = 4.0181. So "two roots off the circle" is covered from d = 38 and "four" from d = 91 (92, d being even). The note's 41 and 92 are true statements.
Salem numbers: a Salem polynomial has exactly 2 roots off the circle, so G = tau^d > B for every Salem number of degree >= 38 by the Theorem alone. Claim "degree >= 41" correct.

Better input from the same paper (Corollary 2, p. 4, stated for all d >= 2; it rests on the Theorem, on Boyd's lists for d <= 20 and on Smyth): log M(alpha) > 2/(log 3d)^3. With R1 this gives: Boyd's bound holds whenever
(number of roots off the circle) <= 8 d / (3 log theta (log 3d)^3).
The right side is >= 2.3523 for every d >= 2 (minimum over integers at d = 7, value 56/(3 log theta (log 21)^3); d/(log 3d)^3 is increasing once log 3d > 3, i.e. for d >= 7, and d = 2..6 were computed), so EVERY Salem number of every degree has G > B, with no appeal to the owner's computation. It is >= 4 for d >= 58 and >= 6 for d >= 139; the Theorem takes over from d = 185. Voutier also remarks (p. 4, not a numbered statement) that 1/4 may be replaced by 0.56 for 22 <= d <= 190; I did not use it.
So gap statement 1 of the note can be tightened: unconditionally, a reciprocal counterexample of degree d needs at least max(8 d/(3 log theta (log 3d)^3), d (log log d/log d)^3/(3 log theta)) roots off the circle (strictly more), in particular at least 4 for every d and at least 6 for d >= 58 (off-circle roots of a reciprocal real polynomial come in real pairs or complex quadruples, so the count is even).

## 3. R1'' [correct]

If M >= lambda for all non-cyclotomic P, then G >= lambda^(2/s) >= B iff s <= 2 log(lambda)/log B = 4 log(lambda)/(3 log theta) = 0.7698334. The "cow + Lehmer" line c >= 0.3247/s is c >= 2 log(lambda)/s. Both as claimed.

## 4. R2 [correct, given Dimitrov and Dubinin]

Read first hand in Dimitrov arXiv 1912.12545: Prop. 2.2 (integrality of sqrt(P_2 P_4)), Lemma 2.3 (needs P_2 not a perfect square), proof of Theorem 1 (pp. 15-16), Theorem 3 (Dubinin: hedgehog with n spikes has transfinite diameter <= (max|a_i|^n/4)^(1/n)), Theorem 6.
Count of spikes: an off-circle pair (a, 1/conj a) gives one ray for a^2 and one for a^4; there are s d/2 pairs, so s d rays. The (1 - s) d circle roots give at most 2(1 - s) d spikes of length 1. Total N <= (2 - s) d, all of length <= house^4. Dubinin's bound is increasing in N, so cap <= house^4 4^(-1/((2-s)d)); cap >= 1 gives 4 c >= log 4/(2 - s), i.e. c >= log 2/(2(2 - s)). Correct. s = 1: (log 2)/2 = Dimitrov's Theorem 6; s -> 0: (log 2)/4 = his Theorem 1.
The perfect-square case goes by Dimitrov's reduction P(x) = Q(x^2) (degree halves, house squares, G and s unchanged), as the note says.
R2 is weaker than Boyd for every s <= 1 (it would need s >= 2 - log 2/(3 log theta) = 1.178).

## 5. R3 and R4 against Pritsker arXiv 2101.06710 (read in full)

What Pritsker has. Weight w = |z|^(-1/2). Lemma 5: for compact E with empty interior, connected complement G containing 0: t_w = exp(-g_G(0,inf)/2) sqrt(cap E). Lemma 4: F(z) = z^n F(1/z) on G. Lemma 6: lengthen every segment to [house^-4, house^4] and symmetrise (Dubinin for capacity, Solynin for harmonic measure). Lemma 7: t_w of n equally spaced such segments is ((house^(2n) - house^(-2n))/2)^(1/n). Lemma 8: weighted Fekete polynomials with |Q_m(0)|^(1/m) -> 1; the proof uses only that w is continuous and positive on E and that G is invariant under z -> 1/z. Theorem 1: house >= (1 + sqrt 2)^(1/(2n)).
So Pritsker's constant, a bare "0.440687" and "1.5538" in the note, IS c = (1/2) log(1 + sqrt 2) = (1/2) arcsinh(1), G >= sqrt(1 + sqrt 2), the root of sinh(2c) = 1.

R3 [correct]. u(z) = g_Omega(J(z), inf) with Omega the complement of J(E): J is a 2-to-1 map of the punctured plane with J(z) = J(1/z), and E = J^(-1)(J(E)) because E is inversion-invariant, so u is harmonic on G minus {0, inf}, vanishes on E, and has poles log|z| - log 2 - log cap J(E) at infinity and -log|z| - log 2 - log cap J(E) at 0. Hence u = g_G(.,inf) + g_G(.,0). Constant term at infinity: -log cap(E) + g_G(inf, 0) = -log(2 cap J(E)), and g_G(inf,0) = g_G(0,inf). With Lemma 5: t_w(E)^2 = 2 cap J(E).
Checks: (i) E = [1/Y, Y]: J(E) = [1, (Y + 1/Y)/2], 2 cap = (Y + 1/Y - 2)/4 = ((sqrt Y - 1/sqrt Y)/2)^2 = Pritsker's (3.18) squared. (ii) E = [-Y, -1/Y] U [1/Y, Y]: both sides equal (Y - 1/Y)/2 (by hand). (iii) own code capint.py, E = [-3, -1/3] U [1/2, 2]: cap(E) exp(-g_G(0,inf)) = 1.039890945871755, 2 cap(J(E)) = 1.039890945871754; a three-interval example agrees to 15 digits as well.

R4 [correct given the cited theorems]. Checked step by step:
- G is invariant under z -> 1/z: radial segments [a^2, 1/conj(a)^2] and arcs of the unit circle are invariant under z -> 1/conj z; the cut system is assumed conjugation-symmetric. The two "consecutive" arc systems S1, S2 are conjugation-symmetric because +-1 are never branch points, so the arc through 1 is its own mirror image and the alternate colouring is preserved; their J-images tile [-1, 1]. Correct.
- F single valued: each cut joins two zeros of P_2 P_4 (counted with multiplicity), so each component of E carries an even number. Correct.
- (z^d F(1/z))^2 = F(z)^2 because P_2, P_4 are reciprocal with constant term 1; G connected gives z^d F(1/z) = +-F(z). Integrality at both ends follows from Dimitrov's Prop. 2.2. Correct.
- t_w(E) < 1 would give, by Lemma 8 (extends verbatim to E containing arcs: I read the proof, it uses nothing else) and Robinson's theorem, F rational, hence P_2 P_4 a perfect square, hence P cyclotomic by Dimitrov's Lemma 2.3, PROVIDED P_2 is not a perfect square.
- Comb coordinates z = e^(iw), J = cos w: needles of half-height 2 log|a|, 4 log|a| at abscissas 2 arg a, 4 arg a. Correct.
Wording gap. The table line says "all reciprocal non-cyclotomic P". For P(x) = R(x^2) the product P_2 P_4 is a perfect square, there are no branch points, and the inequality fails for P's own set: for P = Lehmer's polynomial in x^2 (irreducible, checked) the needles alone give 2 cap J(E) = sinh^2(log lambda) (0.0266). The statement must read "for P with P_2 not a perfect square; otherwise for the polynomial R obtained by Dimitrov's reduction". The proof sketch says this; consequences for c are unaffected.
Numerical test of R4 on real data (t4_R4_salem.py). For a Salem polynomial everything is real: J(E) = [1, cosh(4 log tau)] plus intervals with endpoints cos(2 phi_j), cos(4 phi_j). Both complementary systems, all 278 height-1 Salem polynomials of degree <= 14 (irreducibility and root count exact, PARI): 0 violations. Smallest value: Lehmer's polynomial, 2 cap J(E) = 1.0461 (arcs through 1) and 1.0501 (complementary system). So R4 is within 5% of equality at Lehmer's polynomial: an interesting fact the note does not have.
What remains unverified: Robinson's theorem (taken from Pritsker's statement, his Theorem 3); Saff-Totik Theorems I.3.3, III.1.8, III.1.9 (not read); Dubinin's and Solynin's theorems (not needed for R4, only for Pritsker's Lemma 6); R4 for polynomials with non-real needles was not tested numerically (needs a planar capacity code).

R6 [SERIOUS: conclusion wrong]. I reproduced both numbers from the one-line descriptions (t5_cows.py, t7_identify_cows.py):
- s = 1/2: fold by z^(d/2); one needle of half-height 2c at angle 0, circle points at +-2 pi/3. System through the needle: J = [-1/2, cosh 2c], 2 cap = (cosh 2c + 1/2)/2 >= 1 iff cosh 2c >= 3/2. The complementary system [-1, -1/2] U [1, 3/2] has capacity exactly 1/2 at the same c (it is a translate of [-5/4, -3/4] U [3/4, 5/4], capacity sqrt(25/16 - 9/16)/2). So c = arccosh(3/2)/2, and this number IS log phi: e^(2c) = (3 + sqrt 5)/2 = phi^2. The model's G is the golden ratio. The note did not identify it.
- s = 2/3: fold by z^(d/3); needles at angles 0 and pi, circle points at +-pi/2; 2 cap([-C, -1] U [0, C]) = 1 with C = cosh(4c/3) gives C = 1.15630449561609716531, c = 0.41405745058763744840. This matches the note's 0.4141 ONLY if both needles have half-height 4c/3, i.e. every needle has the long length 4 log(house).
But in R4 the set E has s d/2 needles of half-height 2 log|a| <= 2 log(house) (the a^2 ones) and s d/2 of half-height 4 log|a| (the a^4 ones). Lengthening the short ones is Pritsker's relaxation (first step of his Lemma 6), not a property of E. So the model shows only: "Pritsker's relaxation, all needles lengthened to house^4, cannot give Boyd at s = 2/3". It does NOT show "R4 alone cannot give Boyd, whatever capacity theorem is added" (note, R6 line and sec. 2). With the honest lengths (t9_cows_honest.py):
  - s = 2/3, long needle at 0 (half-height 4c/3), short at pi (2c/3), circle points at +-t: at t = pi/2 the binding system needs c >= 0.569335; minimising over t gives c = 0.532468 at t = 0.5361 pi. Above Boyd (0.421799).
  - s = 1/2, fold by z^(d/4), long needle at 0 (half-height c), short at pi (c/2), circle points +-t1, +-t2 free: minimum c = 0.617361 at t1 = 0.3636 pi, t2 = 0.7009 pi (both systems tight). Above Boyd.
  - s = 1, alternating long and short needles, no circle roots: 2 cap([-cosh c, -1] U [1, cosh 2c]) = 1 at c = 0.570801260235 (not pi/2 - 1, which is 0.570796), against (1/2) log(1 + sqrt 2) = 0.4407 for the lengthened set.
These honest-length values are close to the hedgehog ceilings of R5 at the same s (0.5288 and 0.6105), so in these symmetric models the two routes are about equally strong, and the Pritsker route is NOT ruled out. They are again only upper bounds for the true infimum over configurations (I tried one arrangement per s).
The same error is in STATE.md, Log 05:55: "symmetric perturbed-Pritsker model gives 0.414 < Boyd at s=2/3".

## 6. Numerical claims

Alternating hedgehog. Spikes alternately of length a and b at equal angles, N spikes: under w -> w^(N/2) it is the segment [-b^(N/2), a^(N/2)], so cap = ((a^(N/2) + b^(N/2))/4)^(2/N). Non-reciprocal Dimitrov hedgehog: N = 2d, a = house^4, b = house^2: capacity 1 iff e^(4c) + e^(2c) = 4, i.e. e^(2c) = (sqrt 17 - 1)/2, c = (1/2) log((sqrt 17 - 1)/2) = 0.22284035950634. Reciprocal, no circle roots: N = d, e^(2c) + e^c = 4, c = log((sqrt 17 - 1)/2) = 0.44568071901268, G = (sqrt 17 - 1)/2 (1.561553). Correct in the note.

Ceilings table (own code hog.py, t6_ceilings.py; parametrisation F(z) = z prod (1 - z_k/z)^(2 r_k) checked by hand: arg F is constant on each arc because the weights sum to 1; checked numerically on Dubinin's case and on a two-spike segment, lengths summing to 4):

| s | arrangement (exponents of house; 0 = circle root) | note | referee | status |
|---|---|---|---|---|
| 1 | (4,2) | 0.44568 | 0.44568072 | = log((sqrt 17 - 1)/2); smallest of all 8 necklaces of period 8, all 3 of period 6, both of period 4 |
| 4/5 | (4,2,0) | 0.4884 | 0.48836825 | NOT the minimum: (0,2,2,4,0,4) gives 0.48778406 (all six constraints tight, slack < 1e-13); 11 necklaces of period 6 scanned |
| 2/3 | (4,0,2,0) | 0.5288 | 0.52883667 | smallest of the 2 necklaces of period 4 and of all necklaces of period 8 |
| 1/2 | (4,0,0,2,0,0) | 0.6105 | 0.61050461 | smallest of the 3 necklaces of period 6 |
| 2/5 | (4,0,0,0,2,0,0,0) | 0.6864 | 0.68635708 | only this arrangement tried |
| 1/3 | (4,0,0,0,0,2,0,0,0,0) | 0.7569 | 0.75691238 | only this arrangement tried |

Remarks. (a) Their data file ceilings.json holds one arrangement per s < 1 (two mirror images at 4/5), so "periods p <= 10" in the R5 line describes the period of the single arrangement tried, not a search over arrangements; at s = 4/5 a different arrangement of period 6 is lower by 0.12%. (b) Every entry is an upper bound for the infimum that the hedgehog method could prove, found by a local optimiser. The sentence "R5 says the hedgehog inequality is strong enough in principle for every s tested" and the STATE.md line "all above Boyd, so the reciprocal side reduces to a capacity theorem" need the opposite inequality (a lower bound for the infimum over ALL arrangements, non-periodic included). It is evidence, not a reduction. (c) The entries for s < 1 are unidentified decimals (roots of a transcendental system in the atom positions and weights); under the owner's rule they belong in a section "Unexplained constants". Same for R7's 1.9940-1.9947 (I get 1.99473 for N = 3 with lengths (1.83813, 1.83813, 1), 1.99435 for N = 4, 1.99411 for N = 6) and for the s = 2/3 cow constant C above (no integer relation of degree <= 8 with small coefficients for C, C^2, e^c, e^(4c/3) at 30 digits).

R8, exact recomputation (t2_enum.py for d <= 16: every palindrome, PARI polisirreducible, poliscyclo, Sturm count of the trace polynomial Q on [-2, 2] where P(x) = x^(d/2) Q(x + 1/x), house from 60-digit roots; t2b_enum_fast.py for d = 18, 20: floating point used only as a filter G < 6, then the same exact tests; the filter error |G - G_float| was below 2e-13 on every survivor).
Height-1 irreducible non-cyclotomic palindromes, smallest G per degree and number of roots off the circle:
d = 4: 8.794621 (2); 6: 7.570558 (2); 8: 3.494276 (4); 10: 3.268014 (4); 12: 3.425588 (4); 14: 3.513145 (8); 16: 3.494276 (8); 18: 4.235819 (8); 20: 3.268014 (8). Counts of irreducible non-cyclotomic palindromes: 0, 2, 12, 38, 130, 416, 1242, 3794 for d = 2..16.
All nine values and all root counts agree with the note. The minimum is attained by x^10 + x^8 - x^7 - x^5 - x^3 + x^2 + 1 (and x -> -x, x -> x^2): trace polynomial y^5 - 4y^3 - y^2 + 2y + 1 with 3 roots in (-2, 2), so 6 roots on the circle and one complex quadruple off it; hence it is automatically flat and
G = house^10 = M^5 exactly, M = house^2 = 1.26723385944022078550, G = 3.26801350026727702826.
That is what 3.2680 IS: the fifth power of the Mahler measure of that polynomial (M is the product of two conjugate roots; no integer relation of degree <= 12 with small coefficients was found for M or G, minimal polynomial not determined). Extra: among palindromes of height <= 2 and degree <= 16 nothing else has G < 3.3 (t2c_height2.py). "Factor 2.8 above Boyd on the c scale" is log(3.268014)/log B = 2.8075.
Lehmer: G = lambda^10 = 5.071193123911648, c = 10 log(lambda) = 1.623576. Confirmed. The other Salem entries (degrees 4, 6, 8) confirmed in t4; the degree 14 and 18 entries could not be rechecked from polynomials (their coefficients are not in the data files), only as tau^d from the quoted tau.

Other arithmetic checked: R2 values, (1/4) log((pi - 2)/s) table, 4(1 - log 2) = 1.2274, pi/e = 1.1557, the lost-K crossing (pi - 2) exp(-4 log B) = (pi - 2)/theta^6 = 0.211237 (closed form not given in the note).

## 7. Constants the note leaves bare, with what they are

| Decimal in the note | What it is |
|---|---|
| 1.23479 | theta^(3/4) |
| 1.1854, 4.7416 | 1/(3 log theta), 4/(3 log theta) |
| 0.7698, 0.3247 | 4 log(lambda)/(3 log theta), 2 log(lambda) |
| 0.440687, 1.5538 | (1/2) log(1 + sqrt 2), sqrt(1 + sqrt 2) (Pritsker) |
| 0.173287, 0.346574 | (log 2)/4, (log 2)/2 (Dimitrov Thm 1, Thm 6) |
| 0.4812 | log phi |
| 0.2112 | (pi - 2)/theta^6 |
| 3.2680, 1.26723 | M^5 and M for x^10 + x^8 - x^7 - x^5 - x^3 + x^2 + 1 |
| 5.071 | lambda^10 |
| 0.4141 | (3/4) arccosh(C), C the root of 2 cap([-C,-1] U [0,C]) = 1: UNIDENTIFIED (and from a model with wrong needle lengths) |
| 0.4884, 0.5288, 0.6105, 0.6864, 0.7569; 1.9940-1.9947 | UNIDENTIFIED |

## 8. Suggestions

1. Replace R6's conclusion by the honest-length models; the Pritsker route with two needle lengths is open and, at s = 1 in the alternating model, would give up to c = 0.5708 instead of (1/2) log(1 + sqrt 2). The missing tool is the same as for hedgehogs: a symmetrisation theorem for two (three) lengths.
2. Use Voutier's Corollary 2 in R1' (covers every Salem number of every degree; four off-circle roots from d = 58).
3. Lehmer's polynomial sits at 2 cap J(E) = 1.046 in R4: test R4 as a sieve on the known small-Mahler-measure lists.
4. R5: scan all necklaces per period before calling a value a ceiling; state it as "upper bound for the ceiling".
