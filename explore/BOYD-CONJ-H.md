# BOYD-CONJ-H: attacking Conjecture H; a generalised Theorem J that pushes Boyd's reciprocal range to κ ≤ 0.374 (Arb-certified)

> 2026-12-10, late morning (Vilnius time). Continuation of `explore/BOYD-RECIPROCAL.md` at the exec session's request: "attack Conjecture H directly at the Boyd radius".
> **Read:** BOYD-RECIPROCAL (Conjecture H, §4), KAPPA-BOUND §1–4 (Theorem K, spike structure (S)), SN-ATTEMPT §1.1 (chart), §2–3 (Theorem J and its Jensen proof), DUBININ-EXERCISE §1–3 (chart, convexity, certificates).
> **Scripts (Python, `%USERPROFILE%\.claude\math-venv`; scipy added tonight, logged in `tooling/INSTALLS.md`; run from `explore/`):** `boyd-conjh-lp.py` (linear program for the best test function), `boyd-conjh-curve.py` (threshold curve), `boyd-conjh-nested.py` (does the layer-cake relaxation lose?), `boyd-conjh-cap.py` (first float-with-margins check), **`boyd-conjh-arb.py` (the rigorous Arb ball-arithmetic check, python-flint)**, `boyd-conjh-test.py` (attack on the new inequality with random charts). Certificates and logs in `boyd-recip-out/` (`G-k037.npy`, `G-k0374.npy`, `G-k050.npy`, `G-k050c.npy`, `conjh-*.log`, `conjh-arb-*.log`).
> **Labels:** **[Proved]** complete argument here · **[Proved, given C + D]** uses the chart lemma (C) and Dimitrov's reduction (D), exactly the inputs of Theorems J and K · **[CAP-Arb]** computer-assisted proof in Arb ball arithmetic (rigorous up to the correctness of FLINT/Arb and of the script) · **[CAP-float]** floating point with explicit margins · **[Computed]** numerics only · **[Conjecture]** · **[Opinion]**.

## Verdict

1. **Conjecture H is not proved; Boyd's reciprocal half is not proved.**
2. **New theorem, Theorem J_G [Proved, given C, §2]:** Theorem J holds with log(λ − ζ) replaced by **any analytic test function G**. In the capacity-1 chart, with arc maxima h_k,
   **(1/n)·Σ_k M_G(h_k) ≥ −2π·Re G(1),  where M_G(h) = ∫₀^h osc_t Im G(s e^{it}) ds/s.**
   The proof is the Jensen argument of Theorem J with a one-line replacement of Lemma L. Theorem J is the case G = log(1 − ζ/λ).
