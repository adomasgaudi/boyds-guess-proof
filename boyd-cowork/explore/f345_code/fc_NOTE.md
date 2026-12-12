Status: confinement fork, paper part written BEFORE any rigorous run (12 Dec 2026, AI-only, unrefereed).

# Inside-root confinement for the top condition m = k

Notation as in BOYD-F345.md. Only the condition m = k is changed; the conditions m < k are checked exactly as in pipe.py.

## Lemma A (where the inside roots are, from the Schur parameters) [P]

When m = k, the inside Blaschke product c_in has degree k, so its Schur parameters are gamma_0 = e^-x, gamma_1..gamma_(k-1) in (-1,1) and gamma_k = sigma in {+1,-1} (a finite Blaschke product of degree k terminates with a unimodular parameter). The inverse Schur recursion (confine_explore.blaschke: start p = [sigma], q = [1]; for g = gamma_(k-1), ..., gamma_0: p <- g q + z p, q <- q + g z p) gives c_in = p/q with p of degree <= k; the zeros of c_in are the zeros of p, which are the k inside roots a_i.
Claim: p has all its zeros in |z| < rho_out iff the Schur-Cohn test on P(z) = p(rho_out z) succeeds: with P_0 = P (degree k, coefficients c_0..c_k), repeat for j = 0..k-1: rho_j = c_0/c_k must satisfy |rho_j| < 1, and P_(j+1) = (c_k P_j - c_0 P_j*)/z, P* the reversed polynomial (Schur-Cohn; classical). Likewise p has no zero in |z| < rho_in iff the test succeeds on the reversed polynomial of p(rho_in z).
Only the "if" direction is used: if every |rho_j| < 1 is PROVED in Arb for all parameters in a box (x in an interval, gamma_j in intervals, both sigma), then for every polynomial whose parameters lie in the box, the k inside roots satisfy rho_in <= |a_i| < rho_out. If the test cannot be decided on a box, the box simply gets no confinement (the standard certificate bound is used there).

## Lemma B (certificate lemma with an annulus) [P]

Data: n, sig, d0, R1 >= e^(L0/d0), kap >= sinh(n L0/d0)/(n L0/d0), rationals 0 < rho_in < rho_out <= 1, c_q >= 0, real a, lam, w0, w1; W = sum c_q log|Phi_q|. Hypotheses for all theta:
 (C0') W(e^{i th}) <= a;
 (C1)  2n (kap c^+ - c^-) + W(R1 e^{i th}) <= a + lam, c = sig cos(n th)   (unchanged);
 (C2') W(rho e^{i th}) <= w0 + w1 log(1/rho) for rho = rho_out and rho = rho_in.
Conclusion: for every P (monic, irreducible, non-reciprocal, |P(0)| = 1) of degree d >= d0 with exactly k inside roots, log G < L0, x = log M, AND all inside roots in rho_in <= |z| <= rho_out:
   sig O_n <= lam x + (L0/d) max(0, a (d - k) + k w0 + w1 x).
Proof. (i) outside part: identical to BOYD-REFEREE-F.md section 3 (i); it uses only W <= a on |z| = 1 and (C1). (ii) inside part: V(z) = W(z) - w0 + w1 log|z| is subharmonic on rho_in < |z| < rho_out (W subharmonic as c_q >= 0, log|z| harmonic, w1 of any sign) and u.s.c. on the closed annulus; on |z| = rho it equals W - w0 - w1 log(1/rho) <= 0 by (C2'). So V <= 0 on the closed annulus; at an inside root a_i = e^{-u_i} e^{i phi}: W(a_i) <= w0 + w1 u_i. Summing, sum_in W <= k w0 + w1 x. (iii) resultants: unchanged. Sum as before; tau = L/d in (0, L0/d) gives the max form. QED
(Remark: the unit circle may be the outer circle, rho_out = 1, then W is -infinity at roots of unity; (C2') at rho = 1 then reads W <= w0 + 0, which is (C0) of the old lemma. The old lemma is the case rho_out = 1, rho_in = r2, w1 <= 0 (there the inner circle condition was weakened using Lam >= log(1/r2)).)

## How the region check uses it (invariant)

For the condition m = k, sig, on an (s, x)-cell: the B&B of schur_rig3 runs over boxes R in v = (x, gamma_1..gamma_(k-2)); gamma_(k-1) ranges over J(v) (enclosed in Arb). For each box R the code
 1. encloses gamma_(k-1) over R (hull of J(v)) and tries, for each certified annulus A_i of the cell (sorted by its bound B_i, best first), Lemma A on the parameter box R x hull(J) for both sigma;
 2. takes the first annulus that is PROVED (or the standard bound B_std if none), and sets the threshold T_R = k - B_i - 2k sinh(x_hi) (rounded down);
 3. declares R done if the Schur enclosure of sup_R (F_sig - 2k sinh x) is < T_R, else bisects R.
Invariant: every box popped from the stack is a superset of the feasible (x, gamma) points it is responsible for; a box is discarded only if (a) it is infeasible (contraction), or (b) for every feasible point in it, sig S_k <= F_sig + sig O_k < k, where sig O_k <= B_i holds because the point's inside roots lie in A_i (Lemma A on R) and certificate i satisfies Lemma B. Bisection keeps the union. Monotone-face reduction (schur_rig3 step 4) is used only when the face uses the SAME annulus and threshold as R: it is applied after the threshold of R is fixed, and the face bound is compared with T_R. Since the face is only a majorising set for Obj on R, and T_R is valid for all of R, this is sound.
The cap rule (4 sinh x prod_{j<=k-2}(1-gamma_j^2) < 1) is unchanged.
Corner rule for B_i over the (s, x)-cell: the confined bound lam x + L0 max(0, a(1 - k s) + s (k w0 + w1 x)) is convex in s for fixed x and in x for fixed s (max of 0 and a bilinear function), so the maximum over the cell is at a corner, as for the standard bound (Lean L2 proved this form). w1 may now be positive; the argument does not use its sign.
Cache keys: hash of (code files, task data). No cache is reused across code versions.
