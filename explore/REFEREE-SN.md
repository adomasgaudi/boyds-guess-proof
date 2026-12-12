# REFEREE-SN: hostile referee report on `explore/SN-ATTEMPT.md`

> 2026-12-08, evening (Vilnius time). The referee did not write SN-ATTEMPT and did not reuse its scripts.
> **Primary sources read in this pass:**
> - Dimitrov, arXiv 1912.12545 v1 (HTML), read by a subagent with verbatim quotes, about 75% verbatim. Annals listing: accepted 2026-08-27.
> - fedja's and Eremenko's answers to MathOverflow 64099. **I read these myself** in the browser.
> - The public Lean file `dimitrov/Submission/LayerCake.lean` of `mlgraham/lean-eval-dimitrov-submission`. **I read it myself** via `gh api`.
> - Smyth's theorem, as stated in Smyth's survey (arXiv math/0701397), Pritsker (JNT 2022) and Dimitrov's own use of it. The 1971 original is behind a Wiley 403.
> - Pritsker, arXiv 2101.06710.
>
> **New script:** `explore/referee-sn-verify.js`, with its log in `explore/referee-sn-verify.log`. It is written from scratch and does not import `sn-core.js`. Run it from `explore/` with `node referee-sn-verify.js`.

## Verdict

**Correct as far as I can tell. The mathematics needs no repair. The write-up needs some attribution and scope repairs (below), and none of them changes a number.**

I tried to break every step and could not:
- Lemma L, Theorem J, J1, J2, D and R, and Corollary G.
- The reciprocal step, including the absorption of inner conjugates and the affine-in-κ argument.
- The case split with Smyth.

Every constant reproduces to all printed digits from an independent implementation.

The direct numerical attack also failed to break the claim. I minimised x over capacity-1 hedgehogs of the reciprocal and Dimitrov shapes, using Nelder–Mead over the full chart. This attack does not go through Lemma L or (J0). It never found a configuration below the threshold that Theorem J predicts (§4).

**Most serious issue: credit and novelty, not correctness.**
- **Lemma L is not new.** It is `LeanEval.LayerCake.observation` in the public Lean proof: for a unimodal profile with values in [0, M], M < 1, the integral is at least ∫₀^M −(2/s)·arcsin s ds = −m(M). SN-ATTEMPT says this file was "not read" and labels Lemma L "[Proved]" here with no credit.
- The genuinely new step is a short one. It applies that lemma on each arc with the arc's own maximum h_k/λ in place of the global one. Then it observes that, in Dimitrov's hedgehog, the unit-circle conjugates' spikes have length exactly 1.
- This is a two-line refinement of a published, formalised argument. That cuts both ways:
  - **for correctness:** it is very likely right, because every hard piece was already checked in Lean;
  - **for novelty:** a specialist could call it routine, and someone may have noticed it already.
- My prior-art search (§6) found no earlier improvement of (log 2)/4 and no earlier result for Salem-like reciprocal α. zbMATH and Google Scholar's "cited by" for Dimitrov were **not** searched.

## 1. What the primary sources actually say (and whether SN-ATTEMPT uses them correctly)

### 1.1 Dimitrov's reduction

The table below is from the subagent's verbatim reading of the arXiv v1 HTML.

