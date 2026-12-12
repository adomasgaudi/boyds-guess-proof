Status: FINISHED (12 Dec 2026, one AI session, model Fable 5.2, AI-ONLY, no human has read this). First-hand check of the outside results behind the non-wedge parts of Boyd's guess. Read in the original: Dufresnoy-Pisot 1955, Rhin-Wu 2007, Haliste 1989, Robinson 1968, Pritsker 2021, Voutier 1996, Dixon-Dubickas 2004, Stankov 2018, Dubinin-Karp 2009. NOT obtained: Smyth 1971 (paywall, no open copy), Smyth's 1972 thesis, Dubickas 1996/1997, Siegel 1944, Saff-Totik's book. No statement we use was found to be wrong. Three corrections to our notes: Robinson's theorem has a hypothesis our notes say it lacks (E symmetric to the real axis; it holds in our use); "Table 2 of Rhin and Wu" is their Table 1; Rhin-Wu already conjectured m(31) = 2^(1/31). No existing file was edited. No heavy compute.

# BOYD-LIT-FIRSTHAND: the outside results, read in the original

## 0. How this was done

- Files were downloaded to the session scratchpad (not the repo) and read as text and, for scans, as page images.
- "First hand" below means: I read the statement in the paper itself. It never means I checked the paper's proof, unless said.
- Statements are transcribed into our notation with page and theorem number, not copied word for word (copyright). Formulas are exact.
- Sites that refused automated access (AMS, Wiley, Springer PDF, Project Euclid) were not pushed. Where the Internet Archive held a snapshot of an open-access PDF, I used that.
- Small recomputations only (roots of ten polynomials, one polynomial division per table row).

Sources and where they came from:

| Paper | Got it from | Read |
|---|---|---|
| Dufresnoy, Pisot, Ann. Sci. ENS (3) 72 (1955) 69-92 | Numdam (open), `numdam.org/item/ASENS_1955_3_72_1_69_0.pdf` | pp. 69-71 and the final theorem pp. 91-92, as page images |
| Boyd, Math. Comp. 32 (1978), "Pisot and Salem numbers in intervals of the real line" | Internet Archive snapshot of the AMS PDF | abstract, introduction, sec. on the Dufresnoy-Pisot list |
| Rhin, Wu, Math. Comp. 76 (2007) 1025-1038 | Internet Archive snapshot of the AMS PDF (AMS itself: bot check) | all of sec. 1-2, Table 1, sec. 4b-5 |
| Stankov, arXiv 1806.06424 | arXiv | sec. 1-2, Tables 1-3 |
| Pritsker, arXiv 2101.06710 | arXiv | all (statements and proofs of Thm 1, Thm 3, Lemmas 4, 5, 8; Lemmas 6, 7 statements) |
| Robinson, Trans. AMS 130 (1968) 532-543 | Internet Archive snapshot of the AMS PDF | sec. 1 (Polya's theorem, the two-point case, Main Theorem), start of sec. 2 |
| Haliste, Ark. Mat. 27 (1989) 97-104 | Internet Archive snapshot of the Project Euclid PDF (Springer: subscription) | p. 97-98 (Theorem 1), proof outline |
| Dubinin, Karp, arXiv 0905.3283 | arXiv | Lemma 4 and its surroundings |
| Dixon, Dubickas, "The values of Mahler measures" (Mathematika 51 (2004) 131-148) | author's PDF, `people.math.carleton.ca/~jdixon/Mahler.pdf`, dated 28 Sep 2004 | introduction, sec. 5, Cor. 14, Thm 15 with proof, references |
| Voutier, arXiv 1211.3110 (Acta Arith. 74 (1996)) | arXiv | Theorem, Cor. 1, Cor. 2, the lines of the proof that say where small d comes from |
| Smyth, survey, arXiv math/0701397 | arXiv | sec. 5.1, 7.2, footnote 2, references |
| Pathiaux, Sem. Delange-Pisot-Poitou 15 (1973-74) exp. G6 | Numdam (open) | all 3 pages, as page images |
| Bazylewicz, Acta Arith. 30 (1976) 43-61 | Internet Archive snapshot of matwbn.icm.edu.pl | p. 43 |
| **Smyth, Bull. LMS 3 (1971) 169-175** | **not obtained.** Wiley: bot check and paywall. No copy on Smyth's own page, no Archive snapshot of the PDF | nothing |

## 1. Smyth 1971: M(P) >= theta for non-reciprocal P

**Found first hand? NO.** The paper is behind Wiley's paywall. Five independent papers state it, three of them by people who used or extended its proof:

| Source | What it says (our notation) |
|---|---|
| Smyth's own survey, sec. 5.1, eq. (15) | alpha a non-reciprocal algebraic integer: M(alpha) >= theta. Best possible. Equality only for alpha conjugate to (+-theta)^(+-1/k), k a positive integer. Otherwise M > theta + 10^-4 (his thesis). |
| Pathiaux 1973, Theoreme 1 (attributed to Smyth) | P irreducible in Z[x], non-reciprocal: the product of the roots outside the circle is >= theta. She then proves, by the same method, the weaker bound (1 + sqrt 17)/4 (1.2808) in full, and notes that a non-reciprocal irreducible P has no root on the circle. |
| Bazylewicz 1976, p. 43 (attributed to Smyth and Schinzel) | P monic, integer coefficients, P(0) != 0, non-reciprocal: product of the roots outside is >= theta. **No irreducibility.** |
| Rhin-Wu 2007, p. 1026 | alpha != 0, 1 non-reciprocal algebraic integer: M(alpha) >= theta. |
| Dixon-Dubickas 2004, introduction | beta is reciprocal whenever M(beta) < theta. |

**Our use** (`explore/BOYD-REDUCTION.md` Theorem A; MERGED 1.2 row "k >= d/3"): P monic, irreducible, non-reciprocal, non-cyclotomic; M >= theta; then house^(d-k) >= M. Hypotheses match every version above (monic integer, non-reciprocal; irreducible is more than Bazylewicz needs). "Reciprocal" in all sources means alpha^-1 is a conjugate, i.e. P = +-P*, the same as ours.

**The equality case** (used for "sharp at Boyd's cubic" and in R5): first hand only in Smyth's survey, one sentence, proof in his unpublished thesis. If M = theta then alpha^k is +-theta^(+-1) up to conjugacy, so the share of roots inside the circle is 1/3 or 2/3. Theorem A itself does not need the equality case.

**Note on LOCAL's own rebuild** (`explore/BOYD-S-SMYTH.md`): it proves M >= theta only in its "regular" class and 1.2808 otherwise (the same number as Pathiaux's Theoreme 2 with q = 1). So Theorem A still rests on the cited theorem.

