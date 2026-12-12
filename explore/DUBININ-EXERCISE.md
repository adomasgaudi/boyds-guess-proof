# DUBININ-EXERCISE: Dubinin's Exercise 4.4(7), the four-spike case of Conjecture A

> 2026-12-08, 21:13 – 23:10 Vilnius time. Session "Proof - Dubinin Exercise", model Opus 5.5, no subagents. Independent of the parallel Fable session (`explore/DUBININ-EXERCISE-FABLE.md`; only its header and verdict were glanced at, after the main work here was done).
> Read first: `AGENT-ONBOARDING.md`, `explore/DUBININ-SOURCES-2.md`, `explore/DIMITROV-CONSTANT.md`, `explore/TWO-LENGTH-PROOF.md` (TLP), `explore/SN-ATTEMPT.md` §1–2, §4–6, `explore/DIMITROV-CONSTANT-CHECK.md`.
> Scripts (Node, in `explore/`, all new code): `dubinin-ex-chart.js` (exterior-map chart), `dubinin-ex-mx.js` (minimum over weights), `dubinin-ex-condenser.js` (finite-R boundary-element solver), `dubinin-ex-crosscheck.js` (chart vs boundary elements), `dubinin-ex-checks.js` (one attack per lemma), `dubinin-ex-local.js` (Hessians at the equality cases), `dubinin-ex-cap.js` (box-by-box certificate check).
> Labels: **[Proved]** complete argument written here · **[Cited]** with source · **[CAP]** computer check over boxes with explicit floating-point margins (not interval arithmetic) · **[Computed]** numerics only · **[Conjecture]**.

## Verdict

**Not proved. Partway, with a clear shape.** The exercise is still open after this session. No counterexample, for the capacity version or the finite-R (condenser) version.

What is new here, in plain words:

1. **The exercise, cleanly restated [Proved].** For R = ∞ (capacity), Dubinin's question for all directions and both cyclic orders is equivalent to one inequality for *every* four-spike hedgehog, with no length pattern assumed: **cap(K)² ≤ (L₍₁₎² + L₍₃₎²)/4**, where L₍₁₎ ≥ L₍₂₎ ≥ L₍₃₎ ≥ L₍₄₎ are the spike lengths sorted (largest plus *third* largest). (§2; the Fable session found the same form independently.)
2. **Convexity in the angles [Proved].** Fix the capacity and the harmonic measures of the four spikes (seen from ∞). Then the log of each spike's length is a convex function of the four angles between neighbouring spikes (§3). So for each fixed "harmonic-measure pattern" the exercise becomes a convex problem, with an exact dual (a finite "certificate": four points and four masses) (§3, Lemma C).
3. **A new four-length family where it is proved [Proved].** If opposite spikes carry equal harmonic measure (ω₁ = ω₃ and ω₂ = ω₄), then **cap(K)² ≤ (L₁L₃ + L₂L₄)/4**, stronger than needed; it includes configurations with four different lengths. The proof squares the exterior map (a Graeffe-type "norm" map that keeps capacity) and lands on the two-spike case (§4). Within the exercise's own length pattern (a, a, b, b) this family turned out to be only the centrally symmetric configurations, which were already known; so it does not by itself advance the exercise (§4, check).
4. **Computer check away from the equality cases [CAP].** Using item 2's certificates, box by box over the three-dimensional space of harmonic-measure patterns, the inequality is checked for **all** angles at once outside a neighbourhood of the equality set: for the alternating split, outside a tube of radius 0.51 rad around the family of alternating crosses; for the clustered order only farther than 1.64 rad from its equality cases (§5). Floating point with margins, not interval arithmetic. Inside the tube it is checked only numerically (Hessians, §6).
5. **The finite-R version [Computed only].** A new boundary-element solver (exact to 12 digits on closed forms) finds the alternating cross minimising the inner radius in every tested case (§7). None of the chart arguments extends to finite R, because the slit disc is not simply connected.

**Where it stops, precisely.** Three local statements are verified only numerically: (L1) the equal-length star, (L2) a tube around the family of alternating crosses, (L3) the limit b/a → 0 (two opposite long spikes, two vanishing ones). In each, the inequality is tight to second order, so the box check cannot reach it; a proof needs either rigorous second-order bounds (interval arithmetic on Hessians, uniform in the family parameter) or an exact local identity. Everything else (the global part) is reduced to the box check, which uses floating point with margins, not interval arithmetic.

