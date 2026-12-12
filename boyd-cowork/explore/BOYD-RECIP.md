Status: W6 one pass FINISHED (12 Dec 2026, one AI session, unrefereed). Boyd's conjecture is NOT proved, on either side. Theorems J and K from the lost notes could NOT be reconstructed (fedja's MathOverflow answer is unreachable from this sandbox and I did not find an elementary proof myself); their numbers are not refuted by my numerics but are not verified either. New here: (i) two small rigorous statements for the reciprocal side (R1, R2), (ii) the exact identity t_w(E)^2 = 2 cap(J(E)) that turns Pritsker's method into a "comb" problem and lets roots on the circle in (R3, R4), (iii) numerical "ceilings" of the hedgehog method for every share s tested: all above Boyd, worst case s = 1 (0.4457), (iv) a model in which perturbed Pritsker drops below Boyd at s = 2/3.

Labels: [P] proved here (one AI session, unrefereed) / [N] numerical, my runs / [C1] cited, read first hand / [C2] second hand or from memory / [LOST] claimed in the owner's lost notes, not reconstructed / [MODEL] true for an idealised configuration only.
Code and data: `explore/recip_code/` (`hedge.py`, `ceilings.json`, `recip_enum_h1.json`, `small_mahler.json`). Every run under 60 s.

Notation. P monic irreducible reciprocal in Z[x], degree d, not cyclotomic; H = house, G = H^d, c = d log H = log G.
s = share of roots OFF the unit circle (s d roots off, half of them outside). M = Mahler measure.
Boyd's number: B = theta^(3/2) = 1.524703, log B = 0.421799. On the c scale: Dimitrov 0.173287, Dimitrov Thm 6 0.346574, Boyd 0.421799, Pritsker 0.440687.

---------------------------------------------------------------------------------------------------

## 0. Results at a glance

| # | Statement | Range | Label |
|---|---|---|---|
| R1 | G >= M^(2/s). Hence a reciprocal counterexample to Boyd needs M < sqrt(B) = 1.23479 AND s > 2 log M / log B. | all reciprocal P | [P] trivial |
| R1' | With Voutier's bound log M > V(d) = (1/4)(log log d / log d)^3: Boyd's bound holds whenever the number of roots off the circle is <= 4.7416 d V(d) = 1.1854 d (log log d/log d)^3. This is >= 2 for d >= 41, >= 4 for d >= 92, about 26 at d = 1000. In particular every Salem number of degree >= 41 has G > B (degrees <= 40 rest on the owner's computation or on the known list of small Salem numbers). | reciprocal, few roots off circle | [P] given [C1 abstract] Voutier arXiv 1211.3110 |
| R1'' | If Lehmer's conjecture holds with Lehmer's constant 1.17628: Boyd's bound holds for all reciprocal P with s <= 0.7698. | conditional | [P] given Lehmer |
| R2 | Dimitrov + Dubinin with circle roots counted honestly: c >= log 2 / (2(2 - s)), from 0.3466 at s = 1 down to 0.1733 as s -> 0. | all reciprocal P | [P] given [C1] Dimitrov Thm 1 proof, Dubinin |
| R3 | Identity. For a compact E invariant under z -> 1/z with connected complement G containing 0 and infinity: Pritsker's weighted Chebyshev constant satisfies t_w(E)^2 = cap(E) exp(-g_G(0,inf)) = 2 cap(J(E)), J(z) = (z + 1/z)/2. Check: E = [1/Y, Y] gives ((sqrt Y - 1/sqrt Y)/2)^2, Pritsker's (3.18). | potential theory | [P] |
| R4 | Pritsker's method with roots on the circle. Cut the plane along the radial segments [a^2, 1/conj(a)^2], [a^4, 1/conj(a)^4] (off-circle roots) and along arcs of the unit circle joining the circle branch points a^2, a^4 in pairs, conjugation-symmetric. For EVERY such cut system E: 2 cap(J(E)) >= 1. There are always two complementary arc systems S1, S2 (their J-images tile [-1,1]); both inequalities must hold. | all reciprocal non-cyclotomic P | [P] given Pritsker's Lemmas 4, 5, 8 and Robinson's theorem [C1]; the step from this to a bound on c needs a capacity estimate I do not have in general |
| R5 | Hedgehog ceiling. Least c for which SOME hedgehog with the right spike counts and lengths has capacity >= 1 (over all angles): s = 1: 0.44568 (= log((sqrt17 - 1)/2), alternating long/short spikes); 0.8: 0.4884; 2/3: 0.5288; 1/2: 0.6105; 0.4: 0.6864; 1/3: 0.7569. All above Boyd; minimum at s = 1. Non-reciprocal Dimitrov hedgehog: 0.22284. | periods p <= 10, local optimiser | [N] upper bounds for the true infimum; not exhaustive |
| R6 | Perturbed-Pritsker cows (n-fold symmetric configurations of R4): s = 1/2: c = arccosh(3/2)/2 = 0.4812 (above Boyd); s = 2/3 with circle points midway between rays: c = 0.4141 (BELOW Boyd). So R4 alone cannot give Boyd near s = 2/3. | two symmetric configurations | [MODEL][N] |
| R7 | The "linear" guess (capacity 1, all spikes >= 1 implies mean of L_j^(N/2) >= 2) is true for N = 2 numerically and FALSE for N >= 3 (minimum 1.9940 to 1.9947). | N <= 8 | [N] |
| R8 | Height-1 irreducible reciprocal polynomials, d <= 20: smallest G is 3.2680 (d = 10 and 20, s = 0.4). Known small-M polynomials: Lehmer G = 5.071, others larger. Real reciprocal polynomials sit a factor 2.8 above Boyd on the c scale. | d <= 20, height 1 | [N] not exhaustive |
| J, K | Theorem J (0.2114; reciprocal 0.3794) and Theorem K (table 0.379 / 0.629 / 1.170 / 2.333) | | [LOST] not reconstructed, see sec. 1 |