**Risk: low.** A 55-year-old theorem, restated and extended by Schinzel, Pathiaux, Bazylewicz, Dixon-Dubickas, Voutier, Rhin-Wu, Dimitrov. But it is still not read in the original. To close: a library copy of Bull. LMS 3 (1971) 169-175 (7 pages).

## 2. Dufresnoy-Pisot 1955: the smallest Pisot numbers

**Found first hand? YES** (Numdam scan, read as page images).

**Statement** (final Theoreme, pp. 91-92, with the definitions of p. 70). S is the set of Pisot numbers. Define, each as the real root > 1:
- theta_n: root of (1 - z^n (1 + z - z^2))/(1 - z) for even n >= 2, and of (1 - z^n (1 + z - z^2))/(1 - z^2) for odd n >= 3;
- theta'_n: root of 1 - z^2 + z^n (1 + z - z^2), n >= 1;
- theta'': root of 1 - z + z^2 - z^4 + 2 z^5 - z^6.

Then the elements of S below a bound (their "theta-hat_15", which is above the golden ratio; Boyd 1978 gives it as 1.61836) are exactly, in increasing order:

theta_2 = theta'_1 < theta'_2 < theta'_3 < theta_3 < theta'_4 < theta_4 < theta'_5 < theta'' < theta_5 < theta'_6 < ... < theta'_n < theta_n < theta'_(n+1) < ... < (1 + sqrt 5)/2 < (a decreasing tail).

They also record (p. 70) that Siegel had found the two smallest elements earlier, and that their own earlier paper had the four smallest.

**My recomputation from these formulas** (`numpy` roots; each polynomial has exactly one root outside the circle):

