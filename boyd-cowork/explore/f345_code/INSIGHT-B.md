Status: DONE (insight fork B, 12 Dec 2026, about 80 minutes; AI-only, unrefereed). Topic: the arithmetic side, i.e. the certificate LP, its dual, why it saturates, what it really proves, and which arithmetic input could beat its loss. Then a mistakes analysis with rules. Nothing here changes a PROOF OK line. Complements INSIGHT-A.md (the analytic side); A's points are not repeated.

Labels: [P] derived here on paper; [N] float computation (script named); [H] heuristic or conjecture; [C?] literature recalled from memory, not checked.
Scripts (all float, new): fB_dual.py, fB_k1.py, fB_active.py, fB_decay.py, fB_shape.py, fB_fake.py.

## 1. The LP dual: certificates are Smyth auxiliary functions, the dual is a swept root measure [P + N]

Primal (flp.design): minimise L0[(1 - k s) a + s (k w0 + w1 x0)] + lam x0 over c_q >= 0, a >= 0, lam, w0 >= 0, w1 <= 0, subject to (C0) on |z| = 1, (C1) on |z| = R1, (C2) on |z| = r2.

Dual [P, standard LP duality]: maximise int t1 dmu1 over positive measures mu0, nu0 on |z| = 1, mu1 on |z| = R1, mu2 on |z| = r2, with
- |mu1| = x0, |mu0| + |mu1| <= L0 (1 - k s), |nu0| + |mu2| <= L0 s k, Lam |mu2| >= L0 s x0;
- for every key q: int log|Phi_q| d(mu0 + nu0 + mu1 + mu2) >= 0.

Reading. This is exactly the root configuration of P after two steps:
- each root is swept (balayage) onto the boundary circles of its annulus: outer roots onto |z| = 1 and |z| = e^tau, inner roots onto |z| = 1 and |z| = r2, in proportion to harmonic measure;
- each root gets mass tau = L/d.
The masses are then the dual constraints, and the cyclotomic constraints are log|Res(P, Phi_q)| >= 0. These survive sweeping because log|Phi_q| is subharmonic. So the certificate LP is Smyth's auxiliary-function method, and its dual is the Serre-type measure problem: "fake root distributions" that pass every test the certificate uses.

Strong duality checked [N, fB_dual.py]: at (n = k = 4, d = 41, sig = -1, x0 = top) the dual on 800 points per circle gives 0.86880, against the primal 0.86922. At x0 = top the dual puts mu0 = 0: all outer mass sits on the outer circle.

## 2. Why the key set saturates, and which q are active [P sketch + N]

Fourier form [P]. log|Phi_q(e^{i th})| = -sum_{N>=1} c_q(N) cos(N th)/N, with c_q(N) the Ramanujan sum. On |z| = R > 1 the constraint gains phi(q) log R times the mass. So for the dual measure:

  (key q)   sum_N c_q(N) F(N)/N <= phi(q) x0 log R1 + ...,   where F(N) are the swept Fourier coefficients.

So a certificate is W = -sum_N A(N) cos(N th)/N with A = sum_q w_q c_q, w_q >= 0. In the basis W = sum_e v_e log|z^e - 1|, the condition is: for every q, the sum of v_e over the multiples e of q is >= 0. This is the "truncated Moebius / sieve" positivity of BOYD-F 10.3(d)(ii), made exact.

Saturation [N, fB_shape.py, n = k = 2, d = 41]. Evaluate the slack of the optimal dual measure at q outside the key set. For large q it equals phi(q) x0 log R1 almost exactly: 0.385 at q = 97, 0.605 at q = 151, 1.09 at q = 301, 1.66 at q = 401, against about 0.0041 q predicted.

Reason. A Galois orbit of q-th roots of unity is equidistributed. So for large q the orbit-averaged potential of any fixed measure tends to its circle average, which is 0 beyond the q = 1 term. Only the outer-radius slack phi(q) x0 log R1 is left, and it grows with q. Keys with phi(q) above about c d are automatically slack.

- At d = 41 the active q stop at 84 (n = 2) or 120 (n = 4). This is why q <= 80, 160 and 300 give the same optimum (BOYD-F345 sec. 6 item 1).
- At d = 100..400 the active q reach the key cap (about d) [N, fB_decay.py]. There, more keys could still help a little.
- Which q are active [N, fB_active.py]: q and 2q with q odd get equal weights (the problem is invariant under z -> -z when n is even), and the weights decay roughly like 1/phi(q). This mostly explains the "unexplained" active set 3, 4, 5, ..., 84 of BOYD-F 10.4. The heaviest key is the one whose roots sit on the peaks of t1: q = 2n for sig = -1, q = 1, 2 for sig = +1.