**What a specialist would need to check:** §2 (equivalence), Lemma C, Prop 3, and whether the chart lemma (cited from SN-ATTEMPT §1.1) has a textbook reference.

---

## 1. Setting

- K = four segments from 0 (a hedgehog). Lengths L₁…L₄ in cyclic order. cap = logarithmic capacity = transfinite diameter.
- **Exercise (R = ∞), after inversion [Cited: DUBININ-SOURCES-2 Verdict 1].** Two spikes of length a, two of length b ≤ a, any directions: cap K ≤ ((a² + b²)/4)^{1/2}, equality for the alternating cross.
- **Chart [Cited: TLP Lemma 1.4, SN-ATTEMPT §1.1 with the converse in SN-ATTEMPT-PRELIM Claim 1.1].** Every four-spike hedgehog of capacity 1 is Ĉ ∖ Φ({|w| > 1}) with Φ(w) = w·∏ⱼ(1 − zⱼ/w)^{pⱼ}, zⱼ = e^{ixⱼ}, pⱼ > 0, Σpⱼ = 2. Arc k = (x_k, x_{k+1}) goes onto spike k; the angle between spikes k−1 and k is πp_k; and with qⱼ = 2pⱼ (Σq = 4) and H(u) = ∏ⱼ|2 sin((u − xⱼ)/2)|^{qⱼ}, the squared length of spike k is **h_k = max of H on arc k**. The arc length g_k = |arc k| is 2π times the harmonic measure of spike k at ∞.
  - *Independent check [Computed, `dubinin-ex-crosscheck.js`]:* for three non-symmetric configurations, capacity from this chart (Newton solve for the xⱼ, residual < 10⁻¹⁵) agrees with the boundary-element solver of §7 in the R → ∞ limit: relative gap 1.6·10⁻⁴, 1.4·10⁻⁵, 1.0·10⁻⁶ at s = 0.08, 0.04, 0.02 (decreasing like the finite-R correction), ~10⁻⁷ at s = 0.01 (solver resolution).

## 2. The sorted form [Proved]

**Proposition 1.** The following are equivalent:
- (E) the exercise for R = ∞, all directions;
- (S) every four-spike hedgehog satisfies cap(K)² ≤ (L₍₁₎² + L₍₃₎²)/4;
- (C) every chart satisfies h₍₁₎ + h₍₃₎ ≥ 4;
- (C′) every chart satisfies max_A h + max_B h ≥ 4 for each of the three splits of the four arcs into two pairs {A, B}.

*Proof.* (S) ⇒ (E): with lengths a, a, b, b the sorted values give L₍₁₎ = a, L₍₃₎ = b. (E) ⇒ (S): lengthen the two longest spikes to L₍₁₎ and the two others to L₍₃₎, keeping directions; the new set K′ ⊇ K is of the exercise's type (two of length L₍₁₎, two of L₍₃₎, any directions, either cyclic order), and capacity is monotone. Coinciding directions are limits (capacity is continuous for connected compacts in the Hausdorff metric). (S) ⇔ (C) by scaling to capacity 1 (h = L²). (C) ⇔ (C′): over the three splits, the smallest value of max_A h + max_B h is obtained by putting the two largest h in the same pair, and equals h₍₁₎ + h₍₃₎. ∎

Splits: "alternating" {1,3 | 2,4} and the two "clustered" {1,2 | 3,4}, {1,4 | 2,3}.

**Equality cases** (all in the closure of the chart space): the alternating family q = (1,1,1,1), x = (−α/2, α/2, π − α/2, π + α/2), α ∈ (0, π), where H = |w⁴ + c w² + 1|, h = (2 + c, 2 − c, 2 + c, 2 − c), c = −2 cos α [Proved, TLP Thm 2 in chart form]; it passes through the regular star (α = π/2, the equal-length case, where every split is tight) and ends at the segment (α → 0 or π: two opposite spikes of length 2, two of length 0).

## 3. Convexity in the angles, and certificates

