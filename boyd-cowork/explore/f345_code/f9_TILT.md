Status: FLOAT EXPERIMENT ONLY (fork 9, 12 Dec 2026, AI-only, unrefereed). Answer: tilted certificates gain at most 0.001 in g_m (they cannot do more than the remainder, which is 0.005-0.013 per m at the binding point); confinement of the inside roots gains about 0.010. Together, at the ideal (per-x, unrounded) LP optimum, k = 4 at d = 41 reaches g_4 = 0.9958 at x = top and 0.9963 at x = 0.96 top: a margin of about 0.004, which is SMALLER than the loss of about 0.005-0.006 seen when float LP optima are turned into a staged rational certificate set. So d0 = 41 for k = 4 is NOT plausible with these two devices alone; d0 somewhere in the high 40s is plausible (numbers in section 3), and it needs a rigorous root-confinement lemma that does not exist yet.

Code: f9_tilt.py (LP of Lemma T, float sup over the box, confinement by sampling), f9_run.py (driver), logs f9_runs.log, f9_k4_d41.log. One Python process, float only.

## 1. Lemma T (tilted certificate lemma) [P, this fork; derivation below, unrefereed]

Data: real beta_1..beta_m (here beta_m = sig, beta_n = mu_n for n < m); d0; rationals R1 >= exp(L0/d0), r2 <= exp(-L0), Lam >= log(1/r2); kap_n >= sinh(n L0/d0)/(n L0/d0) for each n <= m; c_q >= 0; w1 <= 0; a, lam, w0 real; W = sum c_q log|Phi_q|. Hypotheses, for all th:
- (C0) W(e^{i th}) <= min(a, w0);
- (C1T) sum_{n=1}^m 2n [ beta_n cos(n th) + (kap_n - 1) (beta_n cos(n th))^+ ] + W(R1 e^{i th}) <= a + lam;
- (C2) W(r2 e^{i th}) <= w0 + w1 Lam.
Conclusion: for every P (monic, irreducible, non-reciprocal) of degree d >= d0 with k inside roots and L < L0,
  sum_{n=1}^m beta_n O_n <= lam x + (L0/d) max(0, a (d - k) + k w0 + w1 x).

Proof (only step (i) of the certificate lemma changes). h(z) := sum_n beta_n Re(z^n - conj(z)^(-n)) is harmonic on C \ {0}, vanishes on |z| = 1, and at z = e^{tau + i th} equals sum_n 2 sinh(n tau) beta_n cos(n th) = tau sum_n 2n kappa_n(tau) beta_n cos(n th) with kappa_n(tau) = sinh(n tau)/(n tau) in [1, kap_n] for 0 < tau <= L0/d0. Since kappa_n v = v + (kappa_n - 1) v <= v + (kap_n - 1) v^+ for every real v, h/tau on |z| = e^tau is at most the first sum in (C1T). (The kappa_n are different functions of the same tau, so they must be bounded one by one; this is the "per-n kap factor".) Then Psi = h/tau + W - a - lam log|z|/tau is subharmonic on 1 < |z| < e^tau, <= 0 on both circles by (C0), (C1T) and the monotonicity of W in r >= 1, and steps (ii), (iii) are unchanged. Summing over the outside roots gives the claim. QED
For beta = sig e_m it is exactly Lemma 5' of BOYD-F.md (2n(kap c^+ - c^-) = 2n(c + (kap - 1) c^+)).

Use. Since S_n = I_n + O_n = 0 for n < m,
  sig S_m = [sig I_m + sum_{n<m} mu_n I_n] + [sig O_m + sum_{n<m} mu_n O_n]
          <= sup_box [F_sig(x; I) + sum mu_n I_n] + (Lemma T bound with beta = (mu, sig)),
where the sup is over the Schur-compatible I in the box built from the separate certificates for O_1..O_(m-1) (as in BOYD-F345.md 2.5). The total is convex in mu (a sup of affine functions plus an LP value whose right-hand side is convex in mu), so the optimum over mu is found reliably by a local method.

Confinement variant (only for m = k). If the k inside roots are known to lie in e^(-u2) <= |z| <= e^(-u1), replace (C2) by W(e^{-u} e^{i th}) <= w0 + w1 u for u = u1, u2 (W - w0 - w1 log(1/|z|) is subharmonic on that annulus), drop "W <= w0" from (C0), and let w0, w1 be free. NOT PROVED is the confinement itself: here (u1, u2) is estimated by sampling the box (I_1..I_(k-1) -> Schur parameters -> the degree-k Blaschke product with gamma_k = +-1 -> roots), padded by 0.005. A proof would need Schur-Cohn type root bounds uniform over the gamma-box.

## 2. Method of the experiment [N]