| Name | Value | Minimal polynomial |
|---|---|---|
| theta_2 = theta'_1 | 1.324718 | x^3 - x - 1 |
| theta'_2 | 1.380278 | x^4 - x^3 - 1 |
| theta'_3 | 1.443269 | x^5 - x^4 - x^3 + x^2 - 1 |
| theta_3 | 1.465571 | x^3 - x^2 - 1 |
| theta'_4 | 1.501595 | x^6 - x^5 - x^4 + x^2 - 1 |
| theta_4 | 1.534158 | x^5 - x^3 - x^2 - x - 1 |
| theta'_5, theta'', theta_5 | 1.545216, 1.561752, 1.570147 | |

theta^(3/2) = 1.524703 lies between theta'_4 and theta_4. So **exactly five Pisot numbers are below theta^(3/2)**, with the values and polynomials that `explore/BOYD-REDUCTION.md` Theorem 2 step 5 took from Wikipedia. The sixth is 1.534158 (our note: 1.53416). Match in every digit given.

**Second independent source:** Boyd 1978, first hand: Dufresnoy and Pisot determined all of S in [1, tau + eps] (tau the golden ratio, 0 < eps < 0.0004); in [1, 1.61836...] all but two points of S solve z^n (z^2 - z - 1) +- (z^2 - 1) = 0 or z^n (z^2 - z - 1) +- 1 = 0, the two others being tau and the root of z^6 - 2 z^5 + z^4 - z^2 + z - 1. This is the same list (the sextic is theta''), and Boyd re-derived it with his own algorithm.

**Our use:** P a non-reciprocal unit with one root inside; then 1/alpha is +- a Pisot number gamma (algebraic integer, real, > 1, all other conjugates strictly inside), gamma = M(P). The theorem is about all of S with no side condition (no unit hypothesis, no degree bound). Hypotheses match.

**Risk: very low.** Not checked: the proof (22 pages), and Siegel 1944 (paywall; needed for nothing once Dufresnoy-Pisot is in hand).

## 3. Rhin-Wu 2007 and Stankov's reprint

**Found first hand? YES**, both.

**Rhin-Wu, statements** (sec. 1):
- m(d) := minimum of the house over algebraic integers of degree d that are not roots of unity. "Reciprocal" as ours.
- Proposition: (1) Schinzel-Zassenhaus holds with c_1 = (3/2) log theta for 1 <= d <= 28 [as they define it: m(d) >= 1 + c_1/d]; (2) for d <= 28 the extremal polynomial divides a polynomial with at most four monomials; (3) for 3 <= d <= 30, m(d) < 2^(1/d).
- **Table 1** (p. 1029): extremal polynomial P_d, m(d) to 8 decimals, and nu = number of roots outside the circle, for d = 1..28.
- They state that claims 1 and 2 of Boyd's conjecture (extremal alpha non-reciprocal; x^(3k) + x^(2k) - 1 extremal for d = 3k) hold in the table.
- Method: bounds on power sums from explicit auxiliary functions, Newton's formulas, then a Schur-Cohn root count; the search is restricted to units because for d <= 30 some unit has house < 2^(1/d). Degree 28 took 6800 hours. It is a computer search; I did not audit it.

**Check of Stankov's reprint against the original.** Stankov's Table 2 (arXiv 1806.06424, pp. 7-8) agrees with Rhin-Wu's Table 1 in every m(d), d = 1..28. I rebuilt the ten primitive polynomials (d = 3, 4, 5, 7, 8, 11, 13, 17, 19, 23) from Rhin-Wu's quotient forms, e.g. (X^10 - X^5 - X^3 + 1)/(Phi_1 Phi_4) for d = 7, and recomputed house, nu and house^d: all agree with Rhin-Wu (their decimals are truncated, not rounded) and with Stankov's m_d(d) column. Differences found:

1. **Naming.** Stankov and both of our bodies call it "Table 2 of Rhin and Wu". In the paper it is **Table 1**; their Table 2 lists auxiliary polynomials.
2. **d = 7 in Stankov:** the coefficient string drops a zero. The true P_7 is x^7 + x^6 + x^3 - x - 1 (LOCAL had already corrected this in `explore/BOYD-VERIFY.md` sec. 2; confirmed from the original).
3. **The Proposition is literally weaker than Boyd's bound.** "m(d) >= 1 + (3/2)(log theta)/d" is implied by, but does not imply, m(d)^d >= theta^(3/2). Our claim "Boyd's bound for d <= 28" must cite **Table 1**: m(d) = theta^(3/(2d)) exactly for 3 | d, and m(d)^d >= 1.7753 otherwise. With that reading it is correct.

