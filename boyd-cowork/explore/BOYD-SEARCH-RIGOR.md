Status: DONE for degrees 1 to 27; degree 28 STOPPED at about 23% on the owner's instruction (12 Dec 2026, one AI session, AI-only, not checked by a human). The exhaustive search at Boyd's radius is rigorous for every degree 1 <= d <= 27 (the task asked for 14..21; 22..27 were added later, section 9): every pruning decision is an exact integer inequality, no floating-point decision anywhere. Result: the monic integer polynomials of degree d with all roots in |z| <= theta^(3/(2d)) are exactly the products of cyclotomic polynomials and, when 3 | d, the two family members x^d + x^(2d/3) - 1 and x^d - x^(2d/3) + 1. The floating-point search of explore/BOYD-VERIFY.md lost nothing: identical survivor sets for all 27 degrees.

# BOYD-SEARCH-RIGOR: rigorous exhaustive search, degrees 1 to 21

Everything here is AI-only work. Labels: [exact] = integer or rational arithmetic only; [balls] = Arb ball arithmetic (python-flint 0.9.0), certified; [N] = numerical, not part of the proof.

Constants, named structurally: theta = the real root of x^3 = x + 1; Q = x^3 + x^2 - 1 (roots: 1/theta, and a pair of modulus theta^(1/2)); R_d = theta^(3/(2d)), Boyd's radius in degree d; theta^(3/2) = sqrt(theta + 1).

## 1. Statement proved by the computation

For every d with 1 <= d <= 21:

(a) Every monic P in Z[x] of degree d with all roots in the closed disc |z| <= R_d is in the survivor list `rigor_code/runs/boyd-<d>.jsonl` (up to P(x) -> (-1)^d P(-x); the list holds the representative with a_1 >= 0).
(b) After exact classification of the list: P is in the disc if and only if P is a product of cyclotomic polynomials, or d = 3k and P = x^(3k) + x^(2k) - 1 = Q(x^k) or P = x^(3k) - x^(2k) + 1 = -Q(-x^k).
(c) Hence every non-cyclotomic algebraic integer of degree d <= 21 has house^d >= theta^(3/2), with equality only for the roots of +-Q(+-x^(d/3)).

(c) follows from (b): if alpha is non-cyclotomic of degree d with house^d <= theta^(3/2), its minimal polynomial has all roots in |z| <= R_d, so it is on the list, in the disc and irreducible; by (b) it is a family member.

## 2. Why the old search was not rigorous, and what replaces it

The old search (explore/boyd-verify-search.js) runs Levinson's recursion in doubles on T + 10^(-4) I and prunes on the computed numbers, with margins. The new search (`rigor_code/rigor_search.js`) uses the same tree but decides differently:

- rho = p / 2^30 is a dyadic rational with rho <= 1/R_d. [exact: start-up check, (2^30/p)^(2d) - 1 =: y satisfies y >= 1 and y^3 - y - 1 >= 0, in BigInt.] So roots in |z| <= R_d give |rho z_i| <= 1. Searching the slightly larger disc 1/rho can only add survivors. (p + 2 fails the check, so 1/rho exceeds R_d by less than 2^(-28) relative.)
- Power sums s_k are exact integers (Newton; overflow is checked).
- Lemma. If all |rho z_i| <= 1, then c_k = s_k rho^k are the Fourier coefficients of a positive measure on the circle (sum of Poisson kernels), so each Toeplitz matrix T_m = [c_|i-j|] is positive semidefinite. For ANY real U = (U_0, ..., U_(m-1)), with x = (U, 0) and y = (0, reversed U): x'Tx = y'Ty = Q_U := sum U_i U_j c_|i-j|, and x'Ty = U_0^2 c_m + REST_U, where REST_U = sum over (i,j) != (0,0) of U_i U_j c_|m-i-j| does not contain c_m. Cauchy-Schwarz for a PSD form gives
  Q_U >= 0 and |U_0^2 s_m rho^m + REST_U| <= Q_U. (*)
