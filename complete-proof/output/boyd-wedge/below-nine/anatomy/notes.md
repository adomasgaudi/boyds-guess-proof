# Anatomy of the 29-row certificate for 1/9 ≤ u < 1/3

**Verdict.** About 90% of the certificate has a clean explanation. The other 10% does not, and the proof cannot close without it. The test function is

V(z) = Re z + Σ γ_j Re z^j + Σ w_Q log|Q(z)|.

Its readable skeleton is Re z damped by a few cyclotomic factors, plus the Boyd-equality cubic. Without about 6–18 small nonreciprocal integer polynomials, every row's margin is negative by about 0.03. Their roots sit exactly where the worst-case root measure lives. A continuous potential-theory substitute (discriminant energy on arcs) gives none of the missing 0.03. I found no closed form or one-parameter family that certifies a row. The data point to a different next step (section 6).

Everything below is sampled numerics, not certification. "Gap" is the sampled LP optimum of (7) from the project's own optimizer (`lean-cert/optimize.fit`), with the row's own depths and spectral parameters (L, h, t₀). The certified margins of the 29 rows run from 2.3·10⁻⁵ to 1.1·10⁻³. The sampled full-pool gaps run from 2·10⁻⁴ to 8·10⁻³.

## 1. Anatomy

Scaling (checked against all 332 caps, sampled slack ≥ 0 everywhere): weights and γ are integers over 10⁸, coefficients are listed highest degree first, and the coefficient of Re z is 1.

**74 distinct polynomials. Share of total auxiliary weight, averaged over rows** ([anatomy.txt](anatomy.txt) has all 74):

| Q | type | avg share | rows | weight trend in u |
|---|---|---:|---:|---|
| z−1 | Φ₁ | 58.5% | 29 | flat, 0.64–0.68 |
| z²−z+1 | Φ₆ | 24.8% | 29 | flat, 0.27–0.30 |
| z⁴−z³+z²−z+1 | Φ₁₀ | 5.3% | 29 | falls 0.10 → 0.014 |
| z³−z²+1 | nonreciprocal, M = θ (plastic), house θ^{1/2} | 1.3% | 28 | rises 0 → 0.030 |
| z⁶−2z⁵+3z⁴−3z³+2z²−z+1 | nonreciprocal unit, M = 1.838 | 1.1% | 24 | rises 0 → 0.027 |
| z²+1 | Φ₄ | 0.9% | 18 | falls 0.06 → 0 by u ≈ 0.26 |
| 68 others | all nonreciprocal except Φ₈, Φ₁₄, Φ₁₅; M from 1.35 to 7; degrees 4–23; constant terms ±1, ±2, 3 | 7–9% in total | 1–29 each | small, irregular |

- Total weight Σw ≈ 1.09–1.24, nearly constant.
- The harmonic part is negligible: |γ_j| ≤ 0.011, decaying in j and in u ([weights.png](weights.png)).
- Within a row nothing depends on u. V is independent of u. The u-dependence is only in the scalar (7) and in the inward fit A(u) = a + aSlope·(U−u). The "tilt" is the Fejér parameter h in W(t) = 1 − ht(1−t/L), not a tilt of the weights.
- Caps: 0.23–0.41 on the outer circle |z| = e^{CU}, 0.16–0.25 on |z| = 1, then decaying inward. The innermost cap is a loose tail cap ([caps.png](caps.png)).

![weights](weights.png)

## 2. What V looks like, and the worst-case measure

![V on circles](V-circles.png)

On the outer circle |z| = e^{CU} and the unit circle, V is **flat at the cap on two arcs**, arg ≈ 15°–55° and 70°–120°. The zero of Φ₆ at 60° separates them, and the zero of Φ₁ at 0° kills the peak of Re z. Flatness on arcs is the signature of an equilibrium potential. The many nonreciprocal polynomials are a discrete, integer-valued way to make V constant there.

The LP dual (the worst-case root measure for β = sgn(Z)·a^m) confirms this. 66–74% of its mass sits on the **outer circle at arg 18°–120°**. The rest sits inside at arg 95°–165° and |z| = 0.47–0.9 (red dots above; [dual.json](dual.json)).

![plane](plane-row16.png)

In the plane plot, the roots of the nonreciprocal auxiliaries (green) cluster on exactly those outer arcs and in the inner left region. Each one makes the adversary's measure pay: against the cyclotomic-only adversary of row 16, the most useful polynomials have ∫log|Q| dμ between −0.78 and −1.23.

