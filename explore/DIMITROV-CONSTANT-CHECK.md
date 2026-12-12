# DIMITROV-CONSTANT-CHECK: independent check of `explore/DIMITROV-CONSTANT.md`

> 2026-12-08 · checker did not write the file under review. Sources:
> - Dimitrov, arXiv 1912.12545 v1 (HTML, read by a subagent to ~80%, with quotes);
> - the public Lean development `mlgraham/lean-eval-dimitrov-submission` (read on the web only: README, `Submission.lean`, `TransfiniteDiameter.lean`, `DubininReduction.lean`, `StarContainment.lean`, `InvertedComplement.lean`).
>
> New script `explore/dimitrov-check-sc.js` (`node dimitrov-check-sc.js`, ~2.7 h wall-clock as 18 parallel jobs, n ≤ 4 in under 6 min, n = 6 is most of it; `quick` for a 20 s version). Its log is summarized in §2.
> Labels: **[Proved]** · **[Cited]** (from the paper as read) · **[Observed]** numerics · **[Spec]**.

## Verdict

**Conjecture A survives every test, to machine precision. It is still unproved, and the claimed constant follows from it with no other gap.**

- **(1) The (log 2)/4 derivation is correct [Cited + Proved].** The paper has exactly the chain the file describes:
  - the series √(P₂P₄) ∈ ℤ[[1/X]], from P₄ ≡ P₂ mod 4 (Lemma 2.1, Prop 2.2);
  - the cut set K(αᵢ², αᵢ⁴), a hedgehog with 2n spikes;
  - Bertrandias' criterion (Cor 5), threshold d(K) < 1;
  - Dubinin's bound d ≤ (max\|aᵢ\|^N/4)^{1/N} with N = 2n and max ≤ R⁴, giving R < 4^{1/(8n)} = 2^{1/(4n)}.

  The file's claim about **where the constant binds** is also right. Non-reciprocal α are already covered by Smyth (log θ₀ = 0.2812 > 0.1733), and reciprocal α with no conjugate on \|z\| = 1 by Dimitrov's Thm 6 ((log 2)/2) and Pritsker (0.4407). So (log 2)/4 is the best known bound only for reciprocal α with conjugates on the unit circle (Salem-like).
- **(2) Conjecture A** says that n spikes ≤ a plus n spikes ≤ b give d(K) ≤ ((aⁿ + bⁿ)/4)^{1/n}.
  - **Symmetric case [Proved]:** exact, via z ↦ zⁿ onto the segment [−bⁿ, aⁿ].
  - **Search for a counterexample [Observed]:** a second, independent capacity method was used: the exact Schwarz–Christoffel-type map onto radial-slit hedgehogs. It has no linear solve; capacity is the leading coefficient, exact to ~10⁻¹². It searched n = 1…6, b/a ∈ {0.05, 0.3, 0.5, 0.7, 0.9, 0.99}, every cyclic order of long and short spikes for n ≤ 4 (9 of 26 orders for n = 5, 12 sampled orders for n = 6, the alternating order not among the samples), with free angles. **Worst ratio of the maximal capacity to the formula: 1 + 6.7·10⁻¹³ (n = 2, b = 0.05, alternating order; i.e. equality to solver precision).** Every non-alternating order (clustered aabb…, aaabbb, …) stays strictly below the formula: at n = 5, 6 the best sampled order is 2·10⁻⁹ to 1.1·10⁻³ below it. Where the alternating order was searched (n ≤ 4), the optimizer always returns the alternating regular star; for n = 5, 6 the formula is attained by that star analytically (closed form).
- **(3) The arithmetic is right [Proved].** t² + t < 4 with t = R^{2n} gives t < (√17 − 1)/2 = 1.5615528, so c = ½·log t = **0.2228404**. The file's "0.22286" is a rounding slip in the 5th digit; its "≈ 0.2229" and "+29%" (exactly +28.6%) stand.

  **The chain has no other gap [Proved]:**
  - Overlapping or coinciding spikes are covered by monotonicity of capacity.
  - When P₂ is reducible it is the square Q² (because [ℚ(α):ℚ(α²)] ≤ 2). Then √(P₂P₄) is a polynomial, and the hedgehog step is not used at all: the paper inducts to β = α² of degree n/2. Any bound of the form n·log house ≥ c survives that induction unchanged, since (n/2)·log house(β) = n·log house(α).
  - Conjecture A **also** implies a small new reciprocal result: c ≥ log((√17 − 1)/2) = 0.4457 for reciprocal α with no unit-circle conjugates, above Pritsker's 0.4407 (same computation with k = n/2 spikes of each length).
