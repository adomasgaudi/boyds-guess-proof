# Waiting briefs: mathematics (sub-orchestrator "Orchestrator - Math")
(Kept separate because board/BRIEFS-WAITING.md was overwritten by another orchestrator at 20:02.)

## Scout - Theorem J Uses (app cap of 5 refused the start, ~20:01 Vilnius) — STARTED 20:29 Vilnius (session local_49a7996f) — DONE 20:43 Vilnius → explore/THEOREM-J-USES.md
Model claude-opus-5-5, fresh, same folder. NO browser downloads or Save-As dialogs: read arXiv via HTML/abstract pages, list needed PDFs in the report. Brief: Move 3 of `explore/NEXT-TARGET.md`: check whether Theorem J (multi-length Dubinin hedgehog bound) improves constants in Habegger–Schmidt 2608.00774, Mello 2611.32713, pseudo-Anosov papers 2402.15369 and 2610.19828, and other papers using Dubinin/Dimitrov with unequal spike lengths. Output `explore/THEOREM-J-USES.md` with a per-paper check table and a ranked verdict. Read AGENT-ONBOARDING.md first; no subagents; English; report ≤30 words. The math orchestrator starts it when a slot frees.

## Lean - Theorem J Leg (READY: user approved installs 20:20, "allow/install everything you need") — STARTED 20:29, DONE 22:06 Vilnius (2026-12-08), session local_49a7996f; see lean/THEOREM-J-LEG.md
Start as a fresh session, model `claude-opus-5-5`, same folder, title "Lean - Theorem J Leg". Brief to paste:

> Project `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. First read `AGENT-ONBOARDING.md` (all, including "Installs allowed" at the end), then `explore/NEXT-TARGET.md` (Move 1 "our leg", and Task 3), `explore/SN-ATTEMPT.md` §1.1 and §3 (Lemma L, Theorem J, Theorem R), `explore/KAPPA-BOUND.md` §2, `lean/README.md`, `lean/FREEZE-DOUBLED.md`. Work and report in English. No subagents, no background or wait/poll commands. Installs are approved by the user ("allow/install everything you need"): official sources only, command line only (never a save dialog), log each in `tooling/INSTALLS.md` first.
>
> The user's goal, verbatim: "find something worthy of mathematicians attention to post on linkedin, somthing that levent alpoge would conceivably do, not rhiemann level but close to news worthy".
>
> **Part A (port).** `git clone` github.com/mlgraham/lean-eval-dimitrov-submission (Apache-2.0) outside the project, and copy the files that `KonyaginLev.lean` and `TruncProfile.lean` depend on into `lean/Vendor/MlgrahamDimitrov/` with licence and attribution. Build them on our Lean 4.36 Mathlib. If porting proves hopeless, you may instead install their pinned toolchain (v4.33.0, Mathlib `6f1ef4e5`) as a separate lake project; log it. Record errors, kinds and time taken in `lean/THEOREM-J-LEG.md`.
> **Part B.** Generalise `TruncProfile.total_bound` from one cap `M` to a cap `M k` per arc, charging `m(M k)` through `LayerCake.observation`. Freeze Theorem J's statement (SN-ATTEMPT §3.2, in the repository's chart) in a Challenge file BEFORE proving it, and say in the report that freezer and prover were the same session. Then prove it.
> **Out of scope:** the weighted equalisation (`MaxConfig` … `ArmsGe`) and Theorem R; end with a written plan for them.
> **Check loop (repeat until every row passes; table in `lean/THEOREM-J-LEG.md`):** each ported file builds; no `sorry`; `#print axioms` shows only `propext`, `Classical.choice`, `Quot.sound`; frozen hashes unchanged (`lean/scripts/check_frozen.sh`); comparator in no-sandbox mode; `lean/RUNLOG.md` entry; `FINDINGS.md` rows (Kind `lean`). Before ~250k tokens of context, write a handoff in `lean/Vendor/` and stop. Final report: at most 30 words.

## Prior - Dubinin Sources (READY, ~20:35 Vilnius; app blocks my starts from message turns) — STARTED 20:29 Vilnius (2026-12-08), session "Prior - Dubinin Sources" — DONE 20:48 Vilnius, see explore/DUBININ-SOURCES-2.md
Start as a fresh session, model `claude-opus-5-5`, same folder, title "Prior - Dubinin Sources". Brief to paste:

> Project `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. First read `AGENT-ONBOARDING.md` (all, including "Installs allowed"), then `explore/DUBININ-SOURCES.md`, `explore/PRIOR-ART-2.md`, `explore/SN-ATTEMPT.md` §3.2 (Theorem J), `deck/NARRATION-SCIENCE.md`. Work and report in English. No subagents, no background or wait/poll commands, never a save dialog on the user's screen (command line only), no sign-ups or logins.
>
> The user's goal, verbatim: "find something worthy of mathematicians attention to post on linkedin, somthing that levent alpoge would conceivably do, not rhiemann level but close to news worthy". The user also said: "also use the science plugins to their fullest" (Claude Science: Research and analysis).
>
> **Task:** settle whether a multi-length hedgehog capacity bound (our Theorem J, or anything giving a better bound when spike lengths differ) is already in Dubinin's 2014 book *Condenser Capacities and Symmetrization in Geometric Function Theory* (Birkhäuser), esp. §4.4, or his 2018 open-problems chapter, or his related papers. (1) First check whether the Claude Science plugin's tools/skills are reachable from this Claude Code session (ListSkills/SearchSkills/SearchPlugins, ToolSearch); record exactly what is and is not available, and use them for literature search and PDF reading if they are. (2) Look for legal open copies: the Russian original (Dubinin, *Ёмкости конденсаторов и симметризация в геометрической теории функций*, Dalnauka 2009), Dubinin's papers on Math-Net.Ru (mathnet.ru, open), Russian Math Surveys / Uspekhi surveys on symmetrization, author pages, Google Books previews, citing works that quote §4.4. Download PDFs only from open official sources, by command line, logged in `tooling/INSTALLS.md`; never pirate sites. (3) If a source stays behind a login, list it with the exact pages a person with library access should read.
>
> **Check loop (repeat until every row passes), table in `explore/DUBININ-SOURCES-2.md`:** one row per source (the ~25 named pages in DUBININ-SOURCES.md included): reached or not and how, which pages read, whether it contains a hedgehog/star capacity bound with unequal spike lengths (quote statement and location), verdict. Pass = every source has a definite outcome; every "contains" quotes the statement; every "not reached" says why. Finish with a verdict on Theorem J's novelty and one `FINDINGS.md` row. Final report: at most 30 words with the verdict.

## Referee - Ruzsa Corollary (READY, ~20:45 Vilnius; from the Theorem J scout's recommendation) — STARTED 21:13 Vilnius (2026-12-08), session local_49a7996f — DONE 21:22 Vilnius → explore/REFEREE-RUZSA.md
Start as a fresh session, model `claude-opus-5-5`, same folder, title "Referee - Ruzsa Corollary". Brief to paste:

> Project `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. First read `AGENT-ONBOARDING.md` (all, including "Installs allowed"), then `explore/THEOREM-J-USES.md` (Verdict item 1, §2, Corollary RZ and its scripts), `explore/SN-ATTEMPT.md` §3.2 (Theorem J), `FINDINGS.md` F334–F335. Work and report in English. No subagents, no background or wait/poll commands, never a save dialog (command line only), no sign-ups. If Claude Science tools/skills are reachable here, use them for literature search (the user: "also use the science plugins to their fullest").
>
> The user's goal, verbatim: "find something worthy of mathematicians attention to post on linkedin, somthing that levent alpoge would conceivably do, not rhiemann level but close to news worthy".
>
> **Task:** referee Corollary RZ, the claimed extension of Delaygue's partial case of Ruzsa's conjecture (Bull. LMS 2026, arXiv 2502.13068) from two to three or more singular directions via Theorem J. (1) Read Delaygue's paper (arXiv HTML or the arXiv PDF by command line) and check every step where Dubinin's bound enters and every hypothesis Corollary RZ relies on, including that Theorem J applies in that setting (real exponents, chart, normalisation). (2) Recompute the thresholds (0.427 for three directions; R_4 … R_20) with your own independent Node script. (3) Prior art: Delaygue's other papers, works citing 2502.13068 (OpenAlex/Semantic Scholar/Google Scholar pages), any unequal-length star bound in the literature. Try to break the claim.
>
> **Check loop (repeat until every row passes), table in `explore/REFEREE-RUZSA.md`:** one row per step of Corollary RZ and per number: checked how, agrees or not, gaps. Pass = each step has a definite verdict; each number reproduced independently to the stated digits; each prior-art source has an outcome. Verdict: correct / gap / wrong, novelty, and an honest rating on `FINDINGS.md`'s scale; append one row. Final report: at most 30 words with the verdict.

> Note (~20:50): the scout found the Claude Science tools reachable from Claude Code are biomedical only (PubMed, bioRxiv, trials, ChEMBL); deep-research needs subagents, which are banned. See `explore/THEOREM-J-USES.md` §5. Agents should spend at most a minute confirming this, then use ordinary web search.

## Proof - Dubinin Exercise n=2 (DONE, not proved, 2026-12-08 23:00 Vilnius, see explore/DUBININ-EXERCISE.md; STARTED 2026-12-08 21:13 Vilnius by session "Proof - Dubinin Exercise"; was READY; Opus; a Fable version needs the user's yes)
Start as a fresh session, model `claude-opus-5-5`, same folder, title "Proof - Dubinin Exercise". Brief to paste:

> Project `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. First read `AGENT-ONBOARDING.md` (all), then `explore/DUBININ-SOURCES-2.md` (Verdict item 1: Exercise 4.4(7) of Dubinin's 2014 book), `explore/DIMITROV-CONSTANT.md` §2 (Conjecture A), `explore/TWO-LENGTH-PROOF.md` (special cases, the obstruction theorem, the reduction to (S_n)), `explore/SN-ATTEMPT.md` §1–§2 and §4 (the circle inequality, why Theorem J is not sharp), `explore/DIMITROV-CONSTANT-CHECK.md` (exact Schwarz–Christoffel capacity solver). Work and report in English. No subagents, no background or wait/poll commands, never a save dialog.
>
> The user's goal, verbatim: "find something worthy of mathematicians attention to post on linkedin, somthing that levent alpoge would conceivably do, not rhiemann level but close to news worthy". The stance: "we're not trying to prove anything … goals should keep updating"; a clean negative or partial result is a result.
>
> **Task:** attack Dubinin's open Exercise 4.4(7): four spikes, two of length a and two of length b, in arbitrary directions; is the capacity maximised by the alternating cross, i.e. cap K ≤ ((a² + b²)/4)^{1/2}? (This is Conjecture A with n = 2.) Do first the R = ∞ (capacity) version; then say whether your argument also gives the book's condenser version for every finite R. It is a 3-parameter family (angles, up to rotation) plus the ratio b/a, so exact Schwarz–Christoffel parametrisation, symmetry reductions, polarization in non-symmetric lines, or a computer-assisted proof with rigorous interval bounds are all fair. If you get a full proof, write it so a specialist can check every line; if you get a counterexample, make it exact; if neither, write precisely what is proved and where it stops.
>
> **Check loop (repeat until every row passes), table in `explore/DUBININ-EXERCISE.md`:** one row per lemma/step: status (proved / computed with rigorous bounds / computed only / open), how checked (independent Node script beside the file, hand re-derivation), and what would break it. Pass = no step marked proved rests on an unchecked computation; every number reproduced by a second independent method; the statement checked on the equal-length case (Dubinin), b → 0, and the clustered aabb order. Append `FINDINGS.md` rows by its rules. If context nears 250k tokens, write a handoff in `explore/` and stop. Final report: at most 30 words.

---
## HANDOVER to "Orchestrator - Two" (from the math sub-orchestrator, ~21:45 Vilnius)
All briefs above have been STARTED (by "Orchestrator - Godel"). None is waiting.

Results produced (checked against the files by me):
- `lean/FREEZE-DOUBLED.md`: four statements frozen in `lean/Challenge/DoubledSZ.lean`. The reciprocal-unit leg is NOT frozen yet (needs Theorem R wording; belongs to the Theorem J leg).
- `lean/HE-LEG.md` (20:54): He's Theorem 1.1, Lemma 2.1 and Cor 4.3 proved in Lean, no sorry. **Open check:** confirm the proofs are bound to the frozen `DoubledSZ.lean` statements and `lean/scripts/check_all.sh` + comparator pass (I sent that request to the He session; not verified by me).
- `explore/PRIOR-ART-HE.md`: He's Cor 4.3 and Thm 1.1 (mixed case) look new; one-sided cases reduce to Oppenheim 1930. Dubickas 1997 (paywalled) and MIA 23 (2020, open PDF) unread.
- `post/POST-DRAFT-4.md`: honest post after the preprints, Lean paragraph in two alternatives. Now needs: the Lean result from HE-LEG, and the Dubinin exercise finding.
- `paper/` + `paper/PREPRINTS-UPDATE-CHECK.md`: paper recentred on Theorem J, preprints credited. Needs: Ruzsa corollary as second application (with the principal-branch fix), Dubinin exercise, Lean status.
- `explore/THEOREM-J-USES.md`: one new use (extends Delaygue's 2026 Ruzsa case); others dead. Claude Science tools reachable from Claude Code are biomedical only (§5).
- `explore/REFEREE-RUZSA.md`: Corollary RZ correct given Theorem J; fix "singular direction" → principal branch; S0 I1.
- `explore/DUBININ-SOURCES-2.md`: Theorem J not in Dubinin; **his 2014 book poses Conjecture A n = 2 as open Exercise 4.4(7)** (biggest change to the picture tonight).

Running now: "Lean - Theorem J Leg" (`lean/THEOREM-J-LEG.md`, updated 21:29), "Proof - Dubinin Exercise" (Opus) and "Proof - Dubinin Exercise (Fable)" (→ `explore/DUBININ-EXERCISE.md`, not yet written).

Ready next (not briefed yet): post + paper refresh once HE-LEG is verified and the Dubinin proofs report; a rethink if the Dubinin exercise is solved.

Finished sessions I could not archive (auto mode refused): Paper - Preprints Update, Prior - He Inequality Novelty, Scout - Theorem J Uses, Referee - Ruzsa Corollary, Prior - Dubinin Sources. Archived: Post - Draft 4 Rewrite, Lean - Freeze Doubled Statements.
- Update after reading HE-LEG.md: the three frozen statements ARE proved with the exact frozen types, `lake build` passes, and the comparator passed on a scratch copy. **Small task left:** add the three names to `lean/comparator.json`, rerun `lean/scripts/freeze.sh`, log in `RUNLOG.md` (a session other than the prover should do it).