**Proposition 2 [Proved].** For fixed chart points x, each log h_k = max_{u ∈ arc k} Σⱼ qⱼ log|2 sin((u − xⱼ)/2)| is a maximum of linear functions of q, hence convex in q; so G = max_A h + max_B h is convex in q on the simplex {q ≥ 0, Σq = 4}.
Meaning: fixing the capacity and the four harmonic measures, the log-lengths are convex in the four angles πqⱼ/2.
*Check [Computed, `dubinin-ex-checks.js`]:* midpoint convexity over 3000 random pairs: minimum defect +8.4·10⁻¹⁰ (≥ 0).

**Lemma C (certificate) [Proved].** Fix x and a split {A = (a₁, a₂), B = (b₁, b₂)}. Take points u_i in arc i, w, v ∈ [0, 1], M, N ≥ 0, and put L_{ij} = log|2 sin((u_i − xⱼ)/2)|,
a_j = w L_{a₁j} + (1 − w) L_{a₂j}, b_j = v L_{b₁j} + (1 − v) L_{b₂j},
D = M(1 − log M) + N(1 − log N) + 4 minⱼ (M aⱼ + N bⱼ).
Then **max_A h + max_B h ≥ D for every weight vector q.**
*Proof.* max_A h ≥ w H(u_{a₁}) + (1 − w) H(u_{a₂}) ≥ exp(⟨q, a⟩) by convexity of exp; same for B. For every real s and M > 0, e^s ≥ M(1 − log M) + Ms (tangent line). Finally ⟨q, Ma + Nb⟩ ≥ 4 minⱼ(Maⱼ + Nbⱼ) because q ≥ 0, Σq = 4. ∎
- **Strong duality [Computed]:** with u_i at the arc maxima for the minimising q and optimal (w, v, M, N), D equals min_q G to 10⁻⁷ in every case tried (`_tmp` runs recorded in §8 row C2). So a certificate with D ≥ 4 exists exactly when the exercise holds at x.
- **D is increasing in every L_{ij}.** A lower bound for each L_{ij} over a box of chart points gives a lower bound for D over the whole box and *all q at once*. That is what makes §5 possible.
- **Fixed-point certificates do not work globally [Computed]:** arc midpoints with equal masses fail near the segment end (min 3.9923); the four points u₀ + kπ/2 fail off the family (3.96 at distance 0.1). The certificate must follow the real arc maxima.

## 4. Opposite spikes with equal harmonic measure

**Lemma S (squaring the chart) [Proved; Graeffe-type, likely known].** For a capacity-1 hedgehog with chart (x, p), Φ₂(ζ) := −Φ(√ζ)Φ(−√ζ) = ζ·∏ⱼ(1 − zⱼ²/ζ)^{pⱼ}. So Φ₂ is the chart map of a capacity-1 hedgehog K₂ with points zⱼ² (equal points merge, weights add), and the spike of K₂ over a K₂-arc J has length max_{u: e^{2iu} ∈ J} |Φ(e^{iu})|·|Φ(−e^{iu})|.
*Proof.* (1 − z/w)(1 + z/w) = 1 − z²/w², and Φ(w)Φ(−w) = −w²∏(1 − zⱼ²/w²)^{pⱼ}; Σpⱼ = 2 gives the chart form; |Φ₂(e^{2iu})| = |Φ(e^{iu})||Φ(e^{i(u+π)})|. ∎
*Check [Computed]:* arc maxima of K₂ vs direct maximisation of H(u)H(u+π), 200 random charts: relative gap ≤ 6.8·10⁻⁶ (sampling error).

