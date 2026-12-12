Status: Fork 10 report (12 Dec 2026, AI-only, one AI session, unrefereed). Task 3 of BOYD-F345.md (joint bound on the Schur parameters of the outside product). PROVED [P]: the limit joint bound "2 sinh x * Q_m(c_out) <= 2 sinh L for every m" (Lemma U), which settles the limit question without Conjecture J. NUMERICAL [N]: the sharp Conjecture J (joint sup = m = 1 value) holds on every test, m <= 6. NOT obtained: any finite-d version; reasons and dead ends in section 3.

Labels: [P] proved on paper by this AI session, unrefereed; [N] floating point only. Code: f10_joint_num.py (float). Notation of BOYD-F345.md: c_out = e^(-x) exp(-sum O_n z^n/n), Schur parameters gamma_0 = e^(-x), gamma_1, ...; Q_m := prod_{j=1}^{m-1} (1 - gamma_j^2) (1 + |gamma_m|). By (S0) of BOYD-F345.md, sup over the inside product of |S_m|/m equals 2 sinh(x) Q_m(c_out).

## 1. Lemma U (limit form of the joint bound) [P]

Statement. Let c be analytic in the unit disc with real Taylor coefficients, c(0) = e^(-x), and e^(-L) <= |c| <= 1 (equivalently c = e^(-H) with 0 <= Re H <= L, H(0) = x). Then for every m >= 1
  2 sinh(x) prod_{j=1}^{m-1} (1 - gamma_j^2) (1 + |gamma_m|) <= 2 sinh L = e^L - e^(-L).

Proof. c has no zeros and is not a finite Blaschke product, so |gamma_j| < 1 for all j. Let b be the real Schur function with parameters gamma_0, ..., gamma_(m-1) of c and gamma_m(b) = -sign(gamma_m(c)) (either sign if gamma_m(c) = 0); b is a Blaschke product of degree m. By the Schur parametrisation (BOYD-F345.md 2.2), b and c have equal Taylor coefficients below z^m and
  [z^m] b - [z^m] c = (gamma_m(b) - gamma_m(c)) prod_{j=0}^{m-1} (1 - gamma_j^2),
of modulus (1 + |gamma_m(c)|) prod_{j<m} (1 - gamma_j^2). So u := b/c = 1 + beta z^m + ..., |beta| = prod_{j=0}^{m-1}(1 - gamma_j^2)(1 + |gamma_m|)/e^(-x) = 2 sinh(x) Q_m. u is analytic in the disc (c has no zeros) and |u| <= 1/e^(-L) = e^L. U(w) := (1/m) sum_{omega^m = 1} u(omega z), w = z^m, is analytic in |w| < 1, |U| <= e^L, U(0) = 1, U'(0) = beta. Schwarz-Pick for maps of the unit disc into the disc of radius M = e^L: |U'(0)| <= (M^2 - |U(0)|^2)/M = 2 sinh L. QED

Consequences.
- In the equidistribution limit of BOYD-F.md 10.3(a) (d -> infinity, outside roots filling the circle, 0 <= nu <= L dtheta/2pi), every m is covered at once: |S_m|/m <= 2 sinh L_B = theta^(3/2) - theta^(-3/2) (0.86884) < 1. So the "linear range" holds in the limit with no remainder term and no m-dependence. This replaces the [N] claim of BOYD-F.md 10.3(a) for m <= 6 by a proof for all m (in the limit model only).
- Equality case: x = L forces c constant (interior minimum of |c|), all gamma_j = 0, and the bound 2 sinh L is attained. For x < L it is not sharp (section 2).
- Tightness at Boyd's family (owner's rule): in the limit the m = 1 extremal is the bathtub density; the pull-back to frequency m gives Boyd's family x^(3m) + x^(2m) - 1 in the limit; there 2 sinh x Q_m = V1(x) (below), which equals 2 sinh L only at x = L. Lemma U loses V1-vs-2 sinh L, e.g. 0.8606 vs 0.8688 at x = 0.9 L.

## 2. Conjecture J (sharp joint value) [N]

Conjecture J. Under the hypotheses of Lemma U, 2 sinh(x) Q_m <= V1(x) := 2 sinh x + (2L/pi) sin(pi x/L), the m = 1 value (bathtub), for every m; equality for the pull-back of the m = 1 extremal.

