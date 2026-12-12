# Investigation Plan — Gödel × Monodromy

> Status: **complete** (2026-12-08). No workstream started yet.

## 0. One-screen summary

| | |
|---|---|
| **Core question** | Is there a proof system S (sound for a circle-valued / monodromic semantics) that contains arithmetic (Q) and handles self-reference without contradiction — and if so, *which* Gödel hypothesis does S drop? |
| **Realistic outcome** | A clarifying (mostly negative) result, machine-checked: (1) static circle liar has no solution; (2) the monodromic version is *equivalent* to period-2 revision — a restatement theorem; (3) Lawvere applies/fails at a precisely named hypothesis; (4) any S that keeps classical logic + Q + r.e. is incomplete, so the only hypothesis S can drop is **classical logic** (or r.e./ω-consistency). Plus an assumption ledger. |
| **Possible new content** | Whether circle-valued truth over arithmetic avoids the **ω-inconsistency** that Łukasiewicz [0,1]-valued naive truth suffers (Restall 1992; Hájek–Paris–Shepherdson 2000). That is the one place a genuinely new theorem could live. |
| **Biggest risks** | ① Liar ≠ Gödel sentence: solving the liar (Tarski) says nothing about G (true-but-unprovable, not paradoxical). ② Changing *semantics* does not change *provability*; only changing the *logic* can. ③ "Monodromy" may be Z/2 relabelling of revision theory. ④ Lean "fails hypothesis H" could hold by construction (a type mismatch), not by mathematics. ⑤ Lean is not installed; Foundation pins Lean v4.36.0. |

## 1. Environment facts (checked 2026-12-08)
- **Lean 4 / elan / lake / Mathlib: not installed.** No `~/.elan`. Installing needs elan (internet download → user OK; see D1).
- **`FormalizedFormalLogic/Foundation`** exists, Apache-2.0, active (last push 2026-12-07), toolchain `leanprover/lean4:v4.36.0`, Mathlib `v4.36.0`.
  - Has: Gödel 1st (`Foundation/FirstOrder/Incompleteness/First.lean`, `theorem incomplete (T : ArithmeticTheory) [T.Δ₁] [𝗥₀ ⪯ T] [T.SoundOnHierarchy 𝚺 1]`), 2nd, Rosser, Löb, Tarski undefinability, Church, abstract provability (`ProvabilityAbstraction/`), provability logic GL, Kripke/3-valued-ish `FirstOrder/Kripke`, theories Q, R₀, PA⁻, IΣₙ.
  - Note: hypotheses are **R₀ ⊆ T, Δ₁ (r.e.) axioms, Σ₁-soundness** — over *classical* first-order logic only. A non-classical S is not an `ArithmeticTheory` at all.
  - Paper: Saitou & Noguchi, arXiv 2609.13780 (2026).
- **Mathlib Lawvere:** only the `Type` instance (`Mathlib/Logic/Function/Basic.lean`, comment "instance of Lawvere's fixed-point theorem … category of types", near `cantor_surjective`). **No general cartesian-closed-category version** → WS-D must build it.

## 2. Critical first pass (symmetric skepticism)

