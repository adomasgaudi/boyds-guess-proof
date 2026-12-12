Status: REFEREE REPORT FINISHED (12 Dec 2026, one independent AI session, AI-ONLY, no human has read this). No error found in `BOYD-RECIP3.md`. Lemma S: correct. RECIP2 bound: correct, and its input R4 needs less than RECIP3 says (Robinson's theorem and Dimitrov's proposition only; Pritsker's Lemma 8 is not needed). Theorem T: derivation and counts correct; it still rests on Haliste's 1989 theorem, now confirmed in a second independent secondary source but not read first hand. Adversarial search on both cut systems found no violation; closest approach 2.1 per cent. Boyd's guess is NOT proved unconditionally.

Labels: [P] proved or re-proved here on paper / [N] numerical, floating point / [A] Arb ball arithmetic / [C1] cited, statement read through a fetch tool (paraphrase with all hypotheses) / [C2] cited second hand / [H] heuristic.
Code: `explore/refrecip3_code/` (own solvers; shares no code with `recip2_code/`, `recip3_code/` or LOCAL's scripts). Python `%USERPROFILE%\.claude\math-venv`, at most 2 cores, foreground chunks. No existing file was edited.

---------------------------------------------------------------------------------------------------

## 0. Verdicts

| # | Claim of RECIP3 | Verdict | Rests on |
|---|---|---|---|
| 1 | Lemma S: cap(K1 u K2) cap(K1 n K2) <= cap(K1) cap(K2) | **correct** [P] | nothing cited (Green functions, Carleman) |
| 2 | RECIP2 bound c >= pi/(3s + sqrt(20 s (2 - s))); open range 0.99203 < s < 1 | **correct** [P], given R4 | R4 = Robinson's theorem [C1 via Pritsker Thm 3] + Dimitrov's proposition [C1 via Pritsker Prop. 2]; Lemma S |
| 3 | Theorem T: cos((pi - 3sc)/4) >= exp(-(5/8) s (2 - s) c^2), hence c >= 0.42521 > B0 for every reciprocal P | **correct as a conditional theorem** [P + A]; one cited input unread first hand (**gap of sourcing, not of logic**) | the same as 2, plus Haliste's theorem [C2, two independent secondary sources] |
| 4 | Boyd for s <= 0.748 (LOCAL, Theorem J_G) | **correct** as far as re-read [P] + certificate recomputed [N]; Arb run not repeated | chart lemma (C), Dimitrov's reduction (D), LOCAL's Arb script. **Redundant**: claim 2 already covers s <= 0.99203 without J_G |

**Is the whole reciprocal side settled?** Conditionally yes, for every degree d (the d <= 40 search is not needed on this side), given three cited inputs:
1. Robinson's theorem (Trans. AMS 130 (1968), p. 533), as stated in Pritsker arXiv 2101.06710, Theorem 3;
2. Dimitrov's proposition (arXiv 1912.12545, Prop. 2.2 and Lemma 2.3), as condensed in Pritsker's Proposition 2;
3. Haliste's theorem (Arkiv for Mat. 27 (1989), 97-104).

Without input 3 the open reciprocal range is 0.99203 < s < 1. Everything is AI-only. None of the three primary sources was read first hand by any session.

---------------------------------------------------------------------------------------------------

## 1. Claim 1: Lemma S. Correct.

Checked line by line.
- f(K) = V(K0) - V(K) = integral of g_K0 d omega_K for K containing K0: g_K0 - g_K is bounded harmonic in Omega_K (inside Omega_K0), with boundary values g_K0 and value V(K0) - V(K) at infinity. OK.
- A boundary point of Omega_(K1 u K2) lying in K1 is a boundary point of Omega_K1. OK (it is a limit of points of Omega_K, which is inside Omega_K1, and it is not in Omega_K1).
- Carleman on the common boundary part, g_K0 >= 0, sum of two pieces. OK. The algebra V(K0) - V(K) <= 2V(K0) - V(K1) - V(K2) gives the lemma. OK.
- Caveat (small): as written the proof needs regular sets (g continuous, zero on the set). True for finite unions of arcs, segments and discs, which is all that is used. For arbitrary compact sets one needs the usual "quasi-everywhere" wording or an approximation from outside.
- Corollaries re-derived: product bound prod cos(g_j/4) for gaps (induction, union = circle); cap(disc u needle) = cosh^2(L/2) (Joukowski image [-1, cosh L], doubled); harmonic measure of one needle (2/pi) gd(L/2) (arcsine law on [-1, cosh L]). All OK.

## 2. Claim 2: RECIP2's bound. Correct, and R4 is simpler than RECIP3 says.

### 2.1 R4 without Pritsker's Lemma 8 [P, given Robinson and Dimitrov]
RECIP3 lists "Pritsker's Lemma 8 with arcs" as its first weak point. What the paper actually contains (read in full through a fetch tool, ar5iv):
- Theorem 3 (Robinson): F analytic in a domain G containing 0 and infinity; integer Laurent coefficients at 0 and at infinity; a Laurent polynomial h = sum_{k=-l}^{m} A_k z^k with |A_m| >= 1, |A_(-l)| >= 1 and |h| < 1 on E = complement of G. Then F is rational. **No shape hypothesis on E.**
- Lemma 8 is stated only for Pritsker's own E (radial slits) and only says that weighted Fekete polynomials have |Q_m(0)|^(1/m) -> 1. The paper has no J(E) and no identity t_w(E)^2 = 2 cap J(E); that identity is the project's own (R3).
- Proposition 2 (Dimitrov, condensed): sqrt(P_2 P_4) has integer coefficients; if P_2 is not a perfect square, it is rational only for cyclotomic P. Square case: induction to alpha^2 (degree halves; c and s unchanged).

Lemma 8 is not needed. Direct argument:
1. Let K = {z + 1/z : z in E} = 2 J(E), compact. If cap(K) < 1, the monic Chebyshev polynomials T_m of K have sup norm < 1 on K for large m (Fekete).
2. h(z) = T_m(z + 1/z) is a Laurent polynomial with extreme coefficients 1 and |h| < 1 on E. Robinson's theorem applies to F minus its polynomial part.
3. F = sqrt(P_2 P_4) is single valued on G: each component of E (arc, slit, or arc with the slits that cross it) carries an even number of branch points with multiplicity. Integer coefficients at infinity by Dimitrov's congruence P_4 = P_2 mod 4, which holds for every monic integer P; at 0 because F^2 = P_2 P_4 is a polynomial with constant term 1 and the same series argument applies.
4. So cap(2 J(E)) < 1 forces F rational, impossible. Hence gamma = log(2 cap J(E)) >= 0 for EVERY valid E, in particular for both arc systems.

The only direction of "t_w^2 = 2 cap J(E)" that is used is the trivial one above. Sharpness check of Robinson's threshold: F = sqrt(z^2 - 6z + 1) has integer coefficients at 0 and infinity (Schroder numbers), is not rational, and its cut [3 - 2 sqrt 2, 3 + 2 sqrt 2] has 2 cap J(E) = 1 exactly. Consistent.

Remark not in RECIP3: with s < 1 there are always at least 2 switch points. (If P_2 is not a square, the a^2 are distinct; a^2 = b^4 on the circle would make P_2 P_4 a square or P_4 a square; in the second case the odd branch points are the (1 - s)d points a^2.) The case "no switch point, s < 1" therefore does not occur; if it did, the one-system bound cos((pi - 3sc)/2) >= exp(-(5/4) s^2 c^2) would hold and is stronger.

### 2.2 R4 tested on real polynomials [N] (`t1_realpolys.py`, `t2_enum_R4.py`)
Since step 3 needs only "monic integer", R4 can be tested on reducible polynomials too. For every monic reciprocal integer polynomial with simple roots, at least one root off the circle and at least one odd branch point on it:
- d = 4, 6 (height <= 3), d = 8 (height <= 2), d = 10, 12 (height <= 1): 1,516 polynomials, both cut systems. **No negative gamma.**
- Smallest value: 0.04508 (Lehmer's polynomial, long system; the other system 0.04884), then 0.04785 (the degree 12 polynomial of RECIP3 sec. 4.4). For Lehmer gamma_D = 0.10364, so the arcs cost more than half of it: the test is not vacuous.
- My solver here is a two-pole boundary element method in the z-plane; it does not use the identity gamma = gamma_D + 2 log cap(S).

### 2.3 The derivation of the bound [P]
Re-derived: needle counts, heights, (b) gamma_D <= (5/2) s c^2/d, (c) omega_N <= 3sc/pi, product bound, Jensen with X(w) >= (pi w/2)^2, final algebra. All correct. s_R2 = 0.99203 confirmed.

## 3. Claim 3: Theorem T

### 3.1 Derivation [P]
Every step of RECIP3 sec. 4.2-4.4 was redone on paper: the mixed problem and its uniqueness; the identity gamma_i = gamma_D + 2 log cap(S_i) (from g_S(z) - g_S(1/conj z) = log|z|); a_1 + a_2 + omega_N = 1; Haliste applied to S_i (a union of exactly J_i closed arcs; the bound increases with n, so an upper bound for J_i is enough); concavity of t -> arccos(e^(-t)); the final inequality; the s = 1 case. **No error.**

### 3.2 The counts (third weak point) [P + N]
- Needles: one slit per root outside the circle for a^2 (height <= 2c/d) and one for a^4 (<= 4c/d): sd/2 each, sd in all. Coincident angles merge and only lower the count. OK.
- Switch points: at most 2(1 - s)d. Gaps: one per Neumann interval (at most 2(1 - s)d over both systems), plus one per needle standing in a Neumann interval (each needle in at most one system). So J_1 + J_2 <= (2 - s)d. OK.
- Checked numerically on explicit polynomials by computing harmonic measures and S_1, S_2 (`t1_realpolys.py`), which RECIP3 lists as not done:

| polynomial | d, s | needles (bound sd) | switch points (bound) | J_1, J_2 (bound on the sum) | a_1 + a_2 + omega_N | gamma_1, gamma_2 | Haliste upper bounds |
|---|---|---|---|---|---|---|---|
| Lehmer | 10, 0.2 | 1 (2) | 16 (16) | 9, 8 (18) | 1.000000 | 0.04884, 0.04508 | 0.05423, 0.05405 |
| Salem 1.2806 | 8, 0.25 | 1 (2) | 12 (12) | 7, 6 (14) | 1.000000 | 0.14989, 0.19735 | 0.16444, 0.20518 |
| Salem 1.1883 | 18, 0.111 | 1 (2) | 32 (32) | 17, 16 (34) | 1.000000 | 0.08004, 0.07816 | 0.09482, 0.08935 |
| x^12 - x^11 + x^10 - x^8 + ... | 12, 0.333 | 4 (4) | 16 (16) | 8, 12 (20) | 1.000000 | 0.04785, 0.06473 | 0.06573, 0.07728 |

  In each row gamma computed directly agrees with gamma_D + 2 log cap(S_i) to 1e-6; omega_N <= 3sc/pi and gamma_D <= 5sc^2/(2d) hold. In the last row both counts are attained with equality.
- **Tolerance of the proof to a miscount** [A] (`t9_arb_final.py`): at s -> 1 and c = B0 the argument survives if the exponent (gap count, or the sum of L^2) is multiplied by up to 1.02782, or the needle measure by up to 1.01945. So one extra gap would still be harmless for d >= 36. I found no extra gap.

### 3.3 Haliste's theorem (second weak point) [C2, now from two sources]
- Dubinin-Karp arXiv 0905.3283, Lemma 4 (read through a fetch tool, html version): "F is a union of n closed arcs on the unit circle having total length l. Then cap F <= cap F(l,n) = [sin(l/4)]^(1/n)", attributed to Haliste, proved by dissymmetrisation. Normalisation: cap of an arc of length l is sin(l/4), as RECIP3 uses.
- **New, independent of Dubinin-Karp:** the zbMATH review of Haliste's paper (Zbl 0741.31003, reviewer Bo Kjellberg, read through the MaRDI portal): a set E on the unit circle made of a fixed number n of arcs with total length L; E* the equal, symmetrically placed arcs; "cap E <= cap E* = {sin L/4}^(1/n)". No extra hypothesis is mentioned.
- The paper itself (Project Euclid, Springer) could not be fetched. Still unread first hand.
- Hypotheses fit: S_i is a union of J_i closed arcs of positive length on the unit circle; nothing else is used.
- Numerical attack [N] (`t4b_haliste_fixed_l.py`, `t4_haliste.py`): hill-climbs maximising cap(F)/sin(l/4)^(1/n) at fixed total length, n = 2..7, l/2pi in {0.1, ..., 0.9}, about 900 climbs. The ratio never exceeded 1; climbs converge to the equal configuration (best values 0.9997 to 1.0000000000). Solver exact to 1e-12 on sin(a/4) and on 5 equal arcs.

### 3.4 Final numerical step in Arb [A] (`t9_arb_final.py`, python-flint, 200 bits)
RECIP3 supports "c_H(s) > B0 for all s" by a 4000-point grid. That is not needed. For 0 < c <= B0 and 0 < s < 1: 0 < (pi - 3B0)/4 <= (pi - 3sc)/4 <= pi/4 and s(2 - s) <= 1, so
cos((pi - 3sc)/4) <= cos((pi - 3B0)/4) = 0.89199874152... < 0.89476274221... = exp(-(5/8) B0^2) <= exp(-(5/8) s (2 - s) c^2).
Certified in ball arithmetic (gap 0.002764). For s = 1: 0.59132... < 0.80060.... So the condition of Theorem T fails for every c <= B0 and every s.

### 3.5 Adversarial search on both cut systems together [N] (not run by RECIP3)
Free configurations: sd/2 needles of height 4c/d, sd/2 of height 2c/d, 2(1 - s)d switch points, all angles free, no arithmetic link. c* = smallest c with min(gamma_1, gamma_2) >= 0. Theorem T claims c* >= c_H(s) for every configuration. A configuration with one switch pair per period lifts by z -> z^m to every degree m d' with the same s and c*, so each row below covers infinitely many degrees.

| family (script) | s | smallest c* found | c_H(s) | ratio | method |
|---|---|---|---|---|---|
| real family, 6 switch pairs (`t6_real_family.py`) | 0.25 | 0.88929 | 0.87099 | **1.0210** | exact (real intervals) |
| real family, 4 | 0.3333 | 0.76042 | 0.74306 | 1.0234 | exact |
| real family, 3 | 0.4 | 0.68812 | 0.67260 | 1.0231 | exact |
| free, d' = 4 (`t5_nm.py`) | 0.5 | 0.61429 | 0.59655 | 1.0297 | boundary elements, Nelder-Mead |
| free, d' = 3 (= real family, 1 pair) | 0.6667 | 0.53247 | 0.51383 | 1.0363 | both, agree to 6 digits |
| half-period family k = 1 (`t7_halfperiod.py`) | 0.8 | 0.49570 | 0.46990 | 1.0549 | boundary elements |
| half-period k = 2 | 0.8889 | 0.47879 | 0.44751 | 1.0699 | boundary elements |
| half-period k = 3 | 0.9231 | 0.47378 | 0.44004 | 1.0767 | boundary elements |
| s = 1, alternating comb | 1 | 0.570801 | 0.52498 | 1.0873 | exact; RECIP3's 0.57080 confirmed |
| small d, random starts (`t3_adversary.py`): d = 4, 6, 8 | 0.33-0.75 | | | 1.066-1.12 | hill-climb, not converged |

- **No violation anywhere.** The theorem is much tighter than RECIP3's own tests show: 2 to 4 per cent for s <= 2/3. A first-order analysis explains this: as s -> 0 every inequality in the chain becomes an equality to leading order and c*/c_H tends to 1 from above, like 1 + 0.03 sqrt(s). So Theorem T is close to the truth of the two-system criterion for small s, and any real miscount would have shown there.
- Near s = 1, the truth of the criterion is at least 12 per cent above B0 in every configuration found (c*/B0 = 1.123 at s = 0.923).
- Searches are local (Nelder-Mead, hill-climbs, structured families); they are evidence, not a proof of the minimum.

### 3.6 Correction to RECIP3 T4d (ceiling near s = 1) [H + N] (`t8_first_order.py`)
RECIP3 says the criterion cannot prove more than log(phi) = 0.48121 as s -> 1. That design (tall on 2/3, short on 1/3) is not optimal:
- within RECIP3's own class (tall-only and short-only regions) the first-order optimum is 0.4706;
- an equally spaced alternating comb, each system Dirichlet on half the circle, gives **0.46704** = root of log(2 cap([-cosh c, -1] u [1, cosh 2c])) + log((cosh c + cosh 2c)/2) = 0; a linear programme over mixtures of nine local patterns does not beat it;
- finite configurations approach it: 0.4957, 0.4788, 0.4738 at s = 0.8, 0.889, 0.923.

So as s -> 1 the truth of the criterion lies in [0.42521, 0.4670], not [0.42521, 0.4812], and Theorem T uses at least 91 per cent of it. The method's own margin over Boyd is at most 10.7 per cent; the proof keeps 0.8 per cent of it.

### 3.7 Minor points in RECIP3
1. "Lemma 8 [C2]" in the dependency list should be dropped; R4 needs Robinson and Dimitrov only (sec. 2.1).
2. The case with no switch point and s < 1 is not treated (harmless, sec. 2.1).
3. "c_H decreasing on a 4000-point grid" should be replaced by the two-line argument of sec. 3.4.
4. `t7b_tight_s1.py` prints a wrong first-order label (RECIP3 says so itself).
5. A consequence worth stating as a sanity check: for Salem numbers (sd = 2) the bound gives log(tau) >= about 0.37/sqrt(d). This is weaker than Dobrowolski-Voutier for d above about 10^4 and consistent with all known small Salem numbers, so it is not "too good to be true"; but it would be new for moderate degrees, and it already follows from claim 2 (R4 + Lemma S, no Haliste) with constant about 0.35.

## 4. Claim 4: s <= 0.748 (LOCAL `explore/BOYD-CONJ-H.md`, Theorem J_G, Cor. 3.1, Thm 3.2)

- Proof of J_G re-read: mean value, affine argument on each arc, polar Cauchy-Riemann, Fubini, superlevel sets are intervals (log H strictly concave on an arc), periodicity. No error.
- Spike structure (S), which RECIP3 did not re-derive: k spikes <= R^4, k spikes <= R^2, 2(n - 2k) spikes of length 1; the inside conjugates lie on the same rays as the outside ones and add nothing. The count is right, so C(kappa) is the right upper bound.
- Corollary 3.1: monotonicity in h and in kappa (condition (ii)), square case by induction with kappa unchanged. OK.
- Certificate recomputed with my own code [N] (`t10_jg.py`; Gauss-Legendre in s, 16384 t-points; the certificate has small imaginary parts, which must be included): M_G(1) = 1.953665, M_G(h2) = 4.434710, M_G(x_c) = 9.710145, Re G(1) = -1.0000000001, C(0.374) = 6.274823, slack 0.00836, (ii) = 6.330. Agrees with RECIP3 (0.00836) and is consistent with LOCAL's rigorous 0.00735.
- Not done: I did not re-run or audit LOCAL's Arb script; the chart lemma (C) and Dimitrov's reduction (D) were not re-derived.
- **This part is no longer needed** if claim 2 stands: R4 + Lemma S give Boyd for s <= 0.99203 with no use of J_G, (C) or the Arb certificate.

## 5. What was not done
- Haliste 1989, Robinson 1968 and Dimitrov 2019: not read first hand (Haliste is behind a paywall; the other two only through Pritsker's statements).
- No global optimisation of the adversary; no interval arithmetic for the boundary element solver (validated against exact values to 1e-10, see `v1_validate.py`).
- No Lean.

## 6. Best next steps
1. A human reads Haliste 1989 (8 pages) and Robinson 1968 p. 533 and confirms the two statements as used. This is the whole remaining risk for the reciprocal side.
2. Write Theorem T as a standalone note with the R4 argument of sec. 2.1 (no Lemma 8, no t_w), Lemma S, and the Arb step of sec. 3.4.
3. If Haliste cannot be confirmed: the open range is 0.99203 < s < 1; a direct proof of Haliste's inequality in the only regime needed (total gap measure near 1/2, both systems) would close it.

## 7. Files (`explore/refrecip3_code/`)
`zsolver.py` (two-pole and one-pole boundary element solver, uniformisation), `intcap.py` (capacity of real intervals), `polyE.py`, `v1_validate.py`, `t1_realpolys.py`, `t2_enum_R4.py`, `t3_adversary.py`, `t4_haliste.py`, `t4b_haliste_fixed_l.py`, `t5_nm.py`, `t6_real_family.py`, `t7_halfperiod.py`, `t8_first_order.py`, `t9_arb_final.py`, `t10_jg.py`; checkpoints `adv_*.json`, `nm_*.json`, `hp_*.json`.

## 8. Sources
- Pritsker, arXiv 2101.06710 (read in full through a fetch tool, ar5iv html): Theorem 3, Lemmas 4-8, Proposition 2, Theorem 1.
- Dubinin, Karp, arXiv 0905.3283 (html v1): Lemmas 1-4.
- zbMATH review Zbl 0741.31003 of K. Haliste, "On an extremal configuration for capacity", through portal.mardi4nfdi.de (Item Q1812657).
- Project files read: `boyd-cowork/MERGED.md`, `explore/BOYD-RECIP3.md`, `explore/BOYD-RECIP2.md`, `recip3_code/*` (read only), `explore/BOYD-CONJ-H.md` sec. 1-4, `explore/KAPPA-BOUND.md` sec. 1-2, `explore/boyd-conjh-arb.py` (input handling only).
