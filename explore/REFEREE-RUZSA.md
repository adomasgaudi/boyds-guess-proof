# REFEREE-RUZSA: referee of Corollary RZ (Theorem J extends Delaygue's partial case of Ruzsa's conjecture)

> 2026-12-08, 21:13–21:22 Vilnius time. Session "Referee - Ruzsa Corollary" (brief: `board/BRIEFS-WAITING-MATH.md`). I did not write the claim and tried to break it.
> **Read:** `AGENT-ONBOARDING.md`; `explore/THEOREM-J-USES.md` (Verdict, §2, Corollary RZ); `explore/SN-ATTEMPT.md` §1.1, §2, §3.1–3.3; `FINDINGS.md` F334–F335; `explore/DUBININ-SOURCES-2.md` (sibling session, for the Dubinin-book prior art); **Delaygue, arXiv [2502.13068v2](https://arxiv.org/abs/2502.13068) full text** (arXiv HTML via curl, converted to text, read in full: it is 4 pages); arXiv abstract of Delaygue–Rivoal [2102.01534](https://arxiv.org/abs/2102.01534) and a grep of its HTML.
> **Script:** `explore/referee-ruzsa.js` → `explore/referee-ruzsa.log` (Node; written **without reading** `theorem-j-ruzsa*.js`; own quadrature for m, own optimiser, own capacity chart).
> **Labels:** [Proved here] · [Source] read in the named paper · [Computed] · [Opinion] · [Not checked].
> **Standing caveat:** Theorem J is now checked by me as well (§2 row J1–J5), but no human has refereed it.

## Verdict

**Correct, with one precision gap that must be fixed in the statement (inherited from Delaygue).** Novelty: no prior art found. Value: footnote-level, S0 I1 at most.

1. **The logic is right.** Delaygue's proof uses Dubinin's theorem in exactly one place (proof of Lemma 2.1, inside Theorem 1.1 via (2.1)). Replacing it by Theorem J with a real exponent n is legitimate: I re-checked every step of J for non-integer n and found no use of integrality. The strict inequality τ(K) < √e, which is all that Delaygue's §2.4 needs, follows from RZ's hypothesis by contradiction. [Proved here, given Theorem J and Delaygue's cited ingredients]
2. **All numbers reproduce** with an independent script: 0.427 (three directions), R_4 … R_20, the one-free-direction cases 0.393 and 0.479, and the "true limit" ≈ 0.886. R_8 and R_20 are stated as 1.010 and 1.533; my sharper optimum gives 1.0095 and 1.5322, so the stated values are slightly conservative (still true as sufficient conditions). [Computed]
3. **Gap (precision, fixable): what "singular direction" and "nearest singularity" mean.** Delaygue defines Sing(f) as points where *no* analytic continuation of f from 0 is holomorphic, then in Lemma 2.1 uses the *principal* branch on the plane cut along rays from those singularities. These differ. Example [Proved here]: f(x) = √(√2 − √(1 − x)) is algebraic (so D-finite); Sing(f) = {1} under the literal definition (one singular direction), but the principal branch, continued along [0, −1], has a branch point at x = −1 (there √(1 − x) = √2), while the other branch is holomorphic there. So the proof of Lemma 2.1, read literally, misses a singular direction. **Fix:** count directions and moduli ρ_k for the principal branch (the Mittag-Leffler star of f at 0). Delaygue surely means this; Corollary RZ must say it explicitly, since its whole content is a condition on the ρ_k. Whether a primary pseudo-polynomial can have such a hidden singularity, and whether Lemma 2.1's *conclusion* actually fails for my example, I did not check. [Opinion: a remark in any write-up, and a polite note to Delaygue if this ever goes out]
4. **Novelty [Source + searches, §3]:** Delaygue v2 states only ≤ 2 directions; his other Ruzsa paper (with Rivoal) has no capacity argument; the only work citing him (OpenAlex) is a function-field thesis that does not touch singular directions; no arXiv paper on Ruzsa's conjecture since. No unequal-length *upper* bound for star capacity found (sibling `DUBININ-SOURCES-2.md`: Dubinin's 2014 book only *asks* the n = 2 two-length question, Exercise 4.4(7)). Google Scholar and Semantic Scholar citation lists **not reached** (§3).
5. **Value [Opinion]:** a correct, explicit, modest extension of a 4-page 2026 partial result; it does not touch the hard case (many directions with singularities near modulus 1/e). Specialist interest only. Not a LinkedIn headline on its own; good as a second application inside a write-up of Theorem J.

**Corrected statement (use this one).** *Let (a_n) be a primary pseudo-polynomial with limsup |a_n|^{1/n} < e and f = Σ a_n xⁿ. Continue f from 0 along rays (principal branch). Let θ₁, …, θ_r be the directions in which this branch meets a singularity, ρ_k the modulus of the first one on ray θ_k, and u_k = 1/(√e·ρ_k). If for some real n > 0 and λ > max_k u_kⁿ, (1/n)·Σ_k m(u_kⁿ/λ) < 2π·log(λ/(λ − 1)), then (a_n) is a polynomial sequence.* (m(ρ) = 2∫₀^ρ arcsin(s)/s ds.)

## 1. Check table (one row per step of Corollary RZ and per number)

| # | Item | Checked how | Agrees? | Gaps |
|---|---|---|---|---|
| D1 | Perelli–Zannier: f D-finite, radius ρ > 1/e | [Source] Delaygue Thm A and §2.4; radius = 1/limsup\|a_n\|^{1/n} > 1/e | ✔ | Cited, not re-proved (fine: published 1984) |
| D2 | Continuation of f to ℂ minus rays from the first singularity in each direction; g(x) = x⁻¹f(1/x) analytic off the hedgehog K = ⋃[0, 1/α_k], ℂ∖K connected | [Source] Delaygue Lemma 2.1 proof; my reading of his Sing(f) definition | ✔ **with the fix of Verdict 3** | **Gap (precision):** literal Sing(f) can miss directions of the principal branch; counterexample f = √(√2 − √(1−x)). Fixed by defining directions via the principal branch |
| D3 | Pólya: limsup\|det H_n\|^{1/n²} ≤ τ(K) | [Source] Delaygue Thm D (Pólya 1928) | ✔ | Cited |
| D4 | Lower bound: det H_n ≠ 0 ⇒ \|det H_n\| ≥ exp(n²/2 + o(n²)) | [Source] Delaygue Lemma 2.2 + PNT computation in §2.4; I re-did the Abel summation Σ_{p≤n−1}(n−p)log p = Σ_{k<n}θ(k) ~ n²/2 | ✔ | – |
| D5 | Hence τ(K) < √e ⇒ f rational ⇒ (Zannier) polynomial sequence | [Source] §2.4 + Kronecker; strictness: τ < √e gives \|det H_n\| ≤ (τ+ε)^{n²} < e^{n²/2 + o(n²)} | ✔ | Delaygue only needs τ < √e; he proves the stronger τ < e/2. Only Theorem E is replaced, nothing else |
| D6 | Dubinin enters **only** in Lemma 2.1 | Read the whole paper (4 pp.) | ✔ | No other use of r = 2: the "two" comes only from e·4^{−1/r} < √e ⇔ r ≤ 2 (I checked: r = 2 gives 1.359, r = 3 gives 1.712 > 1.649) |
| J1 | Chart: capacity-1 hedgehog = complement of Φ(\|w\|>1), Φ = w∏(1 − z_j/w)^{p_j}, Σp = 2; spike k ↔ arc k, length = max of ∏\|e^{iu} − z_j\|^{p_j} | [Cited: classical radial-slit map] + [Computed] regular 3-star gives 4^{1/3} to 10⁻¹⁰; a two-spike chart gives lengths summing to 4.00000000 (segment of capacity 1) | ✔ | Textbook reference still wanted (as SN-ATTEMPT says) |
| J2 | F = ∏(1 − w z̄_j)^{q_j}, q_j = n p_j, **real n**: principal branches well defined (Re(1 − w z̄) ≥ 0), F(0) = 1, \|F\| = H on the circle, arg F affine of slope n on each arc | Re-derived: arg(1 − e^{i(u−x)}) = (u−x)/2 − π/2 ∈ (−π/2, π/2) for u − x ∈ (0, 2π); slope Σq_j/2 = n | ✔ | None; integrality never used |
| J3 | (J0) mean value: (1/2π)∫log\|λ − F\| = log(λ − 1) for λ > max H | Max principle + harmonicity of log\|λ − F\| (no zeros, continuous to boundary) | ✔ | – |
| J4 | Lemma L for an interval of **any** length (the image ψ(arc) has length n·ℓ_k, may exceed 2π) | Re-derived: g_s = ∂_t[arg(1 − s e^{it})/s], arg ∈ [−arcsin s, arcsin s] ⇒ ∫_J g_s ≥ −2arcsin(s)/s for every interval J; superlevel sets are intervals since log H is concave on the arc | ✔ | – |
| J5 | Theorem J holds numerically for real n | [Computed, (C)] 4000 random hedgehogs, 1–7 spikes, random weights, n ∈ (0.1, 5.1), 7 values of λ each: minimum relative slack +4·10⁻⁷ (at one spike, where J is an equality) | ✔ no violation | Random search, not a proof |
| RZ1 | Contradiction step: if τ(K) = d ≥ √e then (L_k/d)ⁿ ≤ u_kⁿ < λ, so J applies; m increasing ⇒ hypothesis contradicts J | Re-derived | ✔ | λ > max u_kⁿ ≥ max h_k is needed and is in the hypothesis |
| RZ2 | Worst case u_k → √e for the "free" directions (ρ_k > 1/e strictly) | Monotonicity of m plus continuity in λ: the strict inequality at λ = e^{n/2} persists for λ slightly larger | ✔ | – |
| RZ3 | Number of spikes = number of directions; one spike per direction; N = 1, 2 allowed in the chart | Re-derived | ✔ | – |
| N1 | m(1) = π log 2 | [Computed, (A)] Gauss–Legendre on φ·cot φ: 2.1775860903036 = π log 2 to 13 digits; m(0.5) agrees with a 2·10⁶-point midpoint rule to 10 digits | ✔ | – |
| N2 | r = 3, n = 3/2, λ ↓ e^{3/4}: RHS 4.01718, c* = 0.86167, modulus ≥ 0.4269 | [Computed, (B1)] RHS 4.0171762976, c* = 0.8616715, 1/(c*e) = 0.426937; gaps at c = 0.5, 0.8, 0.85, 0.86: −0.6389, −0.1276, −0.0249, −0.0036 | ✔ all digits | – |
| N3 | r = 3 with n, λ optimised: 0.8622 → 0.427 | [Computed, (B2)] c_max = 0.862181 (n = 1.545, λ = e^{n/2}), modulus 0.42668; certificate c = 0.8621, n = 1.55: gap −1.6·10⁻⁴ | ✔ | – |
| N4 | R_4 = 0.622 | (B2) c_max 0.591564, R = 0.62188; certificate n = 1.99, λ = e^{n/2}·1.0062 | ✔ | – |
| N5 | R_5 = 0.753 | (B2) 0.488555 → 0.75300; certificate gap −1.3·10⁻⁴ | ✔ | – |
| N6 | R_6 = 0.854 | (B2) 0.430796 → 0.85395 | ✔ | – |
| N7 | R_8 = 1.010 | (B2) 0.364434 → **1.00946** | ✔ (stated value conservative by 0.0005) | Rounding: 1.0095 would be the sharper 4-digit value |
| N8 | R_10 = 1.131 | (B2) 0.325362 → 1.13068 | ✔ | – |
| N9 | R_20 = 1.533 | (B2) 0.240106 → **1.53216**; certificate c = 0.2401, n = 2.75, λ = e^{n/2}·1.1267: gap −1.4·10⁻⁵ | ✔ (stated value conservative by 0.001) | Scout's coarser c = 0.2400; sharper value 1.532 |
| N10 | One free direction: r = 3 needs ≥ 0.393, r = 4 needs ≥ 0.479 | (B3) 0.3929, 0.4792 | ✔ | – |
| N11 | Three free directions never work | (B4) e·4^{−1/3} = 1.71241 > √e = 1.64872; J's best gap for three equal spikes at u = √e is +2·10⁻⁶ ≥ 0 (J is exactly Dubinin there) | ✔ | – |
| N12 | Method's true limit c ≈ 0.886 (modulus ≥ 0.415); max capacity at J's threshold < √e | (D) own chart + Nelder–Mead, 3 spike orders × 6–8 restarts: c = 1 gives 1.71241 = Dubinin's equality value; max cap at c = 0.8617 is 1.63529 (scout: 1.6356, same conclusion), crossing √e at c ≈ 0.8863 → modulus 0.4151 | ✔ | Optimisation, not certified; my 1.63529 is slightly below the scout's 1.6356, so mine may be less converged; both < √e |

**Check loop.** Pass = each step has a definite verdict; each number reproduced independently to the stated digits; each prior-art source has an outcome. Steps D1–D6, J1–J5, RZ1–RZ3: all have a verdict (D2 with the stated fix). Numbers N1–N12: all reproduced to the stated digits; N7 and N9 reproduce and are slightly conservative. Prior art: every source in §3 has an outcome. **All rows pass.**

## 2. Attempts to break it, and what happened

- **Integer exponents hidden in J?** No: §1 rows J2–J4. The only place a non-integer exponent could hurt is the branch of (1 − w z̄)^q, and the half-plane condition makes the principal branch continuous on the closed disc.
- **Is Theorem J false somewhere?** Random search (row J5) found nothing; its minimum slack sits at the one-spike equality case, as it should. The 3-spike true-capacity optimisation (row N12) stays below J's prediction everywhere.
- **Does Delaygue use "two directions" anywhere else** (e.g. symmetry, real coefficients)? No (row D6).
- **Is "singular direction" well defined?** Not as written: Verdict 3. This is the one real finding of this referee pass.
- **Is the result already implied by something cheap?** Symmetrisation gives only *lower* bounds for capacity, so it cannot help. A perturbation argument ("a short third spike changes capacity little") would at best give an unspecified threshold, not 0.427 [Opinion, not worked out].

## 3. Prior art

| Source | Reached? | Outcome |
|---|---|---|
| Delaygue, arXiv 2502.13068 v2 (= Bull. LMS 2026, [doi 10.1112/blms.70332](https://doi.org/10.1112/blms.70332)) | Yes, full HTML | Only ≤ 2 directions; no remark on unequal distances. Published version not read (paywall not tried); arXiv v2 is dated after acceptance, 10 Mar 2026 |
| Delaygue's other papers (arXiv API `au:Delaygue`, 15 papers) | Titles all; Delaygue–Rivoal 2102.01534 abstract + HTML grep | Only 2102.01534 is about Ruzsa: effective Perelli–Zannier, Pólya-type result; grep finds no "Dubinin", "hedgehog", "transfinite", "capacity", "Hankel". Not there |
| Works citing Delaygue 2026 | OpenAlex (`cites:W7138346034`): 1 work | Xiao Guo, *Improved Bounds for the Function Field Analogue of Ruzsa's Conjecture* (thesis, 2026, [doi 10.11575/prism/52082](https://doi.org/10.11575/prism/52082)), abstract read: function-field setting, no singular directions. Not there |
| Semantic Scholar citations | **No**: HTTP 429 (rate limit) | Not reached |
| Google Scholar "cited by" | **No**: my command-line request was blocked by this session's permission system | Not reached |
| arXiv API: "Ruzsa's conjecture" (abstract) | Yes, 30 hits | Only Delaygue is about congruence-preserving functions; the rest is additive combinatorics. No newer partial result |
| arXiv API: "transfinite diameter AND star", "hedgehog AND transfinite diameter", "capacity AND radial segments", "capacity AND star AND rays AND lengths" | Yes | One hit (Habegger–Schmidt 2608.00774, already dead in THEOREM-J-USES). No unequal-length star bound |
| Web search (extended): unequal-ray star capacity upper bound | Yes | Hits are Dubinin–Karp two-sided bounds for *intervals* ([arXiv 0905.3283](https://arxiv.org/abs/0905.3283)) and Solynin–Zalgaller's polygon isoperimetric inequality (Annals 2004, [pdf](https://annals.math.princeton.edu/wp-content/uploads/annals-v159-n1-p05.pdf)), titles/snippets only. Neither is a star bound with unequal rays |
| Dubinin's 2014 book and 2018 problems chapter | Via sibling `explore/DUBININ-SOURCES-2.md` (not re-read by me) | Only Exercise 4.4(7) asks a two-length question (n = 2); no multi-length upper bound, no Jensen/arcsine argument |

## 4. Not done / could not check
- Did not read the published Bull. LMS version (only arXiv v2).
- Google Scholar and Semantic Scholar citation lists not reached (see §3).
- Did not check whether Lemma 2.1's conclusion actually fails for the example in Verdict 3 (that needs Hankel-determinant asymptotics of an algebraic function); only that the proof step does.
- Theorem J still has no human referee.

## 5. Rating
FINDINGS row F341: proved (conditional on Theorem J), S0 I1. Anchor: below any published partial result; a correct footnote-level extension of one, of interest to perhaps ten specialists.