**Proposition 3 [Proved].** If the chart points are two antipodal pairs (x₃ = x₁ + π, x₄ = x₂ + π; equivalently ω₁ = ω₃ and ω₂ = ω₄ for the harmonic measures of opposite spikes), then **cap(K)² ≤ (L₁L₃ + L₂L₄)/4**, hence (S) holds for K.
*Proof.* Normalise cap K = 1. K₂ has two points z₁², z₂² (weights p₁+p₃, p₂+p₄): a two-spike hedgehog of capacity 1. Its first spike comes from u ∈ arc 1, where |Φ(e^{iu})| ≤ L₁ and u + π ∈ arc 3, |Φ(e^{i(u+π)})| ≤ L₃; so its length is ≤ L₁L₃; likewise the second ≤ L₂L₄. Two spikes at any angle: cap ≤ (ℓ₁ + ℓ₂)/4 [Proved, TLP Thm 1, a 1-Lipschitz fold]. So 4 ≤ L₁L₃ + L₂L₄. Sorted: L₁L₃ + L₂L₄ ≤ L₍₁₎L₍₂₎ + L₍₃₎L₍₄₎ ≤ L₍₁₎² + L₍₃₎² (rearrangement, then L₍₂₎ ≤ L₍₁₎, L₍₄₎ ≤ L₍₃₎). ∎
- *Check [Computed]:* 20 000 random antipodal charts: min L₁L₃ + L₂L₄ = 4.00014, min h₍₁₎ + h₍₃₎ = 4.0020.
- *Honest scope [Computed]:* with lengths a, b, a, b imposed, a search found only charts with q₁ = q₃, q₂ = q₄, i.e. centrally symmetric hedgehogs (already known: TLP §1.4 / SN-ATTEMPT §1.4). The gain is for four unequal lengths only.
- Not true in general: the clustered pattern (a, a, b, b in cyclic order) with b → 0 and the long spikes opposite violates cap² ≤ (L₁L₃ + L₂L₄)/4 = ab/2.

Also used: **equal angles (q ≡ 1)** is TLP Thm 3 [Proved there by dissymmetrization]. A two-line proof for the alternating split [Proved]: H = |T| with T(u) = e^{−iγ}e^{−2iu}P(e^{iu}) a real trigonometric polynomial with leading part 2cos(2u − φ), positive on arcs 1, 3 and negative on 2, 4; then max T ≤ max_A h, −min T ≤ max_B h, and, with u₀ = φ/2, T(u₀) + T(u₀ + π) − T(u₀ + π/2) − T(u₀ + 3π/2) = 8 (the degree ≤ 1 part cancels), so 2·max T − 2·min T ≥ 8, i.e. max_A h + max_B h ≥ 4.

## 5. Box-by-box check away from the equality set [CAP]

**Domain.** Chart points up to rotation = arc-length vectors g = (g₁, g₂, g₃, g₄), gₖ ≥ 0, Σ = 2π (harmonic-measure patterns). The weights q are not gridded: Lemma C covers all q at once.

**Method (`dubinin-ex-cap.js`).** Symmetry reduction (alternating split: dihedral group of order 8, domain g₁ = max, g₂ ≥ g₄; clustered: Klein group, g₁ = max). Boxes of a 16³ grid, halved until certified or narrower than a minimum width. In each box: build a certificate at the centre (minimise G over q numerically, take the arc maxima uᵢ as fixed fractions λᵢ of their arcs, optimise w, v, M, N); then bound each L_{ij} from below over the box using the exact linear form uᵢ − xⱼ = Σ_{k<i} g_k − Σ_{k<j} g_k + λᵢgᵢ; certified if the resulting D ≥ 4 + 10⁻⁹. Variants with dropped masses are also tried (tiny arcs carry no mass).
**Rigour.** Only the final check matters; the certificate search is heuristic. Floating point: each L lower bound is lowered by 10⁻¹², the test has margin 10⁻⁹; Math.sin/log in V8 are accurate to about 1 ulp. **Not interval arithmetic**: an interval re-run would be needed to call this a computer proof.

**Results** (minimum box width 0.01 rad; runs of 2026-12-08, ~22:10–22:46 Vilnius; logs reproduced by `node explore/dubinin-ex-cap.js alt 0.01 <slice>` for slices 3-5, 6-7, 8-8, 9-15; output `dubinin-ex-cap-alt-*.json`).
- **Alternating split:** 92 291 boxes certified, 83 176 not. Every uncertified box centre lies within Euclidean distance **0.494** (in g, radians) of the equality set (the alternating family plus its two segment ends), so with half-diagonals the uncovered set lies within **0.51** of it. **Outside that tube, every hedgehog satisfies max(h₁,h₃) + max(h₂,h₄) ≥ 4, for all angles, [CAP].**
- **Clustered split** (slices 3-5, 6-7, 8-15, ~22:47–22:59 Vilnius): 130 281 boxes certified, 46 947 not; uncertified centres lie up to **1.62** rad from the equality set (equal-length star, segment ends). Weak: the clustered split has a broad shallow valley (min over weights − 4 is only 0.07–0.12 at distance ~1 from the equality set, e.g. g/π = (0.65, 0.61, 0.36, 0.38)), which the box bound at width 0.01 cannot resolve. Covered: everything farther than 1.64 rad from the equality set.
- **Honest size of the gap.** A tube of radius 0.5 rad in harmonic-measure space is not small (the whole domain has diameter about 2π). The tube is wide because near the family the margin is only ≈ 2.5·dist² and the box bound loses ~ (box width)/(distance of a certificate point to an arc end). Shrinking it needs Taylor-type (mean-value) box bounds; not done.

