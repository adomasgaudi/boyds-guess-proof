# RETHINK-1 — first reorganisation review

> 2026-12-08 · inputs: `PROPOSAL.md`, `HANDOFF.md`, `STRATEGY.md`, `PLAN.md`, tops of `math/CORE.md` and `lit/LITMAP.md`, CORE §5–§6.
> Stance: nothing is right just because it exists. Nothing outside `rethink/` was changed.

## One-screen summary

**Verdict.** The skepticism (W1–W9, the truth/provability split, Thm 6.1) is right, and P0 was good work. Three things are wrong:
1. **The plan lost the proposal's picture.** "Sections of a branched cover, the liar as √z-type monodromy" was collapsed into "a sequence indexed by ℤ" (CORE §1.3). Then G-1.1 was parked as "ask the user". There is a concrete geometric reading that the project has not tried (P1 below).
2. **The provability question is already answered, but most of the planned Lean effort still targets it.** Thm 6.1 plus the plan's own G1 no-go rule ("S ≅ revision → restatement + formalization; skip E's ambitions") should be applied now, not after P3.
3. **Process outweighs the math.** Seven parallel sessions, four status documents (two already stale) and a five-question Lean protocol built from a video summary, all for a handful of short theorems.

| # | Proposal (ranked by expected value) | Cost | Who decides |
|---|---|---|---|
| **P1** | **Restore the geometric reading:** treat the solutions of affine sentence systems over 𝕋 as a *covering over parameter space*. The reflection liar with a parameter is literally √z, with real ℤ/2 monodromy. | ½–1 paper session | Safe to do (new file `math/COVER.md`); tell the user, since it answers G-1.1 |
| **P2** | **Apply G1 now and write first:** declare the P-track closed (Thm 6.1), start a `WRITEUP.md` skeleton, and time-box O-4 to one session with a kill test (Bacon). | ½ session + 1 for O-4 | **User** (it replaces the open "decide next") |
| **P3** | **Proportional verification:** full five-question cards only for claim-carrying theorems; first check that `lake comparator` exists; add cheap computational checks of the paper math. | small; saves sessions | Safe |
| P4 | Provability-side insight: GL's unique fixed points (de Jongh–Sambin) explain *why* there is no monodromy for G; Löb as a Lawvere instance. | ½ page | Safe |
| P5 | Fill missing neighbours: half-negation (rotation by ¼, from the proposal), Yablo, Deutsch's CTC fixed points. | ½ session | Safe |
| P6 | Cut process overhead: one status source, board updates at gates only, fewer concurrent sessions. | negative (saves) | Board cadence: **user** · rest safe |
| P7 | Re-pick Lean targets: Thm 2.1, Prop 2.4/P1 cover theorem, Prop 5.3 before the Foundation bridge. | reorder only | Safe |
| P8 | One external human read of a 2-page summary (a revision-theory or contextuality researcher). | user's time; outward-facing | **User** |

**Top 3:** P1 (the geometric reading the project dropped), P2 (close the P-track, write first, time-box O-4), P3 (proportional verification with computational checks).

---

## 1. Ideas: is the project asking the right question?

### 1.1 What is already right (briefly)
- Splitting truth (liar/Tarski) from provability (G) is correct and is the most important move made so far.
- Thm 6.1 (any r.e., Π₁-sound S, in any logic, misses a true Π₁ sentence) settles the title question "is incompleteness an artifact of bivalent static semantics?": **no**. It is a Kleene/Post textbook fact, which is exactly why it is trustworthy.
- Comparing S¹, ℤ/2 and [0,1] side by side is the right frame.

### 1.2 The question has quietly shifted, and that is fine, but say it
The live question is no longer "does S¹ escape Gödel". It is: **what does the topology of the truth-value object add to the theory of self-reference?** CORE §5 already found three answers: reflection fixed points (restatement), toral revision dynamics (possibly new as *group-valued* revision), and rotation as monodromy (restatement plus a gauge phase). `STRATEGY.md`'s goal line half-says this. The write-up should lead with it, not with Gödel.

