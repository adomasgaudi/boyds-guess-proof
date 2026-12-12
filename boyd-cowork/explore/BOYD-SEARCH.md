Status: see the "Progress" block just below (updated at every milestone). To continue: `/home/claude/boyd/search/run_chunk.sh 500` (repeat; each call runs pending jobs on 2 cores for <= 500 s and exits cleanly), then `python3 /home/claude/boyd/search/table.py` to certify finished runs and rebuild the table and small_G.csv. Progress at any time: `python3 /home/claude/boyd/search/driver.py --status`.

# BOYD-SEARCH: exhaustive computer check of Boyd's sharp Schinzel-Zassenhaus guess (workstream W1)

All of this is one AI session's work (12 Dec 2026), rebuilt from scratch; the earlier effort's code and notes were not available. Nothing here has been checked by a human.

## Progress

PROGRESS-BLOCK (rewritten by hand at each milestone; the authoritative state is `driver.py --status`)

## 1. What is computed

For a degree d and a bound B, the complete list of monic P in Z[x] of degree d with P(0) = +-1 and all roots in the disc |z| <= B^(1/d). From it: every irreducible non-cyclotomic unit polynomial of degree d with G = house^d <= B.

Why units are enough: G >= prod |alpha_i| = |P(0)|, so |P(0)| >= 2 gives G >= 2, with equality exactly when all roots have modulus 2^(1/d) (for example x^d - 2, which is irreducible by Eisenstein). So for every d the minimum of G is min(2, minimum over units), and Boyd's guess for degree d is a statement about units only. [proved, one line]

Three bounds B are used:
- B = 2.1: complete list of units with G <= 2.1 (gives the exact minimum and feeds small_G.csv).
- B = 2.0001: exact minimum only (the minimum is <= 2 because of x^d - 2).
- B = 1.5248 (just above theta^(3/2) = 1.5247025799...): only "is there anything at or below Boyd's wall". If the list is empty the guess holds at that degree and the minimum lies in (1.5248, 2], not computed.

## 2. Method, as four separate pieces

### 2a. Enumeration (szsearch.c)
Tree over power sums s_1, s_2, ..., s_d (s_k = sum alpha_i^k), equivalent to the coefficients through Newton's identities k a_k = -(s_k + a_1 s_(k-1) + ... + a_(k-1) s_1), which also force s_k mod k. At level d the two values with a_d = +-1 are tried.

### 2b. Pruning (all are necessary conditions for "all roots in |z| <= R", R = B^(1/d), P(0) = +-1)
- (T) Caratheodory-Toeplitz. Put beta_i = alpha_i / R, |beta_i| <= 1. The measure mu = sum_i (Poisson kernel of beta_i) on the unit circle is positive, with Fourier coefficients c_0 = d, c_k = s_k / R^k. So every Toeplitz matrix T_n = [c_|i-j|] is positive semidefinite. Given c_0..c_(k-1), the admissible c_k form an interval |c_k - m_k| <= E_(k-1) (Levinson recursion: E_k = E_(k-1)(1 - gamma_k^2)).
- (S) Szego floor (this seems to be new compared with the earlier effort; it is also what keeps the floating point well conditioned). E_k decreases to exp(mean of log density of mu) (Szego). The geometric mean is superadditive and the geometric mean of one Poisson kernel is 1 - |beta|^2, so E_k >= sum_i (1 - |beta_i|^2). With prod |beta_i| = |P(0)|/B = 1/B and each |beta_i| <= 1 the sum is >= 1 - 1/B^2 (minimum: one root carries the whole product). So any node with E_k < 1 - 1/B^2 is cut. [proved here, short; AI-only]
- (N) Integrality: s_k = -(a_1 s_(k-1) + ...) mod k; a_d = +-1.
- (X) x -> -x: P(x) -> (-1)^d P(-x) keeps monic, integer, units and all |roots|; it maps s_k -> (-1)^k s_k. Only sequences whose first nonzero odd power sum is positive are searched (sequences with all odd s_k = 0 are kept). [proved, trivial]. Reversal and x -> x^m are NOT used for pruning: reversal does not preserve the disc, and P(x^m) is simply found again at degree dm.
- Leaves: the linear recurrence gives s_(d+1), ..., s_(3d) exactly (128-bit integers) and (T), (S) are applied to them too. This is only a filter to shorten the output.