Deeper reason why the cyclotomic method stalls [H]. Infinitely many cyclotomic tests carry only finitely many independent pieces of information at each degree. Their Galois orbits are equidistributed, so they cannot see where a measure sits at scales finer than about 1/q with q <= c d.

## 3. What the LP really proves: an Erdos-Turan theorem for the house-roots [N]

At x = top all d - k outer roots lie on |z| = house, so O_n = 2 sinh(n tau) sum_j cos(n theta_j). The certificate is therefore a bound on the normalised Weyl sum

  w(n, d) = B_n d / (2 n L0 (d - k)).

fB_decay.py, n = k = 2:

| d | B_2 | w | sqrt(log d / d) | w / sqrt(log d / d) |
|---|---|---|---|---|
| 41 | 0.2919 | 0.182 | 0.301 | 0.604 |
| 100 | 0.2067 | 0.125 | 0.215 | 0.582 |
| 200 | 0.1621 | 0.097 | 0.163 | 0.596 |
| 400 | 0.1271 | 0.076 | 0.122 | 0.618 |

The ratio is constant: w is about 0.6 sqrt(log d / d). That is exactly the Erdos-Turan / energy (quantitative Bilu) rate, with a constant about 2.3 times better than sqrt(n) sqrt(log d / d), which a discriminant/energy argument alone gives [H].

Consequences:
- (a) The cyclotomic certificate is the DUAL form of LOCAL's resultant-energy method (BOYD-N2, BOYD-F-EFFECTIVE). Both are quantitative equidistribution of the house-roots at rate sqrt(log d / d). That is why both bodies stall at small d, and why LOCAL's constants put its borders at thousands [H, consistent with every number in MERGED.md 3.1-3.2].
- (b) The "0.12 loss" of A is not a fixed LP constant. At the top it decays like sqrt(log d / d). The k = 2 worst ratio 0.99158 at d -> infinity comes from x slightly below the top, where the ideal bound (2nL/pi) sin(pi x/L) is larger.
- (c) By pull-back (w(n, d) ~ w(1, d/n)), frequency k at degree c k costs what frequency 1 costs at degree c. The top-frequency term alone allows a linear range. This agrees with A's 9k floor.

## 4. The extremal fake measure is atomic [N, fB_shape.py]

At (n = k = 2, d = 41) the optimal dual outer measure mu1 is a sum of about 19 point masses:
- they sit at angles that avoid the roots of unity of small order;
- their density reaches 59 times the uniform density;
- each carries 0.3 to 3.8 "root masses" tau.
So the worst case the LP cannot exclude is "the 39 outer roots grouped into about 19 coincident clusters, between the low-order roots of unity".

A real P cannot do this:
- its roots each have mass exactly tau;
- they are distinct;
- |disc P| >= 1.

A first local search over genuine discrete configurations (fB_fake.py: 19 conjugate pairs plus one real root on |z| = house, an inside pair, the same Res(P, Phi_q) >= 0 constraints for q <= 60) found at most sig O_2 = 0.12 to 0.19, against the LP's 0.29. log|disc| at those configurations was 31 to 70, so the discriminant was not binding. SLSQP from random starts is weak, so this is evidence only: "the relaxation from equal-mass distinct roots to swept measures may cost a third or more of B_n at d = 41" [N, weak].

## 5. Which arithmetic input could beat the loss [H, ranked by promise / cost]

1. **The discriminant / self-resultants, as an energy term in the certificate.** |disc P| >= 1, Res(P, P*) != 0 (LOCAL), and Res(P(z), P(omega z)) for roots of unity omega are quadratic in the root measure. In the dual they forbid exactly the atomic clusters of section 4.
   - The joint program (cyclotomic linear constraints plus one convex energy constraint) is convex (an SOCP in Fourier variables).
   - Its certificate side is "W plus lambda times an Erdos-Turan energy inequality".
   - This is the natural MERGE of LOCAL's and Cowork's methods.
   - Cheapest decisive test: maximise sig O_n over swept measures under the LP constraints plus the energy constraint (diagonal term about d tau^2 log tau), at (n = k = 4, d = 41). If the value falls from 0.869 towards 0.78, k = 4 reaches d0 = 41. NOT DONE.
2. **Second-order integrality, i.e. Smyth's S2 dichotomy applied to the binding row m = k.**
   - f = eps P/P* has integer coefficients beyond c_m. LOCAL's Theorem S2 already disposes of b = c_(2m) outside {-1, 0, 1, 2} (M >= 1.748) when c_i = 0 for m < i < 2m.
   - Boyd's family has c_(m+1) = ... = c_(2m-1) = 0 and b = 0, hence S_(2m) = -S_m^2/m exactly.
   - In the surviving cases, c_in is a degree-m Blaschke product when m = k, so I_(2m) is DETERMINED by (x, I_1, ..., I_(m-1), sign). Then O_(2m) = (integer) - I_(2m) must also pass a frequency-2m certificate.
   - That is one more linear test with the same machinery (schur_poly to order 2m, certificates at n = 2m), plus a finite case tree: some c_i != 0 with m < i < 2m, or b in {-1, 0, 1, 2}.
   - Unknown gain. Cheap to test in floats.
