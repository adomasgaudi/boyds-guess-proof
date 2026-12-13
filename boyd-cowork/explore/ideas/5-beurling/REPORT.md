STATUS (12 Dec 2026, ~35 min, AI-only, float only, unrefereed): **DEAD END for idea area 5 as posed.** (i) Beurling-Selberg / Vaaler auxiliary functions: valid versions gain exactly 0 over the cyclotomic LP; the only version that gains (0.087 on B_k/k) is invalid on Boyd's family. (ii) Selberg/Vaaler/Erdős-Turán counting at Theorem R's scale: relative error Δ = 34.2 at (4,41), 39.6 at (5,60), Δ → ∞ for k ∝ d. (iii) Large sieve: relative error ≥ sqrt(k-1) ≥ 1.73 even with an unprovable perfect separation. Nothing here changes a PROOF OK line.

Labels: [S] standard / literature; [C] conjecture or heuristic of this session; [A] argued here on paper (short, unrefereed); [N] float number from a script in this folder.
Scripts: `m1_budget.py` (budget, cyclo vs pot1 dual), `m2_weyl.py` (Weyl-sum bounds w(n,d) from the LP, smoothed-density error Δ). Both import `f_code/flp.py` and `f345_code/fB_dual.py` unchanged. Log: `m2_k5_d60.log`.

## Ranked table

"Budget" = 2 sinh x0 + B_k/k at x0 = top with ZERO Schur remainder (the method needs < 1 after the remainder is added; the current cyclotomic value is the baseline). "Δ" = relative error of the outer-root density at the scale Theorem R needs (needs < 1, i.e. (E_k) with ε < 1).

| # | Idea | Precise inequality | (4,41) | (5,60) | d → ∞ | Status | Next step |
|---|---|---|---|---|---|---|---|
| 1 | Selberg/Vaaler majorant of an arc indicator, controlled by the certificate Weyl-sum bounds | count(I) ≤ N·Σ_n Ŝ(n)·(bounds on p_n); Poisson form Δ = 2 Σ_n ρ^n w(n,d), log(1/ρ) = log θ/(2k) | Δ = 34.2 [N] | Δ = 39.6 [N] | fixed k: Δ < 1 only from d ≈ 3.3·10^5 (k=4), 6.9·10^5 (k=5); k ∝ d: Δ ~ c·d → ∞ [N+A] | dead end (Δ ≥ 1) | none; gives only k ≲ (d/(400 log d))^{1/3} |
| 2 | BS/Vaaler majorants of log\|z−ζ\| as auxiliary functions (replace cyclotomic logs) | Σ_roots F ≥ 0 for F = ∫ log\|z−ζ\| dν(ζ), ν ≥ 0 on \|ζ\| = 1 | budget 0.9965 → 0.9965 (valid); 0.9093 only if ν arbitrary (invalid) | 0.9918 → 0.9918; invalid 0.9060 [N] | same: valid gain 0 | dead end: gain 0 (valid), invalid otherwise | none in this area; the 0.087 gap needs new ARITHMETIC (non-cyclotomic keys: nc_lp gave 0.6%) |
| 3 | Selberg majorant of the cluster indicator, controlled by energy (disc, Res(P,P*)) | μ1(I) ≤ C(ℓ) from \|disc P\| ≥ 1 | gain 0: energy not binding at the LP optimum (fp_IDEAS.md §1, slack +111 / FW margin +0.47) | not run (same mechanism) | energy is also an ET-rate input | dead end (already measured by fp_energy) | none |
| 4 | Montgomery large sieve for counts in arcs of length 1/k | Σ_{\|n\|≤K}\|p_n\|² ≤ (K + δ⁻¹)N, then Cauchy-Schwarz with Selberg | rel. error ≥ sqrt(k−1) = 1.73 even with δ = 1/N | ≥ 2.0 | ≥ sqrt(k−1) → ∞ | dead end (≥ 1) | none; provable δ is 10^-42 (d=41) |
| 5 | Fourier integrality: S_n = Σ a_j^n ∈ Z for n > m, as a lattice cut on Weyl sums | S_n ∈ Z, \|S_n\| ≤ w(n,d)N + kr^n | not computed | not computed | — | untested, not convex (case split) | belongs with INSIGHT-B item 2 (second-order integrality); hand over, do not duplicate |

## 1. Beurling-Selberg / Vaaler auxiliary functions (attack on O1)

Setting [S, INSIGHT-B §1-2]: a certificate is W = Σ_q w_q log|Φ_q|, w_q ≥ 0, i.e. W = −Σ_N A(N) cos(Nθ)/N with A(N) = Σ_q w_q c_q(N) (Ramanujan sums). The LP chooses the best W in this cone, and the key set is saturated (large q provably slack).

Claim [A]. Any Beurling-Selberg or Vaaler majorant/minorant used as an auxiliary function needs an arithmetic reason for Σ_roots F ≥ 0 (or a bound). For F = ∫ log|z−ζ| dν(ζ) with ν ≥ 0 on the circle that is log of a product of |P(ζ)|, which is ≥ 0 only after averaging over Galois orbits of algebraic ζ. On the unit circle the only algebraic-integer orbits are roots of unity (Kronecker) [S], so the valid ν's are the cyclotomic cone the LP already optimises over [C: plus weak limits of Smith type; INSIGHT-B §5.3 found 0.6% from small-height non-cyclotomic keys]. A BS-shaped F inside that cone is an LP-feasible point, so it cannot beat the LP optimum: **gain exactly 0**.

