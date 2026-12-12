# NEXT-TARGET: what to do now that two preprints have doubled Dimitrov's constant

> 2026-12-08, 19:30 Vilnius time. Brief: rank the 3–5 best next moves toward the user's goal ("something worthy of mathematicians' attention … something Levent Alpöge would conceivably do"), after `explore/PREPRINTS-CHECK.md`.
> **Read for this file:** `AGENT-ONBOARDING.md`, `explore/PREPRINTS-CHECK.md`, `explore/PRIOR-ART-3.md`, `explore/SN-ATTEMPT.md` (§1–§3.5), both referee notes in the session notes folder (`he-referee.md` in full, `shou-referee.md` §1–§4), `explore/TARGETS-2.md` (top 3), `FINDINGS.md` F285–F299, the 86 source files of the public Lean proof [mlgraham/lean-eval-dimitrov-submission](https://github.com/mlgraham/lean-eval-dimitrov-submission) (fetched into my scratchpad to read; not copied into the project), and a grep of our pinned Mathlib (`lean/.lake/packages/mathlib`, Lean 4.36).
> **Not read:** the preprint PDFs themselves. I relied on the two referee notes, which read every page. Dubinin's 2014 book and 2018 chapter, the Habegger–Schmidt and pseudo-Anosov papers (titles and abstracts only, via PRIOR-ART-3).
> **Labels:** [Source] read in the named file or repository · [Grep] searched in our pinned Mathlib · [Computed] by a Node one-liner in this session · [Guess] an estimate with no data behind it · [Opinion].

## Verdict

**Recommendation: machine-check the doubled constant in Lean, one leg at a time, using our own Theorem J as the reciprocal leg instead of shou's proof.** The end claim would be:

> *Lean-verified: every nonzero algebraic integer α of degree n that is not a root of unity has house(α) ≥ 2^{1/(2n)}, twice the constant in Dimitrov's theorem. The non-reciprocal case is He Qijun's November 2026 resultant inequality (unrefereed); the reciprocal case is a multi-length version of Dubinin's hedgehog inequality (ours), plugged into the public Lean proof of Dimitrov's theorem.*

Why this and not the rest, in one line each:
1. It turns two unrefereed November preprints into a machine-checked theorem. That is the Alpöge pattern: Lean-only verification of a fresh, unchecked result (`research/ALPOGE.md`). [Opinion]
2. It gives our Theorem J a job: one of the two legs. Formalising shou's leg instead would need capacity theory that neither Mathlib nor the public proof has (§2a). [Source + Grep]
3. Its first leg (He) is self-contained linear algebra that our local Lean setup can do now, with no downloads. It is worth posting even if the rest stalls. [Grep; the "worth posting" part is Opinion]
4. Every other option is either small (b, d), a long shot (c) or a restart from zero (e).

**Correction to the brief.** The brief calls the doubled constant "AI-generated". Only shou's preprint states AI generation. He's preprint, which sets the all-α constant, has no AI statement at all (`he-referee.md`, record facts). The doubled constant needs He's result plus a reciprocal leg: shou's (AI-generated) or ours. [Source]

## 1. Ranked moves

| Rank | Move | What would be claimed | Odds it lands [Guess] | Agent time [Guess] | News value [Opinion] |
|---|---|---|---|---|---|
| 1 | **(a′) Lean: He leg, then Theorem J/R leg, then assemble** | house ≥ 2^{1/(2n)} for all α, machine-checked | He leg ~80%; full ~40% | He leg 1–3 sessions; full 6–12 | Medium. The best we have |
| 2 | **(b) Prove the κ-dependent bound** | n·log house ≥ c(κ) for reciprocal α with a share κ of conjugate pairs off the circle | ~80% | 1–2 sessions | Low–medium; needs a prior-art check first |
| 3 | **(d) Theorem J elsewhere** | Better constants in results that use Dubinin's hedgehog bound | ~20% that any target exists | 1 session to scout | Unknown until scouted |
| 4 | **(c) Beat 0.3466 or 0.378** | A better all-α or reciprocal constant | <10% | open-ended | High if it worked |
| 5 | **(e) Leave the area** | – | – | restart | – |

### Move 1 — (a′) machine-check the doubled constant, leg by leg

**The proof splits into three legs** [Source: PREPRINTS-CHECK §4; the split is standard]:
- **non-units:** |Norm(α)| ≥ 2, so houseⁿ ≥ 2. Easy.
- **non-reciprocal units:** He's Corollary 4.3, from his Theorem 1.1.
- **reciprocal α:** shou's Corollary 7.2 (0.3723) or our Theorem R (0.3781). Either clears (log 2)/2 = 0.3466.

**What would be claimed, in stages:**
1. *Stage 1 (He leg):* "He's inequality ∏_{j,k}|1 − zⱼz̄ₖ| ≤ ∏ⱼ|1 − |zⱼ|^{2n}| and its corollary house(α) ≥ 2^{1/(2n)} for non-reciprocal algebraic integers, checked in Lean three weeks after the preprint appeared." That would be the first machine check of an unrefereed improvement of Dubickas's 1997 constant (0.3096). [The 0.3096 is cited second-hand: PREPRINTS-CHECK §5.]
2. *Stage 2 (our leg):* Theorem J in Lean, then Theorem R (reciprocal, 0.378), both on top of the public Dimitrov proof.
3. *Stage 3:* the all-α statement above, with our own Challenge file: lean-eval's `dimitrov` statement with 4 changed to 2 and the arg-count replaced by the degree.

**Why a mathematician would care.** [Opinion]
- It is a machine-checked doubling of a famous constant (Dimitrov, Annals) that, as far as anyone has searched, rests today on two unrefereed preprints that no human has checked.
- It settles the "is the AI preprint right?" question for the part that matters, without anyone trusting either of us or them.
- It adds a new, specialist-readable inequality (Theorem J) to a public formal library.

**Feasibility, checked against the sources:**

*He leg, on our local Lean 4.36 with Mathlib* [Grep unless marked]:
- **Mathlib has:**
  - the resultant, with the root-product formula `resultant_eq_prod_roots_sub` and `resultant_ne_zero` for coprime polynomials (`RingTheory/Polynomial/Resultant/Basic.lean`);
  - the Vandermonde determinant `det_vandermonde`;
  - Schur-complement determinants (`det_fromBlocks₁₁`) and Schur-complement positivity (`PosDef.lean`, section SchurComplement);
  - the matrix determinant lemma (`det_add_replicateCol_mul_replicateRow`);
  - `PosSemidef.det_nonneg`;
  - `NumberField.house`, and the norm as a product over embeddings.
- **Mathlib lacks:**
  - **Cauchy's determinant** det(1/(1 − zⱼz̄ₖ)). Grep for "cauchy" in `LinearAlgebra` finds only Cauchy–Schwarz.
  - **Determinant monotonicity** A ⪰ B ⪰ 0 ⇒ det A ≥ det B. Grep for `det_le_det`, `det_mono` and `PosSemidef.*det` found nothing beyond `det_nonneg`. He's Lemma 2.1 needs it (or the determinant lemma plus a continuity argument) in its induction step.
- **One simplification:**
  - In the application, the zⱼ are the conjugates of α. They are distinct, since the minimal polynomial is separable, and nonzero, since α is a unit.
  - Also zⱼz̄ₖ ≠ 1 for every pair, because Res(P, P*) ≠ 0.
  - So He's ε-perturbation step, which removes the distinctness assumption, is **not needed** for the corollary. [Checked against `he-referee.md` §3 and §4.3]
- **Size** [Guess]: 800–2,000 lines.
  - Our only Lean data point is `ProductLiar.lean`, 281 lines in one session.
  - The public Dimitrov proof is 13,038 lines over 86 files [Source: `wc -l`].
  - So 1–3 sessions.

*Our leg, on the public Dimitrov proof* [Source: its files]:
- **The repository is modular in exactly the right place.**
  - `MainChain.isOfFinOrder_of_conformal` takes the hedgehog of the conjugates' squares and fourth powers. Its only analytic input is a conformal map of conformal radius < 1 on a domain inside the inverted complement.
  - `DescentInduction` packages that input as `DubininFor α` and already does the reducible-P₂ descent.
- **Lemma L is already there.**
  - `LayerCake.observation` is exactly SN-ATTEMPT's Lemma L: the lower bound −∫₀^M 2·arcsin(s)/s ds = −m(M).
  - `LayerCake.integral_bound_ge` gives m(M) ≤ π log 2.
  - This agrees with F289.
- **Theorem J is a per-arc version of one existing lemma.**
  - `TruncProfile.total_bound` sums arc estimates under a single cap M for all arcs (`hMb`).
  - Its arc estimate `arc_bound` charges every arc at π log 2 (through `observation_sharp`).
  - Theorem J replaces that with one cap M_k per arc and charges m(M_k) (through `observation`). The Jensen side (`CircleProduct`, `KonyaginLev`) is unchanged.
- **The containment step needs a weighted version.**
  - The repository avoids capacity theory. `EquilateralReduction` puts every spike inside an equal-armed star, and `MaxConfig`/`MaxMin`/`CotIndep`/`Equalize`/`ArmsGe` maximise the shortest arm, show that all arms are then equal, and bound the common length by Konyagin–Lev.
  - Theorem R needs arms of different prescribed lengths: R⁴, R² and 1 for circle conjugates.
  - The natural change is to maximise min_k (log arm_k − w_k) with fixed offsets w_k. The offsets do not change the derivative rows, so `CotIndep` and `Equalize` should carry over. ArmsGe's final Konyagin–Lev step becomes a call to Theorem J. [Opinion, from reading the files' docstrings and statements, not the proofs]
