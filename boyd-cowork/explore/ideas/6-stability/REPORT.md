STATUS: DONE (main result) — DEAD END. The Schur–Cohn route gives exactly one root-level inequality: |det SC(P)| = |Res(P,P*)| >= 1. It is tight (= 1) on Boyd's family [C exact]. With the inner roots treated exactly (new, valid, replaces fp_energy's unproved allowance), the gain in g = 2 sinh x + B_k/k is 0.0000 at (5,60) and <= 0.001 at (4,41) [C float]; needed >= 0.013 / 0.011. d -> infinity: not computed (the (2,200) run produced no output within 28 min and was stopped); [A] no mechanism for a gain, sec. 3.

# Idea area 6 — stability and dynamics (Schur–Cohn, Hermite–Biehler, Lind–Yuzvinskii)

Labels: [S] proved here on paper (short, elementary, unrefereed); [C] computed (exact where said, else float; script named); [A] analogy / heuristic.
All files are in this folder. Nothing in `f345_code/` was edited; its scripts are imported read-only (`fp_energy.majorant`, `fp_fw.build`, `flp`).

## Ranked table

| # | idea | precise inequality | gain in g at (4,41) | at (5,60) | d -> inf | status | next step |
|---|---|---|---|---|---|---|---|
| 1 | Schur–Cohn determinant, inner roots exact (sec. 2) | E_oo + E_io(β) + E_ii(β) >= 0, E_ii = -Σ\|I_n\|²/n | <= 0.001 (B 0.8667 -> >= 0.8627) | 0.0000 (optimal measure feasible) | [A] ~0 (not computed) | dead end (needed >= 0.013 / 0.011) | none; only a coupled version (β tied to the LP's inner measures + the Schur constraints on I_n) could differ, see sec. 4 |
| 2 | Schur–Cohn integer minors / inertia | \|D_j\| >= 1 for nonzero leading minors | 0 (not root-level: D_j are polynomials in the integer coefficients of P/P*) | 0 | 0 | dead end [S] | the content is "all coefficients of u = εP/P* are integers" = INSIGHT-B item 2 (second-order integrality), not a Schur–Cohn input |
| 3 | Twisted Schur–Cohn: N_{Q(ω)/Q} Res(P(z), P*(ωz)) >= 1 | Σ_{i,j} log\|Φ_q(α_iα_j)\| >= 0 | not computed | not computed | [A] <= idea 1 | not pursued | the diagonal i = conj(j) gives log Φ_q(\|α\|²) ≈ log Φ_q(1) >= 0 for q >= 2, so unlike q = 1 there is no penalty for clusters; expected weaker than idea 1 [A] |
| 4 | Hermite–Biehler (circle) for S = P + P*, T = P − P* | S, T integer (anti)reciprocal, >= d − 2k unimodular roots each, M(S), M(T) <= 2 M(P) | — | — | — | no inequality on the house found [S] | none |
| 5 | Lind–Yuzvinskii (log M = entropy), trapped/leaking modes | — | — | — | — | [A] reformulation only | none |

The task's rule was "dead end if the margin is >= 1". The zero-remainder budget plus remainder plus rationalisation loss stays >= 1 at both test points: at (4,41), 1.0071 − 0.001 + 0.006 > 1 (f9_TILT base value 1.0071, sig −); at (5,60), 1.0049 + 0.006 > 1.

## 1. What Schur–Cohn gives

H(P) is the coefficient matrix of K(z,w) = (P*(z)P*(w) − P(z)P(w))/(1 − zw):
H_ij = Σ_{l <= min(i,j)} (a_{d−i+l} a_{d−j+l} − a_{i−l} a_{j−l}). It is an integer symmetric d×d matrix.

- [S, C exact: `sc_check.py`, `sc_check.log`] det H = ±Res(P,P*) = ±Π_{i,j}(1 − α_iα_j). Inertia: (k positive, d−k negative). Checked on Boyd's family k = 1..6 and on other units.
- [S] The classical Schur–Cohn test is singular for EVERY unit, because H_00 = a_d² − a_0² = 0. The leading minors are D_j = det(I − C_jC_jᵀ), with C_j the Toeplitz matrix of the integer series P/P*. They vanish for j <= m (the first index). The nonzero ones are integers because they are polynomials in integer coefficients, so |D_j| >= 1 adds nothing analytic. For j = d it is |Res(P,P*)| >= 1.
- [S] For V in Z[z] with deg V < d: vᵀHv = ‖trunc_d(P*V)‖² − ‖trunc_d(PV)‖², trivially an integer. An indefinite integer form of rank >= 5 is isotropic (Meyer), so "integer + inertia (k, d−k)" forces no eigenvalue or determinant gap beyond det ≠ 0.
- Hence the precise inequality of this idea is **(SC): log|Res(P,P*)| = Σ_{ordered pairs} log|1 − α_iα_j| >= 0.**
- [C exact] Tightness: Res(P,P*) = 1 on x^{3k}+x^{2k}−1 (k = 1..6), so H is unimodular there. (SC) is EXACTLY tight on Boyd's family, as the task requires. This follows from multiplicativity under the pull-back z -> z^k and Res = 1 at k = 1.

## 2. The sharp split (new ingredient; it removes an unproved step of fp_energy.py)

[S] Split the ordered pairs into k inner roots β and N = d − k outer roots α.
- E_ii = Σ_{β,β'} log|1 − ββ'| = −Σ_{n>=1} |I_n|²/n <= 0, with I_n = Σβ^n. Conj-closedness turns Σ(ββ')^n into |I_n|², and the series converges since |β| < 1.
- E_io = 2Σ_{β,α} log|1 − βα|: exact, and LINEAR in the outer root measure for fixed β.
- E_oo <= b0 N² + Σ b_k p_k²: the fp_energy majorant lemma, with outer roots at |z| = house at x = top.

`fp_energy.py` / `fp_IDEAS.md` sec. 1 used E_io + E_ii <= k² log 2 + 2kNτ. That bound is labelled "optimistic" there and is not proved. Here E_ii and E_io are exact for each inner configuration β, and the adversary picks β (conj-closed, Σ −log|β| = x0).

[C, `sc_boyd.py`, `sc_boyd.log`] On Boyd's family: E_ii = −0.844k, E_io = +2.250k, E_oo = −1.406k, total 0 (to 1e-13). The series form of E_ii matches the double sum.
- E_io > 0 on the extremal family: the inner and outer roots are anti-aligned. The inner–outer term is what pays for the constraint, and it cannot be bounded by 0.
- At the LP's optimal dual measure, the adversarial β reaches E_io ≈ +25 (k = 4, d = 41) and ≈ +30 (k = 5, d = 60). This EXCEEDS fp_energy's allowance (≈ 14). So the exact treatment is not sharper in practice: the inner roots can sit opposite the outer clusters.

## 3. Margins at the test points [C, `sc_fw.py`; logs fw_441.log, fw_441b.log, fw_5560.log]

Method: maximise H(μ, β) = [E_oo majorant](μ) + E_ii(β) + E_io(β, μ) over the face {dual measures μ with LP value >= v* − slack}, alternating between the adversary's β (all shapes: pairs and reals with signs, Nelder–Mead multistart) and Frank–Wolfe steps in μ. H >= 0 means some admissible (μ, β) satisfies (SC) at that value, so (SC) cannot push B below v* − slack.

| (n=k, d), sig −1 | LP B | 2 sinh x0 | (SC)-feasible at value | max gain in g = ΔB/k | gain needed (f9_TILT base − 1 + 0.006) |
|---|---|---|---|---|---|
| (4, 41) | 0.86670 | 0.7807 | >= 0.86270 (slack 0.004, H = +0.90); at slack 0: H = −0.35 after 2 rounds, still rising | <= 0.0010 | >= 0.013 |
| (5, 60) | 0.99542 | — | 0.99541 (slack 0, H = +0.20) | 0.0000 | >= 0.011 |
| (2, 200) [d -> inf proxy] | not computed: the run timed out (>28 min, majorant with K = 600) | | | | INSIGHT-A/B: loss ≈ 0.12 of 0.131 at d = inf |

Caveat [C]: a local β-search UNDER-estimates sup_β, so these "feasible" verdicts are certificates: the true gain is at most the number shown. The gain is "dead end" in the strongest sense.

d -> infinity [A + INSIGHT-B sec. 3]: (SC) is an Erdős–Turán-type energy constraint, with the same sqrt(log d/d) rate as the cyclotomic certificates. At the top the certificate loss already decays at that rate, and the residual loss (0.99158 vs 0.86884 for k = 2) comes from x below the top. There all outer roots are no longer on one circle and E_io gets more room. No mechanism for a gain.

## 4. Why it fails (one line) and the only variant left

(SC) prices clusters only through the pairs (α, conj α'). The 19-cluster fake measure pays about −17 to −25 there, and the k inner roots, placed opposite the clusters, pay it back through E_io (+25 to +30). The only unexplored variant is to COUPLE β to the rest of the problem: the Schur constraints that tie I_1..I_{k−1} to x (Lemma S0/(S1) of BOYD-F345), and the LP's own inner measures. The adversarial β found (radii 0.76, 0.96, 0.97, 0.97 at (4,41)) is far from the pull-back radius e^(−x/k) ≈ 0.909, so a confinement lemma (INSIGHT-A item 5, f9_TILT) would restrict it. [A] Even then, Boyd's family itself has E_io = +2.25k with β at the pull-back radius. I estimate at most a few thousandths and do not recommend it.

## 5. Hermite–Biehler / Lind–Yuzvinskii (why no inequality)

- [S] HB on the circle: S = P + P*, T = P − P* are integer reciprocal and anti-reciprocal. P*/P is unimodular on |z| = 1 with winding d − 2k, so each of S and T has >= d − 2k unimodular roots, and |S|, |T| <= 2|P| on the circle gives M(S), M(T) <= 2M(P). Their unimodular roots are where u = c_in/c_out hits ±1. Their equidistribution is the same unknown as (E_k). No inequality on the house results.
- [A] Lind–Yuzvinskii (log M = entropy of the toral automorphism) and "trapped vs leaking modes" are reformulations. No writable constraint was found. Dropped per the task's rule.

## Files
- `sc_check.py` / `sc_check.log`: integer Schur–Cohn matrix, det = Res, inertia, minors; Boyd's family.
- `sc_boyd.py` / `sc_boyd.log`: the exact split E_ii / E_io / E_oo on Boyd's family.
- `sc_energy.py`: the sharp-split constraint, the adversary over β, and a cutting-plane LP (slow; superseded by sc_fw).
- `sc_fw.py`: the decisive optimal-face test; logs `fw_*.log`.
