# PREPRINTS-CHECK: the two Zenodo preprints against our Dimitrov-constant claims

> 2026-12-08, about 19:40 Vilnius time. Brief: read both preprints found in `explore/PRIOR-ART-3.md` in full, check every proof step, compare them with `explore/SN-ATTEMPT.md` and `explore/PROVABLE-GAIN.md`, and say what is still ours.
> **How it was done.** Two referee subagents each read one full PDF. WebFetch could not decode the PDFs, so each subagent decompressed its saved copy with Node's zlib and read the extracted text: all 18 pages of shou, and all 5 pages of He, rebuilding He's lost superscripts and bars from the embedded MathML. Each went through every numbered statement and tested it with Node scripts. Their full notes are outside the repo, in the session notes folder, as `shou-referee.md` and `he-referee.md`. I re-derived the key steps of He's proof myself and ran my own independent test (§2). I recomputed every constant below.
> **Labels:** [Checked] statement and proof read and found correct, by a subagent and/or me · [Computed] a number from a script · [Cited] from the named source · [Opinion] · [Unverified].

## Verdict

1. **Both preprints look sound.** No error, no gap and no counterexample was found in either one, at any step. That is an AI-referee judgement. **No human expert has checked either preprint, or ours.**
2. **If they hold, the best constant for all α is now (log 2)/2 = 0.34657.** That is exactly twice Dimitrov's (log 2)/4 = 0.17329. It is fixed by He's non-reciprocal bound, not by anything of ours. Our all-α results (0.2114 hedgehog-only, 0.2812 with Smyth) are **superseded**.
3. **What is still ours, honestly:**
   - **Theorem J**, a multi-length form of Dubinin's hedgehog capacity inequality, proved by refining fedja's Jensen-formula argument. Neither preprint has anything like it; neither even mentions Dubinin.
   - As a consequence, a reciprocal bound of **0.37807**. That is 1.5% above shou's 0.37233, by an unrelated method.
   - Much larger bounds for reciprocal α with many unit-circle conjugates (the Salem-like case): for example, 0.63 when at most a tenth of the conjugates lie off the circle (κ ≤ 0.1). [Computed only; the theorem proves only the uniform 0.378.]

   **One-sentence claim:** *"We prove a multi-length version of Dubinin's hedgehog capacity bound; in Dimitrov's argument it gives n·log house(α) ≥ 0.378 for every reciprocal non-cyclotomic α, slightly above a recent preprint's 0.372 by an independent method, and much more when most conjugates lie on the unit circle."* It is a modest, unrefereed technical result, not newsworthy on its own. [Opinion]
4. **The newsworthy fact here is not ours.** Two unrefereed November 2026 preprints, one of them openly AI-generated, together double Dimitrov's 2019 constant. Our part is an independent check that found no error, plus a third, independent route to a reciprocal bound above 0.37. [Opinion]

---

## 1. shou, *A uniform lower bound for the degree-scaled L2 height* (Zenodo [24143384](https://zenodo.org/records/24143384))

**About the paper.** [Cited, PDF p.1 and p.17, Zenodo page]
- **Author:** "shou". No affiliation; a Gmail contact on the title page.
- **Version:** "Version 2 – 12 November 2026", 18 pages, CC BY 4.0. Version 1 is mentioned only in §9 and is not on the record.
- **AI statement (§9):** OpenAI Codex/ChatGPT and Claude "generated substantial portions of the mathematical argument and exposition". There is no expert verification and no formalisation. Version 2 includes changes made after a Claude review of Version 1.
- **References:** it compares itself with Dimitrov arXiv v1 and Pritsker. **Dubinin is not cited.**

**What it proves.**
- **Theorem 1.1:** m₂(α) = d·h₂(α) ≥ √(log 2/5) for every algebraic number α that is not zero or a root of unity. Here h₂ is the L2 Weil height.
- **Corollary 7.1:** the same bound for m_p, 2 ≤ p ≤ ∞.
- **Corollary 7.2:** every reciprocal non-cyclotomic algebraic integer satisfies d·log house(α) ≥ c₂ = 0.3723297. Unit-circle conjugates are allowed.