- **The numerics at the target constant are crude enough for Lean.**
  - For (log 2)/2 we need only x = R^{4n} < 4. Take the fixed level λ = 4 instead of a limit λ ↓ x.
  - In the case with no circle conjugates (κ = ½), the bound needs ½[π log 2 + m(½)] < 2π log(4/3).
    - With the crude bound m(½) ≤ π/3 (arcsin s ≤ (2π/3)·s on [0, ½]), the left side is ≤ 1.6124 and the right side is 1.8076.
    - The exact margin is D_r(4) = 0.2113. [Computed: m(½) = 1.01494; m(1) = π log 2 to 10⁻⁹]
  - In the case κ = 0, the bound needs 2·m(¼) < 2π log(4/3). That follows from m(ρ) ≤ πρ.
  - So no root-finding of x_r\* is needed in Lean. [Computed + checked by hand]
- **Version gap.**
  - The public proof pins Lean v4.33.0 and Mathlib `6f1ef4e5`; ours is v4.36.0 [Source: its `lakefile.toml` and `lean-toolchain`; our `lean-toolchain`].
  - There are two options: install their toolchain and Mathlib cache, which is a download needing the user's approval, of unmeasured size; or port the ~25 files the leg needs to 4.36, with an unknown number of breakages.
  - Copying their Apache-2.0 source into our project is itself a download under the onboarding rules: ~13k lines from GitHub, needs approval.