### 2c. Floating point with explicit margins (the only non-exact step)
Levinson runs in double precision. The completeness argument does not need the computed predictor vector a^ to be accurate; it treats a^ as an arbitrary test vector:
- For any real vector a^ = (1, a_1..a_k), write T_k a^ = (eta, rho_1..rho_k). Testing positivity of T_(k+1) on x = (a^,0) +- (0, reversed a^) gives x^T T x = 2(a^T T_k a^) +- 2 beta >= 0 with beta = c_(k+1) + L0 + sum_j a_(k+1-j) rho_j, where L0 = sum_(j=1..k) a_j c_(k+1-j). Hence the necessary condition |c_(k+1) + L0| <= eta + 2 rhomax |a^|_1, and E_k(true) <= a^T T_k a^ <= eta + rhomax |a^|_1.
- Under the update a^' = (a^,0) + g (0, reversed a^) (for any number g) the rows obey exact identities: eta' = eta + g L, rho'_i = rho_i + g rho_(k+1-i), rho'_(k+1) = L + g eta, where L = c_(k+1) + L0.
- So the program carries, per branch, eta^ (computed), eE >= |eta^ - eta|, rho >= max|rho_i|, and A1 >= |a^|_1; the only error sources are the local roundings of dot products, of the vector update, and of c_k = s_k R^(-k) (relative 2u), each bounded by a standard u * (number of terms) * (sum of absolute values) estimate. Every acceptance window is widened by eE + el + 2 rho A1 + 4u(d+1)A1^2, and the Szego cut is applied only when eta^ + that slack < floor.
- Guard: if the slack ever exceeds 1% of the Szego floor the program aborts with exit code 3 (never happened; the largest slack seen is recorded per run as `maxslack`, about 1e-8 at d = 28, against a floor of 0.57 to 0.77).
- R is taken as B^(1/d)(1 + 1e-12) (a slightly larger disc), windows in s are widened by a further 1e-9 relative.
Label: [floating point with margins; the bound derivation is first hand but not machine-checked]. A wrongly accepted candidate costs time only; a wrongly rejected one would need the stated bounds to fail.

### 2d. Exact steps
- In C: integer Newton arithmetic (64-bit for d <= 44 with a proved size bound, 128-bit build `szsearch_big` beyond); a leaf is discarded as "product of cyclotomic polynomials" only after exact integer division by Phi_n leaves degree 0.
- certify.py (PARI through cypari2): every remaining survivor is factored over Z (exact); x and cyclotomic factors are dropped (exact, `poliscyclo`); for every other irreducible factor the roots are computed to 60 digits and house, G, the numbers of roots inside/on/outside the unit circle (tolerance 1e-40; non-reciprocal irreducibles have none on the circle, which is asserted), reciprocity (exact), P(0) and the first index j with a_j != P(0) a_(deg-j) are recorded. Label: [exact factoring; roots numerical at 60 digits, not interval arithmetic]. The gaps between distinct values of G in the tables are > 1e-6, so 60 digits is far more than is needed to order them, but it is not a formal interval proof.

### 2e. Bookkeeping (driver.py, run_chunk.sh)
- A run = (d, B, units). State = result files `search/runs/d<d>_B<B>_u1/*.res`, each written to a temp file and renamed. Job = a prefix (s_1..s_L); `root.res` is the empty prefix. A job gets a time limit (45 s); when it runs out, the sub-branches (values of s_(L+1)) that finished are recorded as `SUB s DONE` with their survivors, the others as `SUB s PENDING`, and those become child jobs. A run is complete when the walk from the root finds no pending job; then `survivors.txt` and `summary.json` are written.
- `queue.txt` lists the runs in order; `run_chunk.sh <seconds>` works through it and exits at the deadline (unfinished jobs leave no file and are simply rerun).
- Killing anything at any time is safe.

## 3. Validation
1. Brute force (validate.py + brute.c, an independent enumerator using only |s_k| <= d R^k and integrality, no Toeplitz, no symmetry; roots by numpy, PARI near the boundary): for d = 1..8 and B = 2.1 and 1.5248 the set of unit polynomials with all roots in the disc equals the szsearch set closed under x -> -x. All 16 comparisons equal (e.g. d = 8, B = 2.1: 264 polynomials).
2. Literature: the minima for d = 1..28 agree with the Rhin-Wu table as reproduced in Stankov, arXiv 1806.06424, Table 2 (values m(d) to 8 decimals, compared as m(d)^d; the table was read through a fetch summary, so [second hand] on the literature side). See the column "vs Stankov" in the table.
3. Known facts: minima at d = 3, 6, ..., 27 are theta^(3/2) = 1.524702579929..., from x^(3k) + x^(2k) - 1 up to x -> -x.
4. Cross-degree consistency: every non-cyclotomic factor of degree e < d met among the survivors of a degree-d run, with G below the degree-e run's bound, is present in the degree-e list (table.py prints the count; 0 missing so far).

## 4. Results

RESULTS-BLOCK

## 5. Answers to the specific questions

ANSWERS-BLOCK

## 6. Files
- `search/szsearch.c` (search), `search/driver.py`, `search/run_chunk.sh`, `search/queue.txt` (bookkeeping), `search/certify.py` (exact post-processing), `search/table.py` (table, csv, cross-checks), `search/validate.py`, `search/brute.c` (validation), `search/wedge.py` (wedge statistics from the csv).
- `search/small_G.csv`: every irreducible non-cyclotomic unit polynomial of degree d with G <= B for the largest completed B at that degree: d, G, k_inside, k_on, k_outside, P0, reciprocal, j_first_asym, B_of_run, coefficients (leading first). One representative per pair {P(x), +-P(-x)}.
- `search/table.md`: the table of minima.
- `search/runs/`: raw result files, `survivors.txt`, `summary.json`, `certified.json` per run.