| item | paper | SN-ATTEMPT | verdict |
|---|---|---|---|
| Series | f(1/X) = √(P₂\*(1/X)·P₄\*(1/X)) ∈ ℤ[[1/X]], via P₄ ≡ P₂ mod 4 (Lemma 2.1) and Prop 2.2 | used as a black box | OK |
| Set | "K := K(αᵢ², αᵢ⁴ : P(αᵢ)=0)… of 2n vertices (possibly with overlapping edges)", radial segments [0, a] | §1.2 | OK. The branch points are at X = αᵢ², αᵢ⁴, and the pole at 0 lies in K, so f is single-valued off K. |
| Threshold | Bertrandias, Cor. 5: d(K) < 1 ⇒ f rational | "d(K) < 1, then Dimitrov's argument runs unchanged" | OK. Nothing in the endgame uses the size of d(K) beyond < 1. |
| Dubinin | Thm 3: d(K(a₁..a_N)) ≤ (max\|aᵢ\|^N/4)^{1/N} | replaced by Theorem J | OK. Only this step changes. |
| Endgame | Lemma 2.3: P₂ irreducible and P₂P₄ a square ⇒ P₄ = P₂ ⇒ root of unity | cited | OK |
| P₂ reducible | "the minimal polynomial Q(X) of α₁² has degree n/2 … Theorem 1 now follows by induction on the degree n" | §3.4 step 6; §3.5 last detail | OK. A bound of the form n·log house ≥ c is invariant under α ↦ α², n ↦ n/2. α² is reciprocal when α is, so Theorem R inducts too. |
| Non-reciprocal | Dimitrov disposes of it **himself** with Smyth: a root outside \|z\| < θ₀^{1/n} | Corollary G | OK. G has exactly Dimitrov's own structure: Smyth for non-reciprocal α, the hedgehog for reciprocal α. |
| Units | Thm 1 is stated with P(0) = 1 | not discussed | **Gap (trivial).** A non-unit has \|N(α)\| ≥ 2, so house(α)ⁿ ≥ 2 and n·log house ≥ log 2 = 0.693, above every constant here. Say so in one line. |

### 1.2 fedja's argument (MathOverflow 64099, answer of 23 May 2011)

- **What fedja does:** f(z) = a·∏(1 + z/z_j)^{p_j}, with a > 1. Its argument is piecewise linear on the circle with slope n/2 and jumps at the z_j. On each arc he transplants to the argument variable. The key observation is ∫_I log|2 − Φ(t)e^{it}| dt ≥ log 2·(|I| − π) for any unimodal Φ ≤ 2. Summing over arcs gives a mean of log|2 − f| that is at least 0, while log|2 − f(0)| < 0, so 2 − f has a zero in the disc.
- **How SN-ATTEMPT's version relates:** it normalises F(0) = 1 and uses a level λ in place of fixing the level at 2 and scaling a. This is the same argument.
- **Attribution:** "refines fedja's Jensen-formula proof" is a fair description. Strictly, fedja uses the mean-value property and the maximum principle; it is Jensen's formula with no zeros.
- **Eremenko's answer** (Aug 2012) gives the slit-map chart F(z) = ∏((z − z_j)(1/z − z̄_j))^{p_j/n} and the equivalence with Dubinin's theorem. This is the source SN-ATTEMPT §1.1 needs. It also gives |a_k| = max of |F| on arc k and angles 2πp_j/n.
- **Nobody in the thread** states a per-arc-maximum version.

### 1.3 Smyth

- **What Smyth's theorem says:** if α is a non-reciprocal algebraic integer, then M(α) ≥ θ₀ = 1.3247… ("reciprocal" means z^d P(1/z) = ±P(z)). This is how the survey, Pritsker and Dimitrov all state it.
- **It is a bound on the Mahler measure.** The house follows because M(α) = ∏max(1, |αᵢ|) ≤ house(α)ⁿ for an algebraic integer. That gives n·log house ≥ log θ₀ exactly, for every n, with no "1 + c/n" weakening.
- **The case split in G is exhaustive.** For α ≠ 0 an algebraic integer and not a root of unity, the minimal polynomial is either reciprocal (±) or not. A reciprocal α is a unit. There is no third case.

## 2. Step-by-step check

### Lemma L
- **The layer-cake identity holds.** It uses log|1 − 0| = 0. I re-derived g_s = (s − cos t)/(1 − 2s cos t + s²) = ∂_s log|1 − s e^{it}|.
- **The antiderivative holds.** d/dt arg(1 − s e^{it}) = s(s − cos t)/|1 − s e^{it}|², which I re-derived.
- **The range of arg is right.** The point 1 − s e^{it} stays on a circle of radius s < 1 about 1, so arg ∈ [−arcsin s, arcsin s].
- **The inner integral needs J_s to be one interval.** On a union of j intervals the bound would degrade to −2j·arcsin(s)/s. Unimodality gives one interval. An interval longer than 2π is harmless, because arg(1 − s e^{it}) is a single-valued periodic function of t.
- **Fubini is fine.** The integrand is bounded by (1 − ρ)^{−1}·const on a finite interval.
- **The lemma is the Lean `LayerCake.observation`** (§Verdict).
- **Numerics:** 3000 random unimodal profiles on intervals of length 0.2 to 40, with ρ up to 0.999. The equality case v = min(ρ, cos t) reproduces −m(ρ). See the log for the minimum slack. ✔