- **Size** [Guess]: 2,000–5,000 changed or new lines, plus the port. 4–8 sessions.

*Shou's leg instead* [Source: shou-referee §3–§4; Grep]:
- It needs:
  - Green functions and level curves of a compact set in the trace plane;
  - capacity scaling cap(Γ_ρ) = ρ·cap K;
  - the Andréief identity and Schur-polynomial tableau counts;
  - δ_N → cap (Fekete–Szegő);
  - the extended minimum principle and strong subadditivity of capacity (Bost);
  - the one-slit capacity cosh²(v/2) by the Joukowski map;
  - plus the 2-adic Hankel algebra (§2), which is elementary.
- Mathlib has no logarithmic capacity at all (TARGETS-1 [Grep], confirmed: no hit for "capacity" or "transfinite"). The public Dimitrov proof has `TransfiniteDiameter.lean` (366 lines) but deliberately avoids general capacity theory (`StarContainment` docstring).
- [Guess] 10k+ lines. Not recommended.

**What could kill it:**
- **K1, a scoop.** Someone formalises He first. The preprint is public and short. [Opinion: low but rising; a GitHub repository search on 2026-12-08 for "Schinzel Zassenhaus", "Schur-Cassels", "dimitrov lean" and "zassenhaus lean4" found only the mlgraham repository and unrelated ones.]
- **K2, He's result is old.** Theorem 1.1 may sit in the Stein-equation or Pick-matrix literature, or in Dubickas. That would lower the news value of stage 1, but not its correctness. Unchecked (`he-referee.md`, prior art).
- **K3, the weighted equalisation is harder than it looks.** For example, `MaxInterior`'s margin argument may need reworking for unequal targets. Then stage 2 stalls, and stage 1 still stands alone.
- **K4, the version gap.** If the user declines the download and the port is bad, stage 2 waits.
- **K5, a statement error in our own Challenge file.** Guard: freeze the statements first, written by a different session, and diff them against lean-eval's `dimitrov` statement.