- **(4) A proof needs a genuine extremal inequality, and Lean is far off.**
  - What is needed is a two-length Dubinin theorem for hedgehogs with *arbitrary* directions. Clustered orders such as aaabbb admit no sector decomposition with one long and one short spike per sector, so Dubinin's dissymmetrization does not apply directly. A preliminary rearrangement step (polarization) would be needed: that is research, not routine.
  - The public Lean proof never defines capacity. It proves the Dubinin-type containment through an explicit construction for **one** spike length ("Konyagin–Lev" arm matching, `StarContainment`/`ArmBridge`). A Lean version of the improvement would need a new two-length analogue of that construction, not a change "confined to `Hedgehog`/`DubininReduction`".

**Strongest evidence for:** an independent, essentially exact method finds no configuration beating the formula over 6 lengths × all orders for n ≤ 4 and sampled orders for n = 5, 6 (worst ratio 1 + 6.7·10⁻¹³ (n = 2, b = 0.05, alternating order; i.e. equality to solver precision)), and the formula is attained exactly by the alternating star.
**Strongest evidence against:** only that n ≤ 6 was searched and the optimum is found numerically (local search with restarts). Nothing rules out an exotic large-n configuration, and no proof exists.

**Honest rating.** A clean, checkable conjecture. It is numerically very solid in the tested range and would improve Dimitrov's constant by 29% (and Pritsker's reciprocal constant slightly). The bottleneck is a capacity inequality that belongs to Dubinin's school; ask a specialist (or read Dubinin's 2014 book, Ch. 4) before investing.

---

## 1. The derivation, against the paper

| Step | File's claim | Paper (v1) | Verdict |
|---|---|---|---|
| Auxiliary series | √(P₂*P₄*) ∈ ℤ[[1/X]] | Prop 2.2, eq. (4), §4: f(1/X) = √(P₂*(1/X)P₄*(1/X)) | agrees |
| Integrality | P₄ ≡ P₂ mod 4 | Lemma 2.1 (Smyth/Arnold), proof by Newton–Girard | agrees |
| Cut set | 2n spikes [0, αᵢ²], [0, αᵢ⁴] | §4: hedgehog with 2n vertices, possibly overlapping edges | agrees |
| Rationality | Bertrandias, d(K) < 1 | Thm 4, Cor 5 (the ℤ case, empty S) | agrees ("Pólya/Bertrandias" is loose; it is Bertrandias) |
| Capacity | Dubinin, N = 2n, max ≤ R⁴ | Thm 3 (equality iff regular N-gon); chain d(K) ≤ (R^{8n}/4)^{1/(2n)} | agrees |
| Threshold | R < 2^{1/(4n)} | same | agrees |
| Endgame | P₂P₄ square ⇒ root of unity; induction if P₂ reducible | Lemma 2.3; "Theorem 1 now follows by induction on the degree n" | agrees; the induction is spelled out in §3 below |
| Reciprocal, no circle roots | (log 2)/2 | Thm 6: house ≥ 2^{1/(2n)} | agrees |

**Where it binds.** Non-reciprocal: house^n ≥ M(α) ≥ θ₀ (Smyth), so n·log house ≥ 0.2812 > (log 2)/4. Dubickas's 0.3096 is from memory and **not rechecked**, and may be asymptotic in n; the conclusion does not need it. Reciprocal without circle roots: 0.3466 (Thm 6) and 0.4407 (Pritsker, not rechecked here). So (log 2)/4 is the record only for reciprocal α with circle conjugates [Cited]. The file's formula c ≥ (log 2)/4 · n/(n − k) for k off-circle pairs (2(n − k) distinct spikes) is correct [Proved].

## 2. Conjecture A: independent computation and the search for a counterexample