---------------------------------------------------------------------------------------------------

## 1. Task 1: Theorems J and K. Reconstruction FAILED; exactly where

What was read first hand [C1]: Dimitrov arXiv 1912.12545 (Thm 1; Thm 3 = Dubinin: a hedgehog with n spikes of length <= L has capacity <= L 4^(-1/n); Thm 6; proof of Thm 1 on pp. 15-16); Pritsker arXiv 2101.06710 (complete proof); van Ittersum, Ringeling, Zudilin arXiv 2105.14837.
What could not be read: MathOverflow question 64099 (V. Lev, "The maximum of a polynomial on the unit circle") with the answers of Eremenko and fedja. The site refuses the fetch tool; the Stack Exchange API and the Wayback Machine are blocked by the sandbox proxy. Dimitrov's acknowledgement confirms that the discussion exists and that Eremenko and Nazarov pointed him to Dubinin from there. Dubinin's own paper was not read (second hand through Dimitrov and Pritsker).

Exact framework I rebuilt (all [C1] from 2105.14837, formulas checked numerically in `hedge.py`):
- A hedgehog of capacity 1 with n spikes corresponds to atoms z_1..z_n on the unit circle with weights r_k > 0, sum 1. F(z) = z prod (1 - z_k/z)^(2 r_k) maps |z| > 1 conformally onto the complement.
- With U(theta) = sum r_k log|e^(i theta) - z_k|: the sector at atom k has angle 2 pi r_k; spike j is the image of the arc between two consecutive atoms; its length is L_j = exp(2 max_arc U); its harmonic measure is (arc length)/2 pi.
- Jensen: the mean of U over the circle is 0. Dubinin's theorem reads: max U >= (log 2)/n for every probability measure with n atoms on the circle.
- Natural scale-free length of a spike: M_j = L_j^(n/2). Dubinin: max M_j >= 2. A root on the circle gives M = 1.