### Theorem J
1. **Boundary values.** 1 − e^{iθ} = 2 sin(θ/2)·e^{i(θ/2 − π/2)} for θ ∈ (0, 2π). So on an open arc, arg F = Σqⱼ((u − xⱼ)/2 − π/2), with slope Σqⱼ/2 = n. ✔ The principal powers are continuous on the closed disc minus the atoms, since Re(1 − w z̄ⱼ) ≥ 0, and |F| → 0 at the atoms. ✔
2. **(J0).** |F| ≤ max_∂ H < λ on the closed disc by the maximum principle. So λ − F has no zeros, log|λ − F| is harmonic and continuous up to the boundary, and its mean is log|λ − F(0)| = log(λ − 1). ✔ Numerically, the quadrature of the principal-branch F reproduces log(λ − 1) (see the log).
3. **Unimodality.** log|2 sin(θ/2)| is concave on (0, 2π), so log H is concave on each arc and H is unimodal there. The change of variable t = nu + const is increasing, so the superlevel sets stay intervals. ✔
4. **Assembly.** ∫_arc log|λ − F| du = ℓ_k log λ + (1/n)∫ log|1 − v e^{it}| dt ≥ ℓ_k log λ − m(h_k/λ)/n. Summing over the arcs and comparing with (J0) gives (J). ✔ All signs are in the right direction.
5. **The normalisation n is arbitrary.** Nothing ties n = Σq/2 to the number of arcs. (J) holds for every n > 0, and the "γ-variant" is the same theorem with n replaced by γn. This is also why "with all h_k equal this is exactly Dubinin" holds **only when N = 2n**. With N equal spikes and normalisation n ≠ N/2, (J) is weaker than Dubinin. For example, n equal spikes with normalisation n give x ≥ 2 + √2 instead of 4. *Write-up repair:* state "(J) with N = 2n".
6. **Numerics:** random charts with 1 to 14 arcs, very uneven weights (q ∝ U³), normalisations n ∈ {0.5, …, 10}, and λ from 1 + 10⁻⁹ to 3 times max h. The minimum slack of (J) is non-negative (see the log).

### J1, J2
- **J1** follows from m being increasing and m ≥ 0, and fewer arcs only helps. ✔
- **J2:** E = √2·e^{m(r)/(2π)} lies in [√2, 2], and α/(α − 1) ≤ E gives α ≥ E/(E − 1). With α = (a/d)ⁿ this is d(K)ⁿ ≤ aⁿ(1 − 1/E). ✔
- **Checks:** at r = 1 it gives aⁿ/2, and at r = 0 it gives 1 − 1/√2 = 0.2929. J2 is never below the alternating-star value (1 + r)/4, as it must not be; for example, at r = 0.5 it gives 0.3983 against 0.375.
- **Hypothesis gap:** J2 for "any hedgehog" needs every capacity-1 hedgehog to be a chart image. That is the classical radial-slit Schwarz–Christoffel map (Eremenko's answer; Dubinin's book). SN-ATTEMPT-PRELIM Claim 1.1 sketches the converse. *Repair:* cite Eremenko's answer and a textbook (Dubinin 2014, Ch. 4, or Pommerenke).

