# Boyd research: consolidated handoff (Sat 12 Dec 2026, 06:50 Vilnius). Session archived; all agents stopped.

Boyd's guess is NOT proved. Nothing here has been read by a human mathematician. "Refereed" below means checked by a
second, independent AI session.

Goal: for monic irreducible non-cyclotomic P in Z[x] of degree d with house R:  R^d >= theta^(3/2),
theta = the real root of x^3 = x + 1 (plastic number, smallest Pisot number; Smyth's minimum Mahler measure).
3/2 = degree / number of roots outside, for Boyd's cubic x^3 + x^2 - 1.

## Where to read (all under explore/)
- STATE.md (one level up): setting, owner's rules, full dated log.
- INTUITION.md: heuristics and lenses (trade-off form, electrostatics, dynamics, topology, geometry of numbers, advice).
- BOYD-WEDGE.md + BOYD-REFEREE.md: literature, wedge statement, cows, index lemma, fourth-moment inequality. REFEREED.
- BOYD-JK.md + BOYD-REFEREE-JK.md: signed Hermite-Biehler count, five-term family theorem. REFEREED.
- BOYD-RECIP.md + BOYD-REFEREE-RECIP.md: reciprocal side R1-R4. REFEREED (one conclusion, R6, overturned).
- BOYD-F.md (section 10 = handoff): Theorem F via integer series eps*P/P* and cyclotomic-resultant certificates. NOT refereed.
- BOYD-CONSTANTS.md: ledger of 105 constants (derived / identified / unexplained / arbitrary), tightness table. NOT refereed.
- BOYD-CURVE.md (handoff section inside): conjecture (C*) refuted, trade-off (T) tested. NOT refereed.
- BOYD-RECIP2.md: reciprocal capacity route, stopped after first save (paper idea only, unchecked).
- BOYD-SEARCH.md + ../search/: exhaustive search code, table.md, small_G.csv. NOT refereed.

## Results, by trust level
REFEREED (AI):
- Wedge = non-reciprocal units, no root on circle, 2 <= k < d/3 (k = roots inside). Non-units have R^d >= 2 trivially.
- Index lemma: first asymmetric index j of P vs P(0)P* satisfies j <= min(k, d-k). (May not be new: Dixon-Dubickas.)
- k = j + number of negative masses (signed Hermite-Biehler); integrality of the masses' moments.
- Five-term family (x^N - c)(x^(2k) - 1) - c' x^k: R^d >= theta^(3/2) for all N, k, signs; equality iff Boyd's family.
- Reciprocal: R^d >= M^(2/s) (s = share of roots off the circle); via Voutier, Boyd's bound for every Salem number and
  whenever very few roots are off the circle; Pritsker's method extends to roots on the circle (R3, R4).
- Theorem A extends from k >= d/3 to k >= 0.33287 d (given cited Dixon-Dubickas gap, second hand).
MACHINE-CHECKED, NOT REFEREED:
- Theorem F(2): non-reciprocal, exactly 2 roots inside, d >= 41  =>  R^d >= theta^(3/2). 48 rational certificates, Arb ball
  arithmetic + exact rational cell check. Re-run: cd explore/f_code && python3 fverify.py certs/k2_d41.json region 2 41 inf
  (fverify.py itself, ~110 lines, unaudited).
NUMERICAL ONLY:
- Exhaustive search (float pruning with margins, survivors factored and certified): minima table for d = 1..30 and 33
  (search/table.md); agrees with Rhin-Wu/Stankov Table 2 for every d <= 28; d = 29 minimum equals Stankov's conjectured
  value; d = 31: no unit with R^d <= 2.0001, so the minimum is exactly 2 from x^31 - 2 (answers Stankov's question "is there
  an odd prime with minimum 2?" with yes, IF the search is complete: needs a referee). d = 32 in progress (33 jobs pending),
  d = 34..42 queued, not started. Nothing at or below theta^(3/2) other than Boyd's family at d = 3m, through d = 33
  (d = 32 unfinished, d = 31 and 33 done).
- Theorem F for k = 3, 4, 5: appears to hold from d = 41, 56, ~80-100 (float LP, sampled Schur remainder).
- Trade-off (T): log M >= (1 - k/d)(3/2) log theta. No violation in any data (height-1 units d <= 14, more). Would imply Boyd.
- Wedge minimum in data: R^d = (house of x^5 - x^3 - x^2 + x + 1)^5 at d = 10, 20, 25 (about 1.775).
REFUTED / WITHDRAWN:
- Conjecture (C*) M - 1/M >= 1/(1 + M^(-r)): false (exact counterexamples at d = 13, 14, k = 2; both have R^d > 2.9).
- "Wedge minimum 1.75488": spurious ((x+1)^4 times Boyd's polynomial in x^4).
- phi-cow as a bound on the whole wedge: heuristic only.
- "Pritsker's method fails at s = 2/3": wrong (used the long needle length for every needle).
NOT RECOVERED:
- Owner's Theorems J and K (hedgehog route) and their constants; fedja's MathOverflow answer unreachable from the sandbox.
  Needed: the Lean file for J, SN-ATTEMPT.md, KAPPA-BOUND.md.
- He Qijun and shou (Nov 2026) preprints: not found by two independent searches.
- Boyd 1985, Rhin-Wu 2007 body, Dubickas 1997: second hand only.

## Resume, in priority order
1. Referee Theorem F(2) (BOYD-F.md section 10.1, fverify.py); finish Arb runs for k = 2, 22 <= d < 41 (section 10.6).
2. Search: cd search && ./run_chunk.sh 500 (repeat), then python3 table.py; python3 driver.py --status. Then referee the
   completeness argument (BOYD-SEARCH.md 2b-2c) and the d = 31 claim.
3. Make the Schur remainder rigorous for m = 3, 4, 5 -> prove Theorem F rows k = 3, 4, 5.
4. The missing lemma for a linear range k <= c*d: a joint bound on the Schur parameters of the outside Blaschke product
   (BOYD-F.md "What obstructs"); combine with pull-back scaling z -> z^n.
5. Attack (S1): k < d/3 => M >= M(x^7 - x + 1), by carrying the winding number through Smyth / Dixon-Dubickas.
6. Reciprocal: check the paper lemma in BOYD-RECIP2.md (cap(S1 n S2) <= cap(S1) cap(S2)) and its claimed bound numerically.
7. Referee the two (C*) counterexamples with exact root counts; check k = 1 against Dufresnoy-Pisot first hand.

## Owner's rules (keep)
- No bare decimals or unexplained rationals: derive, identify exactly, or list as unexplained.
- Every tool must be tested for tightness at Boyd's family before use.
- Exact arithmetic: factor first, count roots exactly.
- Honest labels; delegate to fresh agents; independent referee for every new claim.