**Method.** Nothing like a hedgehog. The core case is a reciprocal unit with a non-square trace radical.
1. **Arithmetic lower bound.** P₈ ≡ P₄ (mod 8), from a Gauss/Euler congruence. With an integral square root and Padé approximants, every Hankel minor of a certain power series is divisible by 2^{L_r(N)}, with L_r(N) ≈ N²/r and r = d/2 (§2).
2. **Analytic upper bound.** The same minors grow at most like cap(K)^{N²}. Here K is a compact set in the trace plane y = x + 1/x, made of [−2, 2] plus the Joukowski images of radial slits (§3).
3. **Capacity estimate.** Subadditivity over a common base (Lemma 4.1) and the one-slit capacity cosh²(v/2) give log cap K ≤ 20·S, where S = Σ (log|σα|)² over the conjugates outside the circle (§4).
4. **Squeeze.** Comparing 1–3 gives d·S ≥ (log 2)/10 (Prop 6.2). A descent through α², or c·α² with c² = −1, reduces the square case to the non-square case (§5).
5. **Other classes.** Smyth covers non-reciprocal units, and a p-adic place covers non-units.
6. **Corollary 7.2:** for a reciprocal α, max|log|σα|| = log house, so m₂ ≤ d·log house.

**Step-by-step check.** All [Checked] by the subagent. Details are in `shou-referee.md`.

| Step | Verdict | Tests |
|---|---|---|
| §1 definitions, m₂² = 2dS for reciprocal units | correct | – |
| L2.1 mod-8 power congruence | correct | 2000 matrices, 300 polynomials: 0 failures |
| L2.2 integral radical, F ≡ A + 4B (mod 8) | correct | Catalan identity k ≤ 12; 300 cases: 0 failures |
| L2.3 Padé approximants; L2.4 rank factorisation; L2.5 Smith exponents | correct | – |
| P2.6 2-adic divisibility of Hankel minors; closed form (2.11) | correct | 7200 minors: 0 violations, bound attained (slack 0); for Lehmer, v₂ matches L₅(N) exactly for N = 5…40 |
| L2.7 full column rank; C2.8 | correct | 1504 cases: 0 failures |
| L3.1 exterior moments; P3.2 analytic upper bound; C3.3; R3.4 sharpness | correct; the logic and the order of limits were checked, but rest on cited potential theory (Saff, Bost) | Lehmer: log\|Δ_N\|/N² goes from 0.86 down to 0.42 by N = 40, inside the predicted sandwich [0.1386, 0.3909] in the limit |
| L4.1 common-base capacity inequality; L4.2 one slit cosh²(v/2); P4.3 the factor 20 | correct | boundary-element capacity solver; my recomputation: sup (2 log cosh 2t + 2 log cosh 4t)/t² = 20, at t → 0 |
| L5.1–5.4 and P5.5 descent | correct | – |
| L6.1 trace quotient Q₈ ≡ Q₄ (mod 8); P6.2 dS ≥ (log 2)/10 | correct | 300 cases: 0 failures |
| Thm 1.1 assembly; C7.1; C7.2 | correct | non-reciprocal: 2 log θ₀ = 0.5624 > 0.3723; non-units: (log 2)² = 0.4805 > 0.1386 |

**Could not check:** the supplementary zip (not opened); any differences between v1 and v2; the cited potential-theory facts themselves (δ_N → cap, regularity, the extended minimum principle), which were taken as standard. **Weakest point:** Lemma 3.1 and Prop 3.2, the analytic half of the squeeze. [Opinion]

**Sanity check against data.** [Computed by the subagent; agrees with F294 in `explore/STRESS-SN.md`] The smallest d·log house over reciprocal polynomials with coefficients in {−1,0,1} up to degree 20, and in {−2,…,2} up to degree 12, is 1.184. That is about 3.2 times 0.3723. No counterexample.

## 2. 贺祺隽 (He Qijun), *A strengthened Schur–Cassels product inequality …* (Zenodo [24225091](https://zenodo.org/records/24225091))

**About the paper.** [Cited]
- **Author:** He Qijun, named on Zenodo only. The 5-page PDF has no author name, affiliation or AI statement.
- **Dates:** published 14 Nov 2026 as record v1. The file is named "修订版-v4" ("revised edition v4"). The PDF was created on 14 Nov 2026 at 19:12 Vilnius time.
- **References:** Schur 1918, Cassels 1966, Alexander 1972, Ounaïes arXiv 2601.10411, and Dubickas 1997 and 2020.

**What it proves.**
- **Theorem 1.1:** for any complex z₁…zₙ, ∏_{j,k}|1 − zⱼz̄ₖ| ≤ ∏ⱼ|1 − |zⱼ|^{2n}|. The product is over all ordered pairs, the diagonal included, with no hypotheses.
- **Corollaries 4.1–4.2:** applications to the Alexander conjecture and to Schur's inequality.
- **Corollary 4.3:** every non-reciprocal algebraic integer of degree n has house(α) ≥ 2^{1/(2n)}, so n·log house ≥ (log 2)/2 = 0.34657.