**Method (different from the author's).** The author uses a boundary-element solver (piecewise-constant charges, collocation). Here I use the exterior conformal map onto a radial-slit hedgehog:

F(w) = C·w·∏ₖ (1 − e^{isₖ}/w)^{tₖ/π}, with tₖ > 0 and Σtₖ = 2π.

On \|w\| = 1, arg F is constant on each arc (sₖ, sₖ₊₁) and jumps by tₖ at e^{isₖ}. So the circle goes onto N radial slits with angles tₖ between them, and the capacity is exactly C (F ~ Cw). The slit lengths are C·max over arc k of \|F/C\|, found by dense sampling plus golden section (~10⁻¹² relative).
- **Maximizing over directions:** for fixed lengths, solve for the prevertices by Newton (residual < 10⁻¹²), then maximize C over the angles tₖ (Nelder–Mead with restarts). This is smooth, unlike a max–min formulation, which I tried first and which stalls about 10⁻⁴ below the optimum.
- **Self-tests [Observed]:** one slit gives length 4C (exact to 12 digits); regular N-stars give 4^{−1/N} to 12 digits (N = 2, 3, 5, 8).
- **Cross-validation:** on 8 random hedgehogs produced by the map with C = 1, the author's BEM returns capacity 1 ± 1.4·10⁻⁴. That is consistent with the file's stated BEM error of 3·10⁻⁴, and it validates both codes.

**Search [Observed].** n spikes of length 1 and n of length b, for every cyclic arrangement of long and short spikes (all orders up to rotation for n ≤ 4; every ⌈#/12⌉-th order for n = 5, 6), with all angles free:

Entries: best cap / formula − 1 over the orders searched (best order in brackets).

| n | orders | b = 0.05 | 0.3 | 0.5 | 0.7 | 0.9 | 0.99 |
|---|---|---|---|---|---|---|---|
| 1 | 1 (all) | 4.4e-13 | 6.7e-14 | 2.3e-13 | 1.6e-13 | 2.4e-14 | 2.2e-14 |
| 2 | 2 (all) [abab] | 6.7e-13 | 4.6e-13 | 4.0e-13 | 4.7e-13 | 3.4e-13 | 3.2e-13 |
| 3 | 4 (all) [ababab] | 4.4e-13 | 3.9e-13 | 3.6e-13 | 3.2e-13 | 3.2e-13 | 2.6e-13 |
| 4 | 10 (all) [abababab] | 2.5e-13 | 2.9e-13 | 3.7e-13 | 2.6e-13 | 2.0e-13 | 2.2e-13 |
| 5 | 9 of 26, no alternating [abababaabb] | −9.9e-9 | −6.3e-5 | −5.9e-4 | −1.1e-3 | −2.0e-4 | −2.0e-6 |
| 6 | 12 sampled, no alternating [ababaabababb] | −3.7e-10 | −1.3e-5 | −2.4e-4 | −7.8e-4 | −2.0e-4 | −2.1e-6 |

Separate per-order run (`dimitrov-check-orders.js`, all orders, 8 min 51 s): n = 3, b = 0.5: aaabbb 0.99255, aababb 0.99694, ababab 1.0000000000; n = 4, b = 0.7: non-alternating 0.99427–0.99855, alternating 1; n = 4, b = 0.3: non-alternating 0.99887–0.99970. The best sampled n = 5, 6 orders are "one defect away" from alternating, and their deficit shrinks to 0 as b → 0 or b → 1, as expected.

**Reliability.** Capacity evaluation is exact to ~10⁻¹². The maximization is a local search with restarts, so a maximum *missed* is possible in principle, but:
- (i) the alternating star is found from random starts every time;
- (ii) its value matches the closed form to < 10⁻¹²;
- (iii) for every non-alternating order the maximum found sits strictly below (on the boundary of its order class, where spikes of the same kind coalesce or the order degenerates to an alternating one).

Compare the author's search: n = 2, 3 (and 4 at two lengths) at ~2·10⁻⁴ accuracy. This check moves the evidence from "agrees to 10⁻⁴ at n ≤ 3" to "agrees to 10⁻¹² at n ≤ 4, all orders; no sampled order beats it at n = 5, 6".

## 3. Arithmetic, and the chain from the inequality to the theorem

- With a = R⁴, b = R², Conjecture A gives d(K)ⁿ ≤ (R^{4n} + R^{2n})/4. This is < 1 ⇔ t² + t < 4 with t = R^{2n} ⇔ t < (√17 − 1)/2 = 1.5615528128. So every non-root-of-unity has n·log house ≥ ½·log 1.5615528 = **0.2228404**, against (log 2)/4 = 0.1732868 (ratio 1.28596). [Proved, given A]
- **Ceiling:** for odd n the angles θₖ = (2k+1)π/(2n) put the αᵢ⁴ directions exactly between the αᵢ² directions (alternating star). There d(K) equals the formula, so no argument that uses only "all \|αᵢ\| ≤ R" can beat 0.22284. [Proved]
- **Multiplicities and overlaps:** spikes may coincide or overlap. The set is still contained in some hedgehog with n spikes ≤ R⁴ and n ≤ R², and capacity is monotone, so A applies. [Proved]
- **Reducible P₂:** for irreducible P of degree n, deg α² ∈ {n, n/2}, so P₂ is irreducible or the square of the minimal polynomial Q of α². In the square case P₄ is a square too, √(P₂P₄) is a polynomial, and the rationality step is vacuous. The paper inducts to β = α² (degree n/2). If (n/2)·log house(β) ≥ c then n·log house(α) = (n/2)·log house(β) ≥ c, and β a root of unity forces α one. **So any constant c proved for the irreducible case transfers; the split applies to every α.** [Proved]
- **P₄ a square while P₂ is irreducible:** K still contains the cut set, A still applies, and Lemma 2.3 rules out a square P₂P₄. [Proved]
- **Non-units and non-monic P:** Theorem 1 is stated for algebraic integers. The file's "WLOG α is a unit" side remark (|N(α)| ≥ 2 ⇒ house^n ≥ 2) is correct but not needed. [Proved]
- **Reciprocal bonus:** with no circle roots and k = n/2 off-circle pairs, the spikes of the inside partners lie inside the outside ones. That leaves k spikes ≤ R⁴ and k ≤ R², so A with n → k gives t² + t < 4 with t = R^{n}: c = log((√17−1)/2) = **0.4457 > 0.4407** (Pritsker). [Proved, given A]
- **Not rechecked:** Conjecture B, the κ-table of §3 of the file, the falsification scan (`dimitrov-falsify.js`), the p = 3 variant (its arithmetic, c = ⅓·log t with t³ + t = 4, i.e. 0.10707, is right), and §4 on Pritsker's weighting.

## 4. What a proof needs, and Lean

- **The statement to prove.** For any 2n segments [0, aₖ], with n lengths ≤ a and n ≤ b in arbitrary directions: cap ≤ ((aⁿ + bⁿ)/4)^{1/n}, with equality only for the alternating regular star.
- **Why it is not routine.**
  - Dubinin's equal-length proof (dissymmetrization) compares with an n-fold symmetric set sector by sector.
  - For two lengths one would want n sectors, each holding one long and one short spike. Arrangements such as aaabbb (n = 3) admit no such sectors, so a rearrangement step (polarization moving short spikes between long ones without lowering capacity) would have to come first.
  - The numerics say the alternating order is optimal, but the monotone path between orders is not obvious.
  - **First place to look:** Dubinin's book (*Condenser Capacities and Symmetrization in Geometric Function Theory*, 2014), Ch. 4, and the literature on hedgehogs with prescribed lengths (Akhmedzyanova–Dubinin 1999, unread). It may already be a corollary there. Odds of a non-specialist proving it in weeks: low.
- **Lean feasibility.**
  - Mathlib has no capacity, and the public proof (Lean 4.33, about 13k lines claimed, 86 modules, not built here) deliberately avoids defining it. Its `TransfiniteDiameter.lean` works with finite Fekete quantities, and the Dubinin step is a containment of the hedgehog in a scaled, explicitly mapped star (`StarContainment.lean`, `ArmBridge.lean`, a "Konyagin–Lev" arm-matching construction). That construction is for one spike length R and N directions.
  - The improvement would need **a new explicit two-length containment**, i.e. a formal proof of Conjecture A (or of a weaker but sufficient containment), plus re-threading the "no slack" arithmetic in `DubininReduction.lean`. Changing the constant in the arithmetic would take minutes; the capacity inequality is the whole job.
  - Feasible only *after* a paper proof exists. **[Spec]** effort: weeks to months for a skilled formalizer.
- **Caveat on that repo** (from the reading subagent): `Submission.lean`'s docstring says Dubinin's theorem is "not proved here" and names `DubininBound`, which does not appear in `DubininReduction.lean`. That file says the conformal input is proved. The docstring looks stale, and its build and axiom claims were not verified by us.