**Two things in Rhin-Wu that our notes do not know (they affect novelty, not correctness):**
- **"Conjecture. m(31) = 2^(1/31)"** (p. 1027). They computed the houses of all irreducible height-1 polynomials of degree 31 and found all above 2^(1/31). So LOCAL's "one surprise: m(31) = 2^(1/31)" (`explore/BOYD-LITERATURE.md`, `explore/BOYD-VERIFY.md` Verdict 4) is a **confirmation of a 2007 conjecture**, not a surprise. The d = 37 value is still new as far as I can tell.
- The d = 29 candidate (x^31 - x^2 - 1)/(x^2 - x + 1), house 1.02338300, is already in Rhin-Wu sec. 2 (pp. 1028-1030), found in their height-1 sweep of degrees 13 to 31. LOCAL credits only Wu 2010.

**Stankov, reciprocal minima (his Table 1 and Table 3):** used by us only for "reciprocal, d <= 6" (BOYD-REDUCTION Cor. 2.2) and as context. mr(2), mr(4), mr(6) are 2.618034, 1.539222, 1.321663, so house^d is 6.854, 5.613, 5.330. Stankov's caveat (p. 6): his list is known complete only through degree 20, and above degree 22 only height one was fully searched. For d <= 28 the reciprocal case is anyway inside Rhin-Wu's Table 1, which covers all alpha.

**Our use:** monic, irreducible, non-cyclotomic, any P, d <= 28. Matches the definition of m(d). **Risk: low** (a published computation, reproduced by both of our searches for d <= 28).

## 4. Pritsker 2021 and Robinson's theorem

**Found first hand? YES** for Pritsker (all) and for Robinson 1968 (statement). NOT for the three theorems of Saff-Totik's book that Lemma 8 quotes.

**Pritsker Theorem 1.** alpha a reciprocal algebraic integer of degree n with no conjugate on the unit circle: house >= (1 + sqrt 2)^(1/(2n)). So house^n >= sqrt(1 + sqrt 2) (1.5538). Our use (MERGED 1.3 row s = 1): P monic irreducible reciprocal, no root on the circle. Match. The case "P_2 a perfect square" is handled in the paper by induction on the degree (pass to alpha^2).

**Pritsker Theorem 3 (his quotation of Robinson).** F analytic in a domain G containing 0 and infinity, with integer Laurent coefficients at infinity (powers z^-k, k >= 0) and at 0. If some h(z) = sum_{k=-l}^{m} A_k z^k with complex coefficients, |A_m| >= 1, |A_-l| >= 1, has |h| < 1 on E := complement of G, then F is rational.

**Robinson's Main Theorem in the original** (p. 533; take one finite point p_1 = 0, q_1 = 1). The same, **with two hypotheses that Pritsker's quotation leaves out**:
- **E is a bounded closed set symmetric to the real axis**, not containing 0, whose complement is a region G;
- r > 0 and s > 0 (h has at least one positive and one negative power).
f is understood single valued in G. Robinson first reduces to integer coefficients for h (by an earlier paper of his), which is where the symmetry is used.

**Consequence for our notes.** `boyd-cowork/explore/BOYD-RECIP3.md` sec. 4.1 says Robinson's theorem "has NO shape hypothesis on E". That is true of Pritsker's quotation and **false of the original**. It does no harm here:
- Pritsker's E (segments between alpha_k^2 and its mirror, same for 4th powers) is symmetric to the real axis because the conjugate set is.
- Our cut sets (R4): `BOYD-RECIP.md` R4 and `BOYD-RECIP3.md` 4.1 both require E invariant under conjugation. Each of the two complementary arc systems is conjugation-invariant on its own: the odd branch points on the circle are symmetric and never equal +-1 (that would make P cyclotomic), so the arc through z = 1 is fixed by conjugation, and a reflection that fixes one arc preserves the alternate colouring. [My argument, three lines, unrefereed.]
- r, s > 0: Pritsker's h_k = z^-k Q_2k has both.
So the hypothesis must be **stated** in R4, not repaired.

**Pritsker Lemma 4.** F (his branch of sqrt(P_2 P_4)) is analytic in G, F(z) = z^n F(1/z), integer coefficients at 0 and at infinity. Proof uses only: P reciprocal, G connected and invariant under z -> 1/z.

