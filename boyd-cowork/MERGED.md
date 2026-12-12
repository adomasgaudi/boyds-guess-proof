# MERGED: one map of everything on Boyd's guess (LOCAL up to 10 Dec 2026 + COWORK 12 Dec 2026)

Written 12 Dec 2026 by one AI session that read both bodies of work. It ran no computation and edited no existing file.

**Boyd's guess is NOT proved. Nothing here, in either body, has been read by a human mathematician.** "Refereed" always means: checked by a second, independent AI session.

- LOCAL = `explore/BOYD-*.md`, `explore/SN-ATTEMPT.md`, `explore/KAPPA-BOUND.md`, `lean/` (paths relative to the project root `godel-monodromy/`).
- COWORK = `boyd-cowork/` (`HANDOFF.md`, `STATE.md`, `explore/BOYD-*.md`, `search/`). Paths below starting with `cw:` mean `boyd-cowork/`.
- Where a file's own summary and its body disagree, the body is quoted and the disagreement is listed in section 3.

## 0. Statement, notation, and a dictionary between the two bodies

**Statement.** P in Z[x] monic, irreducible, non-cyclotomic, degree d, house R = max |root|. Boyd's guess: R^d >= theta^(3/2), where theta is the real root of x^3 = x + 1 (theta^(3/2) is 1.524703; (3/2) log theta is 0.421799). Equality: x^(3m) + x^(2m) - 1 and its x -> -x images.

**Unified notation used in this file** (Cowork's convention):
- d = degree, G = R^d, c = d log R = log G, M = Mahler measure.
- k = number of roots strictly INSIDE the unit circle, t = k/d (non-reciprocal case).
- s = share of roots OFF the unit circle (reciprocal case).
- phi: phi^2 = phi + 1. lambda = Lehmer's number.

**Dictionary (the two bodies use the same letters for different things).**

| Thing | LOCAL name | COWORK name |
|---|---|---|
| degree | n | d |
| roots inside the circle | j (also r in BOYD-HE-PUSH) | k |
| roots outside the circle | k (also s in BOYD-HE-PUSH) | n = d - k |
| reciprocal: share off the circle | 2*kappa, where kappa = (number of off-circle PAIRS)/n, so kappa <= 1/2 | s, so s <= 1 |
| d log(house) | n log house, t (HE-PUSH), c | c, L |
| first asymmetric index of P vs P(0)P* | l (ell) | j (WEDGE), m (BOYD-F) |
| "R1", "R2" | the two OPEN REGIONS (BOYD-REDUCTION sec. 6) | RESULT labels R0-R8, used twice with different meanings (cw:explore/BOYD-WEDGE.md sec. 0 and cw:explore/BOYD-RECIP.md sec. 0) |
| "S1" | Lemma S1, proved (BOYD-S-SMYTH sec. 2) | conjecture (S1): k < d/3 implies M >= M(x^7 - x + 1) (cw:explore/BOYD-CURVE.md HANDOFF) |
| "Conjecture H" | three-length hedgehog bound at the Boyd radius (BOYD-RECIPROCAL sec. 4) | two-length hedgehog bound (cw:explore/BOYD-RECIP.md sec. 2), which is LOCAL's "Conjecture A" (BOYD-RECIPROCAL sec. 3) |
| "Conjecture S" / "(T)" | Conjecture S: log M >= (3(n-j)/(2n)) log theta (BOYD-REDUCTION sec. 6) | trade-off (T): log M >= (1 - t)(3/2) log theta (cw:HANDOFF.md). Same statement. |
| "Theorem F" | fixed j, large n: Bilu limit (BOYD-S-J2 sec. 3), then resultant energy + Lebedev-Milin (BOYD-F-EFFECTIVE), then structured search (BOYD-N2) | integer series eps P/P* + cyclotomic-resultant LP certificates (cw:explore/BOYD-F.md). Different proof, same target. |

**Trust levels used below.**
- **P-ref**: proved on paper, checked by an independent AI referee (no error found).
- **P**: proved on paper by one AI session, not refereed.
- **CERT**: paper proof plus a machine certificate (exact rationals / Arb balls), not refereed; the checking script is unaudited.
- **LEAN**: compiled in Lean, no `sorry`.
- **NUM**: numerical only (floating point; includes exhaustive searches with float pruning, even when survivors are certified exactly).
- **LIT**: literature (first hand or second hand as stated).
- **COND(X)**: proved given X.
- **OPEN**.

## 1. The map, region by region

### 1.1 All polynomials

| Region | Best status | Constant | Trust | Where |
|---|---|---|---|---|
| Non-units, \|P(0)\| >= 2 | G >= 2 | 2 | P-ref (both bodies, trivial) | BOYD-REDUCTION sec. 2 Lemma 2, refereed in BOYD-REFEREE (verdict table); cw:explore/BOYD-WEDGE.md R0, refereed in cw:explore/BOYD-REFEREE.md item 7 |
| Every P, d <= 40 | Boyd's bound holds; only Boyd's family at or below theta^(3/2) | theta^(3/2) | NUM (exhaustive tree search, Caratheodory-Toeplitz pruning in floating point with margins; survivors factored exactly, roots in Arb balls). AI-refereed: method correct, runs d = 37, 38, 39 were incomplete and were re-run by the referee; rigorous independent re-search only for d <= 13 | BOYD-VERIFY sec. 1, 3, 7; BOYD-REFEREE (Summary items 2-3, BOYD-VERIFY table) |
| Every unit P, d <= 30, d = 31, d = 33 | same conclusion, second independent code (adds a Szego-floor cut; brute-force validated for d <= 8) | theta^(3/2) | NUM, not refereed. d = 32 unfinished, d = 34..42 queued and not started | cw:explore/BOYD-SEARCH.md sec. 2-3; cw:search/table.md; cw:HANDOFF.md "NUMERICAL ONLY" |
| Every P, d <= 28 | minima m(d) | per degree | LIT (Rhin-Wu 2007, read only through Stankov arXiv 1806.06424 Table 2 in both bodies) | BOYD-LITERATURE sec. 3; cw:explore/BOYD-REFEREE.md item 8 |
| Every P, d <= 6 | Boyd's bound without computer | theta^(3/2) | P-ref (non-reciprocal part, given the cited Pisot list) + LIT (reciprocal part, Stankov's minima) | BOYD-REDUCTION Cor. 2.1-2.2 |
| Every P, all d: best uniform constant | c >= (log 2)/2 (0.3466), i.e. G >= sqrt 2 | sqrt 2 | LIT (He Qijun, unrefereed preprint, Zenodo 24225091) + LEAN (his argument, `lean/HE-LEG.md`); reciprocal half from LOCAL's 1.3 row "uniform" | BOYD-SUMMARY top line; BOYD-HE-PUSH sec. 1; `lean/HE-LEG.md`; `explore/PREPRINTS-CHECK.md` |

