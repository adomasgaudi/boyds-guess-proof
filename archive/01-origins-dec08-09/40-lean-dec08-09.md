# 40 — Lean on 8–9 Dec: setup, frozen statements, the two proved legs, and the unfinished assembly of the doubled Dimitrov constant
> AI-only, unrefereed research record. Claims below were produced and checked only by AI agents unless marked as the human owner's.

**Window:** 8 Dec 13:48 UTC – 8 Dec 22:47 UTC. No file under `lean/` outside `lean/.lake/` has a modification time between 9 Dec 00:43 local (8 Dec 22:43 UTC) and 12 Dec, so this is also the Lean state at the end of 9 Dec local time. (The mtimes only show the last edit. A file that was also edited on 12–13 Dec could hide a 9 Dec edit, but no 9 Dec session touches `lean/` in the digests read here.)

**Sessions:**
- Godel - Lean Setup — a2a3f78b
- Lean - He Inequality Leg — 473d5196
- Lean - Freeze Doubled Statements — fe67c915
- Lean - Theorem J Leg — 9f5a5d22
- Lean - Assemble Doubled Constant — 85e13acf. Its own files call it "Lean - Assemble Doubled SZ".
- Referee - Lean Statements — c0ff31a2
- Lean - Assemble Part 2 — f9dab849

**Key artefacts:**
- Notes: [lean/README.md](../../lean/README.md), [lean/GUIDE.md](../../lean/GUIDE.md), [lean/FREEZE-DOUBLED.md](../../lean/FREEZE-DOUBLED.md), [lean/HE-LEG.md](../../lean/HE-LEG.md), [lean/THEOREM-J-LEG.md](../../lean/THEOREM-J-LEG.md), [lean/STATEMENT-REFEREE.md](../../lean/STATEMENT-REFEREE.md), [lean/ASSEMBLY.md](../../lean/ASSEMBLY.md), [lean/RUNLOG.md](../../lean/RUNLOG.md)
- Frozen statements: [lean/Challenge/DoubledSZ.lean](../../lean/Challenge/DoubledSZ.lean), [lean/Challenge/TheoremJ.lean](../../lean/Challenge/TheoremJ.lean)
- Proofs: [lean/GodelMonodromy/SchinzelZassenhaus/He.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/He.lean), [lean/GodelMonodromy/TheoremJ/](../../lean/GodelMonodromy/TheoremJ/), [lean/GodelMonodromy/SchinzelZassenhaus/TheoremRNumerics.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/TheoremRNumerics.lean), [lean/GodelMonodromy/SchinzelZassenhaus/Assembly.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/Assembly.lean)
- Freeze and comparator files: [lean/comparator.json](../../lean/comparator.json), [lean/FROZEN.sha256](../../lean/FROZEN.sha256)

**Versions cited.** All `lean/` files cited here have mtimes on or before 9 Dec 00:43 local. They are cited as they are on disk now, which per those mtimes is the end-of-9-Dec version. The one exception is `lean/GodelMonodromy.lean` (the import list), which was edited later. Its 9 Dec contents are taken from the session logs (session 85e13acf @ 8 Dec 21:43 UTC printed three imports: `SchinzelZassenhaus.He`, `TheoremJ.Main`, `SchinzelZassenhaus.TheoremRNumerics`). I did not use `git show 7a05b94` because that commit is a 12 Dec snapshot.

## Question

The owner's goal was quoted verbatim in the briefs: "find something worthy of mathematicians attention to post on linkedin, somthing that levent alpoge would conceivably do, not rhiemann level but close to news worthy" **[owner]**. The plan answering it was [explore/NEXT-TARGET.md](../../explore/NEXT-TARGET.md) Move 1:

> machine-check in Lean 4 that every nonzero algebraic integer α of degree n that is not a root of unity has house(α) ≥ 2^{1/(2n)}, twice the constant in Dimitrov's theorem.

The proof was to be checked leg by leg:
- **Non-units:** the classical bound.
- **Non-reciprocal units:** He Qijun's Nov 2026 preprint (Zenodo 24225091, unrefereed): Theorem 1.1 and Corollary 4.3.
- **Reciprocal α:** our own Theorem J / Theorem R ([explore/SN-ATTEMPT.md](../../explore/SN-ATTEMPT.md) §3), plugged into the public Lean proof of Dimitrov's theorem by mlgraham.

Before that came the Lean environment itself (phase P0 / WS-B of the original Gödel project). The questions for this thread are:
- What exactly was stated, and what was proved with no `sorry`?
- Which assumptions remained?
- How were the statements frozen and refereed?
- What broke?

## Reasoning sequence