### 1.3 What the plan lost from the proposal
| Proposal cared about | What happened | Loss |
|---|---|---|
| Sentences as **sections of a branched cover**, like log z or √z on a Riemann surface | CORE §1.3 defines "monodromic" as a ℤ-indexed sequence, i.e. revision theory by definition, and parks the geometric reading as G-1.1 | **High.** This is the proposal's central image, and the restatement verdict was partly built into the definition. |
| "Half-negation by i" | Not treated anywhere (CORE and LITMAP have no rotation-by-¼ liar; LITMAP C4 only notes Kauffman's claim) | Medium. It is cheap to settle. |
| §3.2 hunt for "unknown unknowns", concepts that bivalence excludes | Turned into Lean tooling (comparator, second kernel). Conceptual blind-spot hunting has no owner | Medium |
| Lawvere in **sheaves or covering spaces** (Q2) | P1-b is paper-only and centred on S¹ as a plain object | Low to medium. P1 below gives it a concrete category. |

### 1.4 New framing: the solution space as a covering (expands P1)
CORE Prop 2.4 already has the algebra: an affine sentence system over 𝕋 is x = Kx + c (K an integer matrix, c a constant vector), solvable iff y(I−K)=0 implies y·c=0. Read it **geometrically, with c as the base point**:
- The map x ↦ (I−K)x on 𝕋ⁿ is a **covering map of degree |det(I−K)|** whenever det(I−K) ≠ 0. The static solutions for constant c form its fibre over c.
- **Reflection liar** x = ½ − x, generalised to x = c − x: solutions x = c/2 and c/2 + ½. As c goes once round the circle, **the two solutions swap.** That is exactly the √z monodromy the proposal asked for, with ℤ/2 as the monodromy group. It is not a revision index.
- Systems with det(I−K) = 0 (the truth-teller x = x; the rotation liar x = x + ½) are the **degenerate locus**. There, the fibre is either empty (paradox) or a whole subtorus (underdetermination). "Paradox" becomes "the base point lies off the image of a degenerate isogeny". That is a branch or degeneracy phenomenon, which is the honest home for the proposal's "branch point".
- The monodromy group of a general system is the deck group of the covering, ℤⁿ/(I−K)ℤⁿ, which is exactly the cokernel that also governs Abramsky et al.'s (H1) cohomology. This ties G-1.1, Prop 2.4 and the H1 restatement into one picture.

Honest prior: the mathematics is elementary (isogenies of tori), and its content is probably a *dictionary*, not a deep theorem. But it is the dictionary the proposal asked for. It gives WS-D a concrete category (coverings of 𝕋ⁿ), it answers G-1.1 instead of parking it, and it is a clean Lean target.

### 1.5 Neighbouring questions not yet considered
| Neighbour | Why it matters | Cost |
|---|---|---|
| **Provability logic GL: de Jongh–Sambin unique fixed points** | Fixed points of ¬□p in GL are unique and explicit. So *provability* self-reference has no multivaluedness, hence nothing for monodromy to act on. That is a structural explanation of Thm 6.1's message, in the proposal's own language. Löb's theorem is also a Lawvere-style fixed-point theorem. | ½ page in `math/` + 2 LITMAP rows |
| **Yablo's paradox** (no self-reference, no cycle) | If paradox can arise without a loop, then "liar = monodromy around a loop" cannot be the whole story. It is also tied to ω-inconsistency, so it is relevant to O-4. | 1 LITMAP row + ½ page |
| **Deutsch's closed-timelike-curve fixed points** (1991; Aaronson–Watrous on their power) | The "grandfather paradox" gets a consistent mixed-state value (½) by convexity: the Brouwer/[0,1] side of D5, from physics. A clean contrast for "S¹ removes fixed points on purpose" (W3). | 1–2 LITMAP rows |
| **Half-negation** h with h∘h = ρ (rotation by ¼) | The proposal named it. The half-liar x = x + ¼ has period-4 revision and no static value. Does it separate S¹ from ℤ/4 (Post)? Probably not. Settle it in two lines. | minutes |
| Abramsky contextuality (H1) | Already flagged as must-read. With §1.4 it becomes the main frame, not a side remark. | already planned |

## 2. Strategy: are the bets and their order right?

### 2.1 The "decide next" question is a false binary
`STRATEGY.md` asks: put P1 into O-4, or close the truth track now? Both options miss something.
- **O-4 has low expected value.** Field (F5) already has ω-consistent naive truth over ℕ, so a positive O-4 is "new for S¹" only. Bacon's ω-inconsistency derivation is proof-theoretic: if the quantifier rules needed for arithmetic hold, the result follows whatever the value space is. So Conj 4.3 is likely true and the answer likely negative. Worth **one** time-boxed session with a kill test, not a phase.
- **Closing the truth track now** would discard §1.4 and Prop 5.3 (toral dynamics), which are the two things that are actually S¹-specific.
- **Recommended:** (a) the P-track is closed: record that now; (b) run P1 (§1.4) and one O-4 session in parallel; (c) the truth track ends with a write-up whose novelty claim is at most "group-valued revision theory and the covering dictionary", checked against Mar–Grim and Abramsky.

### 2.2 Apply the plan's own gate now
PLAN §4 already says: at G1, if "S ≅ revision theory → write restatement + formalization paper; skip E's ambitions". CORE's draft verdict is exactly that. Yet `HANDOFF.md` still schedules E (the Foundation bridge) in full, and a session is building Foundation from source. **Drop E's ambitions as the plan prescribes.** Keep E only as "Thm 6.1 + Foundation's `incomplete` on the T-free shadow", and only after the truth-track Lean is done. Its predicted result ("S is incomplete anyway") is a textbook fact, so it is the lowest-value Lean target, not the climax.

### 2.3 Write first
The realistic product is a clarifying, mostly negative paper. Start `WRITEUP.md` now as a skeleton: claims, theorem list and a slot per novelty claim. The gaps in the skeleton then choose the next sessions, instead of the workstream table choosing them. Cost: ½ session. It also gives the user one short thing to read.

### 2.4 Re-pick the Lean targets (P7)
Current headline theorems: no-static-liar (W1 already calls it zero content), restatement Thm 5.1 (a one-line recursion), Lawvere instance, Thm 6.1, shadow bridge. Lean adds the most certainty where the paper argument is *least* obvious:
1. **Thm 2.1** (the intended static S¹ system proves ⊥): a real derivation, central to the negative verdict.
2. **The covering theorem** of §1.4 / Prop 2.4 (solvability iff the cokernel condition; monodromy = deck group).
3. **Prop 5.3** (doubling map: periodic orbits of every period): the one dynamic separation.
4. Then Lawvere, then Thm 6.1 / bridge.

### 2.5 Drop or demote
- **Demote** `no_static_liar` and Thm 5.1 to sanity lemmas: build them, but give them no five-question cards.
- **Demote** the Foundation source build. It is only needed for the last, lowest-value target.
- **Keep:** the ledger (cheap, and the proposal asked for it), adversarial review, the S¹/[0,1]/ℤ/2 comparison.

## 3. Workflow: is the split, check and tracking working?

### 3.1 What works
- Folder ownership per session prevents edit collisions. Keep it.
- Short reports plus verdict lines at the top of files make gates cheap. Keep them.
- Adversarial review as a standing step is right.

### 3.2 What does not
| Problem | Evidence | Change | Cost |
|---|---|---|---|
| **Four status sources drift.** HANDOFF, STRATEGY's table, PLAN status and the board all hold "where we are". | STRATEGY still says "Lean blocked"; PLAN says "no workstream started". | One status block, at the top of `HANDOFF.md`. STRATEGY keeps strategy only (delete its table). PLAN stays frozen as a plan. The board reads from HANDOFF. | minutes; safe |
| **Board upkeep is a standing session.** 8 frames, plus a session that is working now. The user reads little. | `board/NOTES.md` | Update the board at gates only, or cut it to 3 frames (Status · Needs you · Findings). | saves a session; **user decides**, since they asked for the board |
| **The verification protocol is built on an unverified source.** The five questions came from a video *summary*, not the transcript. Whether `lake comparator` exists in v4.36.0 and whether the #14576 fix is in are unknown. | `insights/VIDEO-…md` gaps | Check those two facts first (minutes). Apply the full card only to claim-carrying theorems (§2.4 items 1–3 and the bridge). | saves effort; safe |
| **"Author ≠ prover" is weak independence.** Both are the same model family, reading the same CORE. | PLAN §4 Q3 | Add a cheaper, *different* check: small scripts that brute-force the paper claims over finite ℤ/m approximations (Thm 2.1, Prop 2.4, Prop 5.2, the half-liar, the §1.4 monodromy swap) and iterate Prop 5.3's orbits numerically. A different failure mode is worth more than a second identical reader. | ½ session; safe |
| **Too much parallelism for one math file.** Seven linked sessions; the math core is one CORE.md being finalised while it is reviewed, cited and Lawvere'd at once. Reviews of a moving target go stale. | Linked sessions list | Freeze CORE at a tag before review. Run at most 3 content sessions at a time; process sessions (board, handoff) only at gates. | saves tokens; safe |
| **Nobody owns "unknown unknowns"** (proposal §3.2). | §1.3 above | Make this rethink file recurring, and give each REVIEW one section titled "what concept is this framework unable to express?". | small; safe |
| **No outside human.** All judgement is internal. | — | One 2-page summary sent to a revision-theory or contextuality researcher (P8). | user's time; outward-facing, so **user decides** |

## 4. Proposals in detail (ranked by expected value)

### P1 — Covering reading of self-reference (§1.4)
- **What:** write `math/COVER.md`: affine sentence systems over 𝕋ⁿ; (I−K) as an isogeny; solutions as its fibre; monodromy as c loops, with the reflection liar = √z; the degenerate locus det(I−K)=0 as "paradox or underdetermination"; the link to Prop 2.4 and the Abramsky H1 cocycle; the half-negation case; a novelty check against H1 and Kauffman.
- **Why:** it restores the proposal's central image honestly, answers G-1.1 with a concrete candidate, and gives WS-D and WS-C a real category and a real theorem.
- **Cost:** ½–1 paper session; later 1 Lean session.
- **Decision:** safe to do as a new file in a new session (CORE's owner is busy). Show the user the result as the proposed answer to G-1.1.

### P2 — Close the P-track, write first, time-box O-4
- **What:** record G1 under PLAN §4's own rule; demote E to "Thm 6.1 + shadow"; start the `WRITEUP.md` skeleton; one O-4 session whose first step is to run Bacon's derivation against the candidate quantifier rules, stopping if it goes through.
- **Why:** it replaces a false binary. It stops spending the most Lean effort on the least informative target, and it puts the product in front of the user early.
- **Cost:** ½ session (skeleton) + 1 session (O-4).
- **Decision:** **user**, because it answers the open "decide next" item.

### P3 — Proportional verification plus computational checks
- **What:** verify `lake comparator` and the #14576 status first; five-question cards only for Thm 2.1, the cover theorem, Prop 5.3 and the bridge; add a `checks/` folder of brute-force scripts for the paper claims.
- **Why:** it keeps the real protection (frozen statements, axiom checks), drops ceremony on trivial lemmas, and adds an independent failure mode.
- **Cost:** ½ session; net saving.
- **Decision:** safe.

### P4 — GL fixed-point uniqueness as the P-track explanation
- **What:** half a page: de Jongh–Sambin ⇒ provability fixed points are unique ⇒ no multivalued sections, so no monodromy; Löb as a Lawvere instance. Add 2 LITMAP rows.
- **Why:** it answers the proposal's intuition in its own language and strengthens the negative result.
- **Cost:** ½ page. **Decision:** safe (route it to the `math/` and `lit/` owners after P1 sessions finish).

### P5 — Missing neighbours
- **What:** half-negation, Yablo and Deutsch CTC rows and short analyses (§1.5).
- **Cost:** ½ session. **Decision:** safe.

### P6 — Cut process overhead
- **What:** one status source; delete STRATEGY's status table; board at gates only, or 3 frames; at most 3 concurrent content sessions; freeze CORE before review.
- **Cost:** saves tokens. **Decision:** board cadence is the **user's**; the rest is safe.

### P7 — Re-pick Lean targets (§2.4)
- **Cost:** reorder only. **Decision:** safe; it takes effect at P2.

### P8 — External human read
- **What:** a 2-page summary to one researcher in revision theory (Gupta/Belnap school) or contextuality (Abramsky group).
- **Why:** the only check that is not a model checking a model.
- **Cost:** the user's time, and it is outward-facing. **Decision:** **user**.

## 5. Open questions for the user (only these need you)
1. P2: accept "P-track closed, write first, one time-boxed O-4 session" in place of the current either/or?
2. P6: keep the full board, or update it only at gates?
3. P8: send a short summary to an outside expert?
4. G-1.1: is §1.4's "solutions form a covering over the space of constants" the geometric reading you meant? If not, what was the base space in your picture?