- The program takes U with integer entries (|U_j| <= 2^22, so the autocorrelation and convolution sums are exact in doubles, all below 2^53), multiplies (*) by 2^(30 m), and evaluates both sides in BigInt. A value of a_m is discarded only if it violates (*). A node with Q_U < 0 is discarded (never happened: numNegQ = 0).
- Floating point is used only to GUESS U (the Levinson predictor of the regularised matrix, rounded to integers). A bad guess weakens the pruning; it cannot make it wrong. With the exact predictor (*) is the Levinson interval, so nothing is lost in sharpness: the node counts are within 0.2% of the float search.
- Other reductions [exact]: a_1 >= 0 by the symmetry P(x) -> (-1)^d P(-x); a_d = +-1 because 0 < |a_d| = prod |z_i| <= theta^(3/2) < 2; at the leaves the same test (*) for s_(d+1), ..., s_(3d).

## 3. Runs (Boyd radius) [exact search; classification exact + balls]

Windows 11, Node 26.12.1, one process per degree, at most 3 at a time. "found" = survivors of the search; "in disc" = survivors whose factors are all cyclotomic or a degree-d family member; "other" = distinct non-cyclotomic factors certified outside the disc.

| d | nodes | found | in disc | family members found (a_1 >= 0) | other factors | search s |
|---|---|---|---|---|---|---|
| 1 | 1 | 2 | 2 | 0 | 0 | 0.0 |
| 2 | 4 | 4 | 4 | 0 | 0 | 0.0 |
| 3 | 15 | 7 | 7 | 1 | 0 | 0.0 |
| 4 | 56 | 15 | 15 | 0 | 0 | 0.0 |
| 5 | 178 | 22 | 22 | 0 | 0 | 0.0 |
| 6 | 529 | 49 | 49 | 2 | 0 | 0.0 |
| 7 | 1,420 | 68 | 68 | 0 | 0 | 0.0 |
| 8 | 3,531 | 132 | 132 | 0 | 0 | 0.1 |
| 9 | 8,418 | 190 | 190 | 2 | 0 | 0.1 |
| 10 | 18,948 | 337 | 337 | 0 | 0 | 0.3 |
| 11 | 40,977 | 475 | 475 | 0 | 0 | 0.4 |
| 12 | 85,338 | 813 | 813 | 2 | 0 | 0.7 |
| 13 | 172,027 | 1,127 | 1,125 | 0 | 2 | 2.0 |
| 14 | 337,767 | 1,842 | 1,842 | 0 | 0 | 3.0 |
| 15 | 647,733 | 2,525 | 2,525 | 2 | 0 | 5.5 |
| 16 | 1,214,592 | 4,007 | 4,005 | 0 | 2 | 11.4 |
| 17 | 2,234,759 | 5,420 | 5,420 | 0 | 0 | 19.7 |
| 18 | 4,042,040 | 8,374 | 8,374 | 2 | 0 | 38.4 |
| 19 | 7,201,922 | 11,215 | 11,213 | 0 | 2 | 53.2 |
| 20 | 12,669,582 | 16,942 | 16,942 | 0 | 0 | 104.4 |
| 21 | 22,015,975 | 22,479 | 22,479 | 2 | 0 | 183.6 |

Run time: 14 <= d <= 21 took 419 CPU seconds in total (about 4 minutes of wall time on 3 cores); d <= 13 took 4 s; classification of all 21 lists about 2 minutes. In every run numFallback = 0 and numNegQ = 0.

The "other" factors at d = 13, 16, 19 are the two family members of degree d - 1 (times x +- 1). Their house is theta^(3/(2(d-1))) > R_d; they pass the search because the leaf test stops at s_(3d), which is not enough to exclude them. [balls] certify 8, 10 and 12 of their roots outside |z| <= R_d, so they are correctly classified "not in the disc". Their house^(d-1) equals theta^(3/2): they are equality cases in their own degree, not counterexamples.

(d = 1: the search skips the a_1 >= 0 reduction at the last level, so it lists both x + 1 and x - 1.)

## 4. Classification of the survivors (`rigor_code/rigor_certify.py`)

Each survivor is factored over Z [exact, FLINT]. Each factor is: cyclotomic [exact test]; or a family member of degree exactly d [exact coefficient comparison], which has all roots of modulus theta^(-3/d) or exactly R_d, so it is in the closed disc, on its edge; or "other", and then a root ball with |z|^(2d) > theta + 1 is demanded [balls, 200 bits]. No factor was left undecided.