1. **8 Dec 13:48 UTC — setup brief** [orchestrator] (session a2a3f78b). The task was WS-B: install elan pinned to Foundation's toolchain `leanprover/lean4:v4.36.0` and build a starter sketch. The brief records the earlier approval **[owner]**: "The user approved installing Lean on 2026-12-08 (decision D1a)". That approval covered about 5–10 GB of caches.
2. **13:49 UTC — the install is blocked.**
   - Claude Code's auto-mode classifier refused both install routes as "Undermining Oversight": the official `elan-init.ps1` with `-ExecutionPolicy Bypass`, and the release zip with `elan-init.exe`.
   - The agent stopped trying, wrote every project file anyway, and asked the owner to install by hand. Its files: `lean-toolchain`, `lakefile.toml` pinning Foundation `1a233b4f` (which brings Mathlib v4.36.0), `GodelMonodromy/Starter.lean`, `Smoke.lean`, `scripts/check_axioms.lean` and the README.
   - Agent's words: "Both install routes were blocked by the auto-mode classifier, so I'm stopping the install attempts there."
3. **~13:50–14:00 UTC — the owner installs elan himself** **[owner]**. At 14:00 UTC the README status reads "elan installed by user" (session a2a3f78b @ 8 Dec 14:00 UTC).
4. **14:00–14:29 UTC — build.**
   - `lake update` and `lake exe cache get` took 404 s (9,117 Mathlib files).
   - The starter built in 158 s "as written, with no fixes needed".
   - The Foundation smoke build took 857 s, and the axioms check was clean.
   - Disk use was about 11 GB (3.3 GB in `~\.elan`, 7.7 GB in `lean\.lake`).
   - The starter theorems are `no_bool_liar` (which uses no axioms), `no_static_liar` and `no_static_liar_circle`. Source: [lean/README.md](../../lean/README.md); session a2a3f78b @ 8 Dec 14:30 UTC.
5. **~14:50–15:00 UTC (from file mtimes; no digest in this group) — the verification layer.**
   - A session that RUNLOG calls the "MANDELBROT-LIAR session" added the verification layer. Its pieces:
     - [lean/GUIDE.md](../../lean/GUIDE.md), which separates `Defs/` (definitions), `Challenge/` (frozen statements with `sorry`) and `GodelMonodromy/` (proofs);
     - `comparator.json` and `FROZEN.sha256`;
     - the scripts `check_all.sh`, `freeze.sh`, `check_frozen.sh` and `statements.mjs`;
     - the Lib/New/Sanity classification in `statements-meta.json`.
   - Its RUNLOG rows say:
     - `lake comparator` cannot run sandboxed on this Windows PC ("needs Linux namespaces"), so every comparator pass from then on is **NO-SANDBOX**;
     - a negative control (a weakened hypothesis in `ProductLiar.below_threshold`) was rejected, as it should be;
     - a `lake check --paranoid` row was left with the unfilled placeholder `__PARANOID__`.
   - Source: [lean/RUNLOG.md](../../lean/RUNLOG.md). This thread's digests do not cover that session.
6. **17:34 UTC — He leg brief** [orchestrator] (session 473d5196). The task: formalise He's inequality and its corollary for non-reciprocal units, with no `sorry` and only `propext`, `Classical.choice` and `Quot.sound`, and "keep the statements honest (exact hypotheses)".
7. **17:44–18:21 UTC — He.lean written and proved in one pass, with fixes along the way.** The route, as given in [lean/HE-LEG.md](../../lean/HE-LEG.md):
   - Schur complements at the (0,0) pivot, by explicit LU elimination.
   - "A rank-one PSD update does not lower the determinant", in place of the general Loewner monotonicity the preprint quotes, which Mathlib lacks.
   - Lemma 2.1 by induction.
   - Cauchy's determinant in Hermitian form by the same Schur step. Mathlib lacks Cauchy's determinant.
   - The Stein identity together with `det_vandermonde`.
   - The distinctness hypothesis removed by the perturbation zⱼ + ε·j and a limit.
   - Corollary 4.3 through `resultant_eq_prod_eval`.
   - The full `lake build` passed (18,262 jobs, 8 min 5 s), and `check_axioms` passed on 60 declarations (session 473d5196 @ 8 Dec 18:21–18:29 UTC).