**Method.** Linear algebra only, no potential theory.
1. Let G = (1/(1 − zⱼz̄ₖ)) and D = diag(zⱼⁿ). Then G − DGD^H has entries Σ_{m<n} zⱼ^m z̄ₖ^m, so it equals VV^H, with V the n×n Vandermonde matrix. This is positive semidefinite.
2. A determinant lemma (L2.1): if G is invertible Hermitian and M = G − DGD^H ⪰ 0, then det M ≤ |det G|·∏|1 − |dᵢ|²|. It is proved by induction with Schur complements.
3. Cauchy's determinant: det G = ∏_{j<k}|zⱼ − zₖ|² / ∏_{j,k}(1 − zⱼz̄ₖ). Also det VV^H = ∏_{j<k}|zⱼ − zₖ|².
4. Dividing gives Theorem 1.1.
5. Corollary 4.3: Res(P, P*) = ±∏_{j,k}(1 − αⱼαₖ) is a non-zero integer for non-reciprocal monic P. Because the roots are closed under conjugation, it equals the left side of Theorem 1.1. If house^{2n} < 2, every factor |1 − |αⱼ|^{2n}| is below 1, a contradiction.

**Step-by-step check.**

| Step | Verdict | Tests |
|---|---|---|
| (1) ⇔ (2) (diagonal divided out) | correct [Checked] | – |
| L2.1 determinant lemma | correct [Checked]: the subagent expanded identity (4) by hand | 200,000 random cases, G mostly indefinite: max relative excess 1.9·10⁻¹⁶ |
| §3: the G − DGD^H = VV^H identity, Cauchy determinant (7), assembly | correct [Checked by the subagent; steps 1, 3 and 4 above re-derived by me] | n = 2 reduces to Cauchy–Schwarz by hand |
| Thm 1.1 overall | correct | subagent: adversarial local search for n = 2–10 never above 0, equality at regular n-gons. Mine (`he1.js` in my scratchpad, not kept): 300,000 random tuples with mixed moduli, n ≤ 8, max log(LHS/RHS) = 8.9·10⁻¹⁶ |
| Cor 4.1 (Alexander), 4.2 (Schur) | correct [Checked] | Ounaïes 2601.10411 exists |
| Cor 4.3 (house) | correct [Checked]: the conjugation substitution is legitimate, the diagonal is included, and P monic makes the sign irrelevant | 76,010 monic polynomials up to degree 20: smallest n·log house = 0.421799 = (3/2)·log θ₀ (x³ + x² − 1 family), above 0.34657 |
| §5, Remark 5.1 | correct [Checked] | – |

**Could not check:** whether Theorem 1.1 or Lemma 2.1 is already known in matrix theory. It looks like Pick-matrix or Stein-equation territory [Opinion, unsourced]. Also unchecked: whether Dubickas or later work already has a resultant bound like this. **Nits:** (7) needs a continuity argument when some zⱼ = 0; the ε-perturbation is terse; the abstract says "Schur–Zassenhaus" where Schinzel–Zassenhaus is meant. **Weakest point:** none found. The open question is novelty, not correctness.

**A remark of my own.** [Opinion] The proof is short and elementary. It improves Dubickas's 1997 non-reciprocal constant 0.3096 (as cited by the Smyth survey and Pritsker), so either it is a real find or it is in the matrix-theory literature already. This is worth a specialist's minute.

## 3. Side by side

All constants c mean n·log house(α) ≥ c. Every row is unrefereed by humans.

| Class of α | Dimitrov 2019 [Cited] | shou | He | ours (SN-ATTEMPT / PROVABLE-GAIN) | best now |
|---|---|---|---|---|---|
| all non-cyclotomic α | 0.17329 | (0.2812 with Smyth; not stated in the paper) | – | 0.21142 hedgehog alone (Thm D); 0.28120 with Smyth (Cor G) | **0.34657** (He + shou, or He + ours) |
| non-reciprocal | 0.2812 (Smyth), 0.3096 (Dubickas, cited) | – | **0.34657** | – (we use Smyth) | 0.34657 (He) |
| reciprocal, no circle conjugates | 0.34657 (Dimitrov Thm 6); 0.44069 (Pritsker) | 0.37233 | – | 0.37807 | 0.44069 (Pritsker) |
| reciprocal, with circle conjugates | 0.17329 | **0.37233** | – | **0.37807** (Thm R); 0.329 (Thm R′); larger for κ < ½ (e.g. 0.6296 at κ = 0.1) [Computed] | **0.37807 (ours)**, if correct |
| L2 height m₂, all α | – | **0.37233** (a new type of statement) | – | – | shou |
| hedgehog capacity, several spike lengths | Dubinin, one length | – | – | **Theorem J, Cor J2** | ours |

