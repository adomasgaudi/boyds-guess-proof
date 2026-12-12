# TARGETS-2: the shortlist redone, with solved status checked

> 2026-12-08 · scout session (same author as `explore/TARGETS-1.md`, which this replaces). Inputs: `dimitrov/STATUS.md`, the full lean-eval problem index, every results file in `leanprover/lean-eval-submissions`, the public Dimitrov and GRH Lean developments, web searches (links inline), and a grep of the project's pinned Mathlib in `lean/.lake/packages/mathlib` (**[local grep]**).
> Tags: **[data]** computed by a script from files downloaded today · **[web]** read on a page · **[unconfirmed]** searched, not confirmed · **[opinion]** my estimate.

## What changed since TARGETS-1

TARGETS-1's top pick was wrong. **Dimitrov's theorem has been solved on lean-eval 12 times.** The first solution was mlgraham's, made with Claude Fable 5 and accepted on 2026-08-28; others followed from Axiom Prover, GPT-6 harnesses and other teams [data: `results/*.json`]. The public source has 86 modules and is Apache-2.0 ([mlgraham/lean-eval-dimitrov-submission](https://github.com/mlgraham/lean-eval-dimitrov-submission)). I had marked its status "unconfirmed" because the leaderboard page loads by script; the results repository was the place to look.

Second lesson from the data: **benchmark items do get taken, and the easy ones are gone.** First-ever solves per month across lean-eval: Apr 3, May 47, Jun 83, Jul 35, Aug 56, Sep 37, **Oct 14, Nov 2** [data]. What remains has resisted every team for months. These are mostly monsters (FLT, CFSG, Kepler, Freedman, Perelman).

---

## Top 3

### 1. Petrow–Young's Annals Weyl bound as a corollary of the machine-checked GRH (lean-eval `annals_dirichlet_weyl_bound`) — **odds of an accepted solution: ~30–40%** [opinion]