**Pritsker Lemma 5.** E compact, no interior, complement G connected, 0 in G, weight |z|^(-1/2): t_w = cap(E) exp(-g_G(0, infinity)/2). General E, as our notes say. (The proof asserts an identity at every point of E; for a general compact set it holds quasi-everywhere, and everywhere when E is a finite union of continua, which is our case.)

**Pritsker Lemma 8.** **Stated only for his E of (2.3)** (the slit set without circle points). There are monic Q_m of degree m with (weighted sup norm of |z|^(-m/2) Q_m on E)^(1/m) -> t_w(E) and |Q_m(0)|^(1/m) -> 1. Proof, step by step, with what each step needs:

| Step | Needs |
|---|---|
| Q_m := weighted Fekete polynomials; norm limit (Saff-Totik Thm III.1.9) | E compact, positive capacity, continuous positive weight on E (so 0 not in E) |
| \|Q_m(z)\|^(1/m) -> exp(-U^mu_w(z)) at z = 0 (Saff-Totik Thm III.1.8) | 0 outside E; follows also from weak-star convergence of Fekete measures because the zeros lie in E |
| mu_w = (harmonic measure from infinity + harmonic measure from 0)/2 | Lemma 5 |
| U of the two harmonic measures, (3.23)-(3.24) | G connected, contains 0 and infinity |
| g_G(z, 0) = g_G(1/z, infinity) | **G invariant under z -> 1/z** |

So the proof goes through unchanged for every compact E that is a finite union of arcs and segments, has no interior, has connected complement containing 0 and infinity, and is invariant under z -> 1/z. Circle arcs are allowed. This confirms what LOCAL reported ("uses only the z -> 1/z symmetry"). It is an extension of the stated lemma, so R4 should say "by the proof of Lemma 8", not "by Lemma 8".

**Not first hand:** Saff-Totik, "Logarithmic potentials with external fields", Thms I.1.3, I.3.3, III.1.8, III.1.9, II.4.4, II.5.1 (book, not online). Dubinin's theorem (used in Pritsker's Lemma 6, not in our R4).

**Risk.** Pritsker Theorem 1 as cited (s = 1): low; published (the arXiv text is what I read). R4, our extension to cut sets with arcs: the literature inputs fit; what remains is our own part (single-valuedness of the branch on G when arcs are present, the P_2-perfect-square reduction with circle roots). That is not a literature risk.

## 5. Haliste 1989: capacity of arcs

**Found first hand? YES** (p. 97, read as a page image).

**Theorem 1.** Let E be a union of n arcs on the unit circle of total length L, and E* the union of n equal arcs of length L/n centred at the n-th roots of unity. Then cap E <= cap E* = (sin(L/4))^(1/n), with equality for E = E*. Proof by Dubinin's desymmetrisation; the value of cap E* by Fekete's theorem from cap{e^(it): |t| <= L/2} = sin(L/4). He also records sin(L/4) <= cap E.

**Dubinin-Karp Lemma 4** (arXiv 0905.3283, first hand): F a union of n closed arcs on the unit circle of total length l; cap F <= cap F(l, n) = (sin(l/4))^(1/n), F(l, n) = {|arg z^n| <= l/2}. Same statement. They add that the equality cases are fully described.

