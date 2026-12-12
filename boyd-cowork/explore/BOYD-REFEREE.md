Status: W4 referee pass on BOYD-WEDGE.md FINISHED (12 Dec 2026, one AI session, independent of W3). The proved lemmas (R0-R4) survive: no error found in the proofs, 0 failures in my own tests. Errors found are in the periphery: one wrong formula in sec. 6 (conservative), two wrong literature statements (Rhin-Wu table and Stankov's question ARE reachable; the d=26 guess is wrong), one grid artefact (0.1418 should be 0.1421), one unexplained number (2.6%), and the cow (c) bound is contradicted, as a literal statement, by real wedge polynomials. Boyd's conjecture is NOT proved and the wedge is NOT closed; nothing here changes that.

Labels: [H] checked by hand by the referee / [N] my own numerics (not W3's code) / [C1] source read by me through a fetch of the source itself / [C2] second hand.
All my numerics were run in fresh Python (numpy, scipy, sympy), not with W3's scripts and not with python-flint. Each run took under 60 s.

---------------------------------------------------------------------------------------------------

## 1. Verdict table

| # | Item | Verdict | Where the problem sits |
|---|---|---|---|
| 1 | Index lemma j <= min(k, d-k), Proof 1 (winding) | correct [H][N] | none. Uses only: P(0) = +-1, P != +-P*, no root on the circle. Irreducibility not needed |
| 1 | Index lemma, Proof 2 (Schur) | correct [H] | none; the uniqueness used is Caratheodory-Fejer / Schur parameters (k+1 coefficients fix a degree-k Blaschke product). Would be worth one line of justification in the text |
| 2 | Structure of W, parts (a), (b), j = k, \|c_j\| = 1 (Kronecker) | correct [H][N] | none |
| 2 | Harmonic-measure claim R2(c) | correct [H][N] | none. Remark: the "exactly 1 per arc" law needs only j = min(k,n), not \|c_j\| = 1; table row R2 words it as if it needed both |
| 3 | Trace asymmetry R3 | correct [H][N] | sec. 3 R3 line 1: the "+ const" is spurious (the constant is 0); harmless. 0.153 confirmed (0.1536) |
| 4 | Fourth-moment lemma and its consequence (R4) | correct [H][N] | none |
| 4 | Constants 6^(1/4), 0.89902, 0.94817, 0.0532, eta 0.0318 / 0.0256, 0.056 / 0.0050 | correct [N] | none |
| 4 | Table 2.2, last row: "potential bounded by c(1 + 2.6%)" | wrong number | sec. 2.2, row "Fourth-moment R4". At rho^(2k) = 0.9 the margin is 0.06%, at 0.95 it is 3.18%, the maximum (rho -> 1) is 6.20%. 2.6% matches nothing |
| 4 | Sec. 6: "sup U = log((M + q')/(1 - M q'))", "s = 6.36", "t <= 0.0082", "k <= d/122" | wrong formula, conclusion conservative | sec. 6, paragraph 4. The sup of \|w - A\|/\|1 - conj(A) w\| on \|w\| = q' is (M - q')/(1 - M q'). Correct result: t <= 0.0099 (k <= d/101), optimum s = 5.24. Their 0.0082 / 6.36 is reproduced exactly by their wrong formula |
| 5 | Top edge: arithmetic 0.332868, 0.333154, 0.2890 | correct [N] | none |
| 5 | Top edge: cited gap 0.000260 and equality case | correct, now mostly first hand [C1] | see sec. 4 below. Gap is theta_2 - theta_0 = 0.00026031, theta_2 = 1.3249783 |
| 6 | Cow (a), measure cow vacuous | correct [H] | none |
| 6 | Cow (b), Res(P,P*) formula, table, sqrt2 limit | correct for the model [H][N] | threshold is t = 0.1421, not 0.1418 (sec. 4b and R7): 0.1418 is the last point of a 400-point grid in cow.py, and at t = 0.1418 G_cow = 1.5245 < B. Also see caveat on "rotating A, B" below |
| 6 | Cow (c), phi^(1/(1-t)) | derivation correct as a model [H]; misleading as a statement about polynomials | sec. 4c last lines and STATE log 04:43: real wedge polynomials with M - 1/M < 1 exist at d = 8, 11, 13 (not only on the Q(x^m) orbit). See sec. 5 below |
| 7 | Units only (R0) | correct [H] | none |
| 7 | Reduction to primitive P | correct [H], given Theorem 2 and the d <= 40 computation | sec. 7(c): the "fundamental domain" normalisation for x -> -x fails when d is odd and d is the only odd exponent (e.g. x^3 + x^2 - 1 vs x^3 - x^2 + 1). Cosmetic |
| 8 | Literature: Dimitrov, Pritsker, Dubickas 0.3096, Smyth survey, Rhin-Wu abstract, new 2026 arXiv items | confirmed [C1] | none |
| 8 | Literature: "body/table of Rhin-Wu not reachable", "x^26 - 2 is probably the Rhin-Wu extremal at d = 26", "bi- means x^d - 2 already wins for some d <= 28" | wrong | sec. 1 item 2, cautions (i). The whole Rhin-Wu table is reproduced in Stankov, arXiv 1806.06424, Table 2 (a paper W3 lists as read). m(26)^26 = 1.974367 from P13(x^2); binomials are extremal only at d = 1, 2 |
| 8 | Literature: "Stankov's question about an odd prime could not be confirmed" | wrong | sec. 1 item 2, caution (ii). Stankov 1806.06424 asks: is there any prime d != 2 with m(d)^d = 2 |
| 8 | He Qijun and "shou" preprints | NOT FOUND by me either | agree with W3: unverified, known only from the deck |

---------------------------------------------------------------------------------------------------

## 2. Details on the proofs (items 1-4, 7)

Set-up checked: with P = sum a_i x^i monic, a_0 = eps = +-1, P* = sum a_(d-i) x^i, P*(0) = 1, f = P/P* in Z[[z]].

R1, Proof 1. U = P - eps P* has U(0) = 0, top coefficient 1 - eps^2 = 0, and u_i = -eps u_(d-i). So u_j != 0 forces u_(d-j) != 0, hence j <= d/2, U = z^j W, deg W = d - 2j, W(0) = c_j, lead W = -eps c_j. On the circle P*(z) = z^d conj(P(z)), so |f| = 1; winding number k - n; a degree-w circle map hits each value at >= |w| distinct points; f = eps exactly at unit roots of W. All steps hold. [H]
R1, Proof 2. g - eps h = (f - eps) h = O(z^j), so g and eps h share coefficients 0..j-1. If j >= k+1 they share k+1 coefficients; the Schur parameters gamma_0..gamma_k of g (with |gamma_k| = 1) are functions of those coefficients, so the Schur algorithm terminates identically for eps h: eps h = g, f = eps, contradiction. Same with roles swapped. Holds. [H]
The identity c_j = a_j - eps a_(d-j) holds because P*(0) = 1. Examples verified: x^5+x^4-x^2-x-1 has k = j = 2 and P + P* = -x^2(x+1) [N].

R2(c). The argument (lift of arg f stays strictly between consecutive lifts of arg eps on an open arc, so each arc contributes -1, 0 or +1 turns; with j = min(k,n) the count forces all equal) is right. [H]
Test [N]: every height-1 polynomial of degree 3..10 with P(0) = +-1, no root on the circle, not +-reciprocal (reducible ones included): 2,708 cases with j = min(k,n) (2,264 with more than one arc): every arc has signed harmonic mass 1 within 1.3e-5 (root-finding noise). 7,349 sampled cases with j < min(k,n): every arc mass in {-1, 0, 1} within 1e-3 and the masses sum to d - 2k. A first run showed apparent masses of 2; these were my tolerance missing triple unit roots of W (e.g. P = 1+x+x^2-x^3-x^4+x^6 has W = -(x-1)(x+1)^3); with a proper tolerance there are no exceptions.

R1/R2(a,b)/R3 test [N]: 74,246 polynomials (all height-1 with d <= 10 as above: 40,530; plus 40,000 random draws of height <= 3, d = 4..14, of which 33,716 qualified). Violations: j <= min(k,d-k): 0. Unit-root count of W >= |d-2k|: 0. D_m = 0 for m < j and D_j = eps j c_j: 0. |D_j| <= sum 2 sinh(j|lambda_i|): 0. j = min(k,n) occurred 7,049 times, each time all roots of W on the circle. W3's own count was 47,330 on sparse irreducible factors; my sample is different in kind (dense, includes reducible P), so the two tests are independent.

R3 by hand: f/eps = prod (1 - z/a_i)/(1 - a_i z) exactly, so log(f/eps) = sum_m (z^m/m)(s_m - s_(-m)) with no constant. The convexity step sinh(ju/d) <= (u/c) sinh(jc/d) for 0 < u <= c is right. Note 2L < 0.8436 is crude; L <= (1-t)c gives a stronger bound (0.44 j instead of 0.153 j at t = 1/3). Not an error.

R4 by hand: [z^(2j)] f^2 = c_j^2 + 2 eps c_(2j), parity argument right, even case 16 rho^(2j) >= 4 rho^(2j) + rho^(4j) right. |z-a|/|1 - conj(a) z| = 1/|Blaschke factor at 1/conj(a)|, so U = -log|h| >= 0, harmonic on |z| < 1/H, U(0) = L. Right.
Test [N]: 2,796 (polynomial, rho) pairs, rho = 0.5/H, 0.9/H, 0.99/H: mean|f|^4 >= 1 + 4rho^(2j) + rho^(4j): 0 failures; U >= 0, mean U = L, sup U >= quarter-log, |f| <= e^U: 0 failures.
Sec. 6 by hand: the identity U = sum (1/2) log(1 + (1-rho^2)(1-b^2)/|z-beta|^2) and the bound U <= (c/d)(1-rho^2) sum |z-beta|^-2 are right; the Proposition is a correct conditional statement. Caveat for whoever uses it: for equidistributed angles the left side of (E_s, eta) is about n (1-rho^2)/(b^2-rho^2), i.e. about n s/(s-u), not n; so eta <= 0.0318 needs s well above c, which pushes the admissible k down further. The discriminant "energy identity" at the end of sec. 6 is right [H].

R0 and primitive reduction: M = |P(0)|/prod_inside|a| >= |P(0)|, M <= H^(d-k): right. P = Q(x^m) keeps (t, M, G) and multiplies (d, k, j): right. With k(Q) = 1 it is Theorem 2, with k(Q) >= 2 it is the wedge at degree d/m (covered by computation if d/m <= 40): right. Remark sec. 2.1 "irreducible non-reciprocal P has no root on the circle": right.
Sec. 2.1 Blaschke form of WEDGE: "zeros of h in |z| >= B^(-1/(k+n))" should be ">" to match "G < B"; cosmetic.

---------------------------------------------------------------------------------------------------

## 3. Recomputed constants [N]

theta = 1.3247179572, B = 1.5247025799, log B = 0.4217993615, B^4 = 5.4043136.
- 6^(1/4) = 1.5650846. Threshold rho^(2j) > 0.8990194, rho^j > 0.9481663, s k/d < 0.0532253. Agree.
- q^2 = 0.95: quarter-log 0.43523, eta <= 0.0318, sk/d <= 0.02565. q^2 = 0.99: 0.44543, eta <= 0.0560, sk/d <= 0.00503. Agree.
- R5: gap 1e-4 -> t >= 0.333154; gap 2.6e-4 -> t >= 0.332868; exact gap 0.00026031 -> 0.3328675; no measure in (theta, 1.3497) -> 0.28904. Agree.
- "needed M exceeds 1.4433 only for t < 0.130": 0.13008. Agree.
- Cow (b): M_min and G_cow at t = 0.001, 0.05, 0.10, 0.20, 0.25, 0.30, 1/3 all agree to 4 digits. Crossing of B at t = 0.14207, not 0.1418.
- Cow (c): 1.6180, 1.7069, 1.8249, 1.9886, 2.0582. Agree. theta - 1/theta = 0.56984. Agree.
- Resonance numbers 0.57 / 0.24 / 0.013: these use three different M (theta, about 1.43, phi). With M = 1.4433 at t = 1/5 it is 0.230. Cosmetic.
- Dead end 4: 0.42454 and 0.43016. Agree (the text's "L = 0.28" means L = log theta).
- Sec. 6 crystalline case: with W3's formula I get t <= 0.00820 at s = 6.35 (reproduces their numbers); with the correct sup, t <= 0.00990 at s = 5.24.

---------------------------------------------------------------------------------------------------

## 4. Top edge (item 5): what the literature says and what is second hand

- Smyth survey, arXiv math/0701397 [C1 for the survey, C2 for Smyth 1971]: non-reciprocal algebraic integer => M >= theta_0; equality only for alpha conjugate to (+-theta_0)^(+-1/k); otherwise M > theta_0 + 10^-4; "increased to 0.000260... by Dixon and Dubickas [52, Th. 15]".
- Dixon and Dubickas, "The values of Mahler measures" (author's PDF on J. D. Dixon's Carleton page, dated 28 Sep 2004; published in Mathematika) [C1, through a summarising fetch, not read line by line]: Theorem 15 states inf(R cap N) >= theta_2 = 1.32497..., theta_2 the largest real root of 4X^8 - 5X^6 - 2X^4 - 5X^2 + 4. The gap statement W3 needs is not the theorem itself but a sentence of its proof: "Hence the interval (theta_0, theta_2) contains no nonreciprocal measures." I computed theta_2 = 1.3249782659, so the gap is 0.0002603087. This matches the survey's 0.000260.
- Still second hand: the two inputs of that proof, namely Smyth's thesis (M = theta_0 or M > theta_0 + 0.00029 when l >= 2k) and Dubickas 1997, Theorem 1 (case l < 2k); and Smyth's equality characterisation.
- The equality family has k/d in {1/3, 2/3} whatever the degree of the k-th root [H], so R5's logic is sound.
- Verdict: R5 is correct given these inputs; the gain (0.33333 -> 0.33287) is as tiny as W3 says.
- Side remark: Dixon-Dubickas write P/P* = 1 + b_k X^k + b_l X^l + ... and split on l >= 2k. Their k is W3's index j. So the index j is a standard object of Smyth's method; I did not find the bound j <= min(k, d-k) stated, but novelty is unverified. W2's log line (05:40) reports the same "winding lemma m <= k" found independently.

---------------------------------------------------------------------------------------------------

## 5. The cows (item 6)

(a) Correct: each bracket (1-t) log max(R,|b|) + t log max(r,|b|) is >= 0 in the three ranges of |b|. [H]

(b) The resultant formula is right: prod over outside pairs = (1 - A^2)^n, inside pairs = (1 - B^2)^k, cross terms = (1 - A B^(n/k))^(2k). [H] Table right. Two caveats.
- The formula takes A, B real (signs only). The sentence "cyclotomic resultants and P(+-1) are satisfied by rotating A, B" uses a freedom that, applied to Res(P,P*) itself, would raise |1 - A^2| to M^2 + 1 and remove the constraint altogether. So sqrt2 is the answer of one particular model, not a robust wall.
- "This reproduces He's wall" cannot be checked: the He preprint was not found (sec. 6). Treat as a guess.

(c) The chain mean log|g - eps h| -> log|g - eps h(0)| -> log(1 - M^-2) is right once independence of z and z^n is assumed, and the exact Jensen identity log M(W) - log M = mean_T log|f - eps| is right [H]. So "M - 1/M >= 1 in the model" is a correct model statement.
As a statement about polynomials it fails, and not only on the orbit Q(x^m) that W3 names. Using the Rhin-Wu extremals (sec. 6) [N]:

| polynomial | d | k | t | M | M - 1/M | G | phi^(1/(1-t)) |
|---|---|---|---|---|---|---|---|
| Q(x^2), Q = x^5 - x^3 - x^2 + x + 1 | 10 | 2 | 0.200 | 1.44327 | 0.750 | 1.77532 | 1.825 |
| x^8 + x^7 + x^4 - x^2 + 1 (primitive) | 8 | 2 | 0.250 | 1.44577 | 0.754 | 1.79173 | 1.900 |
| Rhin-Wu P11 (primitive) | 11 | 3 | 0.273 | 1.45460 | 0.767 | 1.84242 | 1.938 |
| Rhin-Wu P13 (primitive) | 13 | 3 | 0.231 | 1.46584 | 0.784 | 1.97437 | 1.869 |

So three primitive wedge polynomials have M < phi, and for the first three rows G is below the cow's phi^(1/(1-t)). W3's text does say "off resonance" and lists shallow inside roots as a failure mode, so this is not a false theorem; but the STATE log line "frequency-separated cow gives M - 1/M >= 1, G >= phi^(1/(1-t)) >= 1.618 on the whole wedge" reads as stronger than it is. The cow is a heuristic for small t only; in the range t >= 0.2 real minima sit below it.

---------------------------------------------------------------------------------------------------

## 6. Literature (item 8): my own searches

| Claim in BOYD-WEDGE.md | My check | Result |
|---|---|---|
| Rhin-Wu 2007 compute m(d) for d <= 28; extremals divide bi-, tri- or quadrinomials | AMS abstract page (fetch summary); Smyth survey | confirmed [C1 abstract] |
| Rhin-Wu table not reachable | Stankov arXiv 1806.06424, Table 2 lists m(d), m(d)^d and P_d for d <= 28 | W3 wrong: table reachable [C1 via Stankov, fetch summary; rows for d = 7, 17, 19, 23 partly garbled in my extraction] |
| "x^26 - 2 is probably the d = 26 extremal"; "bi- means x^d - 2 wins somewhere <= 28" | same table | wrong: m(26)^26 = 1.974367 from P13(x^2); binomials only at d = 1, 2 |
| Stankov's prime question "could not be confirmed" | same paper | wrong: it asks whether there is a prime d != 2 with m(d)^d = 2 |
| Boyd 1985: conjectures, tables | not reachable for me either; Stankov confirms Boyd's reciprocal table to degree 16; Smyth survey confirms the Lind-Boyd 2/3 conjecture and (3/2) log theta_0 | second hand, consistent |
| Dimitrov Thm 1 (2^(1/(4n))), Thm 6 (reciprocal, non-vanishing on circle, 2^(1/(2n))), sec. 5.1 quote on Dubickas 0.3096 | arXiv 1912.12545 PDF | confirmed [C1] |
| Pritsker Thm 1: reciprocal, no conjugate on the circle, house >= (1+sqrt2)^(1/(2n)); Dubickas 0.30965 | arXiv 2101.06710 PDF | confirmed [C1]; G >= 1.5538 |
| Dubickas 1997: c > 0.3096 non-reciprocal | Smyth survey, Dimitrov, Pritsker | confirmed second hand (three sources agree); e^0.3096 = 1.3629 |
| Dubickas inequality M^2 (prod \|log\|a_i\|\|)^(1/d) >= 1/(2d) | Smyth survey | present but garbled for me too; exponents not confirmed |
| Cangini 2610.28782, Habegger-Schmidt 2608.00774, Voutier 2609.37886 | arXiv API id lookup | exist with the stated titles [C1] |
| He Qijun, Nov 2026, G >= sqrt2 non-reciprocal | arXiv API: au:"He Qijun" (8 hits: robotics, RNA structures, Groebner bases; none on this); all:"Schinzel-Zassenhaus" by date (newest is Cangini, Oct 2026); math.NT non-reciprocal; math.NT 1 Nov-12 Dec 2026 with Mahler measure / house / Zassenhaus / algebraic integer (9 hits, none relevant); two web searches | NOT FOUND |
| "shou", Nov 2026, about 1.451 reciprocal | arXiv API math.NT au:shou (only Shou Yoshikawa, algebraic geometry); the same topic queries; web search | NOT FOUND |

Not searched: ChinaXiv, viXra, ResearchGate, personal pages. So "not on arXiv, not visible to web search" is what is established, not non-existence.

Useful by-products of the Stankov table for the other workstreams [C1 + N]:
- Rhin-Wu minima G(d) = m(d)^d: 1.963553 (4), 1.775323 (5), 1.861708 (7), 1.791730 (8), 1.775323 (10), 1.842422 (11), 1.974367 (13), 1.861708 (14), 1.791730 (16), 1.925798 (17), 1.972890 (19), 1.775323 (20), 1.842422 (22), 1.943841 (23), 1.775323 (25), 1.974367 (26), 1.861708 (28), and 1.524703 at every multiple of 3. W1 should reproduce these exactly.
- Stankov's Conjecture 2.5: for prime d >= 17, d = 5 mod 6, the extremal is P_d = (x^(d+2) - x^2 - 1)/(x^2 - x + 1). I recomputed G = 1.925798 (d = 17) and 1.943841 (d = 23), matching the table, and get the predictions G = 1.954825 (d = 29, k = 10), 1.967526 (d = 41, k = 14), 1.971528 (d = 47, k = 16). All have k/d slightly above 1/3, so they are outside the wedge. W1's claimed new minimum at d = 29 should be <= 1.954825; if it is exactly that, it confirms Stankov's conjecture at 29.
- d = 31 and 37 are 1 mod 6, so "x^d - 2 is the minimum" does not clash with Conjecture 2.5, and if true it answers Stankov's question (prime d != 2 with m(d)^d = 2) in the affirmative. That makes the d = 31 claim worth an especially careful check by W1.
- Conjecture W (wedge minimum 1.7753, primitive 1.7917): consistent with Rhin-Wu for every d <= 28 not divisible by 3, because there the overall minimum is already >= 1.7753; at multiples of 3 the table says nothing about the wedge. My own scan of all height-1 polynomials with d <= 13 found exactly four wedge polynomials with G < 1.80: Q(x^2) and its twist (1.77532) and x^8 +- x^7 + x^4 - x^2 + 1 (1.79173), all irreducible. Still numerical, not exhaustive (height 1 only).
- W3's sparse family is provably incomplete: it reports "smallest unit G at d = 26 is 2.0276", while P13(x^2) is a unit of degree 26 with G = 1.974367. So R8's "smallest in the sample" figures must not be read as minima beyond the degrees where they coincide with Rhin-Wu.

---------------------------------------------------------------------------------------------------

## 7. Not checked

- The Lean sketch (no toolchain; W3 marks it unchecked).
- Dead ends 3, 7, 8 (W3 marks 3 as not rigorous).
- "then >= 1.92" for the next reversed-Pisot orbit in sec. 4c.
- The claim in sec. 6 that discriminant-based equidistribution gives k up to about d^(1/3) (no constants given by W3; it is an estimate, not a result).
- W3's count "384 counterexamples among 643" for the retracted claim "j = k forces P = Q(x^k)"; I only confirmed one counterexample (x^5 + x^4 - x^2 - x - 1), which is enough.

## 8. Requested corrections to BOYD-WEDGE.md (for W3 or the coordinator; I did not edit it)

1. Sec. 6: replace (M + q')/(1 - M q') by (M - q')/(1 - M q'); numbers become t <= 0.0099, s = 5.24, k <= d/101.
2. Sec. 4b and R7: 0.1418 -> 0.1421.
3. Sec. 2.2 last row: replace "2.6%" (true margins: 3.2% at rho^(2k) = 0.95, at most 6.2%).
4. Sec. 1 item 2: delete the x^26 - 2 guess and caution (i); cite Stankov 1806.06424 Table 2 for the Rhin-Wu values; restore the Stankov prime question as confirmed.
5. Sec. 4c and STATE log: say plainly that the phi-cow is a small-t heuristic and that P8, P11, P13 violate M >= phi.
6. R2 row of the table: the mass-1 law needs only j = min(k, n).