### Theorem D
- **Equivalence used:** x = R^{4n}. A capacity-1 rescaling by d ≥ 1 only shrinks the spikes. A ray holding any spike longer than R² must hold some [0, αᵢ⁴], so at most n arcs exceed √x and none exceeds x. ✔ Coinciding and overlapping spikes reduce the number of arcs, which only helps. ✔
- **The derivative is right:** D′(x) = (1/x)[arcsin(x^{−1/2}) − 2π/(x − 1)]. I re-derived it, using dρ/dx = −½x^{−3/2} and m′(ρ) = 2·arcsin(ρ)/ρ.
- **D is decreasing on (1, 5)**, since arcsin ≤ π/2 < 2π/(x − 1) there, and D → +∞ as x → 1⁺. So D > 0 on (1, x\*). ✔ A grid check at step 5·10⁻⁴ agrees.
- **x\* = 2.3296276080849596, c = 0.21142710748700383** (independent). D(2) = 0.71722. ✔
- **Spikes of length exactly 1, small n, n = 1:** all are harmless. Degree 1 is trivial. R > 1 for a non-root of unity by Kronecker, so x > 1.
- **Remark:** D is superseded by G for every α. Its only role is as the hedgehog-only statement.

### Theorem R (the step to be most suspicious of)
- **Shape of the hedgehog.** α is reciprocal, so the conjugates are closed under z ↦ 1/z and under complex conjugation.
  - An inner conjugate β = 1/αⱼ (|αⱼ| > 1) satisfies β = ᾱⱼ/|αⱼ|². So β², β⁴ lie on the rays of ᾱⱼ², ᾱⱼ⁴ and are shorter: absorbed. ✔
  - A unimodular conjugate gives two spikes of length exactly 1.
  - That leaves at most k arcs ≤ x, at most k further arcs ≤ √x, and at most 2(n − 2k) further arcs ≤ 1 (≤ 1/dⁿ after rescaling). Coincidences only merge arcs, and a merged arc is bounded by its longest member, which belongs to the first group it is in. ✔
- **The bound fed into (J):** κ[m(x/λ) + m(√x/λ)] + 2(1 − 2κ)·m(1/λ), with κ = k/n ∈ (0, ½]. It is affine in κ for fixed λ. ✔
- **κ = 0:**
  - m is convex (m′ = 2·arcsin ρ/ρ is increasing) and m(0) = 0, so m(ρ) ≤ ρ·m(1).
  - Then 2m(1/λ) ≤ 2π log 2/λ < 2π/λ ≤ 2π log(λ/(λ − 1)). ✔ This holds for every λ > 1.
  - κ = 0 itself never occurs (Kronecker). It is used only as an endpoint of the interpolation, which is legitimate.
- **κ = ½:**
  - As λ ↓ x the condition becomes D_r(x) > 0. By strictness and continuity there is a λ > x where both endpoint inequalities hold strictly, so every κ fails (J). ✔
  - D_r′ = (1/x)[½·arcsin(x^{−1/2}) − 2π/(x − 1)] < 0 for x < 9. ✔
- **x_r\* = 4.5370987117430275, c_r = 0.37807193937418193** (independent). ✔
- **Plausibility at κ = ½.** Conjecture A with k = n/2 spikes of each length would give c = ½·log((√17 − 1)/2) = 0.4457. Dubinin gives 0.3466. R's 0.3781 lies between them, as it must.
- **Sanity check against data:** the smallest n·log house among reciprocal polynomials in the project's scan is 1.184, far above 0.378.
- **Direct attack.** It does not use Lemma L. Over capacity-1 charts with N = 2n − 2k arcs, I minimised x = max(h₍₁₎, h₍ₖ₊₁₎²) subject to h₍₂ₖ₊₁₎ ≤ 1, for (n, k) ∈ {(2,1), (3,1), (4,1), (4,2), (5,1), (6,1), (6,2), (6,3)}. The minimum found is never below the J threshold for κ = k/n (log, §4).
- **Where the gain comes from:** for small κ (Salem-like α) the gain is large, because unit spikes are charged at length 1 instead of R⁴. The uniform constant 0.378 is set by κ = ½, the no-circle case, where Pritsker's 0.4407 is already better. For α **with** unimodular conjugates, κ ≤ ½ − 1/n, so the bound is slightly above 0.378.

