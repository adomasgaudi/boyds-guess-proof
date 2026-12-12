Status: W10 FINISHED (12 Dec 2026, one AI session, AI-ONLY, unrefereed, no human has read this). Boyd's guess is NOT proved unconditionally. Main claim: a CONDITIONAL proof of Boyd's bound for EVERY reciprocal P (all s, all d), with margin 0.8 per cent, resting on (i) Pritsker's method with arc cuts (R4, twice AI-refereed, never human-checked), (ii) Haliste's 1989 theorem on arcs (cited second hand), (iii) Lemma S (proved here). RECIP2's lemma is TRUE (proof found). The open reciprocal range would be EMPTY if (i)-(iii) hold; without Haliste it is 0.99203 < s < 1.

Labels: [P] proved here by this one AI session, unrefereed / [P-ref] proved elsewhere and re-read here / [N] numerical, floating point / [C1] cited, statement read first hand through a fetch tool / [C2] cited second hand / [H] heuristic.
Code: `explore/recip3_code/` (Python, `%USERPROFILE%\.claude\math-venv`; uses LOCAL's `explore/boyd-recip-tw.py` and Cowork's `recip2_code/comb.py` read-only). No existing file was edited.

Notation (Cowork's): P monic irreducible reciprocal in Z[x], degree d, not cyclotomic; c = d log(house); s = share of roots off the unit circle; theta = real root of x^3 = x + 1; B0 = (3/2) log theta (0.421799).

---------------------------------------------------------------------------------------------------

## 0. Results at a glance

| # | Statement | Label |
|---|---|---|
| T1 | Referee of "Boyd for s <= 0.748" (LOCAL `explore/BOYD-CONJ-H.md`, Theorem J_G, Cor. 3.1, Thm 3.2): proof re-read line by line, no error found; certificate recomputed independently in floating point (slack 0.0084 against LOCAL's rigorous 0.00735). Stands, given the chart lemma (C) and Dimitrov's reduction (D). The Lean file covers Theorem J only, NOT J_G. | [P-ref] + [N] |
| T2 | **Lemma S**: for compact K1, K2 in the plane, cap(K1 u K2) cap(K1 n K2) <= cap(K1) cap(K2). RECIP2's lemma (cap(S1 n S2) <= cap(S1) cap(S2) when S1 u S2 = unit circle) is the special case K1 u K2 = circle. **Verdict: TRUE, proof in sec. 2.** No counterexample in 600 + 400 random arc unions; equality only in degenerate cases. | [P] + [N] |
| T3 | Both cut systems on LOCAL's adversarial configurations (`explore/boyd-recip-out/exp2-*.log`): where the SHORT system fails at the Boyd radius (n log t_w up to +0.061), the LONG system has n log t_w between -0.93 and -1.96. So no configuration there beats the two-system criterion. Two independent solvers agree to 1e-4. | [N] |
| T4a | RECIP2's bound c >= pi/(3 s + sqrt(20 s (2 - s))) is a correct consequence of R4 + Lemma S (derivation rebuilt and checked, sec. 4). It gives Boyd for s <= s_R2 = 0.99203, the root of 3 s + sqrt(20 s (2 - s)) = 2 pi/(3 log theta). | [P] given R4 |
| T4b | **Theorem T (new).** Replace the product bound by Haliste's theorem. For s < 1: cos((pi - 3 s c)/4) >= exp(-(5/8) s (2 - s) c^2) or c >= pi/(3 s). For s = 1: cos((pi - 3 c)/2) >= exp(-(5/4) c^2) or c >= pi/3. Hence c >= c_H(s) > B0 for every s: inf over s < 1 is 0.42521 (limit s -> 1), and at s = 1 the bound is 0.52498 (Pritsker: (1/2) log(1 + sqrt 2), 0.44069). **Boyd's bound for every reciprocal P, given R4 and Haliste.** | [P] given R4 [P-ref, AI only] and Haliste [C2] |
| T4c | Mahler-measure form of Theorem T (sec. 4.4); checked on 31,919 reciprocal polynomials of degree <= 18: no violation, smallest slack 0.40. | [P] given the same + [N] |
| T4d | Tightness: the criterion "both cut systems have 2 cap J(E) >= 1" cannot prove more than c >= log(phi) (0.48121, phi the golden ratio) near s = 1, first-order heuristic; one explicit comb at d = 26 has threshold 0.50034. So the truth of the criterion lies in [0.42521, 0.4812] as s -> 1 and Theorem T uses at least 88 per cent of it. | [H] + [N] |

**What must be checked by a human before anyone believes T4b** (in order of risk): (1) R4, i.e. that Pritsker's Lemma 8 and Robinson's theorem apply to cut sets that contain arcs of the unit circle; (2) Haliste's theorem, statement and proof (Arkiv for Mat. 27 (1989) 97-104), which I know only through Dubinin-Karp arXiv 0905.3283 Lemma 4; (3) Lemma S and the bookkeeping of sec. 4 (counts of needles and gaps; margin is only 0.8 per cent, so one miscounted needle would matter).

---------------------------------------------------------------------------------------------------

## 1. Task 1: referee of the step "Boyd for s <= 0.748"

The brief points to `explore/SN-ATTEMPT.md`; the step actually lives in `explore/BOYD-CONJ-H.md` sec. 2-3 (LOCAL's kappa = s/2; 0.748 = 2 x 0.374).

Theorem J_G (any analytic G with G(0) = 0; capacity-1 chart F with arc maxima h_k): (1/n) sum_k M_G(h_k) >= -2 pi Re G(1), M_G(h) = integral_0^h osc_t Im G(s e^(it)) ds/s. Checked:
- Mean value: Re G(F) is harmonic in the disc, F(0) = 1. OK (G is a polynomial in the certificate, so analyticity on |zeta| <= max h is automatic).
- On an arc, arg F is affine of slope n: from F = prod (1 - w conj z_j)^(q_j), sum q_j = 2n, each factor contributes slope q_j/2. OK.
- Layer cake: d/ds Re G(s e^(it)) = (1/s) d/dt Im G(s e^(it)) (Cauchy-Riemann in polar form) and Fubini. OK.
- Superlevel sets are intervals because (log H)'' = -sum q_j/(4 sin^2((u - x_j)/2)) < 0 on each arc. OK. The inner integral over an interval of any length is >= -osc by periodicity. OK.
- Corollary 3.1: monotonicity of M_G in h, condition (ii) for monotonicity in kappa, spike counts (k, k, 2(n - 2k)) with maxima (x, sqrt x, 1). OK. Not re-derived by me: the spike structure (S) (KAPPA-BOUND sec. 1), the chart lemma (C), Dimitrov's reduction (D).
- Arb script `explore/boyd-conjh-arb.py`: the error terms are right (second-order grid bound K2 dt^2/8 at an interior extremum; variation in s bounded by V_i; outward rounding). I found no flaw in about 120 lines.
- Independent recomputation [N] (`recip3_code/t1_jg_recheck.py`, Gauss-Legendre in s, 32768 t-points): M_G(1) = 1.953665, M_G(h2) = 4.434710, M_G(x_c) = 9.710147, Re G(1) = -1.000000000, C(0.374) = 6.274824 < 2 pi, slack 0.00836 (LOCAL's rigorous upper bounds give 0.00735); (ii) = 6.330. This G would certify up to kappa = 0.37532 in floating point. J_G itself held on 40 random charts (min slack 1.22).

Verdict: **correct as far as one AI referee can tell.** Remaining dependencies: (C), (D), FLINT/Arb. 0.374, 5.40432, 2.3248 are certificate parameters, not structural constants (5.40432 is chosen just above theta^6 = 5.404314).
Correction to the brief: "Lean in `lean/THEOREM-J-LEG.md`" covers Theorem J (which gives s <= 0.7036 through Theorem K), not Theorem J_G.

---------------------------------------------------------------------------------------------------

## 2. Task 2: the RECIP2 lemma. TRUE.

**Lemma S [P].** Let K1, K2 be compact sets in the plane (finite unions of arcs, segments and discs are enough here). Then
cap(K1 u K2) cap(K1 n K2) <= cap(K1) cap(K2).

Proof. Write K0 = K1 n K2; if cap(K0) = 0 there is nothing to prove. V(K) = -log cap(K), g_K = Green function of the outer domain Omega_K with pole at infinity, omega_K = harmonic measure of Omega_K seen from infinity.
1. For K containing K0, g_K0 - g_K is bounded and harmonic in Omega_K (the poles cancel), equals g_K0 on the boundary, and equals V(K0) - V(K) at infinity. So f(K) := V(K0) - V(K) = integral of g_K0 d omega_K >= 0.
2. Put K = K1 u K2. Every boundary point of Omega_K lies in K1 or K2, and if it lies in K_i it is a boundary point of Omega_(K_i) (because Omega_K is inside Omega_(K_i)). Split the boundary into A1 (points in K1) and A2 (the rest, in K2).
3. Carleman's principle: Omega_K is inside Omega_(K1), so omega_K <= omega_(K1) as measures on A1 (the difference of the two harmonic measures of a subset of A1 is harmonic in Omega_K and >= 0 on its boundary). Same for A2.
4. g_K0 >= 0, so f(K1 u K2) = integral over A1 + integral over A2 <= f(K1) + f(K2). This is V(K0) - V(K1 u K2) <= 2 V(K0) - V(K1) - V(K2). QED.

Corollaries used below.
- **RECIP2's key lemma**: S1, S2 closed in the unit circle T with S1 u S2 = T: cap(S1 n S2) <= cap(S1) cap(S2) (cap T = 1). A direct proof of this case: V(S) = mean of g_S over T, the gaps of S1 and of S2 are disjoint, and g_(S1 n S2) >= g_(S_i).
- Product bound: a closed S in T with gaps of angles g_j has cap(S) <= prod cos(g_j/4) (one arc of angle a has capacity sin(a/4)).
- Needles: cap(closed disc u needles) <= prod cosh^2(L_k/2), where needle k is a radial segment from 1 to e^(L_k) (take K_m = disc u first m needles; intersections are the disc, capacity 1; one needle has capacity (1 + e^L)^2/(4 e^L)).

Numerical tests [N] (`recip3_code/t2_lemma.py`; solver validated to 1e-16 against sin(a/4) and sin(n b/4)^(1/n)):
- exact family, two opposite equal gaps g: cap = sqrt(cos(g/2)) <= cos^2(g/4) for all g (AM-GM), ratio <= 1;
- 600 random pairs of arc unions (general Lemma S): max ratio 1.000000; the 44 pairs covering the circle: 0.99998;
- 400 random complementary gap families (RECIP2's case): max ratio 0.999999.

Literature: I did not find Lemma S in this multiplicative form. A web search returned Renggli (1960) for the ADDITIVE inequality C(A u B) + C(A n B) <= C(A) + C(B) and a 1992 abstract of Pyrih disputing strong subadditivity of logarithmic capacity [C2, neither read]. Lemma S is a different statement (it is trivial for disjoint sets) and the proof above does not use either.

---------------------------------------------------------------------------------------------------

## 3. Task 3: both cut systems on LOCAL's adversarial configurations

A = n log t_w(E) at the Boyd radius; A >= 0 for BOTH systems would be needed to defeat the two-system criterion. `recip3_code/t3_two_systems.py` (LOCAL's Nystrom solver, N = 24, 48, 64) and `t3b_crosscheck.py` (Cowork's comb solver, m = 16, 32).

| configuration (from `exp2-*.log`) | s | A short (two solvers) | A long (two solvers) |
|---|---|---|---|
| n=20, u=2 | 0.80 | -0.00559 / -0.00559 | -1.05676 / -1.05649 |
| n=20, u=4 | 0.80 | **+0.06092** / +0.06092 | -1.95742 / -1.95741 |
| n=30, u=2 | 0.933 | -0.03001 / -0.03000 | -2.29011 / -2.29006 |
| n=30, u=6 | 0.80 | **+0.03068** / +0.03068 | -0.92813 / -0.92813 |
| n=40, u=12 | 0.70 | -0.01071 / -0.01071 | -1.07389 / -1.07388 |
| n=40, u=2 | 0.90 | -0.01222 / -0.01219 | -1.74999 / -1.74901 |
| n=40, u=4 | 0.90 | -0.28311 / -0.28312 | -0.84314 / -0.84314 |
| n=40, u=8 | 0.80 | **+0.03955** / +0.03955 | -1.73957 / -1.73957 |

- LOCAL's three genuine failures of the one-system criterion are confirmed (the N = 16 values +0.098, +0.295 in the logs were artefacts, as LOCAL said).
- In every case the complementary system excludes the configuration by a wide margin. This is what Theorem T predicts and it resolves conflict 3.5 of `MERGED.md`: LOCAL and Cowork were both right.
- Not done: an adversarial search on min(A short, A long). The comb solver takes 5-15 s per evaluation on this shared machine, so hill-climbs did not finish; see sec. 5.

---------------------------------------------------------------------------------------------------

## 4. Task 4: the derivation, refereed and sharpened

### 4.1 Set-up (R4, rebuilt) [P-ref]
- Cut set E: radial slits [a^2, 1/conj(a)^2], [a^4, 1/conj(a)^4] for off-circle roots; arcs of the unit circle joining the circle points a^2, a^4 in consecutive pairs. There are two complementary arc systems. E is invariant under z -> 1/z and under conjugation, its complement G is connected and contains 0 and infinity, each component holds an even number of branch points.
- R4 (Cowork R4 = LOCAL Prop. 2.2): for each system, gamma := log(2 cap J(E)) = 2 log t_w(E) >= 0, J(z) = (z + 1/z)/2. Inputs: Robinson's theorem, Pritsker's Lemmas 4, 5, 8, Dimitrov's Prop. 2. First-hand check this session [C1, partial]: Robinson's theorem as quoted by Pritsker has NO shape hypothesis on E (any domain G containing 0 and infinity; a Laurent polynomial h with extreme coefficients of modulus >= 1 and |h| < 1 on E); Lemma 5 is for any compact E without interior, connected complement, 0 in G. Lemma 8 was not read first hand by me (LOCAL read it: uses only the z -> 1/z symmetry).
- u(z) = g(J(z)) is harmonic outside the unit disc minus the outer halves of the slits ("needles"), u = 0 on needles and on the cut arcs (Dirichlet), normal derivative 0 on the other arcs (Neumann, by the symmetry z -> 1/conj z), u = log|z| - gamma + o(1).
- Needles: sd/2 off-circle pairs give sd/2 needles of logarithmic height <= 2c/d and sd/2 of height <= 4c/d. Switch points: at most 2(1 - s)d.

### 4.2 The exact identity [P-ref, N]
Map the outside of K_D = (closed disc u needles) conformally onto the outside of the unit disc. gamma_D := log cap(K_D). Needles and Dirichlet arcs go to a closed set S_i of the unit circle (i = 1, 2 for the two systems), Neumann arcs to its gaps. Because 2 g_S - log|zeta| solves the mixed problem (g_S(z) - g_S(1/conj z) = log|z|),

gamma_i = gamma_D + 2 log cap(S_i).

Checked numerically: Cowork's comb solver (built on this identity) agrees with LOCAL's direct solver to 1e-4 on all 16 values of sec. 3.

Bookkeeping. a_i = total measure (fraction of the circle) of the gaps of S_i, J_i = number of gaps, omega_N = harmonic measure of the needles from infinity. Then a_1 + a_2 + omega_N = 1 (the Dirichlet arcs of one system are the Neumann arcs of the other) and J_1 + J_2 <= 2(1 - s)d + sd = (2 - s)d (each Neumann interval, plus one more gap for each needle standing in it; a needle stands in a Neumann interval of exactly one system).

### 4.3 The four inequalities
Write X(w) = -2 log cos(pi w/2) and gd(x) = 2 arctan(tanh(x/2)).
- (a) product bound [P, Lemma S]: 2 log cap(S_i) <= -sum over gaps X(omega_j).
- (a') Haliste [C2]: a union of n closed arcs of total length l on the unit circle has capacity <= sin(l/4)^(1/n). So 2 log cap(S_i) <= -X(a_i)/J_i. (Stated as Lemma 4 of Dubinin-Karp, arXiv 0905.3283, attributed to K. Haliste, Arkiv for Mat. 27 (1989) 97-104, "proved using dissymmetrization". My own test: 3000 random gap families, J <= 6, max ratio 1.000000, attained at J = 1.)
- (b) [P, Lemma S]: gamma_D <= sum_k 2 log cosh(L_k/2) <= sum_k L_k^2/4 <= (5/2) s c^2/d. (5/2 = (1/2)(2^2 + 4^2)/4.)
- (c) [P, Carleman + one-needle formula]: omega_N <= sum_k (2/pi) gd(L_k/2) <= sum_k L_k/pi <= 3 s c/pi. (3 = (2 + 4)/2. One needle: cos(pi omega/2) = 1/cosh(L/2), checked through the Joukowski map.)
All of (a), (a'), (b), (c) and the final inequality were tested on 250 random combs (`t5_chain.py`): no violation beyond 2e-16; (a) and (a') are attained with equality for one gap.

### 4.4 Consequences
**RECIP2's bound [P given R4].** gamma_1, gamma_2 >= 0 and (a), Jensen for the convex X with X(w) >= (pi w/2)^2: 0 <= 2 gamma_D - pi^2 (1 - omega_N)^2/(4 (2 - s) d), i.e. 20 s (2 - s) c^2 >= (pi - 3 s c)^2, i.e. c >= pi/(3 s + sqrt(20 s (2 - s))). Exact for every d (no asymptotics). At s = 1 there is one system only: c >= pi/(3 + sqrt 10). RECIP2 as written is confirmed.

**Theorem T [P given R4 and Haliste].**
- From gamma_i >= 0 and (a'): cos(pi a_i/2) >= exp(-J_i gamma_D/2), i.e. a_i <= (2/pi) arccos(exp(-J_i gamma_D/2)).
- t -> arccos(e^(-t)) is concave and increasing (derivative 1/sqrt(e^(2t) - 1)), so the sum over i = 1, 2 is largest for J_1 = J_2 = (2 - s)d/2: 1 - omega_N <= (4/pi) arccos(exp(-(2 - s) d gamma_D/4)).
- With (b), (c): **if 3 s c < pi then cos((pi - 3 s c)/4) >= exp(-(5/8) s (2 - s) c^2)** (s < 1).
- s = 1 (no arcs, one system, J <= d): **cos((pi - 3c)/2) >= exp(-(5/4) c^2)** if 3c < pi.
- Mahler form (no use of the house): with l_j = log|a_j| over the roots outside the circle, L running over all 2 l_j and 4 l_j, Gam = sum 2 log cosh(L/2), W = sum (2/pi) gd(L/2): W >= 1 or cos(pi (1 - W)/4) >= exp(-(2 - s) d Gam/4) (s < 1); W >= 1 or cos(pi (1 - W)/2) >= exp(-d Gam/2) (s = 1). (If P_2 is a perfect square, apply it to a^2; c and s are unchanged.)

Values (`t4_bound.py`); c_H(s) is the root in c of the displayed equation, c_R2(s) = pi/(3 s + sqrt(20 s (2 - s))):

| s | 0.2 | 0.4 | 0.6 | 0.748 | 0.9 | 0.99 | 0.999 | -> 1 | = 1 |
|---|---|---|---|---|---|---|---|---|---|
| c_R2 | 0.9569 | 0.6576 | 0.5326 | 0.4780 | 0.4394 | 0.4222 | 0.4206 | 0.4204 | 0.5098 |
| c_H | 0.9859 | 0.6726 | 0.5422 | 0.4853 | 0.4450 | 0.4270 | 0.4254 | 0.4252 | 0.5250 |

- c_H is decreasing in s on (0, 1) (4000-point grid). Its infimum is the limit at s -> 1: **0.42521 = root of cos((pi - 3c)/4) = exp(-(5/8) c^2)**, which is 1.0081 x B0.
- Direct check at the Boyd radius, s -> 1: cos((pi - 3 B0)/4) = 0.891999 < exp(-(5/8) B0^2) = 0.894763, so c = B0 is excluded strictly.
- s = 1: c >= **0.52498 = root of cos((pi - 3c)/2) = exp(-(5/4) c^2)**; if true this improves Pritsker's (1/2) log(1 + sqrt 2) for reciprocal integers with no conjugate on the circle. The gain comes from the alpha^2 slits being half as long as the alpha^4 slits, which Pritsker's symmetrisation step (all slits extended to house^4) throws away. Sanity: with ALL needles given height 4c/d the same chain gives only sin(2c) >= exp(-2c^2), c >= 0.405, below Pritsker's sharp 0.4407 for that model, as it must be.
- The jump of the bound between s -> 1 and s = 1 is real: with even two circle roots the adversary has two systems to balance.

**Corollary [P given R4 and Haliste; AI-only]. Every reciprocal non-cyclotomic P has d log(house) >= 0.42521 > (3/2) log theta. Boyd's bound holds on the whole reciprocal side, with strict inequality.**

Falsification test on real polynomials [N] (`t6_realpolys.py`): Mahler form on all irreducible non-cyclotomic palindromes not in x^2 with height <= 3 (d = 4, 6), <= 2 (d = 8, 10), <= 1 (d = 12..18); 31,919 candidates. No violation. Smallest slack (log cos + exponent) 0.4038, at x^12 - x^11 + x^10 - x^8 + x^7 - x^6 + x^5 - x^4 + x^2 - x + 1 (s = 1/3, c = 1.2313). Lehmer's polynomial: 0.4280. Real polynomials are far from the extremal combs, so this tests consistency, not sharpness.

### 4.5 What Theorem T does not use
The arithmetic link (the a^4 needle stands at twice the angle of the a^2 needle), Theorem J/J_G, any hedgehog conjecture. A combination with Theorem J was not needed and not attempted.

---------------------------------------------------------------------------------------------------

## 5. Tightness of every tool (tested before trusting it)

| tool | where it is sharp | loss in the worst case that matters |
|---|---|---|
| Lemma S for gaps (a) | one gap | adjacent gaps separated by a short arc: the gaps interact; Haliste captures this for equal gaps |
| Haliste (a') | equal, equally spaced arcs | unequal gaps (then (a) can be better; one may take the smaller of the two) |
| (b) gamma_D <= sum L^2/4 | one short needle | uniform comb: exact value (2/n) log cosh(nL/2); at the Boyd radius with alternating heights 0.4204/d against the bound 0.4447/d (5.5 per cent) |
| (c) omega_N <= sum L/pi | one short needle | uniform comb of height 4c/d at c = 0.4407: 0.500 against 0.561 |
| whole chain, model "all needles 4c/d, s = 1" | | proves 0.405 where the truth is 0.4407 (8 per cent) |
| J_G (LOCAL) | | ceiling kappa about 0.376 (LOCAL sec. 4); not improved here |

Ceiling of the two-system criterion near s = 1 [H]. For d -> infinity a comb with Dirichlet needles behaves to first order like a Dirichlet boundary with a local offset of order 1/d, so gamma_1 + gamma_2 is the average over the circle of (local all-Dirichlet constant + local Neumann constant). For a region where equal needles of height L stand with n per circle this sum is (2/n) log(sinh(nL)/2). Put the tall needles evenly on 2/3 of the circle and the short ones on 1/3 (both regions then have nL = 3sc), and let each system be Dirichlet on half of each region: gamma_1 = gamma_2 >= 0 as soon as sinh(3c) >= 2, i.e. c >= asinh(2)/3 = log(phi) = 0.48121, phi the golden ratio. So R4 alone cannot prove more than log(phi) as s -> 1. (Cowork's R6 number arccosh(3/2)/2 is the same number, 2 log(phi)/2... both equal log(phi); coincidence of the models not analysed.)
Numerical point [N] (`t7_tightness.py`): that design at d = 26, u = 2 (s = 0.923) has threshold c* = 0.50034 (finite-d end effects), above c_H(0.923) = 0.4403 as the theorem requires. Hill-climbs to lower it, and the analogous search at s = 1 (`t7b_tight_s1.py`), did not finish on the shared machine; they are ready to run (about 10 s per evaluation; a vectorised comb solver would fix this).

At s = 1 exactly [N] (`t7b_tight_s1.py`, log `recip3_code/t7b_d16.log`, d = 16): the alternating equally spaced comb has threshold c* = 0.57080 and the segregated 2/3-1/3 comb 0.58540 (first-order value (2/3) asinh(1) = 0.58758; the script's printed label for it is wrong). Both are above c_H1 = 0.52498, as the theorem requires, so at s = 1 the truth of the criterion lies in [0.52498, 0.57080].

So near s = 1: B0 = 0.4218 < Theorem T 0.4252 <= truth of the criterion <= 0.4812. The margin over Boyd is thin (0.8 per cent) but it is a margin in an exact inequality, valid for every d.

---------------------------------------------------------------------------------------------------

## 6. New open range and dependency list

| claim | open reciprocal range | rests on |
|---|---|---|
| LOCAL, Theorem K | 0.7036 < s < 1 | J (Lean), (C), (D); K unrefereed |
| LOCAL, J_G (refereed here) | 0.748 < s < 1 | J_G, Arb certificate, (C), (D) |
| RECIP2 (refereed here) | **0.99203 < s < 1** (so u >= 2 forces d >= 252) | R4, Lemma S |
| Theorem T (new) | **empty** | R4, Lemma S, Haliste's theorem |

In all rows: d >= 41 and at least one root on the circle (s = 1 is Pritsker's theorem; degrees <= 40 by computation), all AI-only.

Constants, each explained: B0 = (3/2) log theta; 3 = half the sum of the needle multipliers 2 and 4; 5/8, 5/4, 5/2, 20 all come from (2^2 + 4^2)/4 = 5; s_R2 = 0.99203, c_H limit 0.42521 and c_H1 = 0.52498 are roots of the displayed equations; log(phi) = 0.48121; 0.374, 5.40432, 2.3248 are LOCAL's certificate parameters. **No unexplained constant.**

## 7. Dead ends and things not done
1. Sharpening (b) by subtracting the needles standing on Dirichlet arcs: Lemma S only gives terms of the wrong sign (a factor 1/cap of the arcs).
2. A relation gamma_D <= sum X(omega_k) between capacity and needle harmonic measures: false (uniform comb, by convexity).
3. Adversarial search on min over the two systems: solver too slow here; not done.
4. Haliste's paper, Pritsker's Lemma 8, Solynin, Dubinin: not read first hand.
5. No Lean, no interval arithmetic for Theorem T (it needs none beyond evaluating two elementary functions at B0; the inequality 0.891999 < 0.894763 has margin 2.8e-3).

## 8. Best next steps
1. Human (or independent AI) referee of R4 with arcs: Pritsker's Lemma 8 for E containing circle arcs, and the single-valuedness and integrality of sqrt(P_2 P_4) on G when slits cross arcs.
2. Read Haliste 1989 first hand; confirm "n closed arcs, total length l, cap <= sin(l/4)^(1/n)" with no extra hypothesis.
3. Independent re-derivation of the counts in 4.2 (needles sd, gaps (2 - s)d) on one explicit polynomial with circle roots, by computing S_1, S_2 numerically.
4. If 1-3 pass: Theorem T at s = 1 (0.52498 against Pritsker's 0.44069) is a publishable-size claim on its own and should be checked against Pritsker's paper for a reason it could be impossible.

## 9. Sources
- Dubinin, Karp, "Two-sided bounds for the logarithmic capacity of multiple intervals", arXiv 0905.3283: Lemma 4 (Haliste), Lemma 2 (Beurling) [C1 through a fetch tool, statement only].
- Pritsker, arXiv 2101.06710: Theorem 3 (Robinson), Lemmas 4-7, Theorem 1 [C1 through a fetch tool, first two thirds of the text]; Lemma 8 [C2].
- Project files read: `boyd-cowork/MERGED.md`, `explore/BOYD-RECIPROCAL.md`, `explore/BOYD-CONJ-H.md`, `explore/boyd-conjh-arb.py`, `explore/boyd-recip-exp1.py`, `-exp2.py`, `-tw.py`, `boyd-cowork/explore/BOYD-RECIP.md`, `BOYD-RECIP2.md`, `recip2_code/*`. Not read: `BOYD-REFEREE-RECIP.md` in full, `KAPPA-BOUND.md`, `SN-ATTEMPT.md`.