**Statement** (verbatim from [lean-eval `Challenge.lean`](https://raw.githubusercontent.com/leanprover/lean-eval/main/generated/annals_dirichlet_weyl_bound/Challenge.lean), taken from AnnalsChallenge v1.0.0):
```lean
theorem corollary_1_3 (ε : ℝ) (hε : 0 < ε) : ∃ C : ℝ,
    ∀ q (_hq : q.IsCubeFree) [NeZero q] (χ : DirichletCharacter ℂ q) (_hχ : χ.IsPrimitive) (t : ℝ),
      ‖χ.LFunction (1 / 2 + I * t)‖ ≤ C * q ^ (1 / 6 + ε) * (1 + |t|) ^ (1 / 6 + ε)
```
(`Nat.IsCubeFree n := ∀ k, k ^ 3 ∣ n → k = 1`, from its [ChallengeDeps.lean](https://raw.githubusercontent.com/leanprover/lean-eval/main/generated/annals_dirichlet_weyl_bound/ChallengeDeps.lean).)

**The idea.** Petrow and Young's Annals 2020 theorem (source per its lean-eval README) is the hybrid Weyl bound. It is one of only **9 AnnalsChallenge problems still unsolved** [data]. But it is implied by the **Lindelöf hypothesis** for Dirichlet L-functions (exponent ε instead of 1/6 + ε), and Lindelöf is a classical consequence of GRH (["a well known consequence"](https://arxiv.org/pdf/0906.4177)). And GRH for Mathlib's own `DirichletCharacter.LFunction` is now a machine-checked theorem. The public compact edition of Alpöge's proof ([lsernau/grh-lean](https://github.com/lsernau/grh-lean), Apache-2.0) proves `DirichletLNonvanishingRightOfHalf`: for all `N`, all `χ : DirichletCharacter ℂ N`, and Re s > 1/2, `DirichletCharacter.LFunction χ s ≠ 0` (unless χ = 1 and s = 1). I read that statement verbatim in its [Statements.lean](https://raw.githubusercontent.com/lsernau/grh-lean/HEAD/grh-compact/src/Statements.lean). It is stated in exactly the Mathlib objects the challenge uses, so there is no translation gap. What remains is the classical proof of GRH ⇒ Lindelöf (Borel–Carathéodory on log L in Re s ≥ 1/2 + δ, then Hadamard three-circles/three-lines, with polynomial convexity bounds uniform in q and t).

**Why mathematicians would care.** It would be the first downstream use of the machine-checked RH/GRH: an Annals theorem obtained in Lean by *composing* certified proofs. It is the natural next question after the November certification, and it sits right next to Alpöge's own work. The honest framing is "corollary, not new mathematics", and experts will say so. The news is that machine-checked GRH now pays out machine-checked theorems; I found no Lean formalization of GRH ⇒ Lindelöf ([search](https://www.startuphub.ai/ai-news/ai-research/2026/lean-checked-a-grh-proof-no-human-has-read-it) showed no corollary) [unconfirmed beyond that search]. Tao's constants list already records Lindelöf exponent "0*" "per RH/GRH Lean proofs", with an asterisk for minimal verification (entry 62a, per a fetch of the [index](https://teorth.github.io/optimizationproblems/)). A Lean proof would remove the asterisk's reason.

- **Status:** Petrow–Young: known (Annals 192(2), 2020, per its README). The lean-eval problem has no accepted solution in any of the 67 results files [data].
- **Mathlib already has** [local grep]: `Analysis/Complex/BorelCaratheodory.lean`, `Analysis/Complex/Hadamard.lean` (three-lines), `DirichletCharacter.LFunction` with continuation (`NumberTheory/LSeries/DirichletContinuation`), Jensen's formula.
- **Missing:** explicit polynomial growth of `LFunction χ` in the critical strip, uniform in q and t (via the Hurwitz-zeta representation, or the functional equation plus Phragmén–Lindelöf). Also the porting work: grh-lean pins Lean v4.35.0 and Mathlib `56a00585` ([README](https://github.com/lsernau/grh-lean)), while this lean-eval problem pins `v4.37.0-rc1` [data: its `lean-toolchain`]. About 76k lines would have to build on the newer Mathlib and be inlined as `Submission/` modules (lean-eval allows multi-file submissions; whether a 76k-line submission is practical there is **[unconfirmed]**).
- **Effort** [opinion]: about 3–10k new lines plus a port. 1–3 weeks of agents. The port is the unknown.
- **Main risks:** (1) **scoop**: this is the obvious move for anyone who read both repositories, and the GRH code has been public since 25 Nov; (2) the port to Lean 4.37 / newer Mathlib breaks in hundreds of places; (3) uniformity in q is fiddly. Mitigation: do the GRH ⇒ Lindelöf proof first against grh-lean's own pin (a stand-alone result even if the port fails), then port.
- **Trust:** the challenge is outside-authored (Browning/AnnalsChallenge). The checks are lean-eval's comparator, our own `lake comparator` + `--paranoid` + axiom print, and the grh-lean Challenge/comparator chain underneath. Submitting is the user's decision.

### 2. Improve Dimitrov's constant toward Boyd's conjecture, building on the public Lean proof — **odds of a new, Lean-verified improvement: ~10–20%** [opinion]

**Statement (target):** for a nonzero algebraic integer α of degree n, not a root of unity, house(α) ≥ 1 + c/n with c larger than Dimitrov's (log 2)/4 ≈ 0.173. The ideal is Boyd's conjectured optimal c = (3/2) log θ₀ ≈ 0.4217 (θ₀ the plastic number) for n divisible by 3; any explicit c > (log 2)/4 for all non-reciprocal α would already be new [web: [Pritsker, arXiv 2101.06710](https://arxiv.org/abs/2101.06710), which states Dimitrov's general bound, Boyd's conjecture and the reciprocal-case results].

**The case.** This is genuinely open mathematics in Alpöge's own neighbourhood (number theory, small heights, Claude + Lean). It is **not on any public benchmark**, and nobody is racing on it that I could find. Pritsker (2021) already improved the **reciprocal** case (all conjugates off the circle) from Dimitrov's (log 2)/2 to ≈ 0.44068, by replacing logarithmic capacity with a weighted Chebyshev constant [web, same link]. The general (non-reciprocal) constant stays at 1/4·log 2 as far as I found [unconfirmed: no later improvement turned up in one search]. The Lean infrastructure now exists and is Apache-2.0: mlgraham's development already has `TransfiniteDiameter`, `Hedgehog`, `DubininReduction`, `PolyaSeries`/`PolyaEndgame`, `IntegerHankel`, `Faber*`, `Kronecker` and `ModFourCongruence` modules [data: file list of [the repo](https://github.com/mlgraham/lean-eval-dimitrov-submission)]. So an improvement could be proved by modifying a checked proof rather than from scratch, which is exactly the Alpöge pattern (toy model → agents → Lean-only proof). A result like "c ≥ 0.2 for all non-reciprocal α" would be noticed by everyone in the Lehmer / small-heights community, and it connects to the project's own Lehmer lead (EXPLORE-1 §3).

- **Status:** open beyond Dimitrov (general case) and Pritsker (reciprocal case).
- **Effort** [opinion]: research first. One agent session reads Dimitrov's and Pritsker's papers and tests whether Pritsker's weighted-Chebyshev idea or a better auxiliary compact set (hedgehog shape) gains anything numerically. If a numerical gain shows up, the Lean change is moderate (the capacity estimate of the new set plus re-plumbing), maybe 2–6 weeks.
- **Main risk:** no improvement exists by these methods. Dimitrov's 1/4 may be what the method gives, and Pritsker's gain may need reciprocity. A cheap kill test exists: compute the relevant capacities numerically before writing any Lean.
- **Trust:** we write the Challenge ourselves, as a one-line edit of lean-eval's `dimitrov` statement with the new constant, so the audit is easy: diff against an outside-authored statement. Then comparator, `--paranoid`, axiom print, and a numerical sanity check against known small-house integers (e.g. the plastic number at n = 3). Credit mlgraham's code under Apache-2.0.

### 3. Unconditional Ankeny/Bach: the least quadratic non-residue is O(log² p), hence a deterministic Miller test, from the machine-checked GRH — **odds: ~20–30%** [opinion]

**Statement (target):** for every odd prime p, the least quadratic non-residue mod p is ≤ C·(log p)² (Ankeny under GRH; Bach's explicit constant gives 2(log n)² for the related subgroup statement). As a corollary: an odd n is prime iff it passes the Miller–Rabin test for all bases a < 2(log n)² [web: Ankeny and Bach as cited in [Lamzouri–Li–Soundararajan](https://arxiv.org/pdf/1309.3595); later conditional refinements: [Carneiro et al., arXiv 2404.08380](https://arxiv.org/abs/2404.08380)].

**The case.** This is a classic conditional result, Miller's 1976 deterministic primality test, that GRH turns unconditional. Since Alpöge's Dirichlet GRH is certified in Lean, a Lean proof of "Miller's test is correct" with no hypothesis would be a crisp, explainable post: "a 50-year-old conditional theorem is now unconditional and machine-checked". Computer scientists and number theorists both know it. It is **off-benchmark**, and I found no one claiming GRH's consequences as unconditional so far [web: [search](https://arxiv.org/pdf/1309.3595) returned only conditional work] [unconfirmed beyond that]. The catch is that GRH-for-Dirichlet is all grh-lean gives (Sutherland notes it covers Dirichlet L-functions only, per [MATHPOCALYPSE.md](../research/MATHPOCALYPSE.md)). That is enough for Ankeny and Miller, but **not** for Artin's primitive-root conjecture (Hooley needs GRH for Dedekind zeta functions of Kummer fields), so EXPLORE-1's Artin curio stays out of reach.

- **Status:** known conditionally since 1952/1976/1990. Unconditional only via the not-yet-peer-reviewed but Lean-certified GRH.
- **Missing in Mathlib** [local grep, partial]: an explicit formula for ψ(x, χ) (sum over zeros), zero counting N(T, χ) with explicit dependence on q, or a smoothed-sum argument that avoids zero counting (Bach's method uses a weighted explicit formula).
- **Effort** [opinion]: more analytic number theory than #1, maybe 10–30k lines. Port issues as in #1, but no benchmark pin is needed, so we can stay on grh-lean's Lean v4.35 pin and avoid the port entirely.
- **Main risk:** the explicit formula is a big Mathlib gap, and agents may stall on contour-shifting estimates. Readers may also say "AKS already made primality deterministic" (true: the news is the unconditional Miller bound, not primality in P).
- **Trust:** our own Challenge file, importing only Mathlib (statement: `∀ n odd > 2, Nat.Prime n ↔ ∀ a < 2 * (Real.log n)^2, MillerRabinPass n a`, with the Miller–Rabin predicate defined in a few audited lines), plus the GRH theorem from grh-lean as a dependency whose own comparator chain is public. Then statement audit, silly-case hunt (check the predicate on Carmichael numbers), comparator, `--paranoid`, axiom print.

---

## 1. The real unsolved list (lean-eval, checked today)

**Files read in full** [data], downloaded with curl on 2026-12-08 and parsed by a script:
- `https://raw.githubusercontent.com/leanprover/lean-eval/refs/heads/main/generated/index.json` (168,394 bytes, 367 problems).
- **All 67 per-user files** in `https://github.com/leanprover/lean-eval-submissions/tree/main/results` (the GitHub API listed 68 entries: 67 `.json` files plus `.gitkeep`). All 67 parsed, and all 277 solved problem ids match ids in the index. *The orchestrator expected about 90 files; the API listing today has 67. I can't explain the gap* [unconfirmed].
- Challenge and README of 10 problems: `sylvester`, `weak_goldbach`, `annals_dirichlet_weyl_bound` (+ `ChallengeDeps.lean`), `annals_erdos_supersingular_primes`, `unbounded_denominators`, `equilateral_triangulation`, `vector_fields_sphere`, `five_transitive_card_classification`, `annals_spread_of_a_finite_group`, `annals_chowla_and_twin_prime_over_fq_t`.
- mlgraham's Dimitrov repository: tree listing (90 `.lean` files) and 89 of them downloaded (one basename collision), then grepped.
- grh-lean: tree listing, `grh-compact/Challenge.lean`, `src/Statements.lean`, `comparator.json`, `lean-toolchain`.

**Not read:** the lean-eval-submissions git history (so a solution submitted but not yet written to `results/` would be missed); the live leaderboard pages (script-loaded); the AnnalsChallenge GitHub repo itself. The 50 `annals`-tagged lean-eval entries each cite "AnnalsChallenge (v1.0.0, e32eb14)" in the READMEs I read, and there are exactly 50 of them, matching the paper's 50 ([arXiv 2610.18301](https://arxiv.org/abs/2610.18301)). So I treat the `annals_*` set as the AnnalsChallenge set, but did not diff the two file by file.

**Counts** [data]: 367 problems. Active: 96 solved, **38 unsolved**. Archived: 179, all solved. Draft: 52, all unsolved (drafts are not live benchmark items). AnnalsChallenge: **41 of 50 solved, 9 unsolved**.

**The 38 active unsolved problems**, with a triage note on each [opinion unless linked]:

| id | What it is | Triage for a small Claude team |
|---|---|---|
| annals_dirichlet_weyl_bound | Petrow–Young hybrid Weyl bound | **Top 3 #1**: corollary of certified GRH |
| annals_erdos_supersingular_primes | Bennett–Siksek: x(x+d)…(x+(k−1)d) = y^ℓ has no nontrivial solutions for ℓ > exp(10^k), k ≥ k₀ | Needs modularity of Frey curves, level lowering and supersingular primes. Huge; Mathlib has none. Also a 2-hole problem with an "effectively computable" k₀ that comparator can't enforce (its own README says so) |
| annals_chowla_and_twin_prime_over_fq_t | Sawin–Shusterman (Annals 196(2), 2022, per its README) | étale cohomology / Deligne's Weil II: out of reach |
| annals_spread_of_a_finite_group | Burness–Guralnick–Harper | depends on CFSG: out of reach |
| annals_mckay_conjecture | McKay conjecture (authors not checked) | CFSG and decades of character theory: out |
| annals_absolute_profinite_rigidity | absolute profinite rigidity (authors not checked) | hyperbolic 3-manifolds: out |
| annals_simplicity_conjecture | simplicity conjecture (authors not checked) | symplectic topology: out |
| annals_symplectic_monodromy | μ-constant families (authors not checked) | symplectic/Floer methods: out |
| annals_uniform_mordell_lang | uniform Mordell–Lang for curves (authors not checked) | heights on abelian varieties at scale: out |
| sylvester | primes p ≡ 4, 7, 8 (mod 9): p and p² are sums of two rational cubes | **Alpöge's own area** ([Alpöge–Bhargava–Shnidman, arXiv 2210.10730](https://arxiv.org/pdf/2210.10730)). The full conjecture has only a **claimed** proof ([arXiv 2609.14893](https://arxiv.org/pdf/2609.14893), Sept 2026), resting on Heegner points / Gross–Zagier-type input. Formalizing needs elliptic-curve arithmetic far beyond Mathlib: <3% |
| weak_goldbach | Helfgott's ternary Goldbach | circle method plus a numerical check up to 8.875·10^30 that the kernel can't replay (`native_decide` is unverifiable since v4.35, [TOOLS.md](../research/TOOLS.md)): <2% |
| unbounded_denominators | unbounded denominators conjecture (authors not checked) | heavy modular forms: out |
| ramanujan_petersson | Deligne | Weil conjectures: out |
| fermat_last_theorem | FLT | Anthropic's 13M-line FLT ([Anthropic](https://www.anthropic.com/research/formalizing-fermats-last-theorem)) has evidently **not** been submitted here (no accepted result) [data]; porting it is not our credit to take |
| faltings, mazur_torsion | Mordell; Mazur torsion | out |
| kepler_conjecture | Hales (done in HOL Light, not Lean) | porting Flyspeck: enormous |
| classification_finite_simple_groups, ore_conjecture, schreier_conjecture, five_transitive_card_classification, nikolov_segal | all depend on CFSG | out |
| vector_fields_sphere | maximal number of vector fields on spheres | K-theory and Adams operations: big gap, ~5% |
| equilateral_triangulation | non-compact Riemann surfaces are equilaterally triangulable | quasiconformal maps: big gap, ~5% |
| annulus_theorem_dim_four, annulus_theorem_high_dim, poincare_4d_topological, four_manifold_not_smooth, conway_knot_*, exists_topologically_slice_not_smoothly_slice, manolescu_triangulation_disproof, budney_gabai_knotted_three_spheres, cerf_gamma_four, smale_conjecture, watanabe_four_dim_smale_disproof, weinstein_conjecture_dim3, kollar_lieblich_olsson_sawin | geometric topology, gauge and Floer theory | out |

**Bottom line:** of the 38, exactly one (`annals_dirichlet_weyl_bound`) has a realistic route for this setup, and that route exists only because of the GRH certification of 21 Nov. Everything else is months to years of library building, or it rests on CFSG or Floer theory.

## 2. Are Smyth's or Dobrowolski's bounds inside the Dimitrov development?

**No** [data]. I grepped all 89 downloaded files of [mlgraham/lean-eval-dimitrov-submission](https://github.com/mlgraham/lean-eval-dimitrov-submission) for `Smyth`, `Dobrowolski`, `Lehmer`, `mahlerMeasure` and `reciprocal`. The only hit is `ModFourCongruence.lean`, which proves the **Arnold–Smyth congruence** P₄ ≡ P₂ (mod 4) (Dimitrov's Lemma 2.1), not Smyth's 1971 bound. There is no Dobrowolski. It also has its own `Kronecker.lean`. I did not grep the other 11 accepted Dimitrov solutions (mostly private).
- Smyth's 1971 bound: claimed in a personal repo, [stalex444/smyth-mahler-bound-rho](https://github.com/stalex444/smyth-mahler-bound-rho) (created 2026-11-19), announced in [atlas-lean #5655](https://github.com/facebookresearch/atlas-lean/issues/5655). I did not build it [unconfirmed].
- Dobrowolski: no Lean version found anywhere (TARGETS-1 search) [unconfirmed]. lean-eval's only "Dobrowolski" entry is an unrelated topology draft (`dobrowolski_torunczyk_ar_group`) [data].

## 3. Full candidate list (beyond the top 3)

| # | Target | Status (links) | Why care | Effort / gap | Main risk | Odds [opinion] |
|---|---|---|---|---|---|---|
| 4 | **Dobrowolski bound in Lean + a shot at Tao's entry 40b** (asymptotic constant, best 9/4 since Louboutin 1983, no 2026 activity) | open constant ([40b](https://teorth.github.io/optimizationproblems/constants/40b.html)); no Lean Dobrowolski found | the formal version alone is modest; beating 9/4 would be real news | formalization 3–10k lines on Mathlib's Siegel's lemma + Mahler measure [local grep]; improving 9/4 is research | 9/4 has stood for 40 years | formal: 50%; improvement: ≤5% |
| 5 | **GRH ⇒ Lindelöf as a stand-alone Lean theorem** (fallback of #1 if the port fails) | classical implication; no Lean version found | first certified corollary of certified GRH | 3–10k lines on grh-lean's own pin | scoop | 50–60% |
| 6 | **Other contested constants on Tao's list** (e.g. 86 Schur–Siegel–Smyth trace, 82 Zhang–Zagier) | very active, AI-assisted submissions weekly, bounds beaten within days ([index](https://teorth.github.io/optimizationproblems/)) | small but citable | numerics + Lean certificate | crowded: an improvement lasts days | 30% for a short-lived record, low credit |
| 7 | Smyth's theorem, Mathlib-quality | claimed externally (above) | modest | 2–5k lines | already done | 70%, low credit |
| 8 | Lehmer–paradox dictionary (EXPLORE-1 §3) | known maths, new framing | project write-up | days | not news | 85%, low credit |
| 9 | A draft lean-eval item before it goes live (52 drafts, e.g. `q_tspp`, `designs_exist`, `guth_katz_distinct_distances`) | drafts unsolved [data] | Guth–Katz would be noticed | all are big | statements may change before going live | ≤10% each |
| 10 | FrontierMath-Erdős (51 open) | [Epoch](https://epoch.ai/benchmarks/frontiermath-erdos) | open, curated | unknown | labs sweep it | 5–10% per month |
| ✗ | Dimitrov "first" | **solved 12×** [data] | — | — | — | rejected |
| ✗ | Lean-eval monsters (FLT, CFSG, Kepler, 4-manifolds, …) | see table | — | years | — | rejected |
| ✗ | Artin's conjecture from GRH | needs Dedekind/Kummer GRH, not in grh-lean | — | — | — | rejected |
| ✗ | Sylvester | claimed proof only (2609.14893); huge prerequisites | — | — | — | rejected (<3%) |

## Recommendation [opinion]
1. **Start #1 now, in this order:** prove GRH ⇒ Lindelöf against grh-lean's own pin (target 5, valuable on its own), then the uniform-in-q convexity bound, then port. Before starting, re-pull the results files: if `annals_dirichlet_weyl_bound` appears there, stop.
2. **Run a one-session kill test for #2** (numerical capacities of modified hedgehogs, against Dimitrov's and Pritsker's papers). Go only if a numerical gain shows up.
3. **#3 is the best LinkedIn story** if #1 lands, since it shares the GRH-composition machinery. Schedule it second.
4. The user decides any lean-eval submission (it is public posting).