3. **Non-cyclotomic keys.** The "Serre barrier" [N, fB_dual.py mode pot3]: any certificate with arbitrary integer-polynomial keys has value at least the dual value over measures with nonpositive potential on the three circles (Frostman-Maria maximum principle). That barrier is 0.510 at (4, 4, 41), and g_1 < 0.91 at every d >= 3 for k = 1 (fB_k1.py).
   - So duality does NOT forbid a large gain from better integer keys.
   - But small-height keys give 0.6% (nc_lp.py), because the needed keys would have roots densely near the circle at the cluster scale. Low priority.
   - If a general claim is wanted [C?]: by A. Smith's theorem (2021, real intervals) and its complex analogues (Orloski-Sardari, recalled, not checked), all-integer-key auxiliary functions are exactly dual to limits of conjugate root distributions. So in the d -> infinity limit this route is sharp, and finite-d integrality has to come from items 1 and 2.
4. **Rigidity at the top (structural, untested).** At x = top all outer roots lie on one circle, so P_out(e^tau z) is self-inversive: a_(n-j) is proportional to e^(tau(n-2j)) a_j with e^(tau d) = G. Near the top this gives Diophantine constraints on the coefficients. Worth checking only if 1 and 2 fail.

Bottom line for planning: the remainder is not the bottleneck and the key set is exhausted. The next gain has to come from information that is quadratic in the roots (energy, item 1) or of higher order in f (item 2).

## 6. Mistakes in this session's numerics, and how it could have gone faster [from the transcript]

| What happened | Cost | Faster way / rule |
|---|---|---|
| Sampled, then rigorous B&B in the I-chart, singular at the feasibility boundary; three versions (schur_rig, rig2, rig3) | about 2 h | The symbolic run at the start already showed I_n polynomial in the gammas and affine in gamma_n. Choose the chart where everything is polynomial before writing a prover. |
| Monotone-face shortcut kept pruning on the face; every check before 11:13 invalid, re-run | about 1 h plus confusion | A rigour shortcut needs a written lemma and an independent read BEFORE use. Fork 8 showed random tests do not catch logic bugs. Cache keys must include a code hash. |
| d0 <= 41 for k = 4, 5 pursued before the zero-remainder budget 2 sinh x0 + B_k/k at d = 41 was computed (it is > 1) | many probes | Rule 1: before any certificate campaign, compute the three-term budget at the target from ONE LP (1 minute). If it fails with zero remainder, the target needs a new input, not more runs. |
| Larger cyclotomic key sets tried (80, 160, 300) | 15 min | Write the LP dual first (section 1). Large-q keys are provably slack; the experiment was predictable. |
| 60 to 80 certificates designed per stage, some verified in full in Arb, pruned later | hours of Arb | Rule 2: float-probe with 'all' -> keep active certificates only (prune) -> verify those -> final check. Never verify unpruned sets. |
| Ratio LP (Theorem R) run before the tightness test at Boyd's family (1.647 loss found afterwards) | 15 min | The owner's rule, test tightness first, saves exactly this. |
| sympy series + solve for the polynomials timed out (600 s); the direct series recursion took seconds | 10 min | Prefer exact recursions over series()/solve(). |
| "2 CPU days" quoted for the 28..36 search; the source table says about 130 CPU hours | credibility | Quote cost numbers from the source file, never from memory. |
| Machine-wide taskkill; multiprocessing Pool from background jobs (DuplicateHandle errors) | lost runs | Kill by own PID only; on Windows use nproc 1 or a proper __main__ guard in workers. |
| Many single-degree probes without first predicting the border | probes | Pull-back plus the Weyl-sum law of section 3 predicts the borders roughly (top frequency: degree d at frequency k costs like d/k at frequency 1). Probe at the predicted border plus or minus 2 only. |

General rules for the other agents:
1. Budget first: three-term budget at the target (2 sinh x0, B_k/k from one LP, crude remainder); go only if the sum is < 1 with margin.
2. Dual first: for any LP or certificate family, write the dual and look at the extremal measure. Ask which property of REAL polynomials it violates (here: equal masses, distinct roots, |disc| >= 1, higher integer coefficients). That property is the next input.
3. Tightness test at Boyd's family before building any tool.
4. Rigour hygiene: paper lemma, then independent read, then code; cache keys include code hashes; log lines before a fix are void; final lines re-run once at the end.
5. Pipeline order: probe ('all') -> prune -> verify -> final check, at the predicted border first.
6. Costs from sources; own PIDs only; one process per fork unless told otherwise.