**Our use** (`BOYD-RECIP3.md` 4.3 (a')): S_i is a closed subset of the unit circle with J_i gaps of total normalised measure a_i, so S_i is a union of J_i closed arcs of total length L = 2 pi (1 - a_i). Haliste gives cap S_i <= (sin(pi (1 - a_i)/2))^(1/J_i) = (cos(pi a_i/2))^(1/J_i), i.e. 2 log cap S_i <= -X(a_i)/J_i with X(w) = -2 log cos(pi w/2). **This is exactly the inequality used.**

Hypothesis check:
- Set on the unit circle: yes (S_i is defined after the conformal map of sec. 4.2).
- Number of arcs: Theorem T uses only an upper bound for J_i. That is allowed: (sin(L/4))^(1/n) increases with n, so the bound for the true number of arcs implies the bound for any larger n.
- No other hypothesis (no symmetry, no equal lengths, no minimum length).

**Risk: low for the citation.** The margin of Theorem T (0.8 per cent) sits in our own bookkeeping (J_1 + J_2 <= (2 - s) d, inequalities (b), (c)), not in Haliste.

## 6. Dixon-Dubickas and Voutier

### 6a. Dixon-Dubickas 2004, the gap above theta

**Found first hand? YES** (author's PDF of the Mathematika paper).

- Notation there: N = set of M(beta) for beta **not reciprocal** (algebraic numbers), R = same for reciprocal beta.
- **Theorem 15:** inf(R cap N) >= theta_2 = 1.32497..., the largest real root of 4X^8 - 5X^6 - 2X^4 - 5X^2 + 4.
- **The sentence we use is inside the proof:** the interval (theta, theta_2) contains no non-reciprocal measure. The proof: write P/P* = 1 + b_k X^k + b_l X^l + ... . If l >= 2k, Smyth's **thesis** gives M = theta or M > theta + 0.00029. If l < 2k, **Theorem 1 of Dubickas** (Palanga conference proceedings 1996, published 1997) gives M > theta_2.
- **Corollary 14** (and Smyth's survey, footnote 2): theta is not the measure of any reciprocal number.

I recomputed theta_2 = 1.3249782659, gap 0.0002603087, threshold 1 - (2/3) log(theta_2)/log(theta) = 0.3328675. These agree with `boyd-cowork/explore/BOYD-WEDGE.md` R5 and `BOYD-REFEREE.md` item 5.

**Our use (R5):** non-reciprocal irreducible monic P with k < d/3 roots inside; either M = theta (then k/d is 1/3 or 2/3, by the equality case of sec. 1) or M >= theta_2. Hypotheses match (non-reciprocal algebraic integer).

**Risk: medium, impact tiny.** The sentence is first hand, but both of its inputs are unreadable for us: an unpublished Cambridge thesis and a conference volume. The same holds for the equality case. Only the strip 0.33287 d <= k < d/3 depends on it.

### 6b. Voutier 1996

**Found first hand? YES** (arXiv 1211.3110).

- **Theorem:** alpha a non-zero algebraic number of degree d >= 2, not a root of unity: log M(alpha) > (1/4)(log log d/log d)^3.
- **Corollary 2:** same alpha: log M(alpha) > 2/(log 3d)^3, and house > 1 + 4/(d (log 3d)^3).
- Natural logarithms; M includes the leading coefficient.

Hypothesis check for our use (`BOYD-RECIP.md` R1', `BOYD-REFEREE-RECIP.md` sec. 2: reciprocal P, few roots off the circle, Salem numbers): monic irreducible non-cyclotomic P of degree d >= 2. Match.

**One dependency our notes do not record.** Voutier says the Theorem for 2 <= d <= 21, and Corollary 2 in general, rest on "the work of Boyd and Smyth": Boyd's tables of reciprocal polynomials of small measure (Math. Comp. 1980, 1989) and Smyth 1971. So the claim in `BOYD-REFEREE-RECIP.md` that every Salem number of every degree is covered "with no appeal to the owner's computation" is true, but for d <= 21 it rests on **Boyd's** computation instead. For d <= 40 our own searches cover it again.

**Risk: low.**

## 7. What is still second hand after this session

| Item | Used for | Why not read | Would change anything? |
|---|---|---|---|
| Smyth 1971 | Theorem A; everything non-reciprocal | Wiley paywall | No, unless the statement differs from all five restatements |
| Smyth's thesis 1972 | equality case; gap, case l >= 2k | unpublished | Only R5 and "equality only for Boyd's family" |
| Dubickas, Palanga 1996 proceedings, Thm 1 | gap, case l < 2k | not online | Only R5 |
| Saff-Totik book, Ch. I-III | Pritsker's Lemmas 5, 8 | book | R4 and Pritsker's theorem itself |
| Siegel 1944 | nothing (superseded by Dufresnoy-Pisot) | paywall | No |
| Boyd 1985, Wu 2010, Wu-Zhang 2017, Dubickas 1997 (0.3096) | context and novelty only | not tried this session (AMS bot check; Archive snapshots may exist) | No settled part depends on them |

## 8. Corrections our notes should take (not applied: no existing file was edited)

1. `BOYD-RECIP3.md` 4.1 and `BOYD-RECIP.md` R4: Robinson's theorem requires E bounded, closed, **symmetric to the real axis**, 0 not in E, and h with both positive and negative powers. Add the hypothesis; it holds.
2. R4 should cite "the proof of Pritsker's Lemma 8", since the lemma is stated for his slit set only. Conditions under which the proof works: sec. 4 table above.
3. `BOYD-LITERATURE.md`, `BOYD-VERIFY.md`, `BOYD-SEARCH.md`, MERGED: "Rhin-Wu Table 2" is **Table 1**. "Boyd's bound for d <= 28" follows from the table, not from the Proposition as worded.
4. `BOYD-LITERATURE.md` sec. 3 and `BOYD-VERIFY.md` Verdict 4: m(31) = 2^(1/31) was **conjectured by Rhin-Wu in 2007**; the d = 29 extremal candidate is also in Rhin-Wu, not only Wu 2010.
5. `BOYD-REDUCTION.md` Theorem 2: replace "Wikipedia" by Dufresnoy-Pisot 1955, final Theoreme (p. 91-92), with Boyd 1978 as a second source.
6. `BOYD-REFEREE-RECIP.md` sec. 2: Voutier's Corollary 2 depends on Boyd's and Smyth's computations for small degree.
7. Smyth's theorem needs no irreducibility (Bazylewicz's statement): monic, integer, P(0) != 0, P != +-P*.

## 9. Final table

| Result | Found first hand? | Matches our use? | Risk |
|---|---|---|---|
| Smyth 1971, M >= theta for non-reciprocal P | **No** (paywall). Five independent restatements read, one by Smyth | Yes: monic, integer, non-reciprocal; irreducibility not even needed | Low |
| Smyth's equality case (M = theta only for Boyd's family) | No. One sentence in Smyth's survey; proof in an unpublished thesis | Yes | Low to medium; only sharpness and R5 depend on it |
| Dufresnoy-Pisot 1955, Pisot numbers below the golden ratio | **Yes** (Numdam scan) + Boyd 1978 first hand | Yes: five Pisot numbers below theta^(3/2), sixth 1.534158; recomputed | Very low |
| Siegel 1944 | No (paywall) | Not needed | None |
| Rhin-Wu 2007, m(d) for d <= 28 | **Yes** (Archive snapshot of the AMS PDF) | Yes, via Table 1 (the Proposition's wording is weaker than Boyd's bound). It is their Table 1, not Table 2 | Low |
| Stankov 1806.06424 Table 2 | **Yes** | Yes: equals Rhin-Wu Table 1; one misprint at d = 7 | Low |
| Stankov Table 1 / 3, reciprocal minima | **Yes** | Yes for d <= 6; his completeness caveat applies above degree 20 | Low |
| Pritsker 2021 Theorem 1 (s = 1) | **Yes**, whole paper | Yes | Low |
| Pritsker Lemmas 4, 5 | **Yes** | Yes, as general as our notes say | Low |
| Pritsker Lemma 8 | **Yes** | Stated only for his slit set. Its proof extends to our cut sets with arcs (needs: 0 and infinity in G, G connected, G invariant under z -> 1/z) | Low for the lemma; R4 as a whole is our own extension |
| Robinson 1968, as used through Pritsker Thm 3 | **Yes** (original) | Yes, but the original needs E symmetric to the real axis, which Pritsker's quotation and our notes omit. It holds for his E and for our conjugation-invariant cut systems | Low once the hypothesis is written into R4 |
| Saff-Totik theorems behind Lemmas 5, 8 | No (book) | Not checked | Low |
| Haliste 1989, Theorem 1 | **Yes** (page image) + Dubinin-Karp Lemma 4 first hand | Yes, exactly inequality (a') of RECIP3; an upper bound on the number of arcs suffices | Low for the citation |
| Dixon-Dubickas 2004, no non-reciprocal measure in (theta, theta_2) | **Yes** (author's PDF); it is a sentence in the proof of Thm 15 | Yes; constants recomputed (gap 0.00026031, threshold 0.33287) | Medium (inputs: Smyth's thesis, Dubickas 1996, both unread), impact tiny |
| Voutier 1996, Theorem and Corollary 2 | **Yes** | Yes: any non-zero algebraic number, not a root of unity, d >= 2 | Low; for d <= 21 it leans on Boyd's and Smyth's computations |