Facts I could prove on the way [P] (none of them is Theorem J):
- U is concave on each arc, with -U'' >= 1/4 + U'^2 (Cauchy-Schwarz) and -U'' >= exp(-2U) (AM-GM). Consequence: a spike of length L has harmonic measure <= sqrt(L)/2 (sharp for n = 1, blind to n).
- Midpoint/concavity form of Jensen: sum_j omega_j log L_j >= 2(1 - log 2) sum_j omega_j (r_(j-1) + r_j), omega_j = harmonic measure of spike j. For equal sectors and equal spikes this gives n log L >= 4(1 - log 2) = 1.2274 instead of Dubinin's log 4 = 1.3863. I suspect fedja's argument is of this kind, sharpened; I could not make it sharp.
- Sub-mean-value family: f = F(z)/z has no zeros and f(inf) = 1, so for every subharmonic s on the plane, sum_j integral over arc j of s(2U, phi_j - theta) d theta >= 2 pi s(0). With s = Re exp(p zeta) this gives n log L >= pi/e = 1.156. Not sharp either.
- Per-arc "deficit proportional to (arc length)^2" is false (counterexample: uniform charge with one gap).

Why J cannot be pinned down from its description. If J has the form "(1/N) sum m(M_j) >= m(2)" and K's asymptote (1/4) log((pi-2)/s) is derived from it, then necessarily (m(2) - m(1)) / (slope of m at infinity) = (pi - 2)/4 and m(1) = pi log 2 = 2.177586. I tried the natural candidates (integrals over (0, pi) of |log(M sin)|, of (M sin - 1)^+, of max(M sin - 1, -log(M sin)), and x - 1 - log x) and none satisfies this together with 0.2114. So the curve m stays unknown.

Consistency tests of the lost numbers [N]:
- pi log 2 = 2.177586 (ok). (1/4) log((pi-2)/s): 0.2064, 0.6088, 1.1844, 2.3357 at s = 1/2, 1/10, 1/100, 1/10000; the lost table says 0.379, 0.629, 1.170, 2.333. So the formula is an asymptote only (and the table is not uniformly above or below it); 0.379 at s = 1/2 is probably the J floor 0.3794, not the formula.
- J's 0.2114 must not exceed the true extremal value of the two-level hedgehog problem (d spikes <= H^4, d spikes <= H^2, any angles). The alternating equal-angle hedgehog is explicit (it is the preimage of a segment under w -> w^d): capacity 1 iff e^(4c) + e^(2c) = 4, c = 0.222840. My optimiser found nothing below 0.22284 for periods 2, 4, 6. So 0.2114 <= 0.2228: not refuted, and if J is true it is within 5% of sharp.
- For a reciprocal P with no circle root the same hedgehog has d spikes, so J would give 2 x 0.2114 = 0.4228 > Boyd 0.4218 by a hair. The lost notes quote 0.3794 for "reciprocal": consistent with a minimum over s taken near s = 1/2.
- K's table lies below my ceilings R5 at s = 1/2 (0.379 < 0.6105): not refuted.

---------------------------------------------------------------------------------------------------

## 2. Task 2: threshold s*, perturbing Pritsker, the remaining gap