8. **18:00 UTC, in parallel — the freeze brief** [orchestrator, math sub-orchestrator] (session fe67c915). The rule: "Statements must be frozen by a session other than the prover". The freezer was told not to read He.lean's proofs.
9. **18:03–18:21 UTC — four statements frozen in [lean/Challenge/DoubledSZ.lean](../../lean/Challenge/DoubledSZ.lean)**, modelled on lean-eval's `dimitrov` statement. The check table in [lean/FREEZE-DOUBLED.md](../../lean/FREEZE-DOUBLED.md):
   - **Build:** `lake build Challenge` passes with `sorry` only.
   - **Silly-case hunt:**
     - α = 1, −1, Φ₅ and Φ₁₂ are all excluded by the hypotheses;
     - for the plastic number x³ − x − 1, house 1.32472 ≥ 2^{1/6} = 1.12246;
     - for x³ + x² − 1, house 1.15096 ≥ 1.12246, so no contradiction;
     - reciprocal cases (x² − 3x + 1, Lehmer's polynomial) are excluded from `house_ge_of_not_reciprocal`;
     - the statements are not vacuous (α = 2, x³ − 2);
     - 200,000 random tuples for the product inequality never exceed rounding.
   - **Diff against lean-eval:** the exponent 1/4 becomes 1/2, and the number of distinct arguments d becomes the degree n. The freezer's reason: "lean-eval's form is a strictly stronger claim; at exponent 1/2 none of our three legs supplies it."
   - **Freeze:** `freeze.sh` and `check_frozen.sh` pass (7 files).
   - **Not done:** `comparator.json` was not updated (outside the freezer's write scope).
   - The freezer extracted He.lean's statement lines only after its freeze. It then listed every difference, for example that `he_product_ineq` had no counterpart by name or namespace in He.lean.
10. **18:30–18:54 UTC — the He prover binds to the frozen types.**
    - Session 473d5196 read the freeze and appended three wrappers to He.lean with exactly the frozen types:
      - `he_product_ineq` from `He.he_inequality`; the frozen hypotheses `hn`, `hz`, `hz1` go unused;
      - `house_ge_of_not_reciprocal`, which rewrites 1/(2n) as ((2n : ℕ) : ℝ)⁻¹;
      - `house_ge_of_not_unit`: not a unit ⇒ constant term ≠ ±1 ⇒ non-reciprocal.
    - Because `comparator.json` was frozen and lacked the names, it ran `lake comparator --config=<scratch copy + 3 names> --inadvisably-no-sandbox`. Result: PASS, 16 names, 8 min 32 s.
    - Negative control: the same config plus the unproved `house_ge_doubled` was rejected with "not found in environment". HE-LEG calls this "a weak control" because it does not test a type mismatch.
    - Agent wrap: "comparator.json and statements-meta.json still need the new names, which is the statement author's job."
    - FINDINGS F337–F340 were added.
11. **18:28 UTC — Theorem J leg brief** [orchestrator] (session 9f5a5d22). The task: port the public Dimitrov proof's dependencies and prove our Theorem J. The owner had approved the download (brief: "The user has approved the download it needs"; the board brief header quotes the owner's 20:20 local words "allow/install everything") **[owner]**.
12. **18:29–18:59 UTC — port, Part A.**
    - The repository was cloned (mlgraham/lean-eval-dimitrov-submission, commit `661e66a9`, Apache-2.0).
    - The transitive imports of `KonyaginLev` and `TruncProfile` turned out to be **10 files, 3,063 lines**, not the ~25 files guessed.
    - These were ported from Lean v4.33 to v4.36 in about 27 min, changing 8 lines. The breakages: 3 renamed lemmas, 1 changed conclusion (`Continuous.div` now concludes about Pi division, so `.div₀` is used), and 3 elaboration timeouts.
    - Source: [lean/THEOREM-J-LEG.md](../../lean/THEOREM-J-LEG.md) Part A.
13. **19:05–19:07 UTC — `theorem_J` frozen by the same session that would prove it.**
    - The rule "freezer is not the prover" was not met. This is stated in the frozen file's own docstring and in RUNLOG: it "was frozen before any proof was written".
    - Before proving, a numeric silly-case hunt ran ([lean/theorem-j-sanity.js](../../lean/theorem-j-sanity.js)). One point (n = ½) and two antipodal points give equality, so the statement is sharp. 200 random configurations hold. A control with a 1/(2n) factor fails.
14. **19:08–19:12 UTC — proof.**
    - [PerArc.lean](../../lean/GodelMonodromy/TheoremJ/PerArc.lean) generalises the vendored `TruncProfile.total_bound` to one cap Mₖ per arc (`total_bound_m`).
    - [Main.lean](../../lean/GodelMonodromy/TheoremJ/Main.lean) proves (J0) as an equality (`integral_gInt_turn`) and then `theorem_J`.
    - Both "compiled at the first or second attempt".
    - `check_all.sh` ran, and the comparator passed NO-SANDBOX at 20:06 UTC (exit 0, 1,705 s, 14 theorems including `theorem_J`).
    - The agent's report to the Math orchestrator failed because that session was archived (session 9f5a5d22 @ 8 Dec 20:07 UTC).
    - The agent's closing plan for the rest (weighted equalisation, unequal-arm containment, Theorem R at λ = 4) is marked partly [Opinion] and [Guess] in THEOREM-J-LEG. Its size guess was 600–1,500 lines and 2–4 sessions for step (a) alone.
15. **21:19 UTC — assembly brief** [orchestrator, "Orchestrator - Two"] (session 85e13acf). The task: prove the frozen `house_ge_doubled` with its exact type, in four stages:
    - Stage 0: bind the He names.
    - Stage 1: port the remaining 76 vendored files.
    - Stage 2: (2a) weighted equalisation ending in `theorem_J`; (2b) unequal-arm containment; (2c) Theorem R at λ = 4 and the final theorem.
    - The brief also said: "A stage that stalls is a result".
16. **21:28–21:49 UTC — Stage 0 done.**
    - The three He names were added to `comparator.json` and the file re-frozen; only its hash changed (`325bff13…`).
    - 31 `statements-meta.json` entries were added, plus 9 docstrings in He.lean (comments only).
    - [TheoremRNumerics.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/TheoremRNumerics.lean) was written. Its first compile failed with a type mismatch on `IntervalIntegrable.neg` (21:38 UTC); after the fix it compiled with no output at 21:43 UTC.
    - The scale-0.95 budgets were added at 21:45 UTC and that compile also printed no errors (raw log, session 85e13acf @ 8 Dec 21:45–21:49 UTC).
    - The file was imported in `GodelMonodromy.lean`.
17. **21:31 UTC — [Assembly.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/Assembly.lean) written (conditional form).**
    - It reduces `house_ge_doubled` to one proposition `RecipDubininFor`, by strong induction on the degree:
      - non-reciprocal P → He's leg;
      - reciprocal with distinct squared conjugates → vendored `MainChain`, fed by `RecipDubininFor`;
      - colliding squares → new lemma `two_mul_natDegree_sq_le` (deg α² ≤ ½ deg α).
    - Docstring: "So the whole remaining gap to `house_ge_doubled` is the single proposition `RecipDubininFor`."
    - **It was never compiled**, because it imports vendored files not yet ported.
18. **21:33–22:39 UTC — the port of 76 files.**
    - Parallel builds of about 16 modules "ran this PC out of memory" ("failed to read file …olean.private"). The agent killed the extra `lean` processes and wrote a sequential driver `scripts/port_all.sh`.
    - It tried to start three junior sessions at 21:39 UTC (Port - Starlike Chain, Arithmetic Chain, Capacity Chain). All three were refused by the app: "Start sessions only on the user's own words to you here" (raw log, 21:39:35 UTC).
    - It fixed breakages by script and by hand: `prod_le_prod₀`, `finsetSum`/`finsetProd`, protected `Matrix.mul_apply`, `Polynomial.coeff` dot notation, `fun_div`/`div₀`, `noncomputable`, and heartbeats.
    - A shell slip (Markdown backticks inside a double-quoted `node -e`) started a second driver ("run2"), which was stopped at once.
    - Result: **44 of 76 build, 5 BLOCKED, 27 not built** (port table in [lean/ASSEMBLY.md](../../lean/ASSEMBLY.md)).
19. **21:58–22:07 UTC — statement referee** (session c0ff31a2), a read-only hostile reader. Briefed to check "that the Lean statements say what we claim in words", with a verdict per theorem. It wrote [lean/STATEMENT-REFEREE.md](../../lean/STATEMENT-REFEREE.md) and [lean/statement-referee.js](../../lean/statement-referee.js), plus FINDINGS F364–F365. Verdicts are in Outcome below.
20. **22:39–22:42 UTC — the assembly stops for handoff** (context nearly full).
    - It wrote the handoff at the top of ASSEMBLY.md, with exact target statements for 2a and 2b, and FINDINGS F366–F370.
    - Final words: "`house_ge_doubled` is not proved. Done: Stage 0, Theorem R numerics in Lean, 44 of 76 files ported, conditional `Assembly.lean` written but not compiled."
21. **22:44–22:47 UTC — Assemble Part 2** (session f9dab849).
    - It read the handoff and killed the still-running `port_all.sh` and `lean` processes (Stop-Process at 22:44 UTC). That makes the parent's background port task end "failed with exit code 4" at 22:47 UTC.
    - It read `ArmsGe`, `MaxConfig`, `MaxInterior` and `LogPotential`, and was then stopped at 22:47 UTC by "[Request interrupted by user]".
    - It made no edits. Whether the interrupt was the owner or tooling is unclear from the sources.
    - The Lean work resumed only after 9 Dec (another archive thread).

## Outcome

**At the end of 9 Dec (local time), `house_ge_doubled` was NOT proved in Lean.** What stood:

- **Proved with no `sorry`, axioms only `propext`, `Classical.choice`, `Quot.sound` [Lean-checked; comparator NO-SANDBOX]:**
  - He's Theorem 1.1 in full (no hypotheses), Lemma 2.1 and Cauchy's Hermitian determinant;
  - Corollary 4.3 in three forms;
  - the three frozen statements `he_product_ineq`, `house_ge_of_not_reciprocal` and `house_ge_of_not_unit`;
  - `theorem_J` (frozen, but by the same session that proved it).
- **Proved (file compiles with `lake env lean`; not in the comparator; full `check_all.sh` not rerun):** the Theorem R numerics at λ = 4.
- **Written, not compiled:** `Assembly.lean`'s conditional theorem `house_ge_doubled_of_recip (hrec : ∀ β : K, RecipDubininFor β)`. The single remaining hypothesis is `RecipDubininFor`, a reciprocal, degree-form version of the vendored `DubininFor`.
- **Not started:** stages 2a (weighted equalisation) and 2b (unequal-arm containment), which would prove `RecipDubininFor`.
- **No `axiom` declarations** anywhere in the project's own files: `grep` finds 0 hits for `sorry` or `axiom` in He.lean, and THEOREM-J-LEG reports none in `Vendor/` or `TheoremJ/`. The only open "assumption" is the explicit hypothesis of the conditional theorem.
- **Referee verdicts** [agent: Referee - Lean Statements, referee-checked by an AI]:
  - All five frozen statements are faithful.
  - `he_product_ineq` is a special case of He's Theorem 1.1. The hypothesis-free form is proved (`He.he_inequality`) but is not in `comparator.json`.
  - `house_ge_of_not_unit` is deliberately weak (the truth is 2^{1/n}).
  - `theorem_J` is slightly more general than the paper's Theorem J.
  - `house_ge_doubled` is faithful but unproved, and **does not imply lean-eval's `dimitrov`**. Example: x³ − 6x² + 9x − 1, where n = 3 and d = 1, gives lean-eval's bound 1.1892 against ours 1.1225.
  - The paper needs "α ≠ 0" in two places, and its line 76 ("Nothing of it is finished") was stale.
- **Caveat:** the human-audit step of GUIDE §3 step 5 had not been done. No human read `Challenge/` against the preprint, and `lake check --paranoid` was not run.

### Table: Lean statements and their status at end of 9 Dec

| Lean file | Theorem | Statement (short) | Status end 9 Dec | Source |
|---|---|---|---|---|
| `GodelMonodromy/Starter.lean` | `no_bool_liar`, `no_static_liar`, `no_static_liar_circle`, `liar_revision_step` | no Boolean b = ¬b; no unit v ∈ ℂ (or `Circle`) with v = −v; liarRevision(n+1) = −liarRevision n | proved (no_bool_liar: no axioms); in comparator | README; session a2a3f78b @ 8 Dec 14:30 UTC |
| `Challenge/DoubledSZ.lean` | `he_product_ineq`, `house_ge_of_not_reciprocal`, `house_ge_of_not_unit`, `house_ge_doubled` | frozen statements (below) | `sorry` by design (frozen, sha `66dbe629…`) | FREEZE-DOUBLED.md |
| `SchinzelZassenhaus/He.lean` | `He.he_det_lemma` | G Hermitian, det G ≠ 0, G − DGDᴴ ⪰ 0 ⇒ \|det(G − DGDᴴ)\| ≤ \|det G\|·∏\|1 − \|dᵢ\|²\| | proved | HE-LEG.md |
| same | `He.norm_det_cauchyMat` | zⱼz̄ₖ ≠ 1 ⇒ \|det(1/(1 − zⱼz̄ₖ))\|·∏_{j,k}\|1 − zⱼz̄ₖ\| = ∏_{i<j}\|zⱼ − zᵢ\|² | proved | HE-LEG.md |
| same | `He.stein_cauchyMat_eq` | Stein identity for the Cauchy matrix (= V Vᴴ) | proved | HE-LEG.md |
| same | `He.he_inequality` | any z : Fin n → ℂ: ∏_{j,k}‖1 − zⱼz̄ₖ‖ ≤ ∏ⱼ\|1 − ‖zⱼ‖^{2n}\| (no hypotheses) | proved (not in comparator) | HE-LEG.md |
| same | `He.he_inequality_finset` | same over a Finset ℂ | proved | HE-LEG.md |
| same | `He.exists_root_pow_ge_two` | α ≠ 0 integral, P* ≠ ±P ⇒ ∃ conjugate β, \|β\|^{2n} ≥ 2 | proved | HE-LEG.md |
| same | `He.exists_root_pow_ge_two_of_not_unit` | P(0) ≠ ±1 ⇒ same | proved | HE-LEG.md |
| same | `He.house_pow_ge_two`, `He.house_ge_of_not_reciprocal` | number-field forms: house^{2n} ≥ 2; house ≥ 2^{(2n)⁻¹} | proved | HE-LEG.md |
| same | `SchinzelZassenhaus.he_product_ineq` | n ≥ 1, z injective, zⱼz̄ₖ ≠ 1 ⇒ He's inequality (frozen type) | proved; comparator PASS (NO-SANDBOX) | HE-LEG.md; RUNLOG |
| same | `SchinzelZassenhaus.house_ge_of_not_reciprocal` | α ≠ 0 integral, P.reverse ≠ ±P ⇒ 2^{1/(2n)} ≤ house α, n = natDegree P | proved; comparator PASS (NO-SANDBOX) | HE-LEG.md; STATEMENT-REFEREE.md |
| same | `SchinzelZassenhaus.house_ge_of_not_unit` | α ≠ 0 integral, ¬IsUnit (P.coeff 0) ⇒ same bound | proved; comparator PASS (NO-SANDBOX) | HE-LEG.md |
| `Challenge/TheoremJ.lean` | `TheoremJ.theorem_J` | frozen statement (below) | `sorry` by design (sha `5fe91bbd…`; freezer = prover) | THEOREM-J-LEG.md |
| `TheoremJ/PerArc.lean` | `arc_estimate_m`, `arc_estimate_theta_m`, `arc_bound_m`, `arc_bound_global_m`, `total_bound_m` | vendored arc lemmas with one cap Mₖ per arc, charged m(Mₖ/2) | proved | THEOREM-J-LEG.md |
| `TheoremJ/Main.lean` | `exists_arc_of_turn`, `integral_gInt_turn` | every θ lies on an arc mod 2π; (J0) as an equality | proved | THEOREM-J-LEG.md |
| same | `TheoremJ.theorem_J` | weights qⱼ > 0, Σq = 2n (n real), arcs between zeros of H, caps Mₖ ≥ H, λ > all Mₖ ⇒ 2π log(λ/(λ−1)) ≤ (1/n)Σₖ m(Mₖ/λ) | proved; comparator PASS (NO-SANDBOX, 1,705 s) | THEOREM-J-LEG.md; RUNLOG |
| `SchinzelZassenhaus/TheoremRNumerics.lean` | `mfun_le_pi_mul`, `mfun_le_pi_log_two`, `mfun_half_le`, `mfun_le_of_half_le`, `log_four_thirds_gt`, `budget_pair`, `budget_circle`, `budget_pair_95`, `budget_circle_95` | m(ρ) ≤ πρ; m(ρ) ≤ π log 2 (ρ < 1); m(½) ≤ π/3; log(4/3) > 0.2675; budgets 3.308 < 3.615 and 1.654 < 1.808 at scale 0.95 | proved (`lake env lean`, no errors); not in comparator | ASSEMBLY.md; F367; session 85e13acf @ 8 Dec 21:43–21:49 UTC |
| `SchinzelZassenhaus/Assembly.lean` | `RecipDubininFor` (def) | reciprocal, degree-form Dubinin input: house < 2^{1/(2n)}, P = ±P*, distinct squares ⇒ Riemann map of conformal radius < 1 | definition; **the open hypothesis** | Assembly.lean; ASSEMBLY.md |
| same | `natDegree_eq_card`, `two_mul_natDegree_sq_le`, `house_ge_doubled_of_recip` | degree = #conjugates; 2·deg α² ≤ deg α when squares collide; (∀β, RecipDubininFor β) ⇒ doubled bound | **written, NOT compiled, not imported** | ASSEMBLY.md handoff |
| (proof side, absent) | `SchinzelZassenhaus.house_ge_doubled` | α ≠ 0 integral, ¬IsOfFinOrder α ⇒ 2^{1/(2n)} ≤ house α | **not proved**; not in `comparator.json` | ASSEMBLY.md; STATEMENT-REFEREE.md |
| `Vendor/MlgrahamDimitrov/` (mlgraham, Apache-2.0) | 10 files (KonyaginLev, TruncProfile, LayerCake, …) | public Dimitrov proof, ported to Lean 4.36 | build | THEOREM-J-LEG.md Part A |
| same | 76 further files (MainChain, ArmsGe, MaxConfig, …) | rest of the public proof | 44 build, 5 BLOCKED, 27 not built | ASSEMBLY.md port table |

The frozen `house_ge_doubled`, verbatim ([lean/Challenge/DoubledSZ.lean](../../lean/Challenge/DoubledSZ.lean)):
```lean
theorem house_ge_doubled {K : Type*} [Field K] [NumberField K]
    (α : K) (α_int : IsIntegral ℤ α) (α_ne_zero : α ≠ 0)
    (α_not_rootOfUnity : ¬ IsOfFinOrder α) :
    (2 : ℝ) ^ ((1 : ℝ) / (2 * (minpoly ℤ α).natDegree)) ≤ NumberField.house α := by
  sorry
```

## Dead ends in this thread

- **Agent-run elan install.** Both routes were refused by the auto-mode classifier ("Undermining Oversight"). The owner installed elan by hand instead (session a2a3f78b @ 8 Dec 13:49 UTC).
- **Sandboxed comparator / `lake check`.** It needs `bwrap` and Linux namespaces, and there is no WSL on this PC. So every pass is NO-SANDBOX, which RUNLOG records as "the weaker pass" ([lean/RUNLOG.md](../../lean/RUNLOG.md)).
- **Parallel `lake build` of many vendored modules.** About 16 Lean processes exhausted memory ("failed to read file …olean.private"). The fix was a sequential driver, 1–3 builds at a time (ASSEMBLY.md "Learned"; session 85e13acf @ 8 Dec 21:33 UTC).
- **More heartbeats for `.div` breakages.** "more heartbeats do NOT help there: Faber timed out at 1.6M". The fix was `fun_div` / `div₀` (ASSEMBLY.md handoff).
- **Juniors for the port.** Three `start_session` calls were refused because the turn was started by a background event, not the owner (session 85e13acf @ 8 Dec 21:39 UTC).
- **lean-eval's `dimitrov` form (dividing by the arg-count d) at exponent 1/2.** It was rejected at freeze time as a stronger claim that no leg supplies. The referee confirmed that our degree form does not imply it (FREEZE-DOUBLED.md §3 row 4; STATEMENT-REFEREE.md caveat 2).
- **`check_all.sh` end-to-end.** It failed at step 4 from 20:06 UTC (missing meta entries for the He leg). Stage 0 fixed the entries, but `check_all.sh` was not rerun before the stop (ASSEMBLY.md stage table).

## Decisions in this thread

- **8 Dec (before 13:48 UTC) — [owner] D1a: approved installing Lean** (elan plus the Mathlib and Foundation caches, about 5–10 GB). Source: setup brief, session a2a3f78b.
- **8 Dec 13:49 UTC — [agent: Godel - Lean Setup] stopped install attempts after two classifier refusals** and asked the owner. Reason: not to work around the permission check.
- **8 Dec ~13:50–14:00 UTC — [owner] installed elan himself.** Source: session a2a3f78b @ 8 Dec 14:00 UTC.
- **8 Dec 13:49 UTC — [agent: Godel - Lean Setup] pinned toolchain v4.36.0 and Foundation `1a233b4f` (Mathlib v4.36.0)** and renamed the starter `example` to `no_bool_liar` "so its axioms can be printed". Source: README.
- **8 Dec 18:00 UTC — [orchestrator] statements must be frozen by a session other than the prover**, and the freezer must not read He.lean's proofs. Reason: NEXT-TARGET risk K5, "a statement error in our own Challenge file". Source: session fe67c915 brief; NEXT-TARGET.md.
- **8 Dec 18:03 UTC — [agent: Lean - Freeze Doubled Statements] used the degree n, not lean-eval's arg-count d; froze only the special case of He's Theorem 1.1; froze the non-unit leg separately** although it follows from the non-reciprocal one. Source: FREEZE-DOUBLED.md §1, §3.
- **8 Dec 18:30 UTC — [agent: Lean - He Inequality Leg] matched the frozen types with wrappers** rather than renaming. It did not edit `comparator.json` (frozen, "the statement author's job") and checked with a scratch config. Source: HE-LEG.md.
- **8 Dec ~18:28 UTC (owner's words dated 20:20 local) — [owner] approved downloads and installs** ("allow/install everything"). Source: session 9f5a5d22 brief; ASSEMBLY brief.
- **8 Dec 18:29 UTC — [agent: Lean - Theorem J Leg] ported to v4.36 rather than install the v4.33 toolchain.** The verdict: "porting to 4.36 is cheap". Source: THEOREM-J-LEG.md.
- **8 Dec 19:05 UTC — [agent: Lean - Theorem J Leg] froze `theorem_J` itself, before writing any proof.** The caveat is recorded in the docstring and in RUNLOG.
- **8 Dec 21:19 UTC — [orchestrator: Orchestrator - Two] staged plan 0 / 1 / 2a / 2b / 2c**, with the rules "never edit frozen files or weaken a frozen statement" and "never report 'assembled' unless the frozen statement itself compiles proved". Source: session 85e13acf brief.
- **8 Dec 21:31 UTC — [agent: Lean - Assemble Doubled Constant] prove `house_ge_doubled` conditionally first**, isolating the gap as `RecipDubininFor` and inducting on the degree instead of lean-eval's arg-count. Source: Assembly.lean docstring.
- **8 Dec 22:39 UTC — [agent: Lean - Assemble Doubled Constant] stopped for handoff** before its context ran out. The next step it named: rerun `port_all.sh port-notes/run3`. Source: ASSEMBLY.md.
- **8 Dec 22:47 UTC — Assemble Part 2 interrupted** ("[Request interrupted by user]"). Who interrupted is unclear from the sources.

## Open questions handed forward (to the 10–13 Dec Lean thread)

- Finish the port: 5 BLOCKED and 27 not-built files, then add the 76 imports to `Vendor.lean`.
- Compile and fix `Assembly.lean`, import it, and add its meta entries.
- Stage 2a, weighted `ArmsGe` (`WeightedArmsGe`, target statement in ASSEMBLY.md): maximise min_k(pot(tip k) − log T k), recompute `MaxInterior`'s margin, and end with a call to `theorem_J` using n = the degree. Risk K3 says this "is harder than it looks".
- Stage 2b: per-direction radius in `EquilateralReduction` / `ArmBridge`.
- Stage 2c: `RecipDubininFor` at λ = 4 with s = max(0.95, (1 + x/4)/2), then `house_ge_doubled` as a wrapper.
- After that, the check loop:
  - add `house_ge_doubled` to `comparator.json`, re-freeze, and run the comparator NO-SANDBOX;
  - a negative control with 2 → 3;
  - `check_all.sh` end to end;
  - `lake check --paranoid`, whose RUNLOG placeholder is still unfilled;
  - a human audit of `Challenge/`.
- Whether to also freeze and bind the hypothesis-free `He.he_inequality` (referee caveat 3).
- Paper fixes flagged by the referee: "α ≠ 0", and the stale line 76.

## Source inconsistencies noted

- **[lean/ASSEMBLY.md](../../lean/ASSEMBLY.md) header and the last [lean/RUNLOG.md](../../lean/RUNLOG.md) row say "2026-12-09 01:30 Vilnius".** The file mtimes (00:42 local) and the session end (8 Dec 22:42 UTC = 00:42 local) show the real time was about 00:42. Its session line "23:15 →" is consistent with the 21:19 UTC start.
- **[lean/STATEMENT-REFEREE.md](../../lean/STATEMENT-REFEREE.md) says "00:20 Vilnius".** The session ended 8 Dec 22:07 UTC = 00:07 local, which is also the file's mtime.
- **ASSEMBLY.md §2c says the s ≥ 0.95 budget lemmas "need the same proofs".** But `budget_pair_95` and `budget_circle_95` are already in TheoremRNumerics.lean and compiled with no errors at 21:45–21:49 UTC (raw log of session 85e13acf; FINDINGS F367). That sentence is stale.
- **HE-LEG.md gives He.lean as 618 lines.** The file was later extended by docstrings, 8 Dec 21:29 UTC (Stage 0, comments only). The referee recompiled the edited file: no `sorry`, same three axioms.

## Sources

**Sessions** (raw logs under `C:\Users\fresh prince\.claude\projects\C--\`):
- Godel - Lean Setup — `a2a3f78b-92ed-42bf-a6df-cd8c06a4d9b0.jsonl` (8 Dec 13:48–14:30 UTC)
- Lean - He Inequality Leg — `473d5196-2a27-4fff-b51d-303c55d2d642.jsonl` (17:34–18:54 UTC)
- Lean - Freeze Doubled Statements — `fe67c915-fc00-4bcd-9435-a7c1d3ef452f.jsonl` (18:00–18:21 UTC)
- Lean - Theorem J Leg — `9f5a5d22-733b-4ebc-b066-329106d2f944.jsonl` (18:28–20:07 UTC)
- Lean - Assemble Doubled Constant — `85e13acf-3657-47c7-8ea9-6fe0ad5d0c7f.jsonl` (21:19–22:47 UTC). Raw log read for the junior-start refusals and the TheoremRNumerics compiles.
- Referee - Lean Statements — `c0ff31a2-3b1f-43cb-8820-5cfb907ff422.jsonl` (21:58–22:07 UTC)
- Lean - Assemble Part 2 — `f9dab849-983b-4d82-b421-6c02990669a7.jsonl` (22:44–22:47 UTC)

**Repo files:**
- `lean/` notes: [README.md](../../lean/README.md), [GUIDE.md](../../lean/GUIDE.md), [FREEZE-DOUBLED.md](../../lean/FREEZE-DOUBLED.md), [HE-LEG.md](../../lean/HE-LEG.md), [THEOREM-J-LEG.md](../../lean/THEOREM-J-LEG.md), [STATEMENT-REFEREE.md](../../lean/STATEMENT-REFEREE.md), [ASSEMBLY.md](../../lean/ASSEMBLY.md), [RUNLOG.md](../../lean/RUNLOG.md), [comparator.json](../../lean/comparator.json), [FROZEN.sha256](../../lean/FROZEN.sha256), [lakefile.toml](../../lean/lakefile.toml)
- `lean/` Lean files: [Challenge/DoubledSZ.lean](../../lean/Challenge/DoubledSZ.lean), [Challenge/TheoremJ.lean](../../lean/Challenge/TheoremJ.lean), [GodelMonodromy/Starter.lean](../../lean/GodelMonodromy/Starter.lean), [SchinzelZassenhaus/He.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/He.lean), [TheoremJ/PerArc.lean](../../lean/GodelMonodromy/TheoremJ/PerArc.lean), [TheoremJ/Main.lean](../../lean/GodelMonodromy/TheoremJ/Main.lean), [SchinzelZassenhaus/TheoremRNumerics.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/TheoremRNumerics.lean), [SchinzelZassenhaus/Assembly.lean](../../lean/GodelMonodromy/SchinzelZassenhaus/Assembly.lean)
- Elsewhere: [explore/NEXT-TARGET.md](../../explore/NEXT-TARGET.md) (Move 1, risks K1–K5), [FINDINGS.md](../../FINDINGS.md) rows F332, F337–F344, F364–F370