Ceiling of the invalid version [N, m1_budget.py, nt = 400, x0 = top, both signs agree]:

| (k,d) | 2 sinh x0 | B_k/k cyclo | B_k/k pot1 (log\|P(ζ)\| ≥ 0 for all ζ) | budget cyclo | budget pot1 |
|---|---|---|---|---|---|
| (4,41) | 0.7798 | 0.2167 | 0.1295 | 0.9965 | 0.9093 |
| (5,60) | 0.7927 | 0.1991 | 0.1132 | 0.9918 | 0.9060 |

The pot1 constraint fails on Boyd's family itself: min over |z| = 1 of log|z^{3k} + z^{2k} − 1| = −1.058 for every k (pull-back of the cubic) [N]. So the 0.087 is not reachable by any inequality valid on Boyd's family. Reading [C]: the O1 gap between the cyclotomic LP and the "potential ≥ 0 everywhere" relaxation is real, but it is an arithmetic gap, not a choice-of-test-function gap; Fourier extremal functions do not touch it.

## 2. Counting outer roots at scale 1/k (attack on O2)

Inequality. Theorem R needs the Poisson-smoothed outer density at radius ρ with log(1/ρ) < log θ/(2m), m = k (INSIGHT-A §3). Every Fourier counting tool (Erdős-Turán-Koksma, Selberg, Vaaler) reduces to an l¹ sum of Weyl-sum bounds; for the Poisson kernel exactly: relative error Δ = 2 Σ_{n≥1} ρ^n w(n,d), w(n,d) = |p_n|/N bound. The only bounds on p_n we have are the certificate LP's (INSIGHT-B §3). I took the most generous ρ = θ^{−1/(2k)}.

[N, m2_weyl.py] w(n,d) from the LP (max over both signs), (k,d) = (4,41): n = 1, 2, 4, 8, 16, 24, 32, 41 give w = 0.219, 0.244, 0.285, 0.363, 0.507, 0.626, 0.746, 0.820; beyond n = d no information (w = 1). ρ = 0.9655 and **Δ = 34.2** (13.2 from n > 41 alone). (5,60) [`m2_k5_d60.log`]: n = 1, 2, 5, 10, 20, 30, 45, 60 give w = 0.193, 0.213, 0.257, 0.330, 0.459, 0.561, 0.730, 0.810; ρ = 0.9723, **Δ = 39.6** (13.0 from n > 60).

d → ∞ [A + N]. With w ≈ 0.6 sqrt(n log(d/n)/d) (INSIGHT-B fit, confirmed above for n ≤ 8):
- fixed k: Δ ≈ 1.06 (2k/log θ)^{3/2} sqrt(log d/d); Δ < 1 first at d ≈ 3.3·10^5 (k = 4), 6.9·10^5 (k = 5), 6.5·10^6 (k = 10). Range k ≲ (d/(400 log d))^{1/3}: a power range, worse than the sqrt(d/log d) heuristic because the smoothing scale costs (2k/log θ)^{3/2}.
- k = d/c: ρ^n = θ^{−cn/(2d)}, so Δ ≈ 2d ∫ θ^{−ct/2} f(t) dt → ∞ linearly in d unless the Weyl sums are O(1) absolutely.

Why no Fourier counting can work in the linear range [C]: even true random-like Weyl sums |p_n| ≈ sqrt(N) with coherent phases give Δ ≈ 14 k/sqrt(N) ≈ 0.37 sqrt(d) at k = d/38. Pointwise counting at scale 1/k from individual Weyl-sum bounds needs |p_n| = O(1) for n up to ~14k, i.e. near-exact cancellation (S_n = 0 type), which only integrality could force (row 5).

Large sieve [S + A]. Montgomery-Vaughan: Σ_{|n|≤K} |p_n|² ≤ (K + δ⁻¹)N for δ-separated angles. With Selberg's majorant of an arc of length 1/k and Cauchy-Schwarz the error is ≥ sqrt(|I|(1−|I|))·sqrt((K+δ⁻¹)N) ≥ sqrt((1−|I|)/|I|)·N|I|, i.e. relative error ≥ sqrt(k−1): 1.73 at k = 4, 2.0 at k = 5, even with the ideal δ = 1/N. The provable separation (Mahler) is 10^−41.8 at d = 41, 10^−65.7 at d = 60. The large sieve controls arcs on average over positions, while Theorem R needs the worst arc (max of log|u| on |z| = ρ). Dead end.

Tightness on Boyd's family [N/A]: x^{3k} + x^{2k} − 1 has exactly 2 outer roots in every arc of length 2π/k (period), so (E_k) at scale 2π/k holds there, but its Weyl sums are p_{kj} = 2k cos(jφ) (non-zero at every multiple of k, φ = 2.438): Δ = 8.16 there for every k [N]. This is the 1.647 loss of Theorem R (ratio_tight.py) seen in Fourier: the smoothed-density route is not tight at Boyd's family at any scale.

## Bottom line for the parent
- O1: Fourier extremal functions add no arithmetic; the cyclotomic LP is already the optimal test function in its cone. The remaining O1 gap (0.087 on B_k/k at both test points, budget 0.9965 → 0.909) is the gap between cyclotomic arithmetic and "log|P| ≥ 0 on the circle", which is false for Boyd's family. Only new arithmetic can enter that gap.
- O2: no discrepancy/large-sieve tool gives (E_k) at scale 1/k in the linear range; numbers above. The only Fourier-side input that could is exact vanishing/integrality of power sums (row 5), which is the higher-order integrality line, not area 5.