### Corollary G
- **Exhaustive** (§1.3). Smyth gives 0.281200 (log θ₀ = 0.2811995743). R gives 0.378 > 0.2812. ✔
- **The headline "+62%":** 0.281200/0.173287 = 1.6227. ✔
- **What the honest headline is:** before this, the best uniform constant was (log 2)/4, binding only on reciprocal α with unimodular conjugates. Non-reciprocal α already had 0.2812 (Smyth) and 0.30965 (Dubickas), and reciprocal α without circle roots had 0.4407 (Pritsker). The new mathematical content is therefore **one inequality: n·log house ≥ 0.378 for reciprocal α**, and the uniform constant then jumps to Smyth's level.
- **Dubickas's 0.30965 is not usable as stated.** It is quoted in the form house ≥ 1 + c/n, and possibly only for n ≥ n₀. That is weaker than n·log house ≥ c. SN-ATTEMPT is right not to use it.
  - A uniform statement would need to quote the exact form: "n·log house ≥ 0.3096 for all n" is **not** established.

## 3. Numbers recomputed (independent code, `referee-sn-verify.js`)

| quantity | SN-ATTEMPT | referee |
|---|---|---|
| m(1) vs π log 2 | equal | 2.17758609030359 vs 2.17758609030360 |
| x\* | 2.3296276… | 2.3296276080850 |
| c (Thm D) | 0.211427 | 0.2114271075 |
| D(2) | 0.717 | 0.71722 |
| γ-variant | γ ≈ 1.058, x = 2.33177, c = 0.211657 | γ = 1.058, x = 2.3317696, c = 0.2116569 |
| Conjecture A ceiling | 0.222840 | 0.2228404 |
| x_r\*, c_r | 4.5370987, 0.378072 | 4.5370987117, 0.3780719394 |
| log θ₀ | 0.281200 | 0.2811995743 |
| §4 table: α ≥ at r = 0.9, 0.707, 0.64, 0.5, 0.25, 0 | 2.0908, 2.2751, 2.3461, 2.5103, 2.8820, 3.4329 | 2.0908, 2.2752, 2.3461, 2.5103, 2.8820, 3.4329 (0.707 vs 1/√2: last digit) |
| §3.5 κ table | see SN-ATTEMPT | κ = ½, 0.45, 0.4, ⅓, ¼, ⅕, ⅙, ⅛, 0.1, 0.05, 0.02 → 0.3794, 0.3914, 0.4056, 0.4289, 0.4696, 0.5043, 0.5347, 0.5865, 0.6296, 0.7780, 0.9968: all agree. |

## 4. Stress tests (log excerpt)

- **Lemma L**, 3000 random unimodal profiles. The minimum of ∫ log|1 − v e^{it}| + m(ρ) is +5·10⁻⁴, which is ≥ 0. The extremal profile v = min(0.8, cos t) gives −1.6709228199665, against −m(0.8) = −1.6709228199665.
- **Theorem J**, 4000 random charts × 5 values of λ = 20 000 pairs. The minimum slack is +1.2·10⁻¹¹, which is ≥ 0. It is attained near the equality case. The maximum error of (J0) is 6·10⁻⁶ (quadrature).
- **Direct minimisation of x** (Nelder–Mead, 12 restarts; this does not use Lemma L or (J0)):

| shape | n, k | min x found | J threshold |
|---|---|---|---|
| reciprocal | 2, 1 | 5.94602 (= Conjecture A value ((√17−1)/2)⁴) | 4.56164 |
| reciprocal | 3, 1 | 8.29686 | 5.56078 |
| reciprocal | 4, 1 | 12.09548 | 6.54247 |
| reciprocal | 4, 2 | 5.97406 | 4.56164 |
| reciprocal | 5, 1 | 16.15461 | 7.51744 |
| reciprocal | 6, 1 | 23.28505 | 8.49089 |
| reciprocal | 6, 2 | 9.45605 | 5.56078 |
| reciprocal | 6, 3 | 6.12565 | 4.56164 |
| Dimitrov (n + n) | 1 | 2.43845 (= Conjecture A) | x* = 2.32963 |
| Dimitrov (n + n) | 2 | 2.44063 | 2.32963 |
| Dimitrov (n + n) | 3 | 2.44870 | 2.32963 |

  No value falls below the J threshold. This is a local search, so it is supporting evidence only: the proof does not rest on it. At n = 1 and κ = ½ it lands exactly on the Conjecture A value, which is consistent with J being strictly weaker than Conjecture A.