Exact minima beyond Rhin-Wu (all NUM):

| d | min G | minimiser | LOCAL | COWORK |
|---|---|---|---|---|
| 29 | (house of (x^31 - x^2 - 1)/(x^2 - x + 1))^29 (1.9548246) | Lind-Boyd form | BOYD-VERIFY Verdict 3, sec. 4 | cw:search/table.md row 29: same value |
| 30, 33 | theta^(3/2) | Boyd's family | BOYD-VERIFY Verdict 3 | cw:search/table.md rows 30, 33: same |
| 31 | 2, from x^31 -+ 2 only | non-unit | BOYD-VERIFY Verdict 4 (radius 2^(1/31)(1 + 10^-9)); referee: run complete, not re-searched (BOYD-REFEREE Summary item 4) | cw:search/table.md row 31: no unit with G <= 2.0001. This is the independent re-search the local referee could not do; itself unrefereed |
| 32 | m(8)^8 from P_8(x^4) (1.7917297) | | BOYD-VERIFY sec. 4 | run `d32_B1.7918` unfinished (cw:HANDOFF.md) |
| 34, 35, 36 | m(17)^17 (1.9257983), m(5)^5 (1.7753234), theta^(3/2) | P_17(x^2), P_5(x^7), Boyd | BOYD-VERIFY Verdict 3 | not started |
| 37 | 2, from x^37 -+ 2 only | non-unit | BOYD-VERIFY Verdict 4, sec. 4 | not started |
| 38, 40 | not computed (only "nothing at or below theta^(3/2)") | | BOYD-VERIFY sec. 6 | not started |
| 39 | theta^(3/2) | Boyd | BOYD-VERIFY Verdict 3 | not started |

Sparse subclass (NUM, certified balls): height-1 trinomials of degree <= 166 and quadrinomials of degree <= 54 satisfy Boyd, equality only in Boyd's family (BOYD-VERIFY sec. 5). Cowork's sparse frontier is smaller (trinomial factors d <= 70, quadrinomial <= 26, pentanomial <= 15; cw:explore/BOYD-WEDGE.md R8).

### 1.2 Non-reciprocal units (no root on the circle: BOYD-REDUCTION Lemma 3 = cw:explore/BOYD-F.md Lemma 0)

| Region (k = roots inside) | Best status | Constant | Trust | Where |
|---|---|---|---|---|
| k >= d/3 (at most 2/3 of roots outside), all d | Boyd, sharp at Boyd's cubic | theta^(3/2) = (Smyth's minimum)^(d/(d-k)) at k = d/3 | P-ref, given Smyth 1971 (LIT, never read first hand in either body) | BOYD-REDUCTION Thm A; BOYD-REFEREE; Cowork took it from the deck (cw:STATE.md "Theorem A") |
| 0.33287 d <= k < d/3 | Boyd; threshold t = 1 - (2/3) log(theta + g)/log theta, g = Dixon-Dubickas gap theta_2 - theta (0.00026031) | theta^(3/2) | P-ref given LIT (gap confirmed "mostly first hand" by the Cowork referee). Gain is tiny | cw:explore/BOYD-WEDGE.md R5; cw:explore/BOYD-REFEREE.md item 5 |
| k = 1, all d | Boyd, equality only for the cubic. 1/alpha is +- a Pisot unit; five Pisot numbers below theta^(3/2) | theta^(3/2) | P-ref, given the Dufresnoy-Pisot list (LIT, second hand via Wikipedia; not checked first hand in either body) | BOYD-REDUCTION Thm 2; BOYD-REFEREE. Cowork: deck only; float LP also covers d >= 9 (cw:explore/BOYD-F.md 10.2) |
| k = 2, d <= 40 | Boyd | theta^(3/2) | NUM (row "d <= 40" of 1.1) | BOYD-VERIFY; BOYD-REFEREE |
| k = 2, d >= 41 | Boyd, by 48 rational certificates (weights on log\|Phi_q\|, q <= 120), each inequality proved for all angles in Arb, final inequality in exact rationals on a cell cover; worst ratio 0.99158 (unexplained constant, cw:explore/BOYD-F.md 10.4) | theta^(3/2) | CERT, not refereed; `fverify.py` (about 110 lines) unaudited. **If this stands, k = 2 is closed** (with the d <= 40 search) | cw:explore/BOYD-F.md sec. 2 (Lemmas 0-5), 10.1; cw:explore/f_code/certs/k2_d41.json |
| k = 2, d >= 1400 | Boyd, by a different method: resultant energy + Lebedev-Milin budgets + certified zero-structure search + Schur-Toeplitz lemma | theta^(3/2) | CERT, not refereed | BOYD-N2 "Final state", sec. 7.4 (case A closed at 1000, case B at 1400). Earlier value 2389: BOYD-N2 sec. 5 Thm F_2' |
| k = 2, 22 <= d <= 40 by certificates | float LP passes; Arb verification 12 of 64 done | theta^(3/2) | NUM (overlap with the search, not needed) | cw:explore/BOYD-F.md 10.2, 10.5 |
| k = 3, d <= 40 | Boyd | | NUM (search) | BOYD-VERIFY |
| k = 3, d >= 5750 | Boyd | theta^(3/2) | CERT, not refereed | BOYD-N2 sec. 5 Thm F_2' |
| k = 3, 41 <= d <= 5749 | "appears to hold from d = 41": float LP, Schur remainder only SAMPLED on a grid (not a proof of the supremum) | | NUM. **OPEN as a theorem** | cw:explore/BOYD-F.md 10.2 |
| k = 4, d >= 108371 | Boyd | theta^(3/2) | CERT, not refereed | BOYD-F-EFFECTIVE Verdict 1 (table) |
| k = 4, 56 <= d < 108371 | float LP passes | | NUM. OPEN as a theorem. 41 <= d <= 55: no evidence of either kind beyond general searches | cw:explore/BOYD-F.md 10.2 |
| k = 5, d >= 234226 | Boyd | theta^(3/2) | CERT, not refereed | BOYD-F-EFFECTIVE table |
| k = 5, d >= 80 (borderline; solid from 100) | float LP passes | | NUM. OPEN as a theorem | cw:explore/BOYD-F.md 10.2 |
| k = 6, 8 | d >= 447135, d >= 1239249 | theta^(3/2) | CERT, not refereed | BOYD-F-EFFECTIVE table |
| any fixed k, d large (no explicit border) | liminf c >= (1/2) log 3 (0.5493), i.e. G -> at least sqrt 3 | sqrt 3 | P-ref (Bilu cited from memory); Cowork has a proof sketch of the same limit without Bilu | BOYD-S-J2 sec. 3 Thm F; BOYD-REFEREE; cw:explore/BOYD-F.md 10.3(b) |
| Method limit of Cowork's LP route | crude remainder (Lemma 4) can never reach k >= 7; a linear range k <= c d needs a joint bound on Schur parameters of the outside Blaschke product | | NUM + P sketch | cw:explore/BOYD-F.md 10.3(a),(d) |
| **The wedge**: 2 <= k < d/3 (with the top edge trimmed to k < 0.33287 d), d >= 41, k growing with d | **OPEN.** No uniform method in either body. No example found in any search | | OPEN | BOYD-REDUCTION sec. 6 (R1); BOYD-SUMMARY sec. 5 item 9; cw:explore/BOYD-WEDGE.md sec. 2.1, 7 |