## 6. The three local cases [Computed only]

`dubinin-ex-local.js`, central differences on the chart (arc maxima accurate to ~10⁻¹⁵).

- **(L1) Equal-length star.** S = Σh has gradient 0 (by symmetry: the only invariant tangent direction is along the alternating family, where S ≡ 8) and Hessian eigenvalues {0, 0.107, 0.191, 3.04, 9.38, 11.61} (the 0 is the family direction). So S ≥ 8 near the star, and since every split has max_A h + max_B h ≥ S/2, the inequality holds near it for all splits — *if* this Hessian is right; this also says cap² ≤ (L₁² + L₂² + L₃² + L₄²)/8 near the equal-length star. (Globally that mean form is false: the regular three-star gives 7.56 < 8.)
- **(L2) Tube around the alternating family.** For the alternating split, G − 4 = ½(S − 8) + ½|h₁ − h₃| + ½|h₂ − h₄|. On the family S is stationary (same symmetry argument) and d(h₁ − h₃, h₂ − h₄) has rank 2 (smallest singular value 0.70 at α = 0.2 … 5.70 at α = π/2 … 0.91 at α = 2.9). The Hessian of S on {h₁ = h₃, h₂ = h₄}, transversal to the family, has eigenvalues (α = 0.2: 0.153, 0.154, 3.15; 0.8: 0.92, 1.46, 3.29; π/2: 0.95, 2.04, 5.74; 2.6: 0.30, 1.72, 2.85; 2.9: 0.066, 0.39, 5.00), all positive. With these, a standard argument [Proved, given the numbers] gives G ≥ 4 in a neighbourhood of each compact piece of the family: near M = {h₁ = h₃, h₂ = h₄}, S − 8 ≥ c|y|² − C(|y| + |z|)|z| with z = (h₁ − h₃, h₂ − h₄), and the ½|z|₁ term absorbs the rest. The smallest eigenvalue tends to 0 at both ends of the family (α → 0, π).
- **(L3) Segment end (b/a → 0).** min_q G − 4 along six rays into the corner g = (π, 0, π, 0): ≈ C·t² with C between 0.98 and 3.9, and exactly 0 along the family itself (t = 0.2 … 0.025). No sign change; no rigorous expansion.
- Also [Computed, `dubinin-ex-mx.js`]: off the family, min_q G − 4 ≈ 2.5·ε² (ε = 0.2, 0.1, 0.05, 0.025 give 0.098, 0.025, 0.0063, 0.0016).

## 7. The finite-R (condenser) version [Computed only]

- **Solver (`dubinin-ex-condenser.js`).** Scale R = 1; reflect in the unit circle: r(D, 0) = exp(h(0)) with h bounded harmonic off four segments [s_k, 1/s_k]e^{iθ_k} (s_k = ρ_k/R), h = log|z| on them. Single-layer density in Chebyshev form, with the exact closed-form influence ∫log|τ − t|T_j(t)(1 − t²)^{−1/2}dt = −(π/j)Re w^{−j} (w = τ + √(τ²−1)), so no quadrature. Self-tests: one slit 4s/(1+s)², two opposite slits 2s/(1+s²), regular four slits (4s⁴/(1+s⁴)²)^{1/4}: all to 12 digits for s = 0.1 … 0.9.
- **Search.** Minimising r over the three free directions (Nelder–Mead, 6 restarts) for 12 pairs (s_a, s_b) from (0.02, 0.03) to (0.8, 0.99): the minimum is the alternating cross every time, to relative 10⁻¹³. Random directions, 60 each, at (0.4, 0.4) (equal lengths), (0.3, 0.999) and (0.05, 0.98) (b → 0): r(E)/r(E*) − 1 ≥ 9.6·10⁻³, 7.7·10⁻⁵, 3.8·10⁻⁷, never negative.
- **Second method:** in the limit R → ∞ the solver agrees with the chart (§1 check).
- **Does any argument here give finite R?** No. The chart, Lemma C, Prop 3 and the box check all rest on the exterior map of a simply connected domain; for finite R the slit disc is (after reflection) four-connected. Dissymmetrization results (TLP Thms 3–4) do hold for every R, since they compare condenser capacities directly.