Evidence (f10_joint_num.py: SLSQP over symmetric densities on N cells, starts = bathtubs of every frequency j <= m and both signs plus random perturbations; Psi_m evaluated with the exact float Schur interval):

| m | x/L | N | best found | V1 | difference |
|---|---|---|---|---|---|
| 1 | 0.9 | 96 | 0.860575 | 0.860586 | -1.1e-5 (grid) |
| 3 | 0.9 | 48 / 96 | 0.860264 / 0.860523 | 0.860586 | -3.2e-4 / -6.3e-5 (shrinks with the grid) |
| 4 | 0.9 | 48 | 0.860111 | 0.860586 | -4.8e-4 |
| 5 | 0.9 | 48 | 0.860175 | 0.860586 | -4.1e-4 |
| 6 | 0.9 | 48 | 0.859952 | 0.860586 | -6.3e-4 |
| 6 | 0.7 | 48 | 0.812416 | 0.816379 | -4.0e-3 |
| 4 | 0.5 | 48 | 0.693459 | 0.693459 | 0 (grid aligned with the pull-back) |

The maximiser is always the pull-back bathtub (m arcs). No start exceeded V1. The gaps are grid effects (they shrink from N = 48 to N = 96). Local optimisation only: weak evidence. Not needed for Boyd in the limit, because Lemma U already gives < 1.

Attempted proofs of J (dead ends): (i) Lemma U's argument with a better target domain: u = b e^H with b in the disc and e^H in the annulus 1 <= |w| <= e^L; the product set is the full disc of radius e^L, so no gain. (ii) log u is not analytic (b has m zeros), so half-plane (Carathéodory) bounds on log u are unavailable; with them one would get 2L, which is false for the problem (the inside product has zeros), so this route is wrong, not just hard. (iii) Subordination of c to the covering map of the annulus controls the coefficients of c, but Q_m is not monotone in the coefficients; no inequality found.

## 3. Finite d: can a joint bound replace box + remainder? [P for the facts, N for the numbers]

What Lemma U needs is |c_out| >= e^(-L) on the whole disc. At finite d this fails: c_out is a Blaschke product with d - k zeros 1/conj(a_j) at depth t_j <= L/d below the circle, so u = c_in/c_out = eps P/P* has poles there and |u| = 1 on |z| = 1.
- Restricting to |z| <= rho < e^(-L/d) gives Theorem R of BOYD-F345.md 7.3: |S_m|/m <= rho^(-m) 2 sinh(Lam_rho). Lemma U is its limit. The loss rho^(-m) forces -log rho <~ 0.14/m, i.e. the potential of the outside roots must be controlled at depth about 0.14/m below the circle with error below about 0.06. Ideal (equidistributed) roots allow this once d >~ 3m (the Boyd ratio); cyclotomic certificates do not (BOYD-F345.md 7.4: loss 0.46 - 0.42 = 0.04 already needs depth >= 0.5, i.e. m* < 1, at d = 400). Dead end as long as the only arithmetic input is Res(P, Phi_q) != 0.
- Using |u| = 1 on the circle instead: average U over m-th roots is <= 1 on |w| = 1 with poles at (1/conj a_j)^m; dividing by the Blaschke product of the poles gives |S_m|/m <= 2 sinh(m x) + |O_m|. Worse than the box method (it is the crude Schwarz-Pick bound at x replaced by m x). Dead end.
- So, for fixed k, a finite-d joint bound would have to control the outside root measure at angular/radial scale about 1/k uniformly in d. That is an equidistribution-at-scale statement for conjugates; nothing in either body provides it. Assessment: it cannot replace the box + exact remainder step for fixed k = 3, 4, 5 at d near 41; the box + remainder step is already within 1 to 2 % of the certificate bound itself (BOYD-F345.md section 6), so even a perfect joint bound on the remainder would not move d0(4), d0(5) much. Where a joint bound would matter is k growing with d (the wedge), and there the missing input is arithmetic, not analytic.

## 4. What to keep

- Lemma U [P]: limit linear range for all m, two-line proof, sharp at x = L. Worth refereeing; it supersedes BOYD-F.md 10.3(a)'s numerical claim and the "conjectured" form of BOYD-F345.md 7.2 (whose limit bound |S_m|/m <= 2 sinh L is the same lemma in the u-formulation).
- Conjecture J [N]: true on all tests m <= 6; not needed for Boyd in the limit.
- Finite d: blocked by the lack of root-distribution control at scale 1/k; dead ends listed above.