### 2.1 Weak points in the proposal
| # | Claim / artifact | Problem | Consequence for plan |
|---|---|---|---|
| W1 | `no_static_liar : v ≠ -v` on S¹ | Only says −1 (any non-identity rotation) has no fixed point; true for every v ≠ 0 in ℂ. Zero logical content. | Keep as a sanity lemma; never cite as a result. |
| W2 | `liarRevision n = (-1)^n` | Indexing truth by stage is trivially consistent — it's a 2-periodic sequence. Same data as Gupta–Belnap period-2 revision and Kauffman's *i*/*j*. | WS-C must prove the **restatement theorem** (monodromic liar ≅ ℤ/2-orbit) and say what, if anything, S¹ adds beyond ℤ/2. |
| W3 | Circle (S¹) as truth object | S¹ lacks the fixed-point property; [0,1] has it (Brouwer). Łukasiewicz liar gets value ½ statically. Choosing S¹ *removes* static solutions on purpose. | Ledger entry; compare S¹ vs [0,1] vs ℤ/2 explicitly. |
| W4 | Liar ⇔ Gödel sentence | G is not paradoxical: PA ⊢ G ↔ ¬Prov(⌜G⌝) has a consistent classical reading (G true, unprovable). The liar involves *truth* (Tarski), G involves *provability*. | Split targets: "naive truth predicate" (Tarski side) vs "incompleteness" (Gödel side). Don't let liar results count for Gödel. |
| W5 | "Semantics escapes incompleteness" | Incompleteness is about the *proof system*. If S is classical FOL, completeness theorem ⇒ any sound semantics gives same theorems ⇒ Gödel applies regardless. | Only a **different logic** (or non-r.e. axioms, or not interpreting Q) can escape. WS-H decides which. |
| W6 | Tarski: Th(ℂ) complete & decidable | Holds because ℕ is not definable in ℂ. Q is essentially undecidable: every consistent r.e. extension is incomplete. | Red herring for arithmetic; keep as a contrast only. |
| W7 | Non-classical escape | Intuitionistic HA is still incomplete. Łukasiewicz naive truth over PA is consistent but **ω-inconsistent**. Contraction-free logics (Grishin, Field, Zardini) are the known consistent-naive-truth routes. | The bar for "new" is high; literature must be mapped first (WS-A). |
| W8 | Lean deliverable 5 "S fails H" | Foundation's theorem only types for classical `ArithmeticTheory`. "S fails classical logic" would be true by type mismatch. | WS-E needs a non-trivial bridge (e.g. classical shadow theory of S, or proving S is not r.e. / not Σ₁-sound). |
| W9 | "Sound for some proof system" | Unspecified — any semantics is sound for the empty system. | Demand: S ⊇ Q-axioms, truth/provability predicate, closure under a stated rule set, non-trivial. |

### 2.2 Theorems that already constrain the answer
| Theorem | What it forces |
|---|---|
| Gödel I / Rosser | Consistent, r.e., classical, ⊇ Q ⇒ incomplete. S must drop one of these four. |
| Tarski undefinability | Classical + diagonal ⇒ no truth predicate. Naive truth needs non-classical logic. |
| Lawvere fixed point (CCC) | Point-surjective A → Y^A ⇒ every endo of Y has a fixed point. Rotation on S¹ is fixed-point-free ⇒ no such surjection; diagonalization *must* fail somewhere — find exactly where. |
| Essential undecidability of Q | No consistent r.e. completion of anything interpreting Q. |
| Restall 1992 / HPS 2000 | Continuous-valued naive truth over arithmetic ⇒ ω-inconsistency. Likely binding for S¹ too. |
| Curry's paradox | Any logic with modus ponens + contraction + naive truth is trivial. Rotation semantics must break contraction or detachment. |

### 2.3 What counts as new vs restatement
| ✅ Would be new | ❌ Only a restatement |
|---|---|
| S¹-valued arithmetic with naive truth that is non-trivial **and ω-consistent** (beats Łukasiewicz) | Liar = period-2 revision sequence |
| A covering-space/sheaf category where Lawvere's hypothesis provably fails, with the failure tied to monodromy (not just "no fixed point of −1") | Liar = Kauffman's imaginary value *i* |
| Proof that S¹/monodromy semantics is strictly more expressive than ℤ/2 revision (some sentence separated) | Kripke-style gaps/gluts in new notation |
| First machine-checked bridge from a non-classical arithmetic to Foundation's Gödel theorem | "S isn't classical, so Gödel doesn't apply" with no further content |

## 3. Workstreams

All paths are relative to `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. Every brief tells its agent to read `PROPOSAL.md` and `PLAN.md` §1–2 first, and to report in English.

### 3.0 Overview
| WS | Name | Kind | Deliverable | Depends on | Effort |
|---|---|---|---|---|---|
| A | Literature map | reading | `lit/LITMAP.md`, `lit/refs.bib` | — | 1 session (~3–5 h) |
| B | Lean env + starter | Lean | `lean/` Lake project, `lean/GodelMonodromy/Starter.lean` | D1 (install OK) | 1 session (~2–4 h, mostly download/build) |
| H | Core math on paper | math | `math/CORE.md` | A (soft) | 1–2 sessions |
| C | Circle/covering semantics | Lean | `lean/GodelMonodromy/Semantics.lean` | B, H §1 | 2 sessions |
| D | Lawvere | Lean + math | `lean/GodelMonodromy/Lawvere.lean`, `math/LAWVERE.md` | B | 1–2 sessions |
| E | Gödel interface | Lean | `lean/GodelMonodromy/GodelInterface.lean`, `math/BRIDGE.md` | B, C, H gate G1 | 2–3 sessions |
| F | Assumption ledger | writing | `ledger/LEDGER.md` | rolling; final after C–E | ½ session + updates |
| G | Adversarial review | review | `review/REVIEW-<n>.md` | any finished WS | ½ session per round |

H (core math) is added to the suggested list: it is where the real content lives, and C/E should not start formalizing before H names the logic S.

---

### WS-A — Literature map
- **Goal:** Place the proposal against prior work; find out whether circle-valued / monodromic truth is already done.
- **Inputs:** `PROPOSAL.md`, `PLAN.md` §2.
- **Deliverable:** `lit/LITMAP.md` (one table row per work: claim, formal setting, relation to proposal, "does it already answer Q1–Q4?"), `lit/refs.bib`.
- **Done when:** every name in proposal §2.4 + list below has a row; a verdict per question Q1–Q4: *answered / partly / open*; top 5 "must read" flagged.
- **Must cover:** Gupta–Belnap, Herzberger, Kripke 1975, Spencer-Brown, Kauffman (imaginary values, Varela), Priest LP/inconsistent arithmetic, Meyer R#, Lawvere 1969, Yanofsky 2003, Łukasiewicz naive truth (Restall 1992; Hájek–Paris–Shepherdson 2000), Field 2008, Zardini, Grishin, Petersen, Cantini, Leitgeb, Visser (semantics and the liar), Saitou–Noguchi 2026 (Foundation), any "complex-valued / quantum / phase logic" self-reference work.
- **Effort:** ~3–5 h.
- **Brief:**
  > Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md` and `PLAN.md` §1–2. Build a literature map in `lit/LITMAP.md` (table: work · formal setting · key result · relation to proposal · answers which of Q1–Q4) and `lit/refs.bib`. Cover the list in PLAN.md WS-A. Priority: (1) is circle-valued or monodromy-indexed truth already in the literature? (2) do Łukasiewicz/continuous-valued naive-truth results (ω-inconsistency) transfer to S¹? (3) what do contraction-free naive-truth theories already achieve? Cite sources with links; mark anything you could not verify. Do not do new math. Save the file early and often. Report in English (≤30 words plus the requested items): path, 5-line verdict, top 5 must-reads.

### WS-B — Lean environment + starter sketch
- **Goal:** A building Lake project that can import Mathlib *and* Foundation; starter sketch compiles.
- **Inputs:** proposal §4 starter, `PLAN.md` §1 (toolchain v4.36.0).
- **Deliverable:** `lean/lakefile.toml`, `lean/lean-toolchain` (= Foundation's), `lean/GodelMonodromy/Starter.lean`, `lean/README.md` (build steps), `lean/scripts/check_axioms.lean`.
- **Done when:** `lake build` green; `#print axioms` for each starter theorem ⊆ {propext, Classical.choice, Quot.sound}; a smoke file `import Foundation` builds; the starter's `no_static_liar` also stated with Mathlib `Circle`.
- **Depends on:** D1 (installing elan + downloading Mathlib/Foundation caches, several GB).
- **Effort:** ~2–4 h (mostly cache download/build).
- **Brief:**
  > Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md` (§4 starter) and `PLAN.md` §1. Lean is not installed. With the user's approved install method, install elan, then create a Lake project in `godel-monodromy\lean\` pinned to Foundation's toolchain (`leanprover/lean4:v4.36.0`) that depends on `FormalizedFormalLogic/Foundation` (which brings Mathlib). Use `lake exe cache get`. Put the starter in `GodelMonodromy/Starter.lean`, fix it until it compiles, add a `Circle`-typed version of `no_static_liar`, and add a script that runs `#print axioms` on every theorem. Write `lean/README.md` with exact build commands. Done = `lake build` green, no `sorry`, axioms only propext/Classical.choice/Quot.sound, `import Foundation` smoke test builds. Do not prove anything beyond the starter. Report in English (≤30 words plus the requested items): what you installed, disk used, build time, any fixes to the starter.

### WS-H — Core math on paper (the real question)
- **Goal:** Name the logic S precisely and decide, on paper, what it can and cannot do.
- **Inputs:** `PLAN.md` §2, `lit/LITMAP.md` when available.
- **Deliverable:** `math/CORE.md` with: §1 definition of S (language ⊇ Q + truth predicate T and/or Prov; connectives; S¹ semantics; consequence relation); §2 non-triviality proof sketch; §3 which structural rule breaks (contraction? detachment? excluded middle?) and Curry check; §4 ω-consistency analysis vs Łukasiewicz; §5 does S¹ say more than ℤ/2 (separating sentence or isomorphism); §6 which Gödel hypothesis fails, with the argument.
- **Done when:** each § has a theorem/conjecture with proof or explicit gap; a G1 verdict line at top: *S exists & non-trivial & ⊇Q* yes/no/unknown.
- **Effort:** 1–2 sessions.
- **Brief:**
  > Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md`, `PLAN.md` §1–2 (especially W4, W5, W7, W9 and table 2.2), and `lit/LITMAP.md` if present. On paper (Markdown + LaTeX), write `math/CORE.md`: define a concrete proof system S over the language of arithmetic plus a truth predicate, whose intended semantics is circle-valued with negation as rotation and self-reference as monodromy. Then decide: is S non-trivial? does Curry's paradox trivialize it, and which structural rule blocks it? is it ω-consistent (compare Restall 1992, Hájek–Paris–Shepherdson 2000)? is S¹ semantics strictly richer than ℤ/2 revision? which of Gödel's hypotheses (consistency, r.e., ⊇Q, classical logic) fails? Separate the liar (truth) from the Gödel sentence (provability) throughout. Put a one-line verdict for gate G1 at the top. Mark every gap honestly. No Lean. Report in English (≤30 words plus the requested items): verdict + 5 lines.

### WS-C — Circle / covering-space semantics in Lean
- **Goal:** Formalize the semantics of S and the static vs monodromic liar.
- **Inputs:** `lean/` from B, `math/CORE.md` §1, §5.
- **Deliverable:** `lean/GodelMonodromy/Semantics.lean` with: truth values in `Circle`; negation as rotation; truth assignments as sections of a covering (e.g. ℤ/2-torsor or `AddCircle` cover) with monodromy action; `no_static_liar` (any fixed-point-free rotation); `monodromic_liar_solvable`; **`monodromic_liar_iff_revision`** (restatement theorem: monodromic solution ≅ period-2 revision sequence); a theorem on S¹ vs ℤ/2 per CORE §5.
- **Done when:** builds, no `sorry`/new `axiom`, axioms check passes, each theorem has a docstring stating its informal meaning + spec-gap note.
- **Effort:** 2 sessions.
- **Brief:**
  > Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md`, `PLAN.md` §2 and WS-C, `math/CORE.md` §1 and §5, and `lean/README.md`. In `lean/GodelMonodromy/Semantics.lean` formalize: circle-valued truth (Mathlib `Circle`), negation as rotation, truth assignments as sections over a covering with a monodromy action; prove (1) no static solution of the liar for any fixed-point-free rotation, (2) the monodromic liar is solvable, (3) the monodromic solution is equivalent to a period-2 revision sequence (restatement theorem — this is required, it is the honest baseline), (4) whatever CORE §5 claims about S¹ vs ℤ/2. Each theorem gets a docstring: informal meaning + what the formal statement does NOT capture. Done = `lake build` green, no `sorry`, no new axioms, `#print axioms` clean. Report in English (≤30 words plus the requested items): theorem list, which were hard, any spec gaps found.

### WS-D — Lawvere fixed-point theorem
- **Goal:** General Lawvere in Lean and a precise verdict on whether it applies to the new truth object.
- **Inputs:** `lean/` from B; Mathlib `Function`-level version in `Mathlib/Logic/Function/Basic.lean`; Mathlib `CategoryTheory.Closed`.
- **Deliverable:** `lean/GodelMonodromy/Lawvere.lean` (CCC version: weakly point-surjective `A → Y^A` ⇒ every endo of Y has a fixed point; instances: `Type`, a category of covering spaces / ℤ/2-sets or presheaves); `math/LAWVERE.md` stating which hypothesis fails for Y = S¹ (or the monodromic object) and why that does/does not touch arithmetic diagonalization.
- **Done when:** builds clean; LAWVERE.md answers proposal Q2 in ≤ 1 page with the failing hypothesis named; notes that the arithmetic diagonal lemma is syntactic and checks whether Lawvere's form of it even passes through a truth-value object.
- **Effort:** 1–2 sessions.
- **Brief:**
  > Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md` (Q2), `PLAN.md` §2 (table 2.2) and WS-D, `lean/README.md`. Mathlib only has the `Type` instance of Lawvere's theorem (`Mathlib/Logic/Function/Basic.lean`). In `lean/GodelMonodromy/Lawvere.lean` prove the general version for a cartesian closed category (point-surjective / weakly point-surjective `A ⟶ Y^A` ⇒ every endomorphism of Y has a fixed point), recover the `Type` case, and apply it to the circle-valued / covering-space truth object from `Semantics.lean` if present (else define a minimal ℤ/2-set version). Then write `math/LAWVERE.md`: does Lawvere apply? which hypothesis fails? does the failure say anything about Gödel's (syntactic) diagonal lemma, or only about semantic truth? No `sorry`, no new axioms. Report in English (≤30 words plus the requested items): verdict in 3 lines + theorem list.

### WS-E — Gödel interface via Foundation
- **Goal:** A machine-checked, *non-trivial* statement of which Gödel hypothesis S gives up.
- **Inputs:** `lean/` from B; `Semantics.lean`; `math/CORE.md` §6; Foundation `Foundation/FirstOrder/Incompleteness/First.lean` (`incomplete` needs `[T.Δ₁] [𝗥₀ ⪯ T] [T.SoundOnHierarchy 𝚺 1]`).
- **Deliverable:** `math/BRIDGE.md` (design: how S is related to a classical `ArithmeticTheory` — e.g. its classical shadow / set of designated theorems — so the hypothesis failure is mathematical, not a type mismatch); `lean/GodelMonodromy/GodelInterface.lean` proving e.g. "the shadow theory of S is not Δ₁" or "not Σ₁-sound" or "S is incomplete anyway", whichever CORE §6 claims.
- **Done when:** builds clean; BRIDGE.md has a "triviality check" paragraph explaining why the result is not true by construction; G3 verdict recorded.
- **Effort:** 2–3 sessions (Foundation API learning curve).
- **Brief:**
  > Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md`, `PLAN.md` §1, §2 (W5, W8) and WS-E, `math/CORE.md` §6, `lean/README.md`, and `lean/GodelMonodromy/Semantics.lean`. Foundation's `incomplete` theorem only applies to classical `ArithmeticTheory`s, so "S is not classical" would be true by type mismatch — avoid that. First write `math/BRIDGE.md`: define a classical theory derived from S (e.g. the set of sentences S designates) and state which hypothesis of `incomplete` / Rosser it fails (Δ₁, R₀ ⪯ T, Σ₁-soundness, consistency), or show it is incomplete after all. Then prove that in `lean/GodelMonodromy/GodelInterface.lean`, importing Foundation. Include a "triviality check" paragraph. No `sorry`, no new axioms. Report in English (≤30 words plus the requested items): which hypothesis fails, and whether the result is substantive or definitional.

### WS-F — Assumption ledger
- **Goal:** Proposal §3.5: every axiom, definitional choice, metatheory and trusted component, with "what changes if dropped".
- **Inputs:** all other deliverables (rolling).
- **Deliverable:** `ledger/LEDGER.md` — table: id · assumption · kind (axiom / definition / metatheory / trusted code) · where used (file:line) · if weakened/rejected → effect · status.
- **Done when:** seeded with W1–W9 + Lean kernel/Mathlib/Foundation trust + Classical.choice; every Lean theorem from C–E mapped to its rows; each row has an effect column filled.
- **Effort:** ½ session to seed, ~30 min per update.
- **Brief:**
  > Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md` §3, `PLAN.md` §2, and every existing file under `math/`, `lean/GodelMonodromy/`, `lit/`. Create or update `ledger/LEDGER.md`: one row per assumption (axioms, definitional choices like "truth values = S¹" or "negation = rotation by π", metatheory like ZFC+inaccessibles for Lean, trusted components like the Lean kernel, Mathlib, Foundation, toolchain v4.36.0), with where it is used (file:line), kind, and what changes if it is weakened or rejected. Include S¹ vs [0,1] vs ℤ/2 as an explicit row. Report in English (≤30 words plus the requested items): number of rows, the 3 most load-bearing assumptions.

### WS-G — Adversarial review (runs after each milestone)
- **Goal:** Symmetric skepticism: attack whatever was just finished.
- **Inputs:** one target deliverable + `PLAN.md` §2.
- **Deliverable:** `review/REVIEW-<n>-<target>.md`: spec gaps, trivialities, restatement risk, hidden hypotheses, counterexamples; each finding rated *fatal / serious / minor* with a suggested fix.
- **Done when:** every theorem in the target has a verdict (substantive / restatement / trivial / mis-specified).
- **Effort:** ½ session per round.
- **Brief:**
  > You are an adversarial reviewer. Read `C:\Users\fresh prince\Desktop\coding\godel-monodromy\PROPOSAL.md` §3, `PLAN.md` §2, and the target: <TARGET FILE(S)>. Do not trust the author. For each theorem/claim decide: substantive, restatement of known work (name it), trivial, or mis-specified (formal statement ≠ informal claim). Hunt for hidden hypotheses and for results that hold by type mismatch or by construction. Try to break Lean statements by finding degenerate models (e.g. empty types, trivial covers). For Lean targets, also fill the five-question card from PLAN §4 (assumptions, words, question, run, checker), and check that the proving session did not write or edit `lean/Challenge/` (from video). Write `review/REVIEW-<n>-<target>.md` with findings rated fatal/serious/minor and a fix each. Do not edit the target. Report in English (≤30 words plus the requested items): counts by severity + the worst finding.

## 4. Phases, parallelism, go/no-go gates

| Phase | Run in parallel | Gate at end | Go | No-go → action |
|---|---|---|---|---|
| **P0 Setup & reading** | A · B · H(draft) · F(seed) | **G0** | Starter compiles; LITMAP shows idea is not already fully done | Lean install blocked → continue on paper only (A, H, D-math). Idea fully in literature → reframe as formalization project (D2). |
| **P1 Core math** | H(final) · D · G(review of A+H) | **G1** | CORE.md: S exists, non-trivial, ⊇ Q, not just ℤ/2 relabelling | S must be classical → Gödel applies trivially → **stop, write negative result**. S ≅ revision theory → write "restatement + formalization" paper; skip E's ambitions. S trivial (Curry) → stop, negative result. |
| **P2 Formalize** | C · D(finish) · F(update) · G(review of H) | **G2** | Semantics.lean + Lawvere.lean green, axioms clean | Spec-gap fatal in review → back to H once, then stop. |
| **P3 Gödel bridge** | E · G(review of C+D) | **G3** | BRIDGE.md failure is substantive (non-classical logic / not ω-consistent / not Δ₁ shown mathematically) | Only a type mismatch → report it honestly as the result; no further Lean work. |
| **P4 Write-up** | F(final) · G(final review of all) | — | `WRITEUP.md`: outcome, Lean theorem list, ledger, review verdicts | — |

```
P0: A ─┐  B ─┐  H-draft ─┐  F-seed
       └──────┴── G0 ─────┘
P1: H-final ── D-math ── G(A,H) ── G1
P2: C ── D-lean ── F ── G(H) ── G2
P3: E ── G(C,D) ── G3
P4: F-final ── G-final ── WRITEUP.md
```

- Max parallel sessions: 4 (P0). Total ≈ 12–16 agent-sessions.
- Hard rule for every Lean WS: no `sorry`, no new `axiom`, `#print axioms` ⊆ {propext, Classical.choice, Quot.sound}.
- **Verification standard (from video)**, source `insights/VIDEO-vthcxnTMSe4.md`. `lake build` + `#print axioms` is only the standard check: on Lean 4.36.0 it passed a wrong-statement fake and a notation fake. Every headline theorem (no-static-liar, restatement theorem, Lawvere instance, Thm 6.1, shadow bridge) must also pass five questions, each PASS / FAIL / NOT CHECKED:
  1. *Assumptions:* the hard rule above, plus no `native_decide`, `implemented_by`, `unsafe` or `debug.skipKernelTC`. (from video)
  2. *Words:* no custom notation, `macro_rules` or `local instance` overrides in statement files; each defined term has a plain-words docstring read-back. (from video)
  3. *Question:* the statement lives in `lean/Challenge/<Name>.lean`, written from `math/CORE.md` by the orchestrator or the WS-G reviewer, never by the proving session, and frozen before proving starts. Check it with `lake comparator` + `comparator.json`. Do a silly-case hunt first: empty types, trivial covers, the identity rotation, inconsistent hypotheses. (from video)
  4. *Run:* `lean/RUNLOG.md` records the date, machine, toolchain, manifest hash and command, run from a clean clone. (from video)
  5. *Checker:* recheck with a second kernel (Lean's verified kernel or an external checker). The ledger notes whether the pinned toolchain has the fix for kernel bug lean4#14576. (from video)
  - G2 and G3 count as "go" only with questions 1–3 at PASS and 4–5 at PASS or explicitly NOT CHECKED. `WRITEUP.md` (P4) carries one five-question card per headline theorem. (from video)
- Each gate: orchestrator reads the verdict lines only (top of CORE.md / LAWVERE.md / BRIDGE.md / REVIEW files) and decides.

## 5. Open decisions for the user

> **Decided 2026-12-08:** D1 a (install Lean in user profile) · D2 a (continue as formalization) · D3 a (truth and provability, kept separate) · D4 a (substructural first) · D5–D7 recommended defaults (a). Phase P0 started.
>
> **Decided 2026-12-08 (after RETHINK-1):** provability ("beat Gödel") track is CLOSED as answered: no escape (CORE Thm 6.1). Start the write-up now. O-4 gets ONE attempt, on Fable; if it fails, stop. The progress board stays live (updated on every change).

| # | Question | Options |
|---|---|---|
| D1 | Install Lean (elan + Mathlib + Foundation caches, ~5–10 GB download) on this PC? | **a) Yes, user profile (recommended)** · b) Inside Docker · c) No — paper-only plan |
| D2 | If the idea turns out to be a restatement of revision theory / Kauffman, continue? | **a) Yes, as a formalization project (recommended)** · b) Stop and write a short note · c) Pivot to Łukasiewicz-style ω-consistency question |
| D3 | Target for "escape": truth (liar / Tarski) or provability (Gödel sentence)? | **a) Both, kept separate (recommended)** · b) Truth only · c) Provability only |
| D4 | Which logic should WS-H try first for S? | **a) Contraction-free / substructural (recommended)** · b) Continuous-valued (S¹ analogue of Łukasiewicz) · c) Paraconsistent (LP-style) |
| D5 | Truth-value object | **a) Compare S¹, [0,1], ℤ/2 side by side (recommended)** · b) S¹ only, as proposed |
| D6 | How hard should WS-G review be? | **a) After every phase (recommended)** · b) Only at the end |
| D7 | Final output format | **a) Markdown write-up + Lean repo (recommended)** · b) arXiv-style LaTeX paper · c) Both |

---
_Plan complete. Files: `PLAN.md`, `PROPOSAL.md` (verbatim). No work packages started._