Threshold from the lost K. The asymptote crosses Boyd at s = (pi - 2) exp(-4 log B) = 0.2112 (the owner's "roughly 1/5"). The exact s* cannot be computed without the curve m; from the lost table it lies between 1/10 (0.629 > Boyd) and 1/2 (0.379 < Boyd). I do not stand behind any decimal of s*.

What is rigorous today instead of K: R1'. In share terms it only covers s <= 1.1854 (log log d / log d)^3 (0.052 at d = 41, 0.043 at d = 100, 0.026 at d = 1000), which tends to 0. A uniform share needs J/K or Lehmer (R1'': s <= 0.7698).

R1 proof. The s d/2 roots outside have modulus <= H, so M <= H^(s d/2), G = H^d >= M^(2/s). Boyd fails only if M^(2/s) < B.

R2 proof. Dimitrov's hedgehog has spikes to a^2 and a^4. Off-circle roots come in pairs a, 1/conj(a) on one ray: s d rays in all. Circle roots give up to 2(1-s)d spikes of length 1. All spikes <= H^4, N <= (2-s)d, capacity >= 1, Dubinin: (2-s) d * 4 log H >= log 4.

R3 proof. u(z) = g_Omega(J(z), inf), Omega the complement of J(E), is harmonic on G minus {0, inf}, zero on E, with poles log|z| at inf and -log|z| at 0, so u = g_G(z,inf) + g_G(z,0). Compare constants at infinity: -log cap(E) + g_G(0,inf) = -log(2 cap J(E)). Pritsker's Lemma 5 is t_w^2 = cap(E) exp(-g_G(0,inf)).

R4 proof sketch. F = branch of sqrt(P_2 P_4) on G = complement of E; every component of E holds an even number of branch points, so F is single valued; F = D near 0 has integer coefficients (Dimitrov Prop. 2.2); z^d F(1/z) = +-F on G because G is invariant under z -> 1/z and connected, so the expansion at infinity is integral too. If t_w(E) < 1, Pritsker's Lemma 8 (weighted Fekete polynomials; needs only the symmetry of G) and Robinson's theorem make F rational, so P is cyclotomic (after Dimitrov's reduction when P_2 is reducible, which keeps G and s). In the coordinate z = e^(iw), J = cos w, the set is a comb: real intervals (circle cuts) plus vertical needles of half-height 2 log|a| and 4 log|a| at abscissas 2 arg a and 4 arg a; the statement is cap(cos(comb)) >= 1/2. Without needles cap = 1/2 exactly for the full interval, so the needles must pay for whatever the cuts leave uncovered, in both complementary cut systems.
Not checked line by line: Pritsker's Lemma 8 for sets containing arcs (his proof uses only inversion symmetry and Fekete points; I see no obstacle).

Can the two methods meet? Honest answer: not with theorems available to me.
- Hedgehog route. R5 says the hedgehog inequality "capacity >= 1" is strong enough in principle for every s tested, with margin 5.7% at s = 1 growing to 45% at s = 1/2. What is missing is a capacity theorem for hedgehogs with spikes of three different lengths at arbitrary angles (Dubinin's theorem handles equal lengths only). Conjecture H: for N/2 spikes <= a and N/2 spikes <= b, capacity <= ((a^(N/2) + b^(N/2))/4)^(2/N) (alternation is extremal). H would give G >= (sqrt17 - 1)/2 = 1.5616 for reciprocal P without circle roots, slightly better than Pritsker's 1.5538; a three-level version would settle the reciprocal side. Evidence: periods <= 6 only [N]. R7 warns that the obvious generalisation (linear in L^(N/2)) is false, by 0.3%.
- Pritsker route. R6: in the symmetric model with one circle point midway between consecutive rays (s = 2/3) the constraint of R4 is met already at c = 0.4141 < 0.4218. So R4 by itself cannot prove Boyd around s = 2/3, whatever capacity theorem is added, unless the arithmetic of the circle points (they are a^2 and a^4 of the same a) is used. At s = 1/2 the model gives 0.4812.

Remaining reciprocal gap, stated three ways:
1. Unconditional and rigorous (R1', Pritsker): reciprocal P of degree >= 42 with at least one root on the circle and more than 1.1854 d (log log d/log d)^3 roots off it.
2. In terms of M (R1): M < 1.23479 and s > 2 log M/0.4218. All known small-M polynomials have s <= 0.2 or so, far from this corner.
3. If the lost K is right: s between about 0.21 and 1 (s = 1 excluded by Pritsker). If Lehmer's conjecture is right: s between 0.7698 and 1.

---------------------------------------------------------------------------------------------------

## 3. Task 3: spherical cow and real polynomials

Cow. Off-circle roots at radii R and 1/R, the rest on the circle: M = R^(s d/2), G = M^(2/s). The measure-level cow is vacuous (G -> 1 as R -> 1), like W3's cow (a). One integrality fact at a time:
- cow + Lehmer's constant: c >= 0.3247/s; crosses Boyd at s = 0.7698.
- cow + hedgehog capacity (R5 ceilings, best case for the method): c >= 0.4457 at s = 1, increasing as s falls.
- cow + Pritsker comb (R6): 0.4407 at s = 1 (proved), 0.414 at s = 2/3, 0.481 at s = 1/2.
Lyapunov reading (owner's bridge): c = (top exponent) x d, log M = entropy = (s d/2) x (mean positive exponent); G >= M^(2/s) is "top exponent >= entropy / unstable dimension", equality iff the unstable spectrum is flat. Circle roots are neutral directions: they dilute s and help.

Real data [N].
- Height-1 irreducible reciprocal polynomials, d = 4..20 (all 3^(d/2) palindromes): smallest G per degree: 8.795 (4), 7.571 (6), 3.494 (8), 3.268 (10), 3.426 (12), 3.513 (14), 3.494 (16), 4.236 (18), 3.268 (20). Minimum 3.2680: x^10 + x^8 - x^7 - x^5 - x^3 + x^2 + 1 (M = 1.26723, 4 roots off the circle, flat) and its x -> x^2 image. Height 1 only, so not the true minima (Stankov arXiv 1806.06424 has the reciprocal table to d = 34; not re-read by me).
- Small Mahler measure polynomials whose coefficients I could reconstruct and verify by M: Lehmer (M 1.176281, 2 of 10 off, G 5.071, c 1.624); degree 18 (1.188368, G 22.34); degree 14 (1.200027, G 12.84; 1.202617, G 13.24); degree 10 (1.216392, G 7.09); Salem degree 8, 6, 4 (G 7.23, 7.57, 8.79). The rest of Mossinghoff's list was not reconstructed.
- Closest to Boyd among everything seen: G = 3.268, i.e. c = 1.184 against 0.4218.

---------------------------------------------------------------------------------------------------

## 4. Task 4: what is what

Proved here (one AI session, unrefereed): R1, R2 (given Dimitrov/Dubinin), R3, the reduction in R4 (given Pritsker's lemmas and Robinson), the auxiliary facts of sec. 1.
Conditional: R1' on Voutier's theorem (abstract read) and, for d <= 40, on the owner's computation; R1'' on Lehmer's conjecture; everything quoted from J and K on the lost notes.
Numerical: R5, R6, R7, R8, the consistency checks of sec. 1.
Second hand: Dubinin's theorem (via Dimitrov, Pritsker); Robinson's theorem (via Pritsker); fedja's argument (not seen at all).

## 5. Dead ends
1. Reading fedja's answer: blocked (MathOverflow, Stack Exchange API, Wayback).
2. Pointwise differential inequalities for U on an arc (AM-GM, Cauchy-Schwarz): valid but blind to the number of spikes.
3. Per-arc deficit inequalities (linear or quadratic in the arc length): either not sharp (constant 1.2274 instead of 1.3863) or false.
4. Sub-mean-value inequalities for functions of log(F(z)/z) monotone in the modulus: at best 1.156; the free phases of the arcs lose the sharp constant.
5. Comparison with a single spike or with the symmetric hedgehog (Carleman domain monotonicity): gives bounds that do not scale like 1/d for crowded spikes.
6. Linear conjecture mean L_j^(N/2) >= 2: false for N >= 3.
7. Pritsker's comb with circle cuts, symmetric model at s = 2/3: below Boyd.
8. Guessing the curve m of Theorem J from its four published numbers: no natural candidate fits.

## 6. Best next steps
1. Get fedja's answer (MathOverflow 64099) and the owner's Lean file for J; with the curve m in hand, K is a one-line consequence and s* can be computed exactly. Check then whether J at s = 1 really gives 0.4228.
2. Test Conjecture H harder (periods up to 12, global optimiser), and look for a proof by polarisation or by Dubinin's dissymmetrisation applied to the pair (long spikes, short spikes).
3. Use the arithmetic link between the two spike families (the a^4 spike sits at twice the angle of the a^2 spike); neither method uses it, and R6 shows the Pritsker route needs it.
