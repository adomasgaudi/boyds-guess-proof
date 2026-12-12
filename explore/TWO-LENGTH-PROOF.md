# TWO-LENGTH-PROOF: attempt at the two-length hedgehog inequality (Conjecture A)

> 2026-12-08 · follows `explore/DIMITROV-CONSTANT.md`, `explore/DIMITROV-CONSTANT-CHECK.md`, `explore/PRIOR-ART-2.md`.
> Sources read for this file, by subagents with quotes:
> - Dubinin, *Mat. Sb.* 1984 / *Math. USSR Sb.* 52 (1985) 267–273, [mathnet sm2051](https://www.mathnet.ru/eng/sm2051): Theorem 1, Lemma 1 and the Corollary, read via the OCR layer.
> - Dubinin's survey, *Russian Math. Surveys* 49:1 (1994), [mathnet rm1153](https://www.mathnet.ru/eng/rm1153): §6, Thm 1.10, Lemmas 1.4–1.6.
> - Akhmedzyanova–Dubinin 1999, [mathnet ivm590](https://www.mathnet.ru/eng/ivm590).
> - Betsakos–Solynin–Vuorinen, [arXiv 2205.08107](https://arxiv.org/abs/2205.08107).
> - The public Lean proof [mlgraham/lean-eval-dimitrov-submission](https://github.com/mlgraham/lean-eval-dimitrov-submission): `StarContainment`, `DubininReduction`, `KonyaginLev`, `ArmBridge`.
> - **Not read:** Dubinin's 2014 book §4.4 (paywalled).
> Scripts: `twolength-phi.js`, `twolength-polar-bfs.js`, `twolength-cases.js` (and the solver `dimitrov-capacity.js`).
> Labels: **[Proved]** complete argument written here · **[Cited]** a theorem from the literature · **[Sketch — gap: …]** · **[Conjecture]** · **[Observed]** numerics only.

## Verdict

**Stuck. Conjecture A is not proved, and no improvement of Dimitrov's constant is proved.**

**Conjecture A:** n spikes of length ≤ a and n of length ≤ b, in arbitrary directions, give d(K) ≤ ((aⁿ+bⁿ)/4)^{1/n}.

The two standard tools for upper capacity bounds of stars can be pushed exactly as far as the following, and no further:
- **Proved in these cases:**
  1. n = 1, all angles (Thm 1).
  2. The alternating regular star itself, with equality (Thm 2).
  3. Every configuration whose 2n directions form a regular 2n-gon, with any choice of which n spikes are long (Thm 3).
  4. More generally, every configuration covered by a "profile path" (Thm 4); this includes open sets of non-regular clustered configurations such as aabb.
  5. Everything obtained from these by polarizations, 1-Lipschitz maps, and shortening spikes.
- **Stuck at this exact step (Thm 5, an obstruction):**
  - Dubinin's dissymmetrization, applied to the only admissible symmetric source K_alt, can only produce configurations in which **every long spike is at angular distance ≥ π/n from every short spike**.
  - In alternating cyclic order this forces the **regular** star.
  - So no configuration near K_alt other than K_alt itself is reachable, and polarization cannot reach them either (§6).
  - These near-extremal configurations are exactly the ones that matter for Dimitrov's constant. The numerics say they satisfy the bound ([Observed]), but no tool here proves it.

**Strongest statement actually proved (Thm 3/4):** if the 2n spike directions form a regular 2n-gon (any assignment of n long, n short), or more generally admit a profile path, then d(K) ≤ ((aⁿ+bⁿ)/4)^{1/n}.
This does **not** improve Dimitrov's constant: the conjugates of an algebraic integer give arbitrary directions, and the covered families are thin near the extremal configuration.

**What is missing** (one inequality): a comparison principle that lets the short rays **slide** relative to the long rays. Three natural routes are in §7. The cleanest is the circle inequality (S_n): for 2n points on the unit circle with weights summing to 2n, the maxima of ∏|e^{iu} − z_j|^{q_j} over any n of the arcs and over the other n arcs sum to at least 4.

---

## 0. Conventions and the problem

- d(·) is transfinite diameter, which equals logarithmic capacity.
- K(v₁,…,v_N) = ⋃[0, v_j] is a hedgehog.
- "Long" spikes have length ≤ a, "short" spikes have length ≤ b, with 0 < b ≤ a. There are n of each.
- K_alt is the alternating regular star: long spikes at angles 2πk/n, short spikes at π/n + 2πk/n.
- Monotonicity [Cited, standard]: E ⊂ F ⇒ d(E) ≤ d(F). So it suffices to treat spikes of length exactly a and b.

**Application (from DIMITROV-CONSTANT §2).** With a = R⁴, b = R², Conjecture A gives n·log house ≥ ½·log((√17−1)/2) = 0.22284. This uses the corrected fifth digit from DIMITROV-CONSTANT-CHECK. Any proved bound d(K)ⁿ ≤ F(aⁿ, bⁿ) with F(x, y) < x/2 uniformly for y = √x < x would improve on (log 2)/4.

## 1. Tools (all proved or cited with exact statements)

**Lemma 1.1 (contraction) [Proved, standard].** If f: E → ℂ satisfies |f(x) − f(y)| ≤ |x − y|, then d(f(E)) ≤ d(E).
*Proof.* Take Fekete points w₁,…,w_m of f(E), and preimages x_i. Then ∏_{i<j}|w_i − w_j| ≤ ∏_{i<j}|x_i − x_j| ≤ the m-th Fekete product of E. Take the 2/(m(m−1)) power and let m → ∞. ∎

**Lemma 1.2 (polarization) [Proved; standard, Dubinin/Solynin].**
- *Setup.* Let ℓ be a line through 0, σ the reflection in ℓ, and H, H′ the two open half-planes. For a hedgehog, P_ℓ K is defined pair by pair over directions {θ, σθ}:
  - if both carry spikes, the H-side gets the longer one and the H′-side the shorter;
  - if only one carries a spike, that spike goes to the H-side.
- *Claim.* d(P_ℓ K) ≤ d(K).
- *Proof.*
  1. Let cap_R(E) = inf{∫|∇u|² : u Lipschitz, u ≥ 1 on E, u = 0 on |z| ≥ R}. For compact E with d(E) > 0 we have cap_R(E) = 2π/log(R/d(E)) + o(1/log² R) [Cited, standard condenser/Robin asymptotics].
  2. For admissible u, put Pu = max(u, u∘σ) on H and min(u, u∘σ) on H′. Then Pu is Lipschitz, ∫|∇Pu|² = ∫|∇u|², and Pu = 0 on |z| ≥ R because that set is σ-invariant.
  3. Pu ≥ 1 on P_ℓK. A point of P_ℓK in H lies in K or σ(K), so the max is ≥ 1. A point of P_ℓK in H′ lies in K ∩ σ(K), so the min is ≥ 1.
  4. Hence cap_R(P_ℓK) ≤ cap_R(K) for every R. Let R → ∞. ∎

**Lemma 1.3 (Dubinin's dissymmetrization) [Proved here in the form needed; Cited: Dubinin 1985 Thm 1, survey Thm 1.10].**
- *Symmetry group.* Let Φ be the dihedral group of order 2n generated by reflections in the lines at angles mπ/n through 0.
- *Data.* Let P₁,…,P_M be closed angles with vertex 0 that tile the plane, and let λ_k be rotations such that S_k = λ_k(P_k) also tile the plane. Suppose that whenever S_k and S_j share a boundary ray, the corresponding boundary rays of P_k and P_j lie in the same Φ-orbit.
- *Definitions.* Dis E = ⋃ λ_k(E ∩ P_k). For Φ-symmetric u, Dis u = u∘λ_k⁻¹ on S_k.
- *Claim.* For every Φ-symmetric compact E, d(Dis E) ≤ d(E).
- *Proof.*
  1. cap_R(E) is also the infimum over **Φ-symmetric** admissible u: average u over Φ. Averaging keeps admissibility, and the Dirichlet integral is convex and Φ-invariant.
  2. For such u, Dis u is well defined and continuous. On a shared target ray the two definitions compare u on two source rays related by some g ∈ Φ. Any two isometries carrying one ray onto another agree pointwise, so u∘λ_k⁻¹ = u∘λ_j⁻¹ there.
  3. Dis u is Lipschitz, ≥ 1 on Dis E, and 0 on |z| ≥ R (rotations preserve that set).
  4. Its Dirichlet integral is Σ_k ∫_{S_k} = Σ_k ∫_{P_k} = ∫|∇u|².
  5. So cap_R(Dis E) ≤ cap_R(E). Let R → ∞. ∎

**Lemma 1.4 (exterior-map reformulation) [Proved / Cited: exterior Schwarz–Christoffel for stars; used in the Lean proof's `Starlike.ext`].**
- *The map.* For points z_j = e^{ix_j} on the circle and weights p_j > 0 with Σp_j = 2, Φ(w) = w·∏(1 − z_j/w)^{p_j} maps |w| > 1 conformally onto the complement of a hedgehog of capacity 1.
- *Boundary behaviour.* On |w| = 1, arg Φ is constant on each arc between consecutive x_j and jumps by πp_j at x_j. So the arcs are the spikes, the angular gaps between consecutive spikes are πp_j, and spike k has length L_k = max over arc k of ∏|e^{iu} − z_j|^{p_j}.
- *Numerical check* [Observed, `twolength-phi.js`]: the solver returns capacity 1.000 ± 10⁻⁴ for random configurations (one at 1.014, from a spike gap of 0.17π, near the solver's limit). Direction gaps equal πp_j to 3 decimals.
- *Consequence [Proved].* Put q_j = n·p_j (so Σq_j = 2n) and H(u) = ∏|e^{iu} − z_j|^{q_j}. **Conjecture A is equivalent to (S_n):** for every such configuration and every split of the 2n arcs into two sets A, B of n arcs each,
  max_A H + max_B H ≥ 4.
  Every star arises this way, and A ⇔ "capacity 1 ⇒ aⁿ + bⁿ ≥ 4" with a = max over A of L_k, aⁿ = max_A H.
- *Special case.* For one length, this is the Konyagin–Lev form max H ≥ 2 that the Lean proof uses in place of Dubinin.

## 2. Theorem 1: n = 1 [Proved]

For any angle α, d([0, a] ∪ [0, b·e^{iα}]) ≤ (a + b)/4, with equality at α = π.

*Proof.* The map f(t) = t for t ≥ 0 and f(t) = |t|·e^{iα} for t < 0 sends [−b, a] onto K. It is 1-Lipschitz: for s ≥ 0 > t, |s − |t|e^{iα}| ≤ s + |t| = s − t. By Lemma 1.1, d(K) ≤ d([−b, a]) = (a + b)/4. ∎
(Polarization in the bisector line of directions π and α gives the same result.)

## 3. Theorem 2: the alternating regular star [Proved]

d(K_alt) = ((aⁿ + bⁿ)/4)^{1/n}.

*Proof.* z ↦ zⁿ sends the long spikes onto [0, aⁿ] and the short ones onto [−bⁿ, 0]. K_alt is the full preimage of [−bⁿ, aⁿ], and d(p⁻¹E) = d(E)^{1/deg p} for monic p [Cited, standard]. ∎

## 4. The profile of a dissymmetrization (the key bookkeeping)

**Setup.** Measure each source direction ψ by τ(ψ) = its angular distance to the nearest long ray of K_alt, so τ ∈ [0, π/n].
- Two rays lie in the same Φ-orbit ⇔ they have equal τ.
- Along the circle, τ is the regular "tent" function: n valleys at 0 (long rays) and n peaks at π/n (short rays), slopes ±1.

**Definition.** For a dissymmetrization as in Lemma 1.3, the **profile** is g(θ) = τ(λ_k⁻¹θ) for θ ∈ S_k.

**Lemma 4.1 [Proved].**
- (i) g is well defined, continuous, and piecewise linear with slopes ±1. Continuity at junctions is exactly the orbit condition of Lemma 1.3.
- (ii) For all but finitely many y ∈ (0, π/n), the level y is crossed exactly 2n times.
- (iii) g has at most n zeros and at most n points where g = π/n.
- (iv) Dis K_alt has a long ray exactly in the directions where g = 0, a short ray exactly where g = π/n, and no other rays.

*Proof.*
- (ii) Take y different from the finitely many values of g at junctions. Every crossing of y lies inside a piece, and pieces are moved rigidly. So the crossings of y in the target correspond one-to-one with those in the source, where there are 2n.
- (iii) Choose y > 0 generic and below every positive local-maximum value of g. Then {g ≤ y} has n arcs, by (ii). Two zeros in one arc would force a local maximum ≤ y between them. So there are at most n zeros. The same argument works at the top.
- (iv) K_alt has rays only where τ ∈ {0, π/n}, and pieces carry them along. ∎

**Theorem 4 (sufficient condition) [Proved].** Let T have long directions D_a and short directions D_b (n each). Suppose there is a closed, piecewise linear path g: ℝ/2πℤ → [0, π/n] with slopes ±1 and finitely many turning points, crossing almost every level 2n times, with g = 0 exactly on D_a and g = π/n exactly on D_b. Then T ⊆ Dis K_alt for some dissymmetrization, and so d(T) ≤ ((aⁿ+bⁿ)/4)^{1/n}.

*Proof.*
1. Cut the level range [0, π/n] at all turning values of g. In each band [y_i, y_{i+1}], both the source tent and g consist of exactly n increasing and n decreasing segments, each crossing the whole band.
2. Match source and target segments of the same sign bijectively, band by band.
3. Each matched pair is a pair of congruent angles carrying the same τ-profile, so a rotation λ maps one to the other.
4. Adjacent target pieces meet at equal τ, which is the orbit condition. So this is a dissymmetrization.
5. Its profile is g. By Lemma 4.1(iv) its rays are long at D_a and short at D_b, so Dis K_alt = T.
6. Apply Lemma 1.3 and Theorem 2. ∎

**Theorem 3 (regular 2n-gon, any assignment) [Proved].** If the 2n directions are jπ/n (j = 0…2n−1), with any n of them long, then d(K) ≤ ((aⁿ+bⁿ)/4)^{1/n}.

*Proof.* Build g gap by gap; every gap has length π/n.
- long→short: rise 0 → π/n.
- short→long: fall π/n → 0.
- long→long: tent 0 → π/(2n) → 0.
- short→short: valley π/n → π/(2n) → π/n.

Every interior extremum sits at level π/(2n). Let k be the number of long→long gaps. In a cyclic word with n letters of each kind, the number of short→short gaps is also k, and there are n − k gaps of each mixed kind. Count crossings of a level y:
- For y < π/(2n): the rises and falls contribute 2(n − k), and the tents contribute 2k.
- For y > π/(2n): the rises and falls contribute 2(n − k), and the valleys contribute 2k.

So the count is 2n at every level. Apply Theorem 4. ∎
[Observed, `twolength-cases.js` (1)]: over all assignments, the maximum capacity is the alternating one, and it lies at the bound up to the solver's −3·10⁻⁴ bias (n = 2: 0.61000 vs 0.61033; n = 3: 0.69466 vs 0.69503).

**Example (non-regular, an open family) [Proved via Theorem 4].**
- Order aabb with gaps (60°, 110°, 100°, 90°), so n = 2 and π/n = 90°.
- Profile: long→long tent of height 30°; long→short rise with one dip from 40° down to 30°; short→short valley at 40°; short→long fall.
- Interior maxima {30, 40} equal interior minima {30, 40}.
- [Observed]: capacity 0.58980 ≤ 0.61033.
- [Sketch — gap: I solved the level-matching equations for aabb with both long–short gaps ≥ 90°, using one dip in each mixed gap, and they always have a solution. But I did not check that the solved levels stay inside (0, 90°) in every case.] So the profile family very likely contains an open set of aabb configurations; the worked example above is fully checked.
- **Conjecture:** for every n, "all long–short distances ≥ π/n" is sufficient for a profile to exist.

## 5. Theorem 5: the obstruction [Proved]

**(a)** For any dissymmetrization of K_alt, every long ray of Dis K_alt is at angular distance ≥ π/n from every short ray.
*Proof.* g is 1-Lipschitz along the circle, with g = 0 at long rays and g = π/n at short rays. ∎

**(b)** If T ⊆ Dis K_alt, where T has n distinct long directions and n distinct short directions (none shared with a long one), then all long–short distances in T are ≥ π/n.
*Proof.*
1. By Lemma 4.1(iii)–(iv), Dis K_alt has exactly the n long rays needed for D_a.
2. So every short direction of T must be a short ray of Dis K_alt.
3. Apply (a). ∎

**(c)** If T is in alternating cyclic order, (b) forces T to be the regular star: its 2n gaps are each ≥ π/n and sum to 2π.

**(d)** K_alt is the only possible source. A Φ-symmetric hedgehog with exactly n long and n short rays must put each family on a Φ-orbit of size n. The only such orbits are the rays on the reflection lines (τ = 0 or τ = π/n). So the source is K_alt up to rotation.
Any other Dubinin-type comparison would need a symmetric source of a different group, whose capacity is then not the target bound.

**Meaning.**
- Dubinin's method compares rigid congruent pieces, so it cannot move a short ray towards a long one.
- K_alt is (numerically) a strict local maximum. Every configuration near it is either K_alt or has some long–short distance < π/n, so none is covered.
- [Observed, `twolength-cases.js` (3)]: alternating n = 2 with the short rays moved by ε = 5° and 15° has capacity 0.60982 and 0.60643, against the bound 0.61033. True, unproved.

## 6. Polarization does not close the gap

- [Proved, `twolength-polar-bfs.js`] Polarizations of K_alt in the symmetry lines of the regular 2n-gon reach only the alternating and the fully clustered (aⁿbⁿ) arrangements: 2n + 1 of the C(2n, n) assignments for n = 2…7. Both are already covered by Theorem 3.
- [Sketch — gap: no proof that no chain works] A polarization in any other line moves at least one spike onto the mirror of another spike's position, i.e. next to an existing spike. This changes the configuration by a definite amount. A chain of polarizations from K_alt only decreases capacity. So it plausibly cannot end at configurations whose capacity is within O(ε²) of the maximum, other than K_alt's symmetric images. I did not turn this into a proof; it is stated only to explain why polarization is not the missing tool.
- **What is proved:** the class of covered configurations is closed under polarization images, contractions (Lemma 1.1) and shortening spikes.

## 7. What would finish it (routes, none carried out)

1. **Circle inequality (S_n)** (Lemma 1.4).
   - It is a two-group strengthening of the Konyagin–Lev inequality max H ≥ 2. The Lean proof already formalizes that inequality, so a proof of (S_n) in the same style would slot into the existing development.
   - n = 1 is Theorem 1.
   - A naive strengthening fails: "mean of all arc maxima ≥ 2" is false. Two antipodal unit spikes plus one tiny spike violate the corresponding power-mean bound, since 0.5 > (1/3)^{2/3} = 0.4807. So the grouping into two halves is essential.
2. **A sliding dissymmetrization.** One would need to compare u on rays in **different** Φ-orbits. That needs a monotonicity of the symmetric potential u in τ (u decreasing away from the long rays), together with a rearrangement that moves short rays only towards larger τ-mismatch. Dubinin 2023 (SEMR 20, variational inequality for normal derivatives under dissymmetrization) is the nearest published tool. Not read in full.
3. **Second variation at K_alt.** This would prove local maximality only, so it would not alone improve Dimitrov's constant. Not attempted.

## 8. Consequence for Dimitrov's constant

- **No improvement is proved.** The covered families (Theorems 3 and 4, plus their polarization and contraction images) are lower-dimensional near the extremal configuration. Conjugates of algebraic integers do not lie in them in general.
- The application needs Conjecture A (or (S_n)) for the specific hedgehog K(αᵢ², αᵢ⁴), where each long spike lies on the ray of the square of a short spike's endpoint.
  - That structure does not help near the extremum. For odd n the conjugation-closed near-alternating configurations of DIMITROV-CONSTANT §2 have exactly this structure, and they are within O(1/n) of K_alt.
  - So a proof restricted to Dimitrov hedgehogs must still handle near-K_alt configurations.