**The Boyd equality case appears literally.** For x^{3n}+x^{2n}−1 (u = 1/3), β = −a^n runs over the roots of **z³−z²+1**: 1.151·e^{±40°i} and 0.755·e^{180°i}. Since e^{C/3} = θ^{1/2} = 1.151, the outer cap circle at u = 1/3 passes through the complex pair. Toward u = 1/3, the worst-case measure concentrates near arg 31°–51° on that circle, and the weight on z³−z²+1 grows to 0.03. The certificate removes the extremal configuration using its own minimal polynomial, which the degree exclusion e = 3 < d/m allows.

Comparison with the suggested candidates:
- Minimizing sup(Re z + a log|z−1| + b log|Φ₆|) on |z| = 1 or 1.11 gives (a, b) = (0.45, 0.26) or (0.44, 0.40), not (0.65, 0.275). The weights are set by the depth-weighted trade-off in (6)–(7), not by a single-circle minimax.
- Σ over cyclotomics does not collapse to ∏(zⁿ−1)^{c_n}: Φ₁ and Φ₆ have very different weights, and Φ₃ is never used (Φ₂ in one row only), even when all Φ_n with n ≤ 30 are offered.
- Equilibrium measures of arcs: tested in section 3(d). They contribute nothing.

## 3. Simplification experiments

**(a) Restricted pools.** Sampled gap ×10³, all rows, [ablation.png](ablation.png):

| pool | u ≈ 0.12 | u ≈ 0.20 | u ≈ 0.25 | u ≈ 0.33 |
|---|---:|---:|---:|---:|
| Φ₁ only | −207 | −203 | −193 | −170 |
| Φ₁, Φ₆ | −65 | −62 | −56 | −52 |
| Φ₁, Φ₆, Φ₁₀ | −29 | −35 | −33 | −30 |
| all Φ_n, n ≤ 30 | −3.5 | −24 | −29 | −29 |
| … + z³−z²+1 | −3.1 | −19 | −28 | −29 |
| … + sextic (M = 1.84) | −3.1 | −16 | −16 | −16 |
| full 74 | +8.0 | +2.0 | +1.7 | +3.1 |

No cyclotomic-only certificate exists for any row with these spectral parameters. The shortfall is 0.003 at u = 1/9 and about 0.03 from u ≈ 0.2 on. Pools of zⁿ−1 are a sub-cone of the cyclotomic pool, so they do no better.

**(a′) Smallest pools.** Backward elimination from each row's full-pool support ([eliminate.json](eliminate.json)):

| row | u | size | what survives |
|---|---|---:|---|
| 1 | [0.111, 0.135] | 7 | Φ₁, Φ₆, Φ₁₀, Φ₁₄, Φ₄ + 2 nonreciprocal (deg 9, 17) |
| 9 | [0.222, 0.228] | 12 | Φ₁, Φ₆, Φ₁₀ + 9 nonreciprocal |
| 16 | [0.250, 0.253] | 13 | Φ₁, Φ₆, Φ₁₀, cubic, sextic + 8 nonreciprocal |
| 23 | [0.280, 0.286] | 19 | Φ₁, Φ₆, Φ₁₀, cubic, sextic + 14 nonreciprocal |
| 29 | [0.324, 1/3) | 12 | Φ₁, Φ₆, Φ₁₀, cubic, sextic + 7 nonreciprocal |

The gap left at these sizes is 0.05–0.7·10⁻³. Recurring members besides the cyclotomics and cubic: z⁸−2z⁷+2z⁶−z⁵+z³−z+1, z⁹−3z⁸+6z⁷−9z⁶+11z⁵−10z⁴+7z³−3z²+1, the degree-14 unit (1,−4,9,−14,17,−16,12,−7,3,0,−1,1,0,−1,1), and the degree-10 polynomial with constant term 2. None belongs to a recognizable family (Salem, Pisot, lifts of the cubic). Their Mahler measures are 1.6–6.5.

**(b) Weights as a formula in u.** The dominant weights are already almost constant: Φ₁ ≈ 0.65, Φ₆ ≈ 0.275, Φ₁₀ decreasing roughly linearly. But any formula has to carry the nonreciprocal block, and (a) shows the cyclotomic part alone is 0.03 short. A parametric family can only be as simple as that block. I did not find a smooth parametrization of it: support sets change from row to row, and 69 of the 74 polynomials enter some LP optimum.