3. **Consequence [Proved, given C + D; CAP-Arb, §3]: Boyd's bound n·log house(α) ≥ (3/2)·log θ₀ holds for every reciprocal α in which the off-circle conjugates make up at most 74.8% of all conjugates (κ ≤ 0.374).** The certificate is an explicit degree-24 polynomial G with dyadic coefficients. Its rigorous slack in Arb is 0.00735, against 2π (for κ ≤ 0.37 a second certificate has slack 0.0323). Before this, Theorem K gave κ ≤ 0.3518. **R2 shrinks from 0.3518 < κ < ½ to 0.374 < κ < ½**, and to 0.374 < κ < 0.4717 given Conjecture A (BOYD-RECIPROCAL Theorem 3.1).
4. **Side result [Proved, given C + D; CAP-Arb]:** every reciprocal algebraic integer α (not a root of unity) satisfies **n·log house(α) ≥ ¼·log 4.72 = 0.38795**. The rigorous slack is 0.0151; a second certificate gives 0.38607 with slack 0.0539. This beats our previous 0.3794 (KAPPA-BOUND) and the unrefereed 0.3723 (shou). It is not new in kind: it is the same method with a better test function. The method's ceiling here is about 0.388.
5. **The ceiling of this method [Computed, §4]:** optimising G over a converged basis gives threshold c_G(κ) = 0.388 (κ = ½), 0.400 (0.45), 0.413 (0.40), **0.421 (0.375)**, 0.430 (0.35). So the generalised Jensen method stops at about **κ ≈ 0.376**: at κ = 0.38 the optimum is 6.3128 with 24 monomials and 6.3086 with 48, both above 2π = 6.2832. The test showed that nested superlevel sets cost nothing, and the same method gives no gain for the general (non-reciprocal) Dimitrov constant (6.2797 vs 6.2835 at J's threshold). Closing the rest of R2 needs input this method does not see: the shape of H on an arc, or how the phases of consecutive arcs are linked.
6. **Interest [Opinion]:** the generalised Theorem J is a clean, checkable improvement. It turns the one-parameter family of Jensen test functions into a convex programme, and any future sharper per-arc lemma plugs into it. The new range κ ≤ 0.374 is a real but modest shrink of R2 (about 12% of its κ-width). Conjecture H itself (numerical margin ≥ 0.13) remains the target.

---

## 1. Setting (recalled)

- **(C) Chart lemma** [SN-ATTEMPT §1.1; cited classical exterior Schwarz–Christoffel map; converse in SN-ATTEMPT-PRELIM Claim 1.1]. A capacity-1 hedgehog is the complement of Φ(|w| > 1), with Φ(w) = w·∏(1 − zⱼ/w)^{pⱼ}. With qⱼ = n·pⱼ (Σqⱼ = 2n), F(w) = ∏(1 − w z̄ⱼ)^{qⱼ} is analytic in |w| < 1 and continuous on |w| ≤ 1. Also F(0) = 1, |F(e^{iu})| = H(u), and on each arc arg F is affine in u with slope n. Arc k carries spike k, and h_k = max_{arc k} H = (length of spike k)ⁿ.
- **(S) Spike structure for reciprocal α** [KAPPA-BOUND §1]. If d(K) ≥ 1 for Dimitrov's K, then after scaling to capacity 1 the arcs map injectively to the list:
  - k arcs with h ≤ x = R^{4n},
  - k arcs with h ≤ √x,
  - 2(n − 2k) arcs with h ≤ 1.
- **(D) Dimitrov's reduction** [cited as in KAPPA-BOUND §1]: d(K) < 1 and P₂ not a square ⇒ α is a root of unity. If P₂ is a square, pass to α², which keeps κ (KAPPA-BOUND §2 step 5).

## 2. Theorem J_G [Proved, given C]

**Theorem J_G.** Let G be analytic on a neighbourhood of the closed disc |ζ| ≤ max_k h_k (a polynomial is fine), with G(0) = 0. For a capacity-1 chart as in (C),

  (1/n)·Σ_k M_G(h_k) ≥ −2π·Re G(1),  M_G(h) := ∫₀^h osc_{t∈ℝ} Im G(s e^{it}) · ds/s,

where osc is max minus min over t. (The integrand is bounded near s = 0, because Im G(se^{it})/s → Im(G′(0)e^{it}).)

*Proof.*
1. **Mean value.** |F| ≤ max H = max h_k on the closed disc (maximum principle), so G∘F is analytic in |w| < 1 and continuous on the closed disc. Re G∘F is harmonic, so (1/2π)∫₀^{2π} Re G(F(e^{iu})) du = Re G(F(0)) = Re G(1).
2. **Arc by arc.** On arc k write F = H·e^{iψ}, with ψ affine of slope n. Substitute t = ψ(u), dt = n·du, and put v(t) = H(u(t)) ∈ [0, h_k]. Then ∫_{arc k} Re G(F) du = (1/n)·∫_{I_k} Re G(v(t)e^{it}) dt, where I_k is an interval (of any length).
3. **Layer cake.** Since G(0) = 0, Re G(v e^{it}) = ∫₀^{v} ∂_s Re G(s e^{it}) ds. Also ∂_s Re G(se^{it}) = Re(G′(se^{it})e^{it}) = (1/s)·∂_t Im G(se^{it}). By Fubini (the integrand is bounded),
   ∫_{I_k} Re G(v e^{it}) dt = ∫₀^{h_k} (1/s) ∫_{J_s} ∂_t Im G(s e^{it}) dt ds,  J_s = {t ∈ I_k : v(t) > s}.
4. **Each level.** J_s is an interval, because log H is strictly concave on each arc (SN-ATTEMPT §3.2 step 2) and ψ is monotone. For an interval [a, b], the inner integral is Im G(se^{ib}) − Im G(se^{ia}) ≥ −osc_t Im G(se^{it}). This holds for intervals of any length, since t ↦ Im G(se^{it}) is 2π-periodic. For empty J_s the inner integral is 0 ≥ −osc. Hence ∫_{arc k} Re G(F) du ≥ −M_G(h_k)/n.
5. Sum over the arcs and compare with step 1. ∎

- **Theorem J is the case** G = log(1 − ζ/λ) with λ > max h. There Im G(se^{it}) = arg(1 − (s/λ)e^{it}) has oscillation 2·arcsin(s/λ), so M_G(h) = m(h/λ) and −Re G(1) = log(λ/(λ − 1)).
- **Convexity.** M_G is convex in G (an oscillation is a max minus a min of linear functionals), and Re G(1) is linear. So choosing the best G is a convex programme; on a grid it is a linear programme (`boyd-conjh-lp.py`).
- **Checks [Computed, `boyd-conjh-test.py`].** On 400 random charts (N = 2–24 points, random weights, 2n ∈ (1, 24)):
  - the mean-value identity of step 1 holds to 3·10⁻⁶ (quadrature);
  - J_G with the κ = 0.37 certificate holds with minimum slack 1.31, i.e. no violation.
- **Nesting costs nothing [Computed, `boyd-conjh-nested.py`].** For the optimal G, the exact minimum over unimodal profiles (nested superlevel intervals, by dynamic programming) equals the relaxed bound of step 4 to 4 decimals at h = 1, √x and x. So the loss of the method is not in the layer cake.

## 3. The certificates: Boyd for reciprocal α with κ ≤ 0.374; uniform constant 0.38795

**Corollary 3.1 [Proved, given C + D].** Let G be as in Theorem J_G and 0 < κ₀ ≤ ½. Suppose Re G(1) < 0 and, with x_c > 0 and h₂ ≥ √x_c,

  (i) C(κ₀) := κ₀·[M_G(x_c) + M_G(h₂)] + 2(1 − 2κ₀)·M_G(1) < −2π·Re G(1), and
  (ii) M_G(x_c) + M_G(h₂) − 4·M_G(1) ≥ 0.

Then every reciprocal α (not a root of unity) with κ ≤ κ₀ has house(α)^{4n} ≥ x_c.

*Proof.*
1. Suppose R^{4n} < x_c. If d(K) ≥ 1, scale K to capacity 1.
2. By (S) and since M_G ≥ 0 is increasing in h: (1/n)·Σ_k M_G(h_k) ≤ κ·[M_G(x_c) + M_G(h₂)] + 2(1 − 2κ)·M_G(1) = C(κ). Here R^{2n} < √x_c ≤ h₂, and fewer arcs only lower the sum.
3. C(κ) = 2M_G(1) + κ·[M_G(x_c) + M_G(h₂) − 4M_G(1)] is non-decreasing in κ by (ii). So C(κ) ≤ C(κ₀) < −2π·Re G(1), contradicting Theorem J_G. Hence d(K) < 1.
4. Conclude with (D), including the induction for square P₂ (κ preserved). ∎

**The certificate [CAP, `boyd-conjh-cap.py`; log `boyd-recip-out/conjh-cap-k037.log`].**
- κ₀ = 0.37, x_c = 5.40432, h₂ = 2.3248.
- G(ζ) = Σ_{m=1}^{24} a_m (ζ/x_c)^m, with the a_m from the LP rounded to multiples of 2⁻⁴⁰ (`G-k037.npy`; Σ|a_m| = 14.1).
- **Exact checks (rational arithmetic):**
  - θ₀ < 1.3247179573 (the cubic is positive there);
  - 1.3247179573⁶ < x_c, so x_c > θ₀⁶ and ¼·log x_c > (3/2)·log θ₀ = B₀;
  - h₂² = 5.40470 ≥ x_c.
- **M_G bounds.** S = 6000 s-steps per piece on [0, 1], [1, h₂] and [h₂, x_c]; T = 32768 t-points.
  - Upper bound on each s-step: (grid oscillation at the left end) + Δt·Σ m|a_m|s^{m−1}x_c^{−m} (the Lipschitz error of the t-grid, both ends) + 2·Σ|a_m|(s_{i+1}^{m−1} − s_i^{m−1})x_c^{−m} (variation in s), plus 2·10⁻¹¹ for rounding.
  - Lower bounds are the same with the signs reversed; they are needed only for (ii).
- **Results:**
  - M_G(1) ≤ 1.953952, M_G(h₂) ≤ 4.435751, M_G(x_c) ≤ 9.714132;
  - Re G(1) = −1.000000000 (±10⁻¹¹);
  - **C(0.37) ≤ 6.251512 < 6.283185 ≤ −2π·Re G(1): slack 0.0317;**
  - (ii): M_G(x_c) + M_G(h₂) − 4M_G(1) ≥ 6.33 > 0.
  - A coarser run (S = 1500, T = 8192) also certifies, with slack 0.026, so the margins are stable.

**Rigorous version [CAP-Arb, `boyd-conjh-arb.py`; logs `boyd-recip-out/conjh-arb-*.log`].** The same bounds are recomputed in Arb ball arithmetic (96-bit, python-flint 0.9.0).
- G has exact dyadic coefficients (multiples of 2⁻⁴⁰) and the scale x_c is an exact rational.
- The t-grid values g_{s_i}(t_j) are Arb balls (cos and sin in Arb; one matrix product per s-step).
- The grid error uses a second-order bound: at a true maximum g′ = 0, and the nearest grid point is within Δt/2, so max g ≤ max over the grid + K₂Δt²/8 with K₂ = Σm²|a_m|s^{m−1}x_c^{−m} ≥ sup|g″|. The same holds for the minimum.
- The s-variation uses V_i as above.
- Floats are used only to take maxima, of endpoints rounded outward with nextafter.
- S = 3000–4000 steps per piece, T = 2048 grid points.

| certificate | κ₀ | x_c (¼·log x_c) | h₂ | rigorous slack in (i) | (ii) ≥ | gives |
|---|---|---|---|---|---|---|
| `G-k037.npy` | 0.37 | 5.40432 (0.4217997 > B₀) | 2.3248 | 0.03227 | 6.33 | Boyd for κ ≤ 0.37 |
| `G-k0374.npy` | 0.374 | 5.40432 (0.4217997 > B₀) | 2.3248 | **0.00735** | 6.33 | **Boyd for κ ≤ 0.374** |
| `G-k050.npy` | ½ | 4.6847 (0.386075) | 2.1645 | 0.05386 | 4.70 | n·log house ≥ 0.38607, all reciprocal α |
| `G-k050c.npy` | ½ | 4.72 (0.387952) | 2.1726 | **0.01509** | 4.78 | **n·log house ≥ 0.38795, all reciprocal α** |

Exact rational checks in the script: θ₀ < 1.3247179573 < (x_c)^{1/6} for the Boyd certificates, and h₂² ≥ x_c.

**Theorem 3.2 [Proved, given C + D; CAP-Arb].** Every reciprocal algebraic integer α of degree n, not a root of unity, with at most 0.748·n conjugates off the unit circle (κ ≤ 0.374), satisfies **n·log house(α) ≥ ¼·log 5.40432 > (3/2)·log θ₀**. In particular Boyd's bound holds for these α.

**Theorem 3.3 (uniform reciprocal constant) [Proved, given C + D; CAP-Arb].** Every reciprocal algebraic integer α (not a root of unity) has **n·log house(α) ≥ ¼·log 4.72 = 0.38795**.

**What the certificates rest on:**
- the chart lemma (C) and Dimitrov's reduction (D), as for Theorems J and K;
- the proof of Theorem J_G (§2, one author, no referee yet);
- FLINT/Arb and the ~120-line script `boyd-conjh-arb.py`.

The first, float-with-margins check (`boyd-conjh-cap.py`) agrees to 10⁻³. Not Lean.

## 4. How far the method goes, and where it stops [Computed]

| κ | Theorem K (J only) c(κ) | best J_G threshold c_G(κ) (LP, D = 16, T = 192) | needed |
|---|---|---|---|
| 0.50 | 0.379 | 0.388 | 0.4218 |
| 0.45 | 0.391 | 0.400 | 0.4218 |
| 0.40 | 0.405 | 0.413 | 0.4218 |
| 0.375 | ≈ 0.413 | 0.421 | 0.4218 |
| 0.35 | 0.4218 (κ* = 0.3518) | 0.430 | 0.4218 |

(`boyd-conjh-curve.log`. The coarse t-grid slightly flatters the LP; the certified values of §3 are the ones to quote.) The LP value at κ = 0.4 converges as the basis grows: 6.4344 (logs + 10 monomials), 6.4394 (24 monomials), 6.4360 (40 monomials). So **c_G(κ) is essentially the ceiling of "Jensen + per-arc worst unimodal profile"**, and it crosses B₀ near κ = 0.375.

**Why it stops [Opinion, supported by the convergence above].** By LP duality, the best G corresponds to an adversary that picks each arc's profile and phase independently. Shapley–Folkman makes the convexified version exact when there are many arcs. So no single test function, and no linear combination of the Jensen identities, can do better. To reach Conjecture H one has to use information that is not per-arc:
- (a) **the shape of H on an arc:** log H = Σ qⱼ log|2 sin((u − xⱼ)/2)|, not an arbitrary log-concave profile;
- (b) **phase coupling:** consecutive arcs' argument intervals are linked by jumps of −πq_{k+1};
- (c) **the angle coupling of Dimitrov's spikes:** P₄ spikes at twice the angles of P₂ spikes. In BOYD-RECIPROCAL exp4 this makes actual configurations markedly worse than the free worst case.

None of these was made to work tonight.

**Other routes from the brief, assessed:**
- *Pull-back z ↦ z^m symmetry:* reduces only Z_m-symmetric configurations (SN-ATTEMPT §1.4). Actual α are not symmetric, so it cannot give a theorem for R2. [Opinion]
- *Convexity in angles + dual certificates (DUBININ-EXERCISE):* that method is for a fixed small number of spikes (four) and handles all angles at once for fixed harmonic-measure patterns. R2 involves unboundedly many spikes, so a box search over patterns does not scale. Its useful idea, certificates via convex duality, is what Theorem J_G's LP implements in a form that is uniform in n. [Opinion]
- *n → ∞ limit:* the J_G inequality is already uniform in n, and so is the ceiling. A limit argument would need equidistribution at the 1/n scale, which is not available (BOYD-RECIPROCAL §2). [Opinion]

## 5. What remains, exactly

| κ range (reciprocal α of degree > 40 with a conjugate on the circle and a non-real one off it) | status |
|---|---|
| κ ≤ 0.374 | **Boyd proved** (Theorem 3.2; given C + D; CAP-Arb). Also κ-any with all off-circle conjugates real: Theorem K-real (given J). |
| 0.374 < κ < 0.4717 | **open.** Conjecture H would close it (numerical margin ≥ 0.13 in n·log cap). The generalised Jensen method cannot: its ceiling is κ ≈ 0.376. |
| 0.4717 ≤ κ < ½ | Boyd given Conjecture A (BOYD-RECIPROCAL Thm 3.1); open otherwise. |
| κ = ½ (no circle conjugates) | Boyd proved (Pritsker 2021, 0.4407). |
| degree ≤ 40 | Boyd verified by computer (BOYD-VERIFY). |

The dependencies of the proved rows: the chart lemma (C) (classical Schwarz–Christoffel; converse written in SN-ATTEMPT-PRELIM Claim 1.1), Dimitrov's reduction (D) (cited), Theorem J_G (§2, unrefereed), and the Arb certificates.

**What was tried to go beyond κ ≈ 0.376, and why it failed [Computed / Opinion]:**
- **Richer test functions:** 24 → 48 monomials, plus logarithms with complex poles. The LP optimum converges (6.3128 → 6.3086 at κ = 0.38), so no analytic G does better.
- **Exact unimodal profiles instead of the layer-cake relaxation:** identical to 4 decimals.
- **Adding c·log|ζ| (admissible because F has no zeros):** for c < 0 the adversary puts the length budget on the long arcs, where log v ≈ log x, and the term loses. For c > 0 the logarithmic singularities at the arc ends cost about q·L·log n, which grows with n.
- **Superharmonic test functions** (point masses inside F(D)): the adversary's profiles avoid the mass. No gain found.
- **Conclusion:** per-arc information plus the Jensen identities is exhausted at κ ≈ 0.376.

**Next step [Opinion]:** a per-arc lemma that uses the log-sine shape of H, or the phase coupling between consecutive arcs (jumps −πq_{k+1}). Either is new information, and the LP of §4 would turn it directly into a larger κ-range. The other route is Conjecture A, which by itself gives κ ≥ 0.4717.

## 6. Third round: trying to add what the generalised Jensen method does not see

The exec session asked for three things: (a) a sharper per-arc lemma using the shape of H; (b) linking the phases of consecutive arcs; (c) the n = 2 Conjecture A machinery. **None of the three pushed κ past 0.374.** What was established:

**(a) Shape of H on an arc.**
- *Curvature bound [Proved].* In t-units (t = nu) on arc k,
  (log v)″(t) = −(1/n²)·Σⱼ qⱼ/(4 sin²((u − xⱼ)/2)) ≤ −(q_k/D_k(t)² + q_{k+1}/D_{k+1}(t)²)·(1 + o(1)),
  where D are the t-distances to the arc's two endpoints. (Use sin y ≤ y on the two endpoint terms and drop the others.) This is free of n, but it depends on the endpoint weights q: with small q at both ends the bound is void. The uniform part, −Σq/(4n²) = −1/(2n), tends to 0.
- *The natural n-free shape lemma is false [Computed, `boyd-conjh-shape.py`, `boyd-recip-out/conjh-shape.log`].* The candidate (Λ) says that on an arc with maximum h, the superlevel set {v > s} has t-length ≤ 2·arccos(1 − (h − s)/2), with equality for the alternating star |2 cos t + c|. If true, it would forbid the flat-topped profiles the LP adversary uses. It fails badly on random charts:
  - an arc with h = 1.015 has {v > 0.1h} of t-length 10.5, against Λ = 1.99 (two spikes, Σq = 26);
  - with h ≥ 0.5 the worst ratio is 5.7.
  So arcs with moderate maxima can be long and flat in t-units, and no lemma depending only on (h, s) can help. A correct lemma would have to involve the endpoint weights q (and through them the angles between spikes), i.e. be a global statement about the chart.

**(b) Phase linking [Proved, short].** Consecutive arcs' t-intervals satisfy a_{k+1} = b_k − π·q_{k+1}, with Σ πq = Σ L = 2πn. Two facts make this constraint vacuous against the per-arc adversary:
- an arc can carry an "idle" stretch where v is small, which costs nothing in Theorem J_G;
- the low-level cost at a junction is ≈ 2|G′(0)|·s·|sin(πq_{k+1}/2)|, which is maximal for every odd q, and odd q's can meet any average Σq/N ≥ 1.
So phase linking only helps together with a lower bound on v away from the arc ends, which is (a) again.
- *The Dimitrov coupling (P₄ spikes at twice the angles of P₂ spikes)* constrains the angles, i.e. the q's. Theorem J_G sees no angles at all, so this information can enter only through a chart lemma of type (a).

**(c) Conjecture A machinery [Opinion, after reading DUBININ-EXERCISE §2–6].** The convexity-in-angles plus dual-certificate method is built for a fixed small number of spikes (four). It reduces Dubinin's n = 2 exercise to a three-parameter box search, and even there it leaves three tubes (equal-length star, alternating crosses, b/a → 0) where the inequality is tight to second order and only numerics exist. Conjecture A for general n, which is what would give κ ≥ 0.4717, needs a uniform-in-n argument; this method does not supply one. I did not attempt it.

**Status after round 3:** unchanged. Proved (given C + D + Theorem J_G, Arb): κ ≤ 0.374. Open: 0.374 < κ < ½. The obstruction is now precise: **any improvement must bound the arc profiles using the endpoint weights q (the spike angles) and not only the arc maxima.** This is the same obstruction SN-ATTEMPT §6 met for Conjecture A ("a test function that sees where the spikes are").

## 7. Fourth round: the DUBININ-EXERCISE machinery (convexity in q + dual certificates) for many spikes

**Result: the machinery generalises cleanly, but only configuration by configuration. It gives no certificate that is uniform in the number of spikes, and R2 needs one (degree > 40, so ≥ 2(n − k) > 48 arcs). κ stays at 0.374.**

**7.1 Generalisation [Proved].** Fix chart points x = (x₁, …, x_N) and write L(u, y) = log|2 sin((u − y)/2)|. For a type assignment (arc i must satisfy h_i ≤ T_i, where T_i ∈ {x, √x, 1} with the counts of (S)):
- *Prop 2′ (convexity).* log h_i(q) = max_{u ∈ arc i} Σⱼ qⱼ L(u, xⱼ) is convex and piecewise linear in q. So the set of admissible weights Q(x) = {q ≥ 0, Σq = 2n, log h_i(q) ≤ log T_i ∀i} is convex.
- *Lemma C′ (certificate).* If there are finite measures ν_i ≥ 0 on the closed arcs, not all zero, with
  Σ_i ∫ log T_i dν_i < 2n · minⱼ Σ_i ∫ L(u, xⱼ) dν_i(u),
  then Q(x) is empty. *Proof:* for q ∈ Q(x), Σ_i ν_i(arc)·log T_i ≥ Σ_i ∫ log H dν_i = Σⱼ qⱼ Σ_i ∫ L(u, xⱼ) dν_i ≥ 2n·minⱼ(…), using H ≤ h_i ≤ T_i on arc i, then q ≥ 0 and Σq = 2n. ∎ The four-spike Lemma C is the case where each ν_i is two point masses, with the exp-tangent step added because the four-spike target is a sum h₍₁₎ + h₍₃₎ rather than a product of bounds.
- *Converse [Proved, sketch: Sion's minimax].* Restrict ν_i to compact sub-arcs, where L is continuous. The pairing (q, ν) ↦ Σ_i ∫ (Σⱼ qⱼ L − log T_i) dν_i is linear in each variable over compact convex sets. So Q(x) = ∅ exactly when a certificate exists, up to the endpoint limit. Hence **Conjecture H ⟺ for every finite x and every admissible type assignment there is a certificate (ν_i).**
- *Monotonicity.* As in DUBININ-EXERCISE, the certificate inequality is monotone in the values L(u, xⱼ), so lower bounds on L over a box of chart points certify the whole box.

**7.2 Why this does not give a proof for R2 [Proved count + Opinion].**
- *Dimension.* The box search runs over harmonic-measure patterns: N − 1 continuous parameters plus the type assignment. For R2, N ≥ 49. At N = 4, DUBININ-EXERCISE needed ~4·10⁵ boxes, and still left a 0.5-rad tube around the equality family uncovered. A box search in dimension ≥ 48 is hopeless.
- *Uniform rules.* A proof for all n needs a rule x ↦ (ν_i) with uniformly controlled potential minⱼ Σ_i ∫ L(u, xⱼ)dν_i. The natural rules fail:
  - **ν = arc-length measure:** the potential is identically 0, which only gives Σ_i ℓ_i log h_i ≥ 0. That is far too weak; the adversary puts the length on the long arcs.
  - **point masses at arc maxima weighted by arc length:** the potential at xⱼ picks up μ·log(distance to the nearest maximum) from both neighbours, about −(log N)/N each. Multiplied by 2n, this gives a right-hand side of order −log n, so the certificate degrades with n.
  - A uniform rule would have to make potentials of point-like measures bounded below at the chart points, uniformly in arbitrary point configurations. That is a discrete-energy statement of the same difficulty as Conjecture H.
- *The one uniform certificate we have, Theorem J_G, is of a different kind.* It uses analyticity (F, not just |F|) and pays for it by ignoring the angles q. The log-linear certificates of 7.1 see the angles but not the argument of F. Combining them would need one inequality mixing Re G(F) with log|F| against a non-Lebesgue measure. I found no such mixed mean-value identity: only Lebesgue measure turns ∫ log|F| into an identity.

**7.3 A numerical by-product (not run).** For a fixed x, Lemma C′ gives an exact LP test of Conjecture H, with angles free. That would be a stronger numerical check than the capacity-solver searches of BOYD-RECIPROCAL exp7. I did not run it; it would add evidence, not proof.

**Status: unchanged.** Proved (given C + D + Theorem J_G; Arb): κ ≤ 0.374. Open: 0.374 < κ < ½. **What a proof of the rest needs:** a certificate rule that is uniform in the number of spikes and uses the angles q. Equivalently, a mixed Jensen-type identity combining the analytic and the product structure of the chart. This is the open core of Conjecture A as well.

## 8. Fifth round: a mixed Jensen identity, and the exact LP test

### 8.1 Mixed identities [Proved, short; negative]

- **Poisson-weighted means cannot work alone.** For |w₀| < 1, (1/2π)∫P_{w₀}(u)·Re G(F(e^{iu})) du = Re G(F(w₀)), and (1/2π)∫P_{w₀}·log H du = log|F(w₀)|. So the Poisson means fix |F(w₀)| but not its argument.
  - With G(0) = 0, the mean value over any circle |ζ| = ρ is 0, so max_θ Re G(ρe^{iθ}) ≥ 0.
  - The per-arc lower bounds of Theorem J_G are ≤ 0.
  - Hence a Poisson-weighted version of J_G never yields a contradiction for w₀ ≠ 0. The anchor F(0) = 1 is essential, and only Lebesgue measure has it.
- **Adding log|F| with arc-dependent weights c_i** (admissible because F has no zeros in the disc):
  - Σ_i c_i ∫_{arc i} log H du = Σⱼ qⱼ·Σ_i c_i Λ_{ij}, with Λ_{ij} = ∫_{arc i} L(u, xⱼ) du, which is ≥ 2n·minⱼ Σ_i c_i Λ_{ij}.
  - This is exactly Lemma C′ with ν_i = c_i·(arc-length measure on arc i). With equal c_i it reduces to the identity ∫log H = 0.
  - So the "mixed" functional splits into two separate necessary conditions: J_G (configuration-free, uses arg F) and Lemma C′ (configuration-dependent, uses the angles). Its strength comes only from coupling the adversary's worst profiles to the x, q it must choose to satisfy Lemma C′. That coupling is the full extremal problem again.
  - I found no single inequality, uniform in the configuration, that combines them. **The mixed identity the brief asks for was not found;** the forms tried reduce to the two known ones.
- **Four spikes (Conjecture A, n = 2):** J_G alone cannot settle it. At κ = ½ its threshold is 0.388, against the sharp 0.4457 that Dubinin's Exercise 4.4(7) needs. The four-spike certificates of DUBININ-EXERCISE are configuration-dependent and leave the tube around the alternating crosses. Nothing new here.

### 8.2 The exact LP test of Conjecture H [Computed, `boyd-conjh-exactlp.py`; logs `boyd-recip-out/exactlp-*.log`]

For fixed chart points x and a type assignment (L = R⁴-spike, S = R²-spike, U = unit spike), Lemma C′ makes the angles q a linear programme. δ = min over q of max_i (log h_i − log T_i) at the Boyd radius equals −n·log cap of the worst hedgehog with those harmonic measures and that type order. Conjecture H ⟺ δ > 0 everywhere. Sampling u inside arcs (M = 40, rechecked with M = 200) only lowers δ. An outer adversarial search runs over x and the assignment (420 s each).

| n, k (κ) | N spikes | equally spaced x, even order | smallest δ found | worst order found |
|---|---|---|---|---|
| 2, 1 (½) | 2 | 0.541 | **0.0769** (Conjecture A value 0.0767 ✓, validation) | LS |
| 10, 5 (½) | 10 | 0.541 | 0.0887 (search did not quite reach the alternating star) | SSSSLLLSLL |
| 20, 9 (0.45) | 22 | 0.575 | 0.1725 | LSULULLLUSSLLUSLSSSSSL |
| 12, 5 (0.417) | 14 | 0.605 | 0.1751 | SULSSULSULSLUL |
| 10, 4 (0.40) | 12 | 0.622 | 0.1925 | LUSLUULSSLUS |
| 20, 8 (0.40) | 24 | 0.622 | 0.2170 | SSULUSLLUSULUSULSLUUSLSL |
| 8, 3 (0.375) | 10 | 0.799 | 0.2092 | LUSULSULUS |
| 16, 6 (0.375) | 20 | 0.799 | 0.2354 | LUSSLSULUSLUSULSULUU |

- **Every search stays well above 0:** δ ≥ 0.17 for κ ≤ 0.45, i.e. n·log cap ≤ −0.17 at the Boyd radius.
- This agrees with the free-direction capacity searches (BOYD-RECIPROCAL exp7: −0.13 to −0.24). Those found somewhat lower δ at κ = 0.45 (0.131), so neither search is exhaustive.
- The validation case n = 2 reproduces Conjecture A's alternating-star value to 2·10⁻⁴.
- **Evidence only:** local searches, n ≤ 20.

**Status after round 5: unchanged.**
- Proved (given C + D + Theorem J_G; Arb): κ ≤ 0.374. Open: 0.374 < κ < ½.
- The evidence for Conjecture H is stronger: two independent search methods, margin ≥ 0.13 in n·log cap.
- The missing piece is unchanged: a configuration-uniform inequality that uses both arg F (as J_G does) and the angles q (as Lemma C′ does).