For each case: x = xf * L0 (1 - k/d); for every n <= k and sign an ideal certificate designed AT x (float LP, no rationalisation, key set q <= 80 plus multiples n j, j <= 40, nt = max(2400, 601 m) angles); boxes B_n^+- = these LP values; for m = k: float sup over the box (grid + L-BFGS-B, schurf.Im_range) of F_sig + mu.I; Lemma T LP for beta = (mu, sig); Nelder-Mead over mu (start 0, simplex step 0.03). "base" = mu = 0 (this is the untilted method with exact remainder at ideal certificates); "rem/m" = (sup_box F_sig - 2 m sinh x)/m, the remainder that tilting can at best remove.

## 3. Results: g_m = (sig S_m bound)/m at the top condition m = k (need < 1)

| k | d | x/top | sig | base (mu = 0) | tilt | rem/m | confinement annulus u in | confined | confined + tilt |
|---|---|---|---|---|---|---|---|---|---|
| 4 | 41 | 1.00 | + | 1.0025 | 1.0025 | 0.0054 | [0.023, 0.166] | 0.9919 | 0.9919 |
| 4 | 41 | 1.00 | - | 1.0071 | 1.0061 | 0.0099 | [0.023, 0.166] | 0.9964 | **0.9958** |
| 4 | 41 | 0.96 | + | 0.9992 | 0.9992 | 0.0071 | [0.008, 0.172] | 0.9912 | 0.9912 |
| 4 | 41 | 0.96 | - | 1.0056 | 1.0041 | 0.0132 | [0.008, 0.172] | 0.9976 | **0.9963** |
| 4 | 48 | 1.00 | + | 0.9956 | 0.9956 | 0.0046 | [0.030, 0.162] | 0.9859 | 0.9859 |
| 4 | 48 | 1.00 | - | 0.9996 | 0.9989 | 0.0083 | [0.030, 0.162] | 0.9900 | 0.9895 |
| 4 | 53 | 1.00 | + | 0.9917 | 0.9917 | 0.0042 | [0.034, 0.159] | 0.9826 | 0.9826 |
| 4 | 53 | 1.00 | - | 0.9956 | 0.9951 | 0.0075 | [0.034, 0.159] | 0.9866 | 0.9862 |
| 5 | 60 | 1.00 | + | 1.0046 | 1.0035 | 0.0117 | [0.006, 0.146] | 0.9949 | 0.9937 |
| 5 | 60 | 1.00 | - | 1.0049 | 1.0038 | 0.0117 | [0.006, 0.146] | 0.9951 | 0.9940 |

Not run (time budget; processes stopped by this fork): k = 5 at d = 70, 74, and the m = k - 1 conditions. All values are ideal per-x LP optima in floats; the rigorous pipeline with staged rational certificates is about 0.006 worse (section 4). Mu found: |mu_n| <= 0.02 in every case (f9_runs.log).
For comparison, at ideal certificates the untilted, unconfined method passes at d = 48 and 53 (base < 1) while the rigorous pipeline fails at 53: that 0.004-0.006 gap is the rationalisation/staging loss.

## 4. Reading

- Tilting: the optimal mu is tiny (|mu_n| <= 0.02) and the gain is 0.000-0.0015 in g_m, i.e. 0-15 % of the remainder. Reason: the sup over the box of F_sig + mu.I moves to another corner as soon as mu != 0, while the certificate for sig O_m + mu.O gets worse at the rate of the unconstrained LP; the two effects nearly cancel. Dead end as a way to reach d = 41.
- Confinement: gains 0.010-0.011 for k = 4 at d = 41 (consistent with BOYD-F345.md section 6 item 4). It is the only device here worth turning into a lemma.
- Rationalisation and staging loss (comparison, same d = 41, k = 4, x = top): ideal LP gives base g_4 = 1.0071; the float check with the stored rational per-degree certificates (explore.py) gave 1.0130 at x = 0.3807. So about 0.006 is lost between the ideal LP and a usable certificate set at a single degree; a finite stage loses more.
- Verdict for k = 4: with tilt + confinement the ideal margin at d = 41 is about 0.004, below the 0.006 loss: d0 = 41 is not plausible. Moving the border meaningfully below 54 is plausible IF a rigorous confinement lemma is proved: at d = 48 the confined ideal value is 0.9895-0.9900 (margin about 0.010 > 0.006 loss), so d0(4) around 46-48; tilt adds only 0.0005 there.
- k = 5 (d = 60 only): tilt gains 0.0011, confinement 0.0097, together 0.9940: margin 0.006, about equal to the loss, so d0(5) near 60 is borderline even with both devices (the rigorous border today is about 76). In addition the m = 4 condition (no confinement available, m < k) also binds below about d = 56 for k = 5 and is not helped by confinement at all.