**(c) Fewer rows.** With the full pool and one V per interval, a greedy cover at sampled gap ≥ 3·10⁻⁴ needs **19 intervals** ([cover-0.0003.json](cover-0.0003.json)). Widths are about 0.05 at u ≈ 1/9 and 0.005–0.01 at u ≈ 0.25–0.3. The row count comes from the u-variation of the scalar terms in (7), not from V. Since V does not depend on u, weights that are affine in u within a row add nothing beyond convex combinations of two endpoint certificates.

**(d) Continuous replacement (Fekete/discriminant).** For an algebraic integer of large degree with conjugate measure ν, I(ν) ≥ 0 (the discriminant is a nonzero integer) and I(ν−ω) ≤ 0 give ∫U_ω dν ≥ I(ω)/2 for every probability measure ω. I added 171 arc measures on each of three circles (outer, unit, 0.835) to the cyclotomic pool. **The LP used none of them** (row 16: −29.5·10⁻³ before and after). The arcs where the adversary lives have capacity well below 1, so I(ω)/2 is too negative to help. The gain comes from specific low-degree integer polynomials, which are discrete measures with nonnegative discriminant. No continuous measure has that.

## 4. Interpretation

The certificate is a Smyth-type auxiliary-function argument, the same kind as the Schur–Siegel–Smyth trace problem certificates, with the same opacity. Maximize the mean of Re β over conjugate configurations in the annulus with depth-dependent caps. Integer polynomials enter through log|Res(Q, minpoly β)| ≥ 0.

- The **cyclotomic skeleton** (Φ₁, Φ₆, Φ₁₀, Φ₄, Φ₁₄) puts zeros of V where Re z peaks on and near the unit circle: at 1, e^{±iπ/3}, e^{±iπ/5}, ±i. This part a reader could find.
- **z³−z²+1** removes the Boyd equality configuration near u = 1/3. A reader could find this too.
- The **nonreciprocal block** encodes a finite arithmetic fact. The configurations that would beat the bound put β's conjugates on two short arcs of |z| = e^{Cu} and in an inner left region. That set has capacity below 1, so only finitely many units have conjugates near it (Fekete). The block lists the relevant ones and pays for each one's exclusion: degree e < d/m, Z ≠ 0, or house > e^{CU}. The LP discovers this list softly and numerically, through the polynomials' roots.

## 5. Conjectured closed form

None that certifies. The best description of the dominant part, from the data:

V ≈ Re z + 0.65 log|z−1| + 0.275 log|z²−z+1| + λ₁₀(u) log|Φ₁₀(z)| + λ₃(u) log|z³−z²+1| + (nonreciprocal block, weight ≈ 0.07–0.09)

with λ₁₀ falling from 0.10 to 0.014 and λ₃ rising from 0 to 0.03 over [1/9, 1/3]. Without the block it fails by about 0.03, so it is a description, not a certificate.

## 6. Most promising next step

Find about **0.03 of scalar margin outside the test function**, uniformly for u ≥ 0.2. That is about 12% of e^v − 2 sinh C at u = 1/4. With it, a five-cyclotomic certificate (Φ₁, Φ₄, Φ₆, Φ₁₀, Φ₁₄, plus the cubic near 1/3) would close every row. Its weights are nearly constant in u, so it could plausibly be written as one formula. Candidate sources:
- the unused λ-shifted prefix contraction in the head estimate;
- a sharper pairing than tangenting at t₀;
- a stronger cross-pair kernel than Γ(w)·log cosh(uw) in (3), since the worst-case measure puts most of its mass at maximal outside height, where (1) and the diagonal terms are least sharp.

The alternative is a quantitative Fekete step: prove that the worst-case set has capacity below 1 in the weighted sense, then exclude the finite list of units by degree, trace and house. That turns the nonreciprocal block into an enumeration a reader can follow. But (d) shows the naive large-degree energy bound gives nothing, so it would need the small-degree arithmetic directly.

## Files

All in this folder: `load.py`, `anatomy.py` → [anatomy.txt](anatomy.txt); `table.py`; `sanity.py`, which checks the cap convention; `ablate.py` → [ablation.json](ablate.json); `eliminate.py`; `cover.py`; `dual.py`; `energy.py` and `energy_lp.py` → [energy16.log](energy16.log); `fitx.py` (`optimize.fit` with non-polynomial columns); `figs.py` → PNGs. Run from this folder with python-flint, NumPy, SciPy and matplotlib.