Classes inside the wedge where Boyd is proved for every k and d (write eps P/P* = 1 + c_j z^j + ..., first non-zero coefficient c_j):

| Class | Result | Constant | Trust | Where |
|---|---|---|---|---|
| \|c_j\| >= 2 | M - 1/M >= \|c_j\|/2, so M >= phi and G >= phi | phi (c >= log phi, 0.4812) | P-ref (LOCAL); P unrefereed duplicate (COWORK) | BOYD-S-SMYTH sec. 2 Lemma S1 (M >= (A + sqrt(A^2 + 16))/4), BOYD-REFEREE; cw:explore/BOYD-CURVE.md HANDOFF "Proved here" (delta(M) >= \|c_j\|/2). Same inequality |
| P = +-P* mod p for a prime p | \|Res(P,P*)\| >= p^d, c > (1/2) log 3 for p = 2 | sqrt 3 | P-ref | BOYD-HE-PUSH sec. 3 R4; BOYD-REFEREE. Contained in the previous class (BOYD-S-SMYTH sec. 2) |
| \|c_j\| = 1, c_i = 0 for j < i < 2j, b = c_(2j) not in {-1, 0, 1, 2} | M >= 1.7484046 (certified reciprocal of 0.57195; not identified in closed form) | c >= 0.55870 | P-ref + exact check | BOYD-S-SMYTH sec. 3 Thm S2; BOYD-REFEREE (constants corrected) |
| same, b in {-1, 2} | M >= 1.4655665 (numerically the real root of x^3 = x^2 + 1; identification not stated in the file); Boyd for k >= 0.094 d, c >= 0.38224 for every k | | P-ref + exact check | same |
| Five-term family (x^N - c)(x^(2k) - 1) - c' x^k, all N, k, signs | exactly k roots inside; G >= theta^(3/2), equality iff Boyd's family | theta^(3/2) | P-ref | cw:explore/BOYD-JK.md sec. 3 T3; cw:explore/BOYD-REFEREE-JK.md item 4 |
| k = 2, complex pair inside, d <= 7 | Conjecture S holds (Garth's list below modulus 1.17) | | LIT + CERT, P-ref "given Garth" | BOYD-S-J2 sec. 2; BOYD-REFEREE |

Structural lemmas (not regions, but shared tools):

| Lemma | Trust | Where (both bodies found it independently unless noted) |
|---|---|---|
| Index lemma: first asymmetric index j <= min(k, d - k) | P-ref (COWORK, two proofs); P unrefereed (LOCAL, Schur proof, only j <= k) | cw:explore/BOYD-WEDGE.md R1, cw:explore/BOYD-REFEREE.md item 1, cw:explore/BOYD-F.md Lemma 2; BOYD-N2 sec. 7.2. Cowork notes it may not be new (Dixon-Dubickas) |
| Integer trace asymmetry D_m = s_m - s_(-m), D_m = 0 for m < j, \|D_j\| = j\|c_j\| | P-ref both | BOYD-S-SMYTH sec. 1 F3; cw:explore/BOYD-WEDGE.md R3 |
| P - eps P* = z^j W, W = +-W*, >= \|d - 2k\| unit roots; cyclotomic if j = min(k, d-k) and \|c_j\| = 1 | P-ref | cw:explore/BOYD-WEDGE.md R2; COWORK only |
| Signed Hermite-Biehler: k = j + number of negative masses; integer moments | P-ref | cw:explore/BOYD-JK.md T1, T2; cw:explore/BOYD-REFEREE-JK.md; COWORK only |
| Fourth-moment inequality (gives 6^(1/4) (1.565) > theta^(3/2) under microscopic equidistribution) | P-ref; the equidistribution input is missing | cw:explore/BOYD-WEDGE.md R4, R6; COWORK only |
| Schur-Toeplitz lemma: \|\|T_K(f) u\|\| <= \|\|T_K(G) u\|\| | P, unrefereed | BOYD-N2 sec. 7.1; LOCAL only |
| Schur-parameter identity for \|S_m\|/m; pull-back scaling B_n(d)/n <= B_1(d/n) | P, unrefereed | cw:explore/BOYD-F.md 10.1 step 2, 10.3(c); COWORK only |
| Obstruction: no finite-prefix (Smyth-type) argument proves Conjecture S / (T) | P-ref | BOYD-S-SMYTH sec. 5; LOCAL only |
| He-type ingredients cannot beat sqrt 2; He's bound is loose at Boyd's cubic by theta^2 (1 - theta^-6) (1.43016) | P-ref (computed + argument) | BOYD-HE-PUSH sec. 2, 4; BOYD-REFEREE. Cowork's "Res-only cow dips to sqrt 2" says the same (cw:explore/BOYD-WEDGE.md R7(b)) |

Data on the wedge (all NUM):
- Smallest G seen with 2 <= k < d/3: (house of x^5 - x^3 - x^2 + x + 1)^5 (1.77532), at d = 10, 20, 25 (images under x -> x^m). Exhaustive for G <= 2.1, d <= 26: 118 genuine wedge polynomials, 54 primitive (cw:explore/BOYD-REFEREE-JK.md sec. 6; cw:HANDOFF.md). Smallest primitive one: x^8 - x^7 + x^4 - x^2 + 1 (1.79173) (cw:explore/BOYD-WEDGE.md R8; same polynomial in BOYD-REDUCTION sec. 6).
- Conjecture S = trade-off (T): 0 violations in 387,420,486 height-1 polynomials d <= 18 plus heights 2, 3 (BOYD-REDUCTION sec. 6); 0 violations on height-1 units d <= 14, height 2 d <= 9, height 3 d <= 7, families, small_G.csv (cw:explore/BOYD-CURVE.md HANDOFF). Nearest off the edge: x^4 - x - 1 at t = 1/4, ratio 8 log M_4/(9 log theta) (1.0188) (COWORK) = margin 0.0059 at the Pisot number of x^4 - x^3 - 1 (LOCAL, BOYD-REDUCTION sec. 3 table). The two agree.

### 1.3 Reciprocal P (s = share of roots off the circle; LOCAL's kappa = s/2)

| Region | Best status | Constant | Trust | Where |
|---|---|---|---|---|
| d <= 40 | Boyd | | NUM (1.1) | BOYD-VERIFY |
| even d <= 34 (and <= 42, Wu-Zhang) | exact reciprocal minima; smallest c is 1.184 at d = 10 | | LIT (Stankov first hand; Wu-Zhang second hand) | BOYD-REDUCTION sec. 4; BOYD-LITERATURE sec. 3 |
| s = 1 (no root on the circle) | G >= sqrt(1 + sqrt 2) (1.5538) > theta^(3/2) | c >= (1/2) log(1 + sqrt 2) (0.4407) | LIT (Pritsker 2021, read in full in both bodies) | BOYD-LITERATURE sec. 2; cw:explore/BOYD-WEDGE.md sec. 1 item 6 |
| Salem numbers (2 roots off the circle), every degree | Boyd, from G >= M^(2/s) and Voutier's Corollary 2 (log M > 2/(log 3d)^3) | | P-ref given LIT (Voutier read first hand by the Cowork referee; proof not checked) | cw:explore/BOYD-RECIP.md R1, R1'; cw:explore/BOYD-REFEREE-RECIP.md sec. 2 |
| few roots off the circle: count <= max(8d/(3 log theta (log 3d)^3), d (log log d/log d)^3/(3 log theta)) | Boyd; so a counterexample needs >= 4 off-circle roots for every d and >= 6 for d >= 58 | | P-ref given LIT | cw:explore/BOYD-REFEREE-RECIP.md sec. 2 |
| all off-circle roots real, any s | c >= c_real(kappa) >= c_real(1/2) (0.466) > Boyd | | COND(Theorem J) + computed certificate; P unrefereed (Theorem J itself: P-ref + LEAN) | KAPPA-BOUND sec. 2-3 (Theorem K-real); BOYD-REDUCTION sec. 4 |
| s <= 2 kappa*, kappa* defined by c(kappa*) = (3/2) log theta (kappa* is 0.3518, s <= 0.7036) | Boyd, via Theorem K | | COND(Theorem J, Dimitrov's reduction D); P unrefereed, certificate slack 1.1e-4 | KAPPA-BOUND sec. 2-3; BOYD-REDUCTION sec. 4. Superseded by the next row |
| **s <= 0.748** (kappa <= 374/1000; a certificate parameter, not a structural constant; the method's numerical ceiling is kappa about 0.376) | Boyd, via Theorem J_G (Theorem J with any analytic test function) and a degree-24 dyadic test polynomial; Arb slack 0.00735 against 2 pi | c >= (1/4) log 5.40432 > (3/2) log theta | COND(chart lemma C, Dimitrov's reduction D) + P unrefereed (J_G) + CERT (Arb, script about 120 lines unaudited) | BOYD-CONJ-H sec. 2, sec. 3 Thm 3.2 |
| s <= 4 log(lambda)/(3 log theta) (0.7698) | Boyd IF Lehmer's conjecture holds with Lehmer's constant | | COND(Lehmer); P-ref | cw:explore/BOYD-RECIP.md R1''; cw:explore/BOYD-REFEREE-RECIP.md sec. 3. Adds only 0.748 < s <= 0.7698 to the row above |
| **0.748 < s < 1, at least one root on the circle, a non-real root off it, d >= 41** | **OPEN** | | OPEN | BOYD-CONJ-H sec. 5 |
| ... of which s >= 2 - 2 log((sqrt 17 - 1)/2)/(3 log theta) (0.9434; kappa >= 0.4717) | Boyd IF the two-length hedgehog conjecture (LOCAL "Conjecture A" = COWORK "Conjecture H") holds: c >= log((sqrt 17 - 1)/2)/(4(1 - s/2)) | | COND(Conjecture A, D); P unrefereed | BOYD-RECIPROCAL sec. 3 Thm 3.1 |
| ... all of 0.7 <= s <= 1 | Boyd IF LOCAL's three-length "Conjecture H" holds (hedgehog with k spikes <= R^4, k <= R^2, 2(n - 2k) <= 1 at the Boyd radius has capacity < 1). Numerical margin >= 0.13 in n log cap from two search methods | | COND(conjecture); NUM evidence | BOYD-RECIPROCAL sec. 4; BOYD-CONJ-H sec. 8.2. Cowork's hedgehog "ceilings" (all above Boyd) are the same kind of evidence: cw:explore/BOYD-RECIP.md R5, corrected in cw:explore/BOYD-REFEREE-RECIP.md (R5 row) |
| ... claimed: c >= pi/(3s + sqrt(20 s (2 - s))) for s < 1, above (3/2) log theta for s up to about 0.99; limit pi/(3 + 2 sqrt 5) (0.4204) as s -> 1 | paper idea, session stopped after first save | | P claimed, unrefereed, write-up not finished; see conflict 3.5 | cw:explore/BOYD-RECIP2.md; cw:STATE.md log 07:05 |
| Uniform over all reciprocal P | c >= (1/4) log 4.72 (0.38795); 4.72 is a certificate parameter | below Boyd | COND(C, D) + P unrefereed + CERT (Arb slack 0.0151) | BOYD-CONJ-H Thm 3.3. Earlier: 0.378072 (Theorem R, P-ref, SN-ATTEMPT sec. 3.5, REFEREE-SN), 0.3794 (KAPPA-BOUND) |
| Cowork's weaker uniform bound | c >= (log 2)/(2(2 - s)) | below Boyd for every s | P-ref given Dimitrov, Dubinin | cw:explore/BOYD-RECIP.md R2; cw:explore/BOYD-REFEREE-RECIP.md sec. 4. Superseded by the row above |
| Tools | G >= M^(2/s) (so a counterexample has M < theta^(3/4)); the M-condition is vacuous; identity t_w(E)^2 = 2 cap(J(E)); Pritsker's method with arc cuts for circle roots | | P-ref (COWORK R1, R3, R4); P unrefereed (LOCAL Lemma 1.1, Lemma 2.1, Prop. 2.2) | cw:explore/BOYD-RECIP.md R1, R3, R4 + cw:explore/BOYD-REFEREE-RECIP.md; BOYD-RECIPROCAL sec. 1-2 |

### 1.4 Hedgehog theorems underneath the reciprocal rows (Cowork listed these as lost)

| Result | Statement | Trust | Where |
|---|---|---|---|
| Theorem J | capacity-1 hedgehog in the chart with arc maxima h_k, any lambda > max h_k: (1/n) sum m(h_k/lambda) >= 2 pi log(lambda/(lambda - 1)), m(rho) = 2 * integral_0^rho (arcsin s)/s ds, m(1) = pi log 2 | P-ref (`explore/REFEREE-SN.md`) + LEAN (`lean/GodelMonodromy/TheoremJ/Main.lean`, statement frozen in `lean/Challenge/TheoremJ.lean`; freezer = prover) | SN-ATTEMPT sec. 3; `lean/THEOREM-J-LEG.md` Part B |
| Theorem D (from J) | every P: c >= (1/4) log x*, x* (2.3296) the root of pi log 2 + m(x^(-1/2)) = 2 pi log(x/(x - 1)); value 0.211427 | P-ref, given Dimitrov's reduction | SN-ATTEMPT Verdict item 3 |
| Theorem R (from J) | reciprocal: c >= 0.378072 | P-ref | SN-ATTEMPT sec. 3.5; REFEREE-SN |
| Theorem K | reciprocal, kappa = (off-circle pairs)/d: c >= c(kappa) >= (1/4) log(1/kappa); c(1/2) = 0.379, c(0.1) = 0.629, c(0.01) = 1.170; c(kappa) = (1/4) log((pi - 2)/kappa) + o(1) | COND(J, D); P unrefereed, independently recomputed | KAPPA-BOUND sec. 2-4 |
| Theorem J_G | J with log(1 - zeta/lambda) replaced by any analytic G | P unrefereed, given chart lemma C | BOYD-CONJ-H sec. 2 |

## 2. Refuted or withdrawn (so nobody repeats them)

| Claim | Fate | Where |
|---|---|---|
| (C*): M - 1/M >= 1/(1 + M^(-r)), r = (d - 2k)/k, for all non-reciprocal units | FALSE: exact counterexamples at d = 13, 14 (k = 2), both with G > 2.9 (NUM-exact, not refereed) | cw:explore/BOYD-CURVE.md HANDOFF |
| "Wedge minimum 1.75488 at d = 16, k = 5" | spurious: (x + 1)^4 (x^12 - x^8 + 1) | cw:explore/BOYD-REFEREE-JK.md sec. 6 |
| phi-cow bound G >= phi^(1/(1-t)) on the whole wedge | heuristic only; real wedge polynomials with M - 1/M < 1 at d = 8, 11, 13 | cw:explore/BOYD-REFEREE.md item 6 |
| "Perturbed Pritsker gives 0.414 < Boyd at s = 2/3" (COWORK R6) | wrong model (all needles given the long length); honest lengths give 0.5325 | cw:explore/BOYD-REFEREE-RECIP.md R6 row |
| "j = k forces P = Q(x^k)"; "class j = k is a small family" | false | cw:explore/BOYD-WEDGE.md R1 correction; cw:explore/BOYD-JK.md T2' |
| "Floor 693 from Q = 1 - z^2 - z^4" | withdrawn (Q violates the product window) | BOYD-N2 sec. 3 |
| Natural n-free shape lemma for arc profiles | false numerically | BOYD-CONJ-H sec. 6(a) |
| Linear hedgehog guess (mean of L^(N/2) >= 2) | false for N >= 3 (numerical) | cw:explore/BOYD-RECIP.md R7 |
| BOYD-VERIFY runs d = 37, 38, 39 as first run | incomplete (worker-count bug); repaired by the referee, driver itself not fixed | BOYD-REFEREE Summary item 2 |

## 3. Conflicts and duplicates

### 3.1 Effective border for k = 2 (the biggest conflict)
- LOCAL: d >= 1400, CERT (BOYD-N2 "Final state" and sec. 7.4). Note an internal LOCAL inconsistency: BOYD-SUMMARY sec. 2.1 and BOYD-N2's own Theorem F_2' (sec. 5) still say 2389; the summary was written from the 11:23 version of BOYD-N2, before sec. 7. Open range by LOCAL: 41 <= d <= 1399.
- COWORK: d >= 41, CERT (cw:explore/BOYD-F.md 10.1). Earlier Cowork float claim "d >= 20" (cw:STATE.md 06:25) is numerical only.
- Which is newer/stronger: COWORK is newer (12 Dec) and far stronger; with the d <= 40 search it would close k = 2. Neither is refereed. The two methods are unrelated (LOCAL: resultant Res(P,P*) + Lebedev-Milin + zero-structure search; COWORK: resultants Res(P,Phi_q) + maximum principle + Schur step), so agreement on the overlap d >= 1400 is not a check of either.
- LOCAL's own opinion was that reaching 41 "needs both [a gap lemma and an energy bound], and probably more" (BOYD-N2 sec. 8); that opinion was about LOCAL's method only.
- What would settle it: (a) an independent referee re-derives cw:explore/BOYD-F.md sec. 2 Lemmas 1-5 and step 3 of 10.1, reads `fverify.py`, and re-runs `python3 fverify.py certs/k2_d41.json region 2 41 inf`; (b) test Cowork's intermediate bounds (sig O_n <= ..., g_1 < 1, g_2/2 < 1) on LOCAL's hardest near-cases: the Boyd-core prefixes and "Boyd's cubic plus a second inside root near the circle" (BOYD-N2 sec. 6, 7.4-7.5) and Garth's ten complex Pisot numbers (BOYD-S-J2 sec. 2), at degrees 41-1399. The Cowork margin is thin (worst ratio 0.99158, attained as d -> infinity).

### 3.2 Borders for k = 3, 4, 5
- LOCAL: 5750 (BOYD-N2 sec. 5), 108371, 234226 (BOYD-F-EFFECTIVE), all CERT unrefereed.
- COWORK: 41, 56, about 80-100, NUM only (sampled Schur remainder; cw:explore/BOYD-F.md 10.2).
- No contradiction: Cowork's numbers are predictions, LOCAL's are certified. Settle by making the Schur remainder rigorous for m = 3, 4, 5 (cw:explore/BOYD-F.md 10.7 step 2).
- k = 1: LOCAL's effective method gives 967 (BOYD-F-EFFECTIVE), Cowork's float LP gives 9; irrelevant, Theorem 2 covers k = 1.

### 3.3 Theorem K misread in Cowork: kappa is not s
- cw:STATE.md (05:00) and cw:explore/BOYD-RECIP.md sec. 1-2 read the deck's table as "share s of conjugates off the circle: s = 1/2 -> 0.379, 1/10 -> 0.629" and derive a Boyd threshold "s* about 0.21" from the asymptote (1/4) log((pi - 2)/s).
- LOCAL (KAPPA-BOUND sec. 1): kappa = (number of off-circle PAIRS)/d = s/2. So kappa = 1/2 is s = 1 (no circle roots). The exact threshold is kappa* (0.3518), i.e. s <= 0.7036, raised to s <= 0.748 by BOYD-CONJ-H.
- Consequences: Cowork's "gap: s in (about 0.21, 1) if K holds" (cw:STATE.md 05:55; cw:explore/BOYD-RECIP.md sec. 2 item 3) should read s in (0.748, 1). Cowork's guess "J would give 2 x 0.2114 = 0.4228 > Boyd for reciprocal P with no circle root" (cw:explore/BOYD-RECIP.md sec. 1) is not what J gives: LOCAL's values there are 0.378072 (Theorem R), 0.3794 (K), 0.38795 (J_G), all below Boyd.
- Stronger: LOCAL. Nothing to settle; it is a reading error caused by the missing file.

### 3.4 Computer-verified degrees and minima
- LOCAL: every d <= 40 (BOYD-VERIFY sec. 3), minima for d <= 37 and 39. COWORK: d <= 30, 31, 33 (cw:search/table.md); d = 32 unfinished; 34-42 not started. The Cowork handoff (cw:STATE.md, top) knew the d <= 40 result only from the deck.
- Where both exist (d <= 31, 33) every minimum and minimiser agrees. No numerical conflict.
- d = 31: LOCAL searched radius 2^(1/31)(1 + 10^-9) including non-units; COWORK searched units to G <= 2.0001. COWORK is slightly stronger (excludes units in (2, 2.0001]) and independent. cw:search/table.md row 31 words the result as "min is in (2.0001, 2]", which is a slip: the unit minimum is > 2.0001 and the overall minimum is 2.
- Stankov's question ("a prime d != 2 with minimum 2?"): LOCAL says Stankov asks it (BOYD-VERIFY Verdict 4); Cowork's W3 could not confirm it (cw:explore/BOYD-WEDGE.md sec. 1 item 2); Cowork's referee confirmed it (cw:explore/BOYD-REFEREE.md item 8). Resolved: he asks it. LOCAL adds d = 37.
- Both searches prune in floating point. Settle by: finishing Cowork's d = 32, 34-40 (second independent run), and redoing the Levinson recursion in rationals or Arb (BOYD-SUMMARY sec. 5 item 1). Novelty of the d = 29-37 minima still needs Rhin-Wu 2007 and Wu 2010 first hand (unread in both bodies).

### 3.5 Pritsker's method with roots on the circle
- LOCAL (BOYD-RECIPROCAL sec. 2, NUM): with the shorter of the two arc matchings, the criterion t_w(E) < 1 FAILS at the Boyd radius for some free configurations with kappa = 0.40-0.47 (n log t_w up to +0.06, stable under refinement, persists in all degrees 20 * 2^m). Conclusion there: "cannot close R2 alone".
- COWORK: first said the route fails at s = 2/3 (R6), then the referee overturned that ("Pritsker route is NOT ruled out", cw:explore/BOYD-REFEREE-RECIP.md), and cw:explore/BOYD-RECIP2.md claims that using BOTH complementary cut systems gives c >= pi/(3s + sqrt(20 s (2 - s))), above Boyd for s up to about 0.99.
- Not a direct contradiction: LOCAL tested one cut system per configuration, COWORK's claim needs only one of the two systems to succeed. But the claim, if true, would close almost all of the open reciprocal range, and LOCAL's failures sit exactly there (s = 0.8-0.94).
- Internal Cowork inconsistency: cw:explore/BOYD-RECIP2.md says the idea is "NOT yet checked numerically"; cw:STATE.md (07:05) says the key lemma cap(S1 n S2) <= cap(S1) cap(S2) was checked on 231 + 171 random sets; cw:HANDOFF.md calls it "paper idea only, unchecked".
- What would settle it: evaluate both cut systems on LOCAL's adversarial configurations (`explore/boyd-recip-exp2.py` outputs in `explore/boyd-recip-out/`: n = 20, u = 4, kappa = 0.40, etc.); write out and referee the RECIP2 derivation (key lemma, the harmonic-measure step, the Brownian subadditivity step).

### 3.6 Hedgehog thresholds (numerical, both upper bounds for the true infimum)
- At s = 1: both give log((sqrt 17 - 1)/2) (0.4457) (BOYD-RECIPROCAL sec. 4 exp6; cw:explore/BOYD-RECIP.md R5). Agree.
- At s = 0.8: LOCAL 0.4935 (equally spaced, 13 orders, n = 40); COWORK 0.4884, corrected by its referee to 0.48778 (free angles, period 6). Different search spaces; the lower value is the better upper bound. All values are above (3/2) log theta, which is evidence only.

### 3.7 Wedge minimum and nearest examples
- LOCAL BOYD-REDUCTION sec. 6: "smallest R1 values with j >= 2" start at x^8 - x^7 + x^4 - x^2 + 1 (c = 0.583181, G = 1.79173). COWORK: the wedge minimum is lower, (house of x^5 - x^3 - x^2 + x + 1)^5 (1.77532) at d = 10 (k = 2), 20, 25. LOCAL's list appears to skip the x -> x^m images of the k = 1 quintic (the d = 10 image has height 1 and lies in LOCAL's search box); not re-run here. COWORK's value is exhaustive for d <= 26, G <= 2.1 and refereed.
- cw:STATE.md 05:52 writes "(house)^10"; the Cowork audit corrects it to house^5 (cw:explore/BOYD-CONSTANTS.md sec. 6 item 2).

### 3.8 Measure gap above theta
- LOCAL asked for a lemma "no non-reciprocal alpha with k = 2 has theta < M < theta + delta" and wrote "whether the literature has such a gap: not reached", with evidence "nothing in (theta, 1.38)" (BOYD-N2 sec. 6; BOYD-SUMMARY sec. 4).
- COWORK found the literature: theta is isolated, gap 10^-4 (Smyth), raised to theta_2 - theta (0.00026031) by Dixon-Dubickas (cw:explore/BOYD-WEDGE.md sec. 1 item 7; cw:explore/BOYD-REFEREE.md item 5).
- LOCAL's evidence line conflicts with LOCAL's own certified Garth table, which has k = 2 units with M = 1.349716, 1.359914, 1.364200, 1.379367 (BOYD-S-J2 sec. 2). So any gap is at most 1.3497 - theta, and "nothing in (theta, 1.38)" holds only for the restricted class data it came from.

### 3.9 Smaller constant corrections (already found by referees/auditors, not applied to the source files)
- BOYD-S-SMYTH: 0.38226, 0.55871 should be 0.38224, 0.55870 (BOYD-REFEREE).
- BOYD-HE-PUSH: 1.4304 should be 1.43016 (BOYD-REFEREE).
- cw:explore/BOYD-F.md: "L_B = 0.4218070" is not (3/2) log theta (0.4217994); it is a deliberately larger rational L0, safe direction (cw:explore/BOYD-CONSTANTS.md sec. 6 item 1; cw:explore/BOYD-F.md 10.1 step 3).
- cw:explore/BOYD-RECIP.md R1': thresholds 41, 92 are true but the sharp ones are 38, 91 (cw:explore/BOYD-REFEREE-RECIP.md sec. 2).
- cw:explore/BOYD-WEDGE.md: crossing 0.1418 should be 0.1421; sec. 6 formula wrong but conservative (k <= d/101 rather than d/122) (cw:explore/BOYD-REFEREE.md).
- cw:explore/INTUITION.md: "Boyd <=> trade-off" should be "trade-off => Boyd" (cw:explore/BOYD-CONSTANTS.md sec. 6 item 6).

### 3.10 Duplicates (same result found twice, independently)
| Result | LOCAL | COWORK |
|---|---|---|
| Units only; no circle roots for non-reciprocal P | BOYD-REDUCTION Lemmas 2, 3 | BOYD-WEDGE R0; BOYD-F Lemmas 0, 0' |
| Index lemma | BOYD-N2 sec. 7.2 | BOYD-WEDGE R1; BOYD-F Lemma 2 |
| \|c_j\| >= 2 gives M >= phi | BOYD-S-SMYTH S1 | BOYD-CURVE |
| Integer series eps P/P* and D_m | BOYD-S-SMYTH F1-F3 | BOYD-WEDGE R3; BOYD-F Lemma 1 |
| Conjecture S = trade-off (T) | BOYD-REDUCTION sec. 6 | cw:HANDOFF.md, BOYD-CURVE |
| Two-length hedgehog conjecture, value log((sqrt 17 - 1)/2) | "Conjecture A" (BOYD-RECIPROCAL sec. 3; `explore/DIMITROV-CONSTANT.md`) | "Conjecture H" (BOYD-RECIP sec. 2) |
| M-condition vacuous / G >= M^(2/s) | BOYD-RECIPROCAL Lemmas 1.1-1.2 | BOYD-RECIP R1 |
| Pritsker with arc cuts | BOYD-RECIPROCAL Lemma 2.1, Prop. 2.2 | BOYD-RECIP R4 (adds R3 identity; refereed) |
| Fixed-k limit sqrt 3 | BOYD-S-J2 Thm F | BOYD-F 10.3(b) |
| He is loose / sqrt 2 wall | BOYD-HE-PUSH sec. 2, 4 | BOYD-WEDGE R7(b) |
| Exhaustive search with Toeplitz pruning | BOYD-VERIFY | BOYD-SEARCH |
| Rhin-Wu table via Stankov 1806.06424 Table 2 | BOYD-VERIFY sec. 2 | BOYD-SEARCH sec. 3 |

## 4. What the Cowork handoff marked as lost or not found, but exists locally

| Cowork says | Exists at | Content |
|---|---|---|
| "Owner's Theorem J ... not recovered"; "curve m unknown" (cw:HANDOFF.md; cw:explore/BOYD-RECIP.md sec. 1) | `explore/SN-ATTEMPT.md` sec. 3; referee `explore/REFEREE-SN.md` | Theorem J in full; m(rho) = 2 * integral_0^rho (arcsin s)/s ds; constant (1/4) log x* (0.211427) |
| "the Lean file for J" | `lean/THEOREM-J-LEG.md`; `lean/Challenge/TheoremJ.lean` (frozen statement); `lean/GodelMonodromy/TheoremJ/Main.lean`, `PerArc.lean`; vendored public proof in `lean/Vendor/` | Lean proof of Theorem J, no `sorry` |
| "Theorem K and its constants" | `explore/KAPPA-BOUND.md` sec. 2-4 (scripts `explore/kappa-bound.js`, `kappa-check.js`) | Theorem K, K-real, table c(kappa), asymptote; kappa = s/2 |
| "fedja's MathOverflow answer unreachable" | read by the local referee: `explore/REFEREE-SN.md` (header) | fedja's and Eremenko's answers to MO 64099 were read there |
| "He Qijun and shou preprints: not found by two independent searches" | `explore/PREPRINTS-CHECK.md`; `explore/PRIOR-ART-HE.md`; `explore/PRIOR-ART-3.md`; `lean/HE-LEG.md`; `lean/GodelMonodromy/SchinzelZassenhaus/He.lean` | They are on Zenodo, not arXiv: He, Zenodo 24225091 (14 Nov 2026); shou, Zenodo 24143384. Both read in full by AI referees; He's argument is in Lean |
| "original notes explore/BOYD-*.md NOT reachable" (cw:STATE.md) | `explore/BOYD-SUMMARY.md` and the eleven files it indexes (sec. 7 there) | all of LOCAL |
| effective Theorem F "9353, NOT refereed" | `explore/BOYD-F-EFFECTIVE.md` (9353), superseded by `explore/BOYD-N2.md` (1400; k = 3: 5750); scripts `explore/boyd-n2-*.py`, logs `explore/boyd-n2-certify-*.log`, `explore/boyd-n2-chunks-*.log` | certified borders, still unrefereed |
| d <= 40 search "rebuild, don't trust blindly" | `explore/BOYD-VERIFY.md`; runs in `explore/boyd-verify-runs/v3/`; referee repair `explore/boyd-referee-gaprerun.json` | full search to d = 40, minima to 37 and 39 |
| reciprocal side beyond Pritsker | `explore/BOYD-RECIPROCAL.md`, `explore/BOYD-CONJ-H.md`; certificates in `explore/boyd-recip-out/` (`G-k0374.npy`, `G-k050c.npy`, logs `conjh-arb-*.log`) | s <= 0.748; uniform 0.38795; LOCAL's Conjecture H |
| Smyth's method rebuilt, classes S1, S2 | `explore/BOYD-S-SMYTH.md` | proofs, refereed in `explore/BOYD-REFEREE.md` |
| Conjecture A (two-length hedgehog) | `explore/DIMITROV-CONSTANT.md` sec. 2; `explore/DUBININ-EXERCISE.md` | statement and attempts |
| Still second hand in BOTH bodies | | Boyd 1985, Rhin-Wu 2007 (body), Wu 2010, Smyth 1971, Dufresnoy-Pisot 1955, Dubickas 1997 |

## 5. Open regions now (after combining)

1. **Non-reciprocal wedge, k growing with d.** Units, no root on the circle, d >= 41, 3 <= k < 0.33287 d, with \|c_j\| = 1 and not in class S2 with b outside {-1, 0, 1, 2} (nor b in {-1, 2} with k >= 0.094 d), not in the five-term family, and d below the certified border N(k). No method in either body is uniform in k. This is the core.
2. **Fixed small k, the finite windows** (certified borders are LOCAL's; Cowork's numerics predict all of these hold):
   - k = 3: 41 <= d <= 5749.
   - k = 4: 41 <= d <= 108370 (numerical support only from d = 56).
   - k = 5: 41 <= d <= 234225 (numerical support only from d = 80-100).
   - k = 6: 41 <= d <= 447134; k = 8: 41 <= d <= 1239248; other k: no explicit border.
3. **k = 2: closed only if Cowork's unrefereed certificate (d >= 41) is accepted.** Without it: 41 <= d <= 1399 (LOCAL CERT, also unrefereed). Without either certificate: 41 <= d < the non-effective border of Theorem F.
4. **Reciprocal, circle roots present.** d >= 41, at least one root on the circle, at least one non-real root off it, share off the circle 0.748 < s < 1 (at least 6 off-circle roots follows automatically). Given the two-length hedgehog conjecture: 0.748 < s < 2 - 2 log((sqrt 17 - 1)/2)/(3 log theta) (0.9434). The range s <= 0.748 itself rests on unrefereed work (Theorem J_G, an Arb script) plus the chart lemma and Dimitrov's reduction; the refereed fallback is s <= 0.7036 only given Theorem K (unrefereed) on Theorem J (refereed + Lean). Cowork's RECIP2 bound would cut this region to about 0.99 < s < 1 but is an unchecked paper idea.
5. **Rigour of the finite check.** "Every d <= 40" is float-pruned in both bodies (rigorous only for d <= 13 by the local referee's independent search). m(38), m(40) not computed. Cowork's independent run stops at d = 31 and 33.
6. **Unrefereed items that the map depends on:** cw BOYD-F Theorem F(2) and `fverify.py`; BOYD-N2 and BOYD-F-EFFECTIVE; BOYD-CONJ-H (J_G, Thms 3.2-3.3); BOYD-RECIPROCAL Thm 3.1; KAPPA-BOUND; cw BOYD-SEARCH completeness argument (sec. 2b-2c); cw BOYD-CURVE counterexamples; cw BOYD-CONSTANTS; cw BOYD-RECIP2.
7. **Literature never read first hand in either body:** Smyth 1971 (used everywhere), Dufresnoy-Pisot 1955 (k = 1 rests on it), Boyd 1985, Rhin-Wu 2007 body, Wu 2010 (novelty of the d = 29-37 minima and of "x^31 - 2, x^37 - 2").