- Values are from one clean run (`referee-sn-verify.log`). The local searches are random, so repeat runs give slightly different minima, always above the threshold.

## 5. Gaps and repairs, however small

1. **Attribution of Lemma L (the most important one).** Credit `LayerCake.observation` in the Lean proof. Lemma L is that lemma, stated with the cap M kept general. Credit fedja for the transplant and unimodality idea. Rephrase "New: Theorem J" as "Theorem J: fedja's argument with per-arc maxima. Lemma L is in the public Lean proof; the per-arc application is, as far as we found, new."
2. **Chart for arbitrary hedgehogs.** Cite Eremenko's answer (MO 64099) and a textbook for "every capacity-1 hedgehog is a chart image". PRELIM's proof sketch is not a reference.
3. **"With all h_k equal this is exactly Dubinin":** true only with N = 2n. Say so. The normalisation n is a free parameter (see Thm J item 5).
4. **Non-units:** add the one-line trivial case (§1.1).
5. **Theorem D is superseded by G.** The abstract should lead with Theorem R (reciprocal α: 0.378) and G. Theorem D is the hedgehog-only corollary. Otherwise a reader sees three "main results" where there is one idea.
6. **Theorem R's statement and the tables.** Theorem R's 0.378072 uses λ ↓ x. The κ table's 0.3794 uses λ scanned. Both are lower bounds, and the table's value is the better one. Do not quote 0.3794 as "proved" without writing out the scan argument.
7. **"Dimitrov's Thm 6 value 0.3466"** (FINDINGS F272): Thm 6 covers only reciprocal α **without** circle roots. For the Salem-like class, the previous record was (log 2)/4. Say so in F272's wording.
8. **Sources SN-ATTEMPT did not read itself.** It says so honestly (fedja, Eremenko, LayerCake). This report has now read all three.
9. **"Jensen's formula"** is strictly the mean-value property for the zero-free λ − F. This is cosmetic.
10. **Lean claim (§7.3).** "Theorem D changes one lemma" is close to right. `observation` already has the general M. What would change is the per-arc assembly (`TruncProfile`/`Transplant`), which I did not read. It is an opinion and should stay labelled as such.

## 6. Novelty (searched, not settled)

- **No earlier improvement found.** A subagent web search (arXiv, journals, MO via the browser) found no improvement of (log 2)/4 since 2019. It also found no bound for reciprocal α with unimodular conjugates beyond Dimitrov's, and no two-length Dubinin or Konyagin–Lev inequality.
- **Closest works:**
  - Pritsker, JNT 2022: 0.4407, no-circle case only.
  - van Ittersum–Ringeling–Zudilin, "Hedgehogs in Lehmer's problem", 2022: they remark that Dimitrov's capacity bound is "probably not sharp", with no proven improvement.
  - Habegger–Schmidt, arXiv 2608.00774: trees; abstract only.
  - Betsakos–Solynin–Vuorinen, 2023: hedgehog condenser capacity; abstract only.
- **Not searched:** zbMATH, Google Scholar "cited by" for Dimitrov, Dubinin's 2014 book Ch. 4 (which may contain a hedgehog bound with unequal lengths), and the full texts of the two abstracts-only works above.
- **The risk is real.** The idea is a two-line refinement of an argument that is public, praised and formalised. A specialist must be asked before the word "new" is used publicly.

## 7. What I could not check

- Dimitrov §5.3–5.6 verbatim. A summary says there is no remark on the constant there.
- Smyth 1971 in the original. The statement is taken from three consistent restatements.
- Dubickas's exact statement (form and range of n).
- Lean files other than `LayerCake.lean`. Nothing was built.
- The chart's converse (every hedgehog is a chart image), beyond the classical citation.
- Conjecture A and (S_n), which were not refereed here (out of scope).