**First concrete step:** freeze the Lean statements of all legs (Task 1 below).

### Move 2 — (b) prove, not just compute, the bound as a function of κ

- **What would be claimed:** for every reciprocal non-cyclotomic α in which a share κ = k/n of the conjugates forms pairs off the unit circle, n·log house(α) ≥ c(κ), with c(κ) explicit and decreasing.
  - Examples [Computed in SN-ATTEMPT §3.5 only]: c(0.1) ≈ 0.63, c(0.02) ≈ 1.0, against Dimitrov's (log 2)/4 and shou's 0.372, which are flat in κ.
- **Feasibility:** SN-ATTEMPT's proof of Theorem R already shows the condition is affine in κ for fixed λ, and the inequality (J) is proved. What is missing is a rigorous statement of c(κ): either a closed-form lower bound or certified interval arithmetic in Node over a κ-grid with monotonicity between grid points. [Source: SN-ATTEMPT §3.5; Opinion on the method]
- **Why care:** this is the Salem-like case where the old bound was weakest, and shou's method cannot see κ. [Opinion]
- **What could kill it:**
  - Prior art. Bounds on the house in terms of the number of conjugates off the circle may be classical; not searched.
  - Dobrowolski–Voutier, log M ≥ ¼(log log n/log n)³ (cited in TARGETS-1), already gives n·log house ≥ ¼(log log n/log n)³/κ for these α, since log M ≤ κn·log house. That beats c(κ) when κ is about 1/n and n is large. For example, at n = 1000 it gives about 0.0055 against our c(0.001)/1000. c(0.001) was not computed. [Computed for the Voutier side only]
  - So the claim must be stated for a fixed κ, where it wins as n → ∞.
- **Time:** 1–2 sessions [Guess].
- **First step:** a prior-art search (house or Mahler measure, "roots outside the unit circle", Salem), then a certified table.

### Move 3 — (d) other uses of Theorem J