**Where they are stronger.**
- He's non-reciprocal 0.3466 is the number that matters for all α. We have nothing there.
- shou's Theorem 1.1 is an L2-height statement, stronger in kind than a house bound, which our method cannot give.
- Both are more elementary or more self-contained. He's is five pages of linear algebra.

**Where ours is stronger.**
- Reciprocal α with circle conjugates: 0.37807 against 0.37233. The ratio is 1.0154, so +1.5%.
- Our bound depends on κ, the share of conjugates off the circle, and grows sharply as κ → 0 (from the SN-ATTEMPT §3.5 table, [Computed]). shou's does not.
- Theorem J is a statement in potential theory, not only about algebraic integers. Neither preprint has it.

**Same method or different?** Entirely different.
- ours: Dimitrov's hedgehog plus a refinement of fedja's Jensen-formula argument (and, in PROVABLE-GAIN, submodularity plus Dubinin's dissymmetrization);
- shou: 2-adic Hankel divisibility against capacity in the trace plane;
- He: a determinant inequality and the resultant.

No step is shared. So shou's 0.3723 and our 0.3781 are independent confirmations, at least that the reciprocal class with circle conjugates clears 0.37. [Opinion]

## 4. Combining their results with ours

- **All α:** min(non-units log 2 = 0.6931, non-reciprocal 0.34657 [He], reciprocal max(0.37807, 0.37233)) = **0.34657 = (log 2)/2**.
  - This needs He plus either reciprocal result: shou's or ours. So **our Theorem R is an independent second leg of the 0.3466 headline**. If shou's analytic half failed, He plus ours still gives 0.3466. [Checked: arithmetic]
- **Reciprocal α:** 0.37807 (ours) for the circle case, and 0.44069 (Pritsker) without circle conjugates.
- **The bottleneck is now He's non-reciprocal bound.** Raising the all-α constant above 0.3466 means improving the non-reciprocal case. Boyd's conjectured optimum is (3/2)·log θ₀ = 0.42180 (recomputed; attained by x³ + x² − 1). Our hedgehog methods give only 0.2114 for non-reciprocal α, so they cannot help there. [Opinion]
- **A possible joint improvement** [Opinion, untested]: shou's capacity bound charges near-circle roots quadratically (cosh² in the trace plane), while Theorem J charges spikes per arc. Combining the two might push the reciprocal constant toward 0.44, but it would not change the all-α constant, which He's bound sets.

## 5. Number check (pass/fail loop)

Every number in this file was recomputed (Node, `he1.js` and inline) or quoted from a named file, with its location.

| Number | Value | Source / check | Status |
|---|---|---|---|
| (log 2)/4 | 0.1732868 | recomputed | ✔ |
| (log 2)/2 | 0.3465736 | recomputed | ✔ |
| √(log 2/5) | 0.3723297 | recomputed; matches shou p.15 (subagent) | ✔ |
| 0.37807 / 0.21142 / 0.28120 | Thm R, D, G | SN-ATTEMPT Verdict; reproduced in REFEREE-SN table | ✔ (cited from our files) |
| 0.329 | Thm R′ | PROVABLE-GAIN Verdict | ✔ (cited) |
| 0.6296 at κ = 0.1 | | SN-ATTEMPT §3.5 table, [Computed] there | ✔ (cited, computed only) |
| 0.37807/0.37233 | 1.0154 | recomputed | ✔ |
| θ₀, (3/2)·log θ₀ | 1.3247180, 0.4217994 | recomputed | ✔ |
| 2 log θ₀, (log 2)² | 0.5624, 0.4805 | recomputed by the subagent; 2 × 0.2811996 = 0.5624 checked by me | ✔ |
| 0.44069 Pritsker | log(1 + √2)/2 = 0.4406868 | recomputed | ✔ |
| 0.3096 Dubickas | | cited by the He subagent from the Smyth survey and Pritsker; original not read | [Unverified at source] |
| factor 20 | 4 + 16 | recomputed by the subagent (sup of the ratio) | ✔ |
| 1.184 smallest reciprocal d·log house | | subagent search; agrees with F294 | ✔ |
| 0.421799 smallest non-reciprocal | | He subagent search; agrees with F294 | ✔ |
| test counts (7200, 76,010, …) | | subagent notes | as reported, not rerun by me |