Two-way check that does not use the search: the script generates all products of cyclotomic polynomials of degree d, plus the family members of degree d, with a_1 >= 0. For every d from 2 to 21 this set EQUALS the set of in-disc survivors (1,842 at d = 14 up to 22,479 at d = 21). So the search missed none of the polynomials that are known to be in the disc, and found nothing else.

## 5. Validation

1. d <= 13, referee's rigorous re-search (explore/BOYD-REFEREE.md item 3): in-disc counts 7, 15, 22, 49, 68, 132, 190, 337, 475, 813, 1125 for d = 3..13. Reproduced exactly.
2. Float search (explore/boyd-verify-runs/v3/boyd-<d>.jsonl.gz): survivor sets are IDENTICAL to the rigorous ones for all d = 1..21. So the float pruning lost nothing in this range (and kept nothing extra).
3. Minima table (Rhin-Wu 2007 via Stankov's Table 2, as listed in boyd-cowork/explore/BOYD-REFEREE.md sec. 6). Separate rigorous runs in the disc house^d <= G, with G = table value rounded up to 6 decimals (`runs/min-<d>.*`; same program, rho^d <= 1/G checked in BigInt). The minimum of house^d over irreducible non-cyclotomic polynomials of degree d [exact search + balls]:

| d | G searched | minimum found (ball, 10 digits) | table | polynomials with house^d <= G (a_1 >= 0) |
|---|---|---|---|---|
| 4 | 1.963554 | 1.9635530390 | 1.963553 | 3 |
| 5 | 1.775324 | 1.7753233670 | 1.775323 | 2 |
| 7 | 1.861709 | 1.8617083866 | 1.861708 | 1: x^7 + x^6 + x^3 - x - 1 |
| 8 | 1.791731 | 1.7917296995 | 1.791730 | 1 |
| 10 | 1.775324 | 1.7753233670 | 1.775323 | 2 |
| 11 | 1.842423 | 1.8424220959 | 1.842422 | 1 |
| 13 | 1.974368 | 1.9743675056 | 1.974367 | 2 |
| 14 | 1.861709 | 1.8617083866 | 1.861708 | 2 |
| 16 | 1.791731 | 1.7917296995 | 1.791730 | 2 |
| 17 | 1.925799 | 1.9257982952 | 1.925798 | 1 |
| 19 | 1.972891 | 1.9728901900 | 1.972890 | 1 |
| 20 | 1.775324 | 1.7753233670 | 1.775323 | 2 |

   For 3 | d <= 21 the minimum is theta^(3/2) = 1.524703 by section 1. All 21 table values agree. The minima runs cost 505 CPU seconds (d = 19: 26.3 million nodes, d = 20: 26.7 million). Every other irreducible survivor is certified above G; none undecided. The table is cited second hand (Rhin-Wu's paper was not read).
4. Resume and split: d = 16 run in twelve 1-second chunks, and d = 15 split over 3 workers, give byte-identical sorted lists. The state file stores n, W, w, KX, DELTA, p, G and refuses to resume a different run (the defect the referee found in the old driver).
5. `rigor_code/lemma_test.py` [N]: inequality (*) on 20,000 random root sets in the closed disc with random U: smallest (Q - |Delta|)/|Q| = -1.8e-15 (rounding; equality cases on the circle are included).

## 6. Does this close the "exactly 2 roots inside, non-reciprocal" line?

Yes, for every degree, under these qualifications:
- d >= 22: Theorem F(2), confirmed by the referee (BOYD-REFEREE-F.md sec. 6.2). AI-only.
- d <= 21: this file. AI-only. The search has no hypothesis on reciprocity or on the number of roots inside, so it covers the class. Qualification 2 of BOYD-REFEREE-F.md sec. 6.2 ("float pruning; rigorous only for n <= 13") and the dependence on the float search or on Rhin-Wu in qualification 3 are removed.
- Equality: for d <= 21 the only equality cases overall are the family members; with exactly 2 roots inside that is x^6 + x^4 - 1 and x^6 - x^4 + 1 (d = 6).

## 7. What a human checker should look at

- The lemma in section 2 (ten lines; it is the whole mathematical content of the pruning).
- `rigor_search.js`, function `sRange` (the BigInt evaluation of (*)) and `checkRho`; about 60 lines carry the proof. The float part (`levUpdate`) cannot affect correctness.
- Trust base: V8 BigInt and exact double arithmetic on integers below 2^53; FLINT factorisation and cyclotomic test; Arb root isolation. Not formalised.
- Not done: no second implementation of the exact test in another language; degrees 28 to 40 are still float-only (see section 9 for 22..27 and for the cost of the rest).

## 8. Files (all new, in `boyd-cowork/explore/rigor_code/`)

- `rigor_search.js`: the search. `node rigor_search.js <d> runs/boyd-<d>.jsonl [maxSeconds] [W] [w] [KX] [DELTA] [G=num/den]`.
- `rigor_certify.py`: classification. `python rigor_certify.py boyd <d>` or `min <d> <num/den>` (math-venv Python with python-flint).
- `lemma_test.py`: numerical test of the lemma.
- `runs/`: survivor lists (`*.jsonl`, coefficients high to low), state files, `*.cert.json`, logs.

No existing file was edited.

## 9. Extension to degrees 22 to 27 (added later the same day; degree 28 not finished)

Same program, same statement (a)-(c) of section 1, now for 22 <= d <= 27. Each degree was split over 3 workers by a hash of (a_1, a_2, a_3) (`rigor_code/run_chunk.sh`, chunks under 10 minutes with checkpoints; files `runs/boyd-<d>.w0|w1|w2.jsonl`). `rigor_certify.py` requires all three workers done and their lists disjoint.

| d | nodes | found | in disc | family members found (a_1 >= 0) | other factors | search CPU s |
|---|---|---|---|---|---|---|
| 22 | 37,853,998 | 33,295 | 33,293 | 0 | 2 | 359 |
| 23 | 64,435,242 | 43,789 | 43,789 | 0 | 0 | 588 |
| 24 | 108,727,504 | 63,804 | 63,804 | 2 | 0 | 1,031 |
| 25 | 181,951,780 | 83,263 | 83,261 | 0 | 2 | 1,596 |
| 26 | 302,232,380 | 119,495 | 119,487 | 0 | 2 | 1,594 |
| 27 | 498,514,186 | 154,819 | 154,819 | 2 | 0 | 2,538 |

- Total 7,706 CPU seconds, about 50 minutes of wall time on 3 cores. numFallback = 0 and numNegQ = 0 in every worker.
- Classification [exact + balls], about 40 s: no factor undecided. The "other" factors are family members of lower degree (degree 21 at d = 22, degree 24 at d = 25 and 26), certified outside the disc; they are equality cases in their own degree.
- Two-way check: the in-disc survivors EQUAL the independently generated cyclotomic products plus degree-d family members, for each d = 22..27.
- The survivor sets are IDENTICAL to the float search's (explore/boyd-verify-runs/v3) for each d = 22..27.
- So statement (c) holds rigorously (AI-only) for every degree d <= 27. Degrees 22..27 are also covered by F(2) for the 2-roots-inside class; here they are covered for all non-cyclotomic algebraic integers.

Degree 28: stopped on the owner's instruction after 943 CPU seconds, 190,894,080 nodes, about 23% of the roughly 818 million expected (the float search's count). The three checkpoints are consistent (line counts equal leafPass) and resumable: `bash rigor_code/run_chunk.sh 550 28`, repeated until it prints ALL DONE, then `python rigor_code/rigor_certify.py boyd 28`. Nothing is claimed for d = 28.

Projected cost of the rest (measured speed: about 5 microseconds per node on this machine; node counts from the float search, explore/BOYD-VERIFY.md sec. 3):
- d = 28: about 3,100 more CPU seconds (about 17 minutes on 3 cores).
- d = 29..32: about 1.9, 3.0, 4.8, 7.7 CPU hours.
- d = 33..36: about 12, 20, 31, 49 CPU hours.
- d = 37..40: about 3.4, 4.6, 7.8, 12 CPU days. The whole range 28..40 is about 33 CPU days, far above a 35-hour budget on 3 cores; within that budget (105 CPU hours) the range reaches about d = 35.