- **Candidates (titles and abstracts only, from PRIOR-ART-3):**
  - Habegger–Schmidt [2608.00774](https://arxiv.org/abs/2608.00774) uses Dubinin to bound the transfinite diameter of trees for a dynamical Schinzel–Zassenhaus statement. A multi-length bound may sharpen its constant.
  - Mello [2611.32713](https://arxiv.org/abs/2611.32713), a dynamical Dobrowolski bound.
  - The pseudo-Anosov stretch-factor papers [2402.15369](https://arxiv.org/abs/2402.15369) and [2610.19828](https://arxiv.org/abs/2610.19828) cite Dimitrov. Stretch factors often have reciprocal minimal polynomials, so a reciprocal constant or c(κ) might transfer. [Opinion, unverified]
- **What could kill it:** none of them uses Dubinin in a way that depends on spike lengths. Also, Dubinin's own book §4.4 may already contain a multi-length bound (PRIOR-ART-2 lists it as unread).
- **Time:** 1 session to read the three papers [Guess].
- **First step:** read 2608.00774 §§ that cite Dubinin.

### Move 4 — (c) beat 0.3466 for all α, or 0.378 for reciprocal α

- **All α:** the bottleneck is He's non-reciprocal bound, and our hedgehog gives only 0.2114 there (PREPRINTS-CHECK §4).
  - **A quick test done here** [Computed]: sharpen He's argument with the unit condition ∏|αⱼ| = 1. With m conjugates outside the circle and p inside, Res ≥ 1 forces (X − 1)^m·(1 − X^{−m/p})^p ≥ 1, where X = house^{2n}.
  - That gains for small n. For example, m = 2, p = 1 gives c = 0.379, and m = p gives c = 0.481.
  - But it gains nothing as m → ∞ with p = 1: m = 10 gives 0.3466 to four places.
  - So He's inequality plus the unit condition cannot beat (log 2)/2 uniformly. A new arithmetic input would be needed, such as a parity condition on Res(P, P*).
- **Reciprocal α:** combining shou's trace-plane capacity with Theorem J is untested speculation (PREPRINTS-CHECK §4), and Pritsker's 0.4407 already holds without circle conjugates.
- **Odds:** <10% [Guess]. **Time:** open-ended.
- **First step, if ever:** test whether Res(P, P*) has forced parity for some residue class of P mod 2.

### Move 5 — (e) leave the area

- Earlier alternatives died (Weyl bound: hard step public; Dimitrov in Lean: solved 12 times; `explore/TARGETS-2.md`, `dimitrov/STATUS.md`).
- TARGETS-2's #3 (an unconditional Miller test from the machine-checked GRH) is estimated there at 10–30k lines, with the explicit formula missing from Mathlib.
- Leaving now would throw away the one asset we have (Theorem J, plus a fully read public Lean proof that fits it). [Opinion] Not recommended unless move 1's stage 1 is scooped.

## 2. Loop: every feasibility claim, re-checked

| # | Claim | Checked against | Result |
|---|---|---|---|
| 1 | Mathlib has the resultant and its root-product formula | grep `Resultant/Basic.lean` lines 401, 628 | ✔ [Grep] |
| 2 | Mathlib has no Cauchy determinant | grep "cauchy" in `LinearAlgebra`: only Cauchy–Schwarz (`PosDef.lean:729`), cross product, sesquilinear | ✔ [Grep]; a differently named lemma elsewhere is not excluded |
| 3 | Mathlib has no Loewner-order determinant monotonicity | grep `det_le_det`, `det_mono`, `PosSemidef.*det` | ✔ [Grep], same caveat |
| 4 | Mathlib has Schur complements and the matrix determinant lemma | `SchurComplement.lean:368, 416, 426`; `PosDef.lean` §SchurComplement | ✔ [Grep] |
| 5 | He's perturbation step is not needed for the corollary | `he-referee.md` §3 (perturbation only removes distinctness) and §4.3 (Res ≠ 0 ⇒ no zⱼz̄ₖ = 1 after conjugation) | ✔ [Source] |
| 6 | The public proof's analytic input is one conformal-radius hypothesis | `MainChain.lean`, `DescentInduction.lean` (`DubininFor`) | ✔ [Source] |
| 7 | Lemma L is already in the public proof | `LayerCake.lean` `observation` (statement read) | ✔ [Source]; agrees with F289 |
| 8 | Theorem J = per-arc caps in `total_bound` | `TruncProfile.lean` `total_bound`, `arc_bound`, `arc_bound_global` (statements read; proofs not read line by line) | ✔ for the statements; the proof change is [Opinion] |
| 9 | Weighted equalisation carries over | docstrings and statements of `Equalize`, `MaxMin`, `CotIndep`, `ArmsGe` (proofs not read) | **[Opinion]**, the main open risk |
| 10 | λ = 4 suffices for (log 2)/2 in Theorem R, with crude numerics | Node: m(½) = 1.01494, D_r(4) = 0.2113; hand bound m(½) ≤ π/3 gives 1.6124 < 1.8076 | ✔ [Computed] |
| 11 | Version gap v4.33 vs v4.36 | their `lean-toolchain` and `lakefile.toml`; our `lean/lean-toolchain` | ✔ [Source]; port cost is a [Guess] |
| 12 | Shou's leg needs capacity theory that Mathlib lacks | `shou-referee.md` §3–§4; TARGETS-1 grep; `StarContainment` docstring | ✔ [Source]; the 10k-line figure is a [Guess] |
| 13 | He + unit condition caps at (log 2)/2 | Node bisection, 9 (m, p) cases | ✔ [Computed]; the bound (concavity ⇒ equal inner moduli) was checked by hand, not formally |
| 14 | No public formalisation of He or shou | GitHub repository search, four queries, 2026-12-08 | ✔ for repository names and descriptions only; code search and Zulip not checked |
| 15 | All time and line estimates | – | **[Guess]**, as marked |

## 3. The first three tasks, as ready briefs

Each brief assumes the new session reads `AGENT-ONBOARDING.md` first and works and reports in English.

### Task 1 — Freeze the Lean statements for the doubled constant

> Project `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. Read `AGENT-ONBOARDING.md`, `lean/README.md`, `lean/GUIDE.md`, `explore/NEXT-TARGET.md` (move 1) and `explore/PREPRINTS-CHECK.md` §2. Work and report in English.
>
> **Goal.** Write and freeze, in `lean/Challenge/`, the statements (with `sorry`) that a later prover must prove. Do not prove them; the onboarding rule is that the freezer is not the prover.
>
> **Statements** (adjust names; keep them small and audited):
> 1. `he_product_ineq`: for n ≥ 1 and z : Fin n → ℂ injective, with z j * conj (z k) ≠ 1 for all j, k: ∏_{j,k} ‖1 − z j * conj (z k)‖ ≤ ∏_j |1 − ‖z j‖^(2n)|.
> 2. `house_ge_of_not_reciprocal`: for a number field K and α : K integral over ℤ, α ≠ 0, whose minimal polynomial P over ℤ is not ± its reverse, with n = P.natDegree: (2:ℝ)^(1/(2n)) ≤ house α. Model it on lean-eval's `dimitrov` statement (copy it from `https://raw.githubusercontent.com/mlgraham/lean-eval-dimitrov-submission/HEAD/dimitrov/Challenge.lean`; reading it is fine, copying code beyond the statement is not).
> 3. `house_ge_of_not_unit`: the same bound when Norm(α) is not ±1.
> 4. `house_ge_doubled`: the same bound for every α ≠ 0 integral and not of finite order. Note that lean-eval uses the number of distinct args; we use the degree. Say why in a comment.
>
> **Checks.** `lake build` of the Challenge with `sorry`. The silly-case hunt: check each statement on α = 1, a root of unity, the plastic number x³ − x − 1, and x³ + x² − 1 (house^6 = 2.3247 > 2: must not contradict). Also diff statement 4 against lean-eval's `dimitrov` and record every difference. Then freeze with `lean/scripts/freeze.sh` (read it first) and run `lean/scripts/check_frozen.sh`, and record the freeze in `lean/RUNLOG.md`.
>
> **Write only** in `lean/Challenge*`, `lean/FROZEN.sha256` and `lean/RUNLOG.md`, plus one `FINDINGS.md` row. Download nothing. Report in at most 30 words.

### Task 2 — Prove He's leg in Lean

> Project `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. Read `AGENT-ONBOARDING.md`, `lean/README.md`, `lean/GUIDE.md`, `explore/NEXT-TARGET.md` (move 1, He leg) and the referee notes `he-referee.md` in `C:\Users\fresh prince\AppData\Local\Claude-Data\claude_pzs8sxrjxfjjc\side-session-notes\local_49a7996f-3e88-4fee-8d9e-4507e3e0c4c1\`. Work and report in English. Start only after Task 1's statements are frozen.
>
> **Goal.** Prove the frozen statements `he_product_ineq`, `house_ge_of_not_reciprocal` and `house_ge_of_not_unit` in `lean/GodelMonodromy/SchinzelZassenhaus/`, with no `sorry` and axioms only `propext`, `Classical.choice`, `Quot.sound`. Use the local Lean 4.36 Mathlib only; download nothing.
>
> **Proof plan (He, Zenodo 24225091, as checked in he-referee.md):**
> - G = (1/(1 − zⱼz̄ₖ)) and D = diag(zⱼⁿ); G − DGD^H = VV^H with V Vandermonde.
> - Lemma 2.1: det M ≤ |det G|·∏|1 − |dᵢ|²| for M = G − DGD^H ⪰ 0, by induction with Schur complements.
> - Cauchy's determinant for G; cancel |det V|².
> - Corollary: Res(P, P*) = ∏_{j,k}(1 − αⱼαₖ) is a nonzero integer for non-reciprocal monic P; conjugation permutes the roots.
> - Mathlib lacks Cauchy's determinant and Loewner determinant monotonicity: prove both as separate lemmas (the second may be replaced by the matrix determinant lemma `det_add_replicateCol_mul_replicateRow`, for a rank-one PSD update of an invertible PSD matrix).
> - The perturbation step of the paper is not needed: conjugates are distinct and Res ≠ 0.
>
> **Checks.** `bash lean/scripts/check_all.sh` (frozen, build, axioms, comparator in no-sandbox mode); record in `lean/RUNLOG.md`. A negative control: change 2 to 3 in a frozen copy and confirm comparator rejects. Append `FINDINGS.md` rows (Kind `lean`). Save progress often; if your context nears 250k tokens, write a handoff in `lean/` and stop. Report in at most 30 words.

### Task 3 — Theorem J in Lean: port feasibility, then the per-arc bound

> Project `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. Read `AGENT-ONBOARDING.md`, `explore/NEXT-TARGET.md` (move 1, our leg), `explore/SN-ATTEMPT.md` §1.1 and §3 (Lemma L, Theorem J, Theorem R), `lean/README.md`. Work and report in English.
>
> **Needs the user's approval before it starts:** fetching the Apache-2.0 source of `https://github.com/mlgraham/lean-eval-dimitrov-submission` (86 files, ~13,000 lines, under 1 MB) into the project. Do **not** install its Lean v4.33.0 toolchain or Mathlib cache unless the user separately approves that download; if asked, report its name, source and size first.
>
> **Goal, part A (port test).** Copy the ~25 files that `KonyaginLev.lean` and `TruncProfile.lean` depend on (start from `KonyaginLev`, `TruncProfile`, `LayerCake`, `ArgBound`, `Transplant`, `BoundaryProfile`, `BoundaryLink`, `ArcPartition`, `CircleProduct`, `CircleBoundary` and their imports) into `lean/Vendor/MlgrahamDimitrov/` with the licence and attribution, and build them on our Lean 4.36. Record how many errors, of what kinds, and how long fixing them takes.
>
> **Goal, part B.** Generalise `TruncProfile.total_bound` from one cap `M` for all arcs to a cap `M k` per arc, charging each arc `m(M k)` through `LayerCake.observation` instead of `π log 2`. Then state and prove Theorem J (SN-ATTEMPT §3.2) in the repository's chart: for weights summing to n and arc maxima h_k of the boundary product, (1/n)·Σ_k m(h_k/λ) ≥ 2π·log(λ/(λ − 1)) for every λ > max h_k. Freeze the statement before proving it, in a Challenge file written at the start of this task, and say in the report that freezer and prover were the same session.
>
> **Out of scope:** the weighted equalisation (`MaxConfig` … `ArmsGe`) and Theorem R. Write a short plan for them at the end, from what the port taught you.
>
> **Checks.** No `sorry`, clean axioms, `lean/RUNLOG.md` entry, `FINDINGS.md` rows. Handoff note in `lean/Vendor/` if your context nears 250k tokens. Report in at most 30 words.
