# HANDOFF — Gödel × Monodromy

> Rewritten 2026-12-08 about 19:00 Vilnius time, from the files named below (nothing added that a file does not say). Replaces the earlier version, which predated the Dimitrov lead.
> Project root: `C:\Users\fresh prince\Desktop\coding\godel-monodromy\`. Read `AGENT-ONBOARDING.md` first (who the user is, the rules), then this file, then `STRATEGY.md` (the current, provisional goal and its history). Live "who is working on what": `board/STATUS.md`.
> The user's stance: "we're not trying to prove anything … goals should keep updating". A dead lead is a result.

## 1. The story so far, in five lines

1. **Started** from the question whether Gödel incompleteness is an artifact of two-valued, static truth, tested with circle-valued truth and monodromy (`PROPOSAL.md`, `post/ORIGIN.md`).
2. **That question is answered: no.** No truth-value scheme escapes incompleteness (`math/CORE.md` Thm 6.1, a Kleene/Post restatement). Circle-valued truth restates revision theory, Post and Lawvere (`math/CORE.md`, `math/LAWVERE.md`, `math/COVER.md`, `math/O4.md`, `review/`).
3. **Leaving the circle for the complex plane** gave real, checked, but known mathematics: the doubled liar with probabilities is z² + c, and the classical liar is the centre of the Mandelbrot set's period-2 bulb, checked in Lean (`explore/MANDELBROT-LIAR.md`, `lean/GodelMonodromy/ProductLiar.lean`; known in other words, Grim 1993). The "hidden liar" theorem and a Lehmer identity, also in Lean (`explore/LEHMER-PARADOX.md`, `lean/GodelMonodromy/LehmerParadox.lean`). Rated 2–3/10 by their own authors.
4. **A target scout** looked for something outside mathematicians would notice (`explore/TARGETS-1.md`, replaced by `explore/TARGETS-2.md`). Two targets died: a first Lean proof of Dimitrov's theorem (already solved 12 times on lean-eval, `dimitrov/STATUS.md`) and the Weyl bound from the machine-checked GRH (hard step already public, `explore/WEYL-FEASIBILITY.md`). TARGETS-2's target 2, **the constant in Dimitrov's theorem**, survived.
5. **The Dimitrov lead (this evening)** is now the project's main line. §2.

## 2. The Dimitrov lead: what is true tonight

**Background [cited].** Dimitrov (2019, arXiv 1912.12545) proved the Schinzel–Zassenhaus conjecture: an algebraic integer α of degree n that is not zero or a root of unity has a conjugate with |α′| ≥ 2^{1/(4n)}, i.e. n·log house(α) ≥ (log 2)/4 ≈ 0.1733. The constant comes from one inequality, Dubinin's bound on the capacity of a "hedgehog" (a star of radial segments), which charges every spike at the length of the longest one (`explore/DIMITROV-CONSTANT.md` §1). (log 2)/4 is the best known bound only for reciprocal α with some conjugates on the unit circle (Salem-like α); other α already have better bounds from Smyth (0.2812), Dubickas (0.3096, second-hand), Dimitrov's Thm 6 and Pritsker (0.4407) (`explore/PRIOR-ART-2.md` Q3, FINDINGS F256).

| Statement | Status | Where |
|---|---|---|
| **Conjecture A** (two-length hedgehog bound): n spikes ≤ a and n ≤ b give d(K) ≤ ((aⁿ + bⁿ)/4)^{1/n}. Would give constant ½·log((√17 − 1)/2) ≈ 0.2228 (+29%), the ceiling of Dimitrov's argument. | **Conjecture.** Exact for symmetric configurations; no counterexample found numerically (n ≤ 4 in the first file, n ≤ 3 reproduced; the check file's n ≤ 6 claim has unfilled placeholders, F277). | `explore/DIMITROV-CONSTANT.md` §2, `explore/DIMITROV-CONSTANT-CHECK.md` |
| Conjecture A for n = 1, for any regular 2n-gon of directions, and for "profile path" configurations; plus an **obstruction**: Dubinin's dissymmetrization cannot reach the configurations near the extremal star that matter. Reduction to a circle inequality (S_n). | Proved on paper by one agent; (S_n) reduction rechecked in SN-ATTEMPT §1. | `explore/TWO-LENGTH-PROOF.md` |
| **Theorem J** (multi-length hedgehog inequality, a refinement of fedja's Jensen-formula proof): a two-length bound weaker than Conjecture A but valid for all directions. | **Claimed proof.** Written by one agent; a referee agent and the paper agent re-derived it and found no error (F276). No human has checked it. | `explore/SN-ATTEMPT.md` §3 |
| Consequences of Theorem J: n·log house(α) ≥ **0.2114** for all α from the hedgehog step alone; ≥ **0.3781** for reciprocal α; with Smyth's theorem, ≥ **log θ₀ = 0.2812 for every non-cyclotomic algebraic integer** (+62% over (log 2)/4). | **Claimed**, same status as Theorem J. Not a result yet. | `explore/SN-ATTEMPT.md` §3.4–3.5, F271–F273 |
| **Second, independent route** to the same headline: log capacity of a hedgehog is convex in log spike lengths (from Renggli 1961), plus a hedgehog-with-central-disk Dubinin bound. Gives ≥ **0.329** for reciprocal α, hence the same log θ₀ = 0.2812 for all α; 0.1947 from the hedgehog alone. If Dubickas's 0.3096 holds for all n (original not read), the general constant would be 0.3096. | **Claimed**, one agent; its referee section is still empty. Shares no step with Theorem J. | `explore/PROVABLE-GAIN.md` |
| (S_n) / Conjecture A itself | **Open.** Theorem J loses near the alternating star (proves 3.85 where 4 is needed). | `explore/SN-ATTEMPT.md` §4, §6; F275 |
| **Prior art** | No improvement of (log 2)/4 found since 2019; no multi-length hedgehog bound found in print. Dubinin's 2014 book and 2018 open-problems chapter read only through search snippets: not found as theorem or open problem; about 25 named pages still want a person with library access. | `explore/PRIOR-ART-2.md`, `explore/DUBININ-SOURCES.md` |

**Checks in progress (not yet written when this file was refreshed, 18:53):** `explore/REFEREE-SN.md` (line-by-line referee of the claimed proof) and `explore/STRESS-SN.md` (hunt for a numerical counterexample). **Until both pass, and ideally a specialist has looked, no post, deck, board frame or paper may state the claimed bounds as a result.** Honest rating if it holds: FINDINGS rates F271/F273 S1 I2 (a note-level result for specialists, "pending specialist novelty check"); that is near the user's aim but not newsworthy by itself.

## 3. Outputs for the user (all drafts, nothing posted)

- **Paper** `paper/main.tex` (and `paper/paper.html`): rebuilt around Dimitrov's constant, main theorem the log θ₀ bound via Theorem J. The old Gödel report is `paper/main-v1-godel-report.tex` (F280). It states a claimed proof as its main theorem: must stay a draft until the checks pass.
- **Posts** `post/POST-DRAFT-1.md` (Mandelbrot liar) and `post/POST-DRAFT-2.md` (Dimitrov conjecture, v3 at 18:18: describes the conjecture and partial proofs, not Theorem J). Not posted.
- **Decks:** the plan, the results, the Mandelbrot liar (links in `AGENT-ONBOARDING.md` §6). Kokoro voiceover being added. None yet covers the claimed proof.
- **Progress board** (Design canvas, link in `AGENT-ONBOARDING.md` §6; build notes `board/HANDOFF.md`).
- **Lean:** `lake build` green, clean axioms; checked: starter theorems, `ProductLiar.lean`, `LehmerParadox.lean`. Nothing about Dimitrov is in Lean.

## 4. Open items (prioritized)

| # | Item | Kind | Source |
|---|---|---|---|
| 1 | Read `REFEREE-SN.md` and `STRESS-SN.md` when they land; fill PROVABLE-GAIN §8 (a referee for the second route). Downgrade or kill the claimed bounds if either finds a gap. | verification | §2; `board/STATUS.md` |
| 2 | Ask the user about the items that need his yes: a Fable referee and a Fable attempt on (S_n); whether to write to a specialist (capacity theory / Schinzel–Zassenhaus); git for the folder. | user decisions | `board/STATUS.md` "Not being worked on" |
| 3 | Read Dubickas 1997/2000 (non-reciprocal 0.3096): if it holds for all n, the general constant becomes 0.3096. | lit check | `explore/PROVABLE-GAIN.md` §7 |
| 4 | Have someone with library access read the ~25 named pages of Dubinin 2014 / 2018. | lit check | `explore/DUBININ-SOURCES.md` end |
| 5 | Keep working on the sharp (S_n) / Conjecture A: a Jensen test function that sees the two arc groups separately; better numerics for n ≥ 5. | math | `explore/SN-ATTEMPT.md` §6; F279 |
| 6 | Fix `explore/DIMITROV-CONSTANT-CHECK.md`'s unfilled placeholders by rerunning its script (F277). | bookkeeping | F277 |
| 7 | `FINDINGS.md`: duplicate numbers F265–F268 (two sets of rows); "Where we stand" summary outdated since F271/F273; F227 re-rating flagged (F281). | bookkeeping | `FINDINGS.md` |
| 8 | After the checks pass: update post draft 2, decks and board; plan a Lean formalization (needs a new two-length analogue of the public proof's arm construction, not a small change; DIMITROV-CONSTANT-CHECK (4)). | outputs; Lean | `board/STATUS.md` |
| 9 | Older items, still open but low priority: in-range branch points (`explore/EXPLORE-1.md` §2), Grim's *Philosophical Computer* unread, O-4 residue (U-1, U-2), CORE/WRITEUP bookkeeping, LITMAP rows, Lean Challenge files and `lean/RUNLOG.md`. | various | `explore/EXPLORE-1.md`, `explore/PRIOR-ART-1.md`, `math/O4.md` §7–8, `review/REVIEW-1-response.md`, `rethink/RETHINK-1.md` |

## 5. Where things are

See `AGENT-ONBOARDING.md` §6. Dimitrov files are all in `explore/` (scripts `dimitrov-*.js`, `twolength-*.js`, `sn-*.js`, `provable-*.js`, `stress-sn-*.js`, `referee-sn-verify.js`). Findings log: `FINDINGS.md` (Dimitrov rows from F243 on). Rules for every agent: `AGENT-ONBOARDING.md` §3.