## 8. Check table

Pass rule (from the brief): no step marked proved rests on an unchecked computation; every number reproduced by a second method; the statement checked on the equal-length case, b → 0 and the clustered order.

| # | Step | Status | How checked | What would break it |
|---|---|---|---|---|
| 1 | Chart lemma (every 4-spike hedgehog has the chart) | Cited (SN-ATTEMPT §1.1, PRELIM 1.1) | chart vs boundary elements in the R → ∞ limit, 3 configurations, gap → 0 like the finite-R correction | a hedgehog with no chart (would contradict the Schwarz integral argument) |
| 2 | Prop 1, sorted form (S) ⇔ (E) ⇔ (C) | Proved | hand re-derivation; chart minimisation of h₍₁₎+h₍₃₎ over 40 restarts: min 4.0000005 (`dubinin-ex-chart.js`) | a configuration of the exercise's type not covered by monotonicity (none: all directions, both orders) |
| 3 | Prop 2, convexity in q | Proved | midpoint test, 3000 pairs, defect ≥ +8.4·10⁻¹⁰ | an arc maximum not a max of linear forms (it is, by definition) |
| 4 | Lemma C, certificate bound | Proved | strong duality: D at the arc maxima = min_q G to 10⁻⁷ in 3 cases | misuse of a point outside its arc (checked in code: λ ∈ (0,1)) |
| 5 | Lemma S, squaring map | Proved | 200 random charts, gap ≤ 6.8·10⁻⁶ | branch choice for √ζ (principal; |zⱼ²/ζ| < 1) |
| 6 | Prop 3, antipodal charts | Proved | 20 000 random charts, min 4.00014 | — |
| 7 | Equal angles (TLP Thm 3), trig proof for the alternating split | Proved (TLP; short proof here) | chart: q ≡ 1 cases inside row 2 runs | — |
| 8 | Box check (§5) | CAP, floating point with margins | alternating split: uncovered set within 0.51 rad of the equality set; clustered: uncovered set within 1.64 rad (shallow valley, see §5); certificate validity is re-checked on every box; attack `dubinin-ex-cap-test.js`: 2988 random (box, point, weights) triples per split, bound never above the true value (min gap 0.12 alt, 0.092 clu) | a box whose true minimum is below its bound (rounding: margin 10⁻⁹ ≫ 10⁻¹³); certificate validity is checked, not assumed |
| 9 | (L1), (L2), (L3) local | Computed only | two step sizes agree to 5 digits (L1); six rays (L3) | a negative Hessian eigenvalue for some α, or a cubic term near the segment end |
| 10 | Condenser version | Computed only | closed forms to 12 digits; chart in the R → ∞ limit | a configuration missed by the local search |
| 11 | Equal-length case (Dubinin) | Proved (Dubinin), checked | 4000 random charts: min max h = 2.19 ≥ 2; BEM at s_a = s_b | — |
| 12 | b → 0 | Computed | (L3); BEM at (0.3, 0.999), (0.05, 0.98) | — |
| 13 | Clustered aabb order | Covered by the clustered split in rows 2, 8 | clustered minimum over charts → 4 only at the segment end and the equal-length star | — |

**Fails the pass rule (said plainly):** rows 8–10 are not proofs. The exercise is therefore not proved.

## 9. What would finish it

1. Redo §5 in interval arithmetic (a small library suffices: only sin, log, +, × on a few numbers per box).
2. (L2): a rigorous lower bound on the transversal Hessian along the family, uniform in α ∈ [α₀, π − α₀], plus explicit third-derivative bounds to fix the tube radius; the CAP must then reach that radius.
3. (L1): the same at one point (easier: the full symmetry of the square).
4. (L3): an asymptotic expansion near the segment: two nearly opposite long spikes and two short ones; the leading term should be the classical small-slit perturbation of the segment's Green function (|Im z|/a near the centre), giving the b²/(4a) term with equality exactly for perpendicular short spikes.
5. Finite R needs a different tool altogether.
