STATUS: DONE (~45 min, AI-only, float, unrefereed). OPUC gives NO new bound. Pure analytic OPUC (Verblunsky/CMV/model-space coupling) = cluster box: zero-remainder margin 1.54 at (4,41), 1.57 at (5,60), 1.13-1.71 as d->inf -> DEAD END. The para-orthogonal / Clark family P - lambda P* gives exact Jensen constraints, tight on Boyd's family (N <= 8), but on their own they bound only M, not the house: margin 1.35 / 1.38 / 1.5 -> dead end unless coupled with the annulus (rank 1, untested). The lambda = 1 case (cyclotomic W, one root per arc) is ALREADY in the repo (BOYD-WEDGE R1-R4).

Tags: [S] standard literature; [C] claim made here (proved on paper here unless marked float); [A] analogy only. Margin = the zero-remainder top-row value g = 2 sinh x + B_k/k (maximised over x); g >= 1 means the idea cannot certify even with a perfect remainder.

## Ranked table

| # | Idea | Precise inequality | g at (4,41) | g at (5,60) | g as d -> inf | Status | Next step |
|---|---|---|---|---|---|---|---|
| 1 | Clark / para-orthogonal family at roots of unity: Jensen for eps P - lambda P*, lambda in mu_N^* | (J_N) sum over lambda of mean_t log\|u(e^it) - lambda\| >= log Phi_N(1) - phi(N) x, where u = eps P/P* and x = log M(P). Equivalently int log\|Phi_N\| d rho >= log Phi_N(1) - phi(N) x, with rho = u_*(dt/2pi) | 1.35 alone | 1.38 alone | 1.50 (k fixed); 1.46 (k = d/38); 1.0 (k = d/3) | valid [C, float: 107 random units, only quadrature-size slack -4e-4]; TIGHT on x^(3k)+x^(2k)-1 for N = 1..8, k = 1, 2, 3; slack 1.04 at N = 12 | Couple to the house: rho^(-n) = 1 + sum of residues of (c_out/c_in)^n/z at the k inside roots (a k-pole formula), with c_out values controlled by the annulus. Then run the LP (rho, x) under J_N, N <= 30, plus that coupling at (4,41). Gain unknown. |
| 2 | Para-orthogonal at lambda = 1: eps P - P* = z^m W, W cyclotomic when m = k, signed harmonic mass exactly 1 per arc | already proved in repo (BOYD-WEDGE R2, f7_KSEARCH, WEDGE-SCHUR I7) | - | - | - | NOT NEW. WEDGE-SCHUR: a Farey-type cyclotomic W alone does not give the needed 14% | none from OPUC |
| 3 | Verblunsky / Toeplitz / CMV / model-space (K_B, de Branges) coupling of c_in, c_out | best possible: \|O_k\| <= box = 2 sum_j sinh(k tau_j), so g = 2 sinh x + box/k | 1.541 (LP: 0.997) | 1.566 (LP: 0.993) | 1.134 (k = d/3), 1.210 (0.289 d), 1.666 (d/38), 1.713 (k fixed) | DEAD END | - |
| 4 | Pontryagin de Branges space of E = P* (Schur-Cohn Bezoutian Gram matrix) | integer symmetric Gram matrix, signature (k, d-k), m x m isotropic corner (hence m <= k again), det = +-Res(P,P*) | - | - | - | not new: it is the Res(P,P*) energy, already found too weak (INSIGHT-B section 5) | - |

## Why 3 is a dead end [S + C]

- [S] Schur parameters of the Blaschke product Phi_n/Phi_n^* are the REVERSED Verblunsky (Schur-Cohn) coefficients of Phi_n: gamma_j = -conj(alpha_(n-1-j)), the last one unimodular. I checked this through one Szego step on paper. So "c_in and c_out agree to order m" means the last m Verblunsky coefficients of Q_in = prod(z - alpha_i) and of Q_out = P_out^* coincide. For m = k, all of Q_in's coefficients equal the tail of Q_out's: the two share the transfer matrix T(alpha_(k-1))...T(alpha_0).
- [S] The Schur algorithm (Geronimus) parametrises every continuation bijectively. So two inner functions that agree to order m satisfy no coupled constraint beyond equal gamma_0, ..., gamma_(m-1). The model-space / de Branges reformulations describe the same set. The only coupling is (S0) with \|gamma_m(in) - gamma_m(out)\| <= 2.
- [C] The class constraint "zeros of c_out in e^(-L/d) <= \|z\| < 1" bounds O_k only through the box. The box is attained by clusters placed at the k-th roots of unity (which also gives O_j = 0 for j < k). The Toeplitz (Caratheodory-Fejer) joint constraint on (O_1..O_k) is empty when the lower moments vanish, which is exactly the Boyd-type case. So no analytic OPUC inequality beats the box. Margins from `margins.py` (f9_tilt.CertLP for the LP column) are in the table. At the Boyd point the analytic sup of gamma_k(out) is 2 theta^2 (theta^(1/2) - theta^(-1/2)) = 0.990, against the true value 1/theta = 0.755.
- [A] "Zeros of Q_out are eigenvalues of a near-unitary truncated CMV matrix" restates the annulus condition. It is an analogy, not extra information.

## Why 1 alone is a dead end, and why it is still ranked first [C]

- J_N involves only rho (the push-forward of arc length under u) and x = log M. Any bound obtained from J_N alone is therefore a Mahler-measure bound, at most log theta, since Boyd's family itself satisfies J_N with equality. Converted to the house: house^d >= M^(d/(d-k)), which is below theta^(3/2) for every k < d/3. Hence g = 1.5(1 - k/d) >= 1 (the numbers in the table).
- But J_N is tight at Boyd's family for every lambda in mu_N, N <= 8 (`clark_check.py`). It uses new arithmetic: integrality of the Galois norm of eps P - lambda P* over Z[lambda], which is neither (A1) nor (A2). It is the lambda-family form of BOYD-WEDGE R4 item 2, which was listed there and never executed.
- The missing coupling to the house is the open item. Without it, this is a Smyth-type statement.

## Files

- `margins.py`: box and LP budgets at (4,41), (5,60), d -> inf.
- `clark_check.py`: J_N tightness on Boyd's family and validity on random units.
