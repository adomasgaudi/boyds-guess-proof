# WEYL-FEASIBILITY: is "Petrow–Young's Weyl bound from the machine-checked GRH" a sound target?

> 2026-12-08 · scout session (author of `explore/TARGETS-1.md`, `TARGETS-2.md`). Read-only: web pages, single raw files and GitHub API listings, plus a grep of the project's Mathlib (`lean/.lake/packages/mathlib`, **our pin: Lean v4.36.0, Mathlib `fc4f59e5`, 2026-11-16** [local]). Nothing cloned, installed or submitted. Tags: **[local]** grep of our Mathlib · **[web]** read on a page · **[unconfirmed]** · **[opinion]**.

## Verdict: **don't commit weeks to it.** At most a short, optional glue job, and only for a leaderboard entry, not for news.

Two findings changed the picture since TARGETS-2.

1. **The hard step is already done, publicly.** [AIOvernight/rh-implies-lindelof](https://github.com/AIOvernight/rh-implies-lindelof) (Apache-2.0, created 2026-11-20) proves the **modulus-uniform** Lindelöf bound for Dirichlet L-functions from exactly GRH's half-plane non-vanishing. I read the statement verbatim in [`Dirichlet/Uniform.lean`](https://raw.githubusercontent.com/AIOvernight/rh-implies-lindelof/HEAD/RHImpliesLindelof/Dirichlet/Uniform.lean):
   ```lean
   theorem exists_norm_LFunction_le_mul_rpow_uniform {ε : ℝ} (hε : 0 < ε) :
       ∃ C : ℝ, 0 < C ∧ ∀ (N : ℕ) [NeZero N] (χ : DirichletCharacter ℂ N), χ ≠ 1 →
         (∀ s : ℂ, 1 / 2 < s.re → DirichletCharacter.LFunction χ s ≠ 0) →
         ∀ t : ℝ, ‖DirichletCharacter.LFunction χ (1 / 2 + t * I)‖ ≤
           C * ((N : ℝ) * (|t| + 2)) ^ ε
   ```
   grh-lean's `LFunction_ne_zero_of_half_lt_re` discharges that hypothesis ([Statements.lean](https://raw.githubusercontent.com/lsernau/grh-lean/HEAD/grh-compact/src/Statements.lean)). So the Annals challenge is **two public Apache-2.0 repositories plus about a page of glue**. Its own README says it is "not yet reviewed by a human expert" and that its authors "have not compiled the combination of the two" (per a fetch of the [README](https://github.com/AIOvernight/rh-implies-lindelof)).
2. **The news value is gone.** Lindelöf from (G)RH in Lean exists in at least four repos ([finndoolan-m/rh-lindelof](https://github.com/finndoolan-m/rh-lindelof), [QuantQJ/kerr-zeta-lean](https://github.com/QuantQJ/kerr-zeta-lean), [Riemann15/RH-to-Lindelof-Lean](https://github.com/Riemann15/RH-to-Lindelof-Lean), AIOvernight). A tracker of GRH consequences, [ChatAndBuild/conjectures](https://github.com/ChatAndBuild/conjectures), lists "Lindelöf hypothesis for ζ and for Dirichlet L-functions" as discharged unconditionally (tier U). Thomas Bloom's public reaction to this genre: the deductions from (G)RH "hadn't been formalised before, and that takes a little bit of work" ([X post](https://x.com/thomasfbloom/status/2125621943994847743), seen as a search snippet; the page itself returned HTTP 402). A Weyl bound obtained by gluing these would read as bookkeeping, not as something "worthy of mathematicians' attention".

**Correction to TARGETS-2 #3 as well:** the same tracker lists Lamzouri–Li–Soundararajan under GRH, including the least quadratic non-residue ≤ (log q)², Bach's bound and "deterministic Miller with 2", as tier U ([LITERATURE_STATUS](https://github.com/ChatAndBuild/conjectures/blob/main/docs/LITERATURE_STATUS.md), per a fetch). I did not verify those Lean files [unconfirmed], but it means #3 is very likely taken too.

**If the user still wants the leaderboard entry** (an accepted AnnalsChallenge solution, 9 of 50 open), the honest size is **days, not weeks**, and the scoop risk is high because anyone can do the same glue. **First milestone (≤ 2 days, conditional, no 76k-line build):** on Lean v4.35.0 + Mathlib `56a00585`, port AIOvernight's `Dirichlet/` chain and prove `corollary_1_3` **assuming** `DirichletLNonvanishingRightOfHalf` and `RiemannHypothesis` as hypotheses. That proves the glue is right before anyone touches grh-lean.

**Biggest risk:** someone submits the same glue first (both ingredients public since 20–25 Nov). Second: lean-eval's runner may not cope with a ~7.4 MB, 794-file inlined GRH proof that needs a raised stack size (unknown limits; see §3).

---

## 1. The exact chain

Notation: `L χ s := DirichletCharacter.LFunction χ s`; the challenge is `corollary_1_3` ([Challenge.lean](https://raw.githubusercontent.com/leanprover/lean-eval/main/generated/annals_dirichlet_weyl_bound/Challenge.lean)).

| Step | Statement needed | Source | Status |
|---|---|---|---|
| S1 GRH | ∀ N [NeZero N] χ s, 1/2 < re s → (χ ≠ 1 ∨ s ≠ 1) → L χ s ≠ 0 | grh-lean `LFunction_ne_zero_of_half_lt_re` : `DirichletLNonvanishingRightOfHalf` ([Statements.lean](https://raw.githubusercontent.com/lsernau/grh-lean/HEAD/grh-compact/src/Statements.lean)) | **done** (certified line of work; Lean v4.35.0, Mathlib `56a00585`, [README](https://github.com/lsernau/grh-lean/tree/HEAD/grh-compact)) |
| S1′ RH | Mathlib `RiemannHypothesis` | grh-lean `riemannHypothesis` | **done** |
| S2 uniform Lindelöf, χ ≠ 1 | ∀ ε>0 ∃ C ∀ N χ ≠ 1, (S1 for χ) → ∀ t, ‖L χ (1/2 + t I)‖ ≤ C (N(\|t\|+2))^ε | AIOvernight `DirichletCharacter.exists_norm_LFunction_le_mul_rpow_uniform` (above) | **done, conditional**, on Lean v4.33.1, Mathlib `0df444a3` (per README fetch) |
| S3 the q = 1 case (χ = 1 primitive ⇒ N = 1, and L = ζ) | ∀ ε ∃ C ∀ t, ‖ζ(1/2+it)‖ ≤ C (1+\|t\|)^ε | AIOvernight `lindelof_of_riemannHypothesis` / `lindelof_atBot_of_riemannHypothesis` give big-O as t → ±∞ ([Main.lean](https://raw.githubusercontent.com/AIOvernight/rh-implies-lindelof/HEAD/RHImpliesLindelof/Main.lean)); the compact middle range follows from continuity of ζ on the line re s = 1/2 (no pole there) | **glue**, ~100–200 lines |
| S4 primitive & χ = 1 ⇒ N = 1 | | Mathlib: `isPrimitive_one_level_one`, `conductor_one`, and the iff near `NumberTheory/DirichletCharacter/Basic.lean:268`; `LFunction_modOne_eq` (`DirichletContinuation.lean:66`) [local] | **in Mathlib**, ~30 lines of glue |
| S5 final inequality | (N(\|t\|+2))^ε ≤ 2^ε N^{1/6+ε}(1+\|t\|)^{1/6+ε}, since N ≥ 1 and \|t\|+2 ≤ 2(1+\|t\|); take C' = 2^ε·max(C, C_ζ) | real-power monotonicity in Mathlib | **glue**, ~50–100 lines |

Details that could sink it, checked:
- **Re s = 1/2 exactly:** S2 is stated on the line itself, so no limit argument is needed.
- **Primitive χ, cube-free q:** neither is used. Lindelöf is stronger than Weyl and holds for every χ ≠ 1. The hypotheses are only used to route χ = 1 to N = 1 (S4).
- **One C for all q, t:** S2's C depends only on ε (quantifier order ∃ C ∀ N, verbatim). S2 uses the modulus N, not the conductor; for the challenge the modulus is q, so that is exactly right.
- **Trivial character and small q:** χ = 1 with N > 1 is never primitive, so only N = 1 remains (S3/S4). `NeZero q` excludes q = 0. Small t is covered by the `+2` in S2 and by compactness in S3.
- **Coercions:** the challenge writes `q ^ (1/6 + ε)` with q : ℕ coerced to ℝ and `I * t`, whereas S2 writes `t * I`; the difference is a `mul_comm`.

So mathematically the chain is closed. **New Lean needed: about 200–400 lines of glue** [opinion], plus the ports in §3.

## 2. What each Mathlib has

| Need | Our pin (v4.36.0, `fc4f59e5`) [local] | Challenge pins |
|---|---|---|
| Borel–Carathéodory | `Complex.borelCaratheodory` in `Analysis/Complex/BorelCaratheodory.lean` | not checked at `31ce06ea`/`56a00585` [unconfirmed]; AIOvernight ships its own `BorelCaratheodory.lean`, so it does not matter |
| Hadamard three-lines | `Analysis/Complex/Hadamard.lean` (`norm_le_interp_of_mem_verticalClosedStrip'` and others) | AIOvernight ships `ThreeCircles.lean`, `HalfStrip.lean` |
| Phragmén–Lindelöf | `PhragmenLindelof.vertical_strip` etc. | — |
| continuous log branch / primitives on balls | `Complex.exists_continuousOn_eqOn_exp_comp` (`BranchLogRoot.lean`), `DifferentiableOn.isExactOn_ball` (`HasPrimitives.lean`) | — |
| functional equation, primitive χ | `completedLFunction_one_sub` (`DirichletContinuation.lean:291`), `norm_rootNumber` (`Nonvanishing.lean:453`) | — |
| polynomial growth of L in vertical strips, uniform in N | **none found** [local grep: no such bounds in `NumberTheory/LSeries`] | AIOvernight `Dirichlet/Growth.lean`, `UniformGrowth.lean` supply it |
| complex Stirling | only real `Analysis/SpecialFunctions/Stirling.lean` | AIOvernight avoids it (its own convexity) [unconfirmed how] |

Everything missing from Mathlib is already in AIOvernight's ~275 KB of Lean (30 files) [web: GitHub tree API].

## 3. The port, submission rules, and size

- **Configurations** ([lean-eval README](https://github.com/leanprover/lean-eval)): `latest`/`rc` = Lean v4.37.0-rc1, Mathlib `31ce06ea` (2026-11-19); `stable` = v4.36.0, `fc4f59e5` (our pin); `previous-stable` = v4.35.0, `07406378`; **`stacks` = v4.35.0, Mathlib `56a00585`**. That is **exactly grh-lean's pin**. The `stacks` variant "follows each problem's `previous-stable` support declaration", and this problem's manifest declares no `supported_configurations` ([manifest](https://raw.githubusercontent.com/leanprover/lean-eval/main/manifests/problems/annals_dirichlet_weyl_bound.toml)), so it gets the default, which includes `previous-stable`. The submission service picks the configuration from the workspace's toolchain and pins. **So grh-lean could be inlined with no port at all** [likely; unconfirmed until a real build in that configuration].
- How far apart grh-lean's Mathlib is from `latest`: `56a00585` → `31ce06ea` is **988 commits** (GitHub compare API), plus Lean 4.35 → 4.37-rc1. Porting 76k lines across that is the weeks-long option, and it is avoidable via `stacks`.
- **AIOvernight still needs a port**: Lean v4.33.1 / Mathlib `0df444a3` → v4.35.0 / `56a00585` (two Lean releases). About 275 KB; a few days of agent work [opinion].
- **Shape and size:** solutions go in `Submission.lean` + `Submission/`; helper code not in Mathlib "must be included inside the submission workspace"; `.lean` files under `Submission/`, extra markdown and a top-level `LICENSE` may be added; `lakefile.toml` and `config.json` are trusted and **not editable** ([README, Submission Rules](https://github.com/leanprover/lean-eval)). I found **no stated size limit** [unconfirmed]. But grh-lean's own `lakefile.toml` "raises the heartbeat limit and the stack size", and its comparator run needed `ulimit -s unlimited` and "64 GB of memory and a few hours" ([grh-compact README](https://github.com/lsernau/grh-lean/tree/HEAD/grh-compact)). Heartbeats can be set per file with `set_option`; **the stack size cannot be set from inside a `.lean` file**, so the lean-eval runner may fail on it. This is the main technical unknown. The biggest accepted submission I can measure is Dimitrov at ~0.65 MB (from TARGETS-2); grh-lean is ~7.4 MB (794 files), about 11× larger.
- Lean Pool, CFSG and Stacks may be imported ([README](https://github.com/leanprover/lean-eval)). Lean Pool does **not** contain grh-lean or a Lindelöf project (I checked the `LeanPool/` listing at the pinned rev `e9d53e9c` and at main: it has `ZetaZeros`, `LehmerE10`, `RiemannMappingTheorem`, no GRH) [web: GitHub API].
- **Reusing others' Apache-2.0 code:** the rules say nothing for or against it (I read the Submission Rules section in full). Accepted entries do it openly: bogatyy's Dimitrov record calls itself an "attributed adaptation of mlgraham/lean-eval-dimitrov-submission" and was accepted; bogatyy's unit-conjecture record cites "Siddhartha Gadgil's public formalization" (results file, read in TARGETS-2). Apache-2.0 requires keeping the licence and notices, and the rules allow adding `LICENSE` and markdown files. So: **allowed in practice, not stated as a rule** [opinion based on precedent].
- Accepted source is published under Apache-2.0 two months after acceptance (scheduled release) or kept private; submission is authenticated and public-facing, so it is the user's decision ([README](https://github.com/leanprover/lean-eval)).

## 4. Scoop risk

- **Results files (read today, all 67):** no accepted solution for `annals_dirichlet_weyl_bound` (TARGETS-2 §1).
- **The ingredients are public and paired by name:** AIOvernight states the exact GRH hypothesis that grh-lean proves, and ChatAndBuild already discharges Dirichlet Lindelöf unconditionally against the Lean FRO's `riemann-hypothesis` repository (per the tracker README, [ChatAndBuild/conjectures](https://github.com/ChatAndBuild/conjectures)). Anyone browsing lean-eval's unsolved Annals list can do this glue. **High risk** [opinion].
- Zulip: not read (sign-in walls); a web search found no thread on this problem [unconfirmed].

## 5. Machine

- This PC: **16 logical CPUs, 31.6 GB RAM, no WSL distribution installed** [local PowerShell query].
- A grh-lean build needs 1–2 h on 12 cores with 24 GB, so it is feasible here, tightly ([README](https://github.com/lsernau/grh-lean/tree/HEAD/grh-compact)).
- Running comparator locally needs Linux with bubblewrap ([lean-eval README §5](https://github.com/leanprover/lean-eval)) and, for grh-lean, ~64 GB. **Not possible on this machine as it stands.** That means a Linux box with ≥ 64 GB (cloud) or installing WSL plus more RAM. Both are the user's call; installing is out of scope here.
- The conditional first milestone (WP1) needs only Mathlib, so a laptop is enough.

## 6. First three work packages (only if the user says go)

1. **WP1: conditional glue, ≤ 2 days.** New project on Lean v4.35.0 + Mathlib `56a00585`. Port AIOvernight's `RHImpliesLindelof/` (Apache-2.0, keep notices) from 4.33.1. State and prove
   `theorem weyl_of_grh (hRH : RiemannHypothesis) (hGRH : DirichletLNonvanishingRightOfHalf) : <corollary_1_3's statement>`
   via S2–S5. Checks: `#print axioms` (three standard axioms only), and a statement diff against the lean-eval `Challenge.lean`. Done = green build with no `sorry`.
2. **WP2: discharge with grh-lean, ~1 day of compute.** Add grh-compact's `src/` unchanged as `Submission/` modules, instantiate WP1 with `riemannHypothesis` and `LFunction_ne_zero_of_half_lt_re`, and build in a generated `stacks`-configuration workspace. Measure peak memory and stack use. **Kill test:** if the build needs the raised stack size that only `lakefile.toml` can give, stop. lean-eval's runner probably can't accept it.
3. **WP3: verification, needs Linux ≥ 64 GB (user decision).** Run `lake test` (comparator + nanoda) in the workspace, print axioms, and write a one-page note crediting Alpöge/Sernau (grh-lean), AIOvernight and Petrow–Young. Then the user decides whether to submit.

**My recommendation** [opinion]: skip it as a headline. If a quick AnnalsChallenge entry is wanted for its own sake, do WP1 (cheap, and it settles correctness), then decide. For the LinkedIn goal, put the effort into TARGETS-2 #2 (improving Dimitrov's constant), which is the one remaining candidate that is open mathematics and that nobody is visibly racing on.
