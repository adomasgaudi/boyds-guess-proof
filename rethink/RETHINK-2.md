# RETHINK-2: after the Gödel question closed and the Dimitrov lead appeared

> 2026-12-08, about 19:00 Vilnius time (system clock). Inputs: `AGENT-ONBOARDING.md`, `STRATEGY.md`, `HANDOFF.md`, `board/STATUS.md`, `rethink/RETHINK-1.md`, `audit/ADVICE-AUDIT-1.md`, `research/ALPOGE.md`, `research/MATHPOCALYPSE.md`, the Dimitrov files in `explore/` (DIMITROV-CONSTANT, -CHECK, PRIOR-ART-2, DUBININ-SOURCES, SN-ATTEMPT, PROVABLE-GAIN, `referee-sn-verify.log`), `Desktop\coding\orchestrator-handoff.md`. `FINDINGS.md` was skimmed, not read in full.
> At the time of writing, `explore/REFEREE-SN.md` and `explore/STRESS-SN.md` **do not exist yet**. Nothing outside this file was changed.
> Labels: **[Fact]** from the files · **[Opinion]** mine.

## One-screen summary

The user's goal, verbatim: "find something worthy of mathematicians attention to post on linkedin, somthing that levent alpoge would conceivably do, not rhiemann level but close to news worthy".

For the first time the project has something that could meet that goal: a claimed proof that improves the constant in Dimitrov's Schinzel–Zassenhaus theorem. Everything now depends on one question: **is it true and new?** The project is still organised as if the answer were yes. Ten agents are busy, and only three of them work on that question; the other seven are building boards, decks, voices and a paper around a result nobody has checked yet. Same diagnosis as RETHINK-1 ("process outweighs the math"), at a higher stake.

| | Proposal | Who decides |
|---|---|---|
| **Stop** | New board, deck and voice work on the Dimitrov material, and the paper rebuild, until the checks report. Freeze, don't delete. | orchestrator |
| **Stop** | Using "+62%" / 0.2812 as the headline (see §2, killer K1). | orchestrator; all writers |
| **Start** | A check that is **not another Claude agent reading prose**: a Lean formalization of Theorem J's per-arc lemma on top of the public Lean proof of Dimitrov's theorem (§3, move 2). | user's OK only if it needs installs; otherwise orchestrator |
| **Start** | Read the unread tail of Dimitrov's paper (§5.3–§5.6) and the 2011 MathOverflow thread yourself, not through a subagent (§2, K2, K3). | orchestrator |
| **Change** | Order of release: checks → Lean → one specialist → preprint → *then* LinkedIn. Not LinkedIn first (§4). | **user** |
| **Change** | Treat the new inequality (Theorem J, a multi-length hedgehog bound), not the constant, as the asset. Look for other theorems that use Dubinin's max-length bound (§3, move 5). | orchestrator |

---

## 1. Ideas: what is actually on the table [Fact]

- **Claimed and proved by one agent, refereed by one agent, no human:** Theorem J, a capacity inequality for hedgehogs (stars of radial segments) that keeps one maximum per arc instead of the global maximum (`explore/SN-ATTEMPT.md`). Consequences: n·log house(α) ≥ 0.2114 for every non-cyclotomic algebraic integer from the hedgehog step alone (was (log 2)/4 = 0.1733); ≥ 0.378 for reciprocal α; ≥ log θ₀ = 0.2812 for all α once Smyth's theorem is added.
- **A second, independent route** reaches 0.329 for reciprocal α, hence the same 0.2812 overall (`explore/PROVABLE-GAIN.md`: convexity of log capacity in log-lengths, plus Dubinin with a central disk).
- **Open:** the sharp two-length conjecture (Conjecture A, 0.2228 from the hedgehog). Not found in the literature; about 25 named pages of Dubinin's book are unread (`explore/DUBININ-SOURCES.md`).
- The `referee-sn-verify.log` numbers reproduce the constants (x\* = 2.32963, c = 0.211427; c_r = 0.378072). That checks arithmetic, not the proof.

## 2. What could make the Dimitrov claim worthless even if every line is correct

**K1. The +62% headline is mostly Smyth's, not ours. [Fact + Opinion]** For non-reciprocal α, Smyth (1971) already gives n·log house ≥ log θ₀ = 0.2812. So "every α has ≥ 0.2812" means: the hedgehog bound for reciprocal α now clears Smyth's. The project's own contribution is the reciprocal-with-circle-conjugates case (0.378) and the hedgehog-only constant 0.2114 (+22%). A specialist will see this in one line. Leading with +62% would look like inflation and cost trust. Honest headline: *"A multi-length version of Dubinin's hedgehog inequality; as a consequence, the Schinzel–Zassenhaus constant in Dimitrov's theorem is no longer limited by the hedgehog step but by Smyth's bound."*

**K2. It may be folklore or a remark in a source we have not read. [Fact]**
- Dimitrov's paper was read only to §5.3 by subagents; §5.3–§5.6 and the PDF tail are unread. If Dimitrov remarks there that the constant can be pushed by keeping spike lengths, the novelty shrinks to "someone did the obvious".
- Theorem J is "fedja's Jensen argument, with one maximum per arc" (SN-ATTEMPT verdict item 4). The 2011 MathOverflow thread was found by a subagent; the main agent "did not read them myself". If fedja or Eremenko wrote the per-arc version there, it is already public.
- Dubinin's book: ≤ 10% chance each it is stated as a theorem or open problem (DUBININ-SOURCES), so this is the smaller risk.

**K3. It may be already formalized in Lean. [Fact + Opinion]** The public Lean proof (`mlgraham/lean-eval-dimitrov-submission`) contains `LayerCake.lean` with a lemma named `observation_sharp`, which **nobody here has read**. If that file already proves a per-arc bound, Theorem J could be sitting in someone else's repository, unpublished but public. Read it before anything else; it is one file.

**K4. AI-improved constants are no longer news in December 2026. [Opinion, partly Fact]** `research/MATHPOCALYPSE.md` lists dozens of AI claims in the last two months; constant improvements by AI search have been routine since 2025. "AI agents raise a constant by 22%" will not stand out. What would: a clean new inequality in potential theory that a specialist endorses, plus a Lean proof that extends the existing one. That is also what Alpöge's own work looks like (toy models, many agents, Lean-only publication with an independent checker: `research/ALPOGE.md` §3–§4).

**K5. Correlated checkers. [Opinion]** The prover, the referee, the stress test and the independent route are all the same model family reading the same files. Their errors are not independent. Two Claude agents agreeing is weak evidence; a numerical stress test cannot reach the real minimum either (the smallest reciprocal non-cyclotomic n·log house found by search is 1.184, far above 0.378, so the bound is never tight on real polynomials and numerics on α can't falsify it; only the hedgehog inequality itself can be stress-tested).

**K6. A wrong public claim is worse than none.** The user's name would be on it, in a month when public AI-maths claims are being torn apart (`research/MATHPOCALYPSE.md`, the Schiller audit of the RH certificate). One error found by a reader after posting would undo the project.

## 3. Best next moves

**If the checks pass (REFEREE-SN, STRESS-SN):**
1. **Close K2 and K3 first (one session, Opus, an hour or less):** read `LayerCake.lean`, Dimitrov §5.3–end, the MathOverflow thread a65769 in full. Verdict line: new / folklore / already public.
2. **Lean, the strongest single move.** SN-ATTEMPT §8 item 3 says Theorem D changes one lemma of the public proof (the per-arc bound with ρ_k in place of 1, plus arithmetic). Plan: a Challenge file stating `n·log house(α) ≥ 0.2114` (written by one agent, frozen), proved by another on top of the public development. Cost: probably several sessions; the public repo must be fetched, which is a download, so **it needs the user's OK**. A Lean-checked improvement of a celebrated 2019 theorem is the closest thing the project has to "something Alpöge would do".
3. **One specialist, short message, user's decision.** Candidates in the files: Pritsker, Dimitrov, Dubinin. A two-page note with the statement of Theorem J, the one-line consequence and the honest K1 framing. Ask one question: "is this known?"
4. **A short preprint-style note** (`paper/`), built around Theorem J as the result and the constant as the application.
5. **Spread the tool, cheaply.** Other places that use Dubinin's max-length bound: Dimitrov's Thm 6, Pritsker 2021, the Lehmer analogue where van Ittersum–Ringeling–Zudilin (2022) call Dubinin's symmetric hedgehog "far from optimal", the relative/dynamical versions (Cangini 2026, Habegger–Schmidt). One scout session: where does Theorem J change a published number? Two applications turn "a constant" into "a method".
6. **Then** LinkedIn, pointing to the preprint and the Lean proof.

**If the checks fail:**
1. Check whether the failure hits Theorem J or only a consequence. PROVABLE-GAIN's route shares no step with Theorem J; if it survives, the reciprocal 0.329 and the 0.2812 headline survive with it (and K1 still applies).
2. If both routes die, the honest leftover is a sharp, well-tested conjecture (Conjecture A), its reduction to a circle inequality (S_n), numerics to n = 6, and the special cases proved. That is a decent MathOverflow-style open question, not a post. Log it in `FINDINGS.md` as such.
3. Do not start a new hunt immediately. First write down what the Dimitrov lead taught about finding targets: it came from reading where a famous proof *throws information away* (max spike length). Run that lens on two or three other recent theorems with explicit, non-sharp constants (a scout session, one file).

**Either way, now:**
- Ask the user once, plainly, for the two Fable uses already queued (a Fable referee of Theorem J; a Fable attempt on Conjecture A). A different model is the cheapest way to de-correlate K5.
- Write the honest headline (K1) into `post/POST-DRAFT-2.md`'s notes so no writer reaches for +62%.

## 4. Workflow: what to stop, start, change

- **Stop: decoration ahead of verification. [Fact]** `board/STATUS.md` (18:47): 10 working; 3 check the proof; 4 board agents, 2 deck-voice agents, 1 paper. Freeze the paper's Dimitrov rebuild and any board frame that would describe the claim. Board work on layout and old material can continue if the user wants it, but it should not take orchestrator attention from the checks.
- **Stop: "one agent proved, one refereed" as a trust level.** Use labels that say who checked: *agent-proved*, *agent-refereed*, *Lean-checked*, *specialist-read*. Only the last two should ever reach a public text.
- **Change: release order.** LinkedIn is the last step, not the goal of the next step. A post linking to a preprint and a Lean proof is newsworthy; a post linking to a markdown file is not. The user decides; this is the one decision I would put to him first.
- **Change: the strategy file is stale.** `STRATEGY.md`'s goal line still talks about self-reference in the complex plane; the live lead is not on it. It should say: *"Goal (2026-12-08 evening): find out whether Theorem J is true and new; if so, Lean-check it and get one specialist's read."* (For the docs-refresh session, not done here.)
- **Start: a kill condition and a time-box.** If by the end of tomorrow (2026-12-09, Vilnius) the checks have not converged, stop adding agents and put the question to a specialist or a Fable referee instead of more Opus rounds.
- **Keep:** the rule that no post, deck, frame or paper states the claim before the checks pass (`AGENT-ONBOARDING.md` §2). It is the most valuable rule in the project right now.
- **Challenge to the goal itself [Opinion].** "Something Alpöge would do" is better read as *how* (Lean, independent checker, toy models, a trusted outside reader) than *what*. The project already has the *what* candidate; it lacks every element of the *how*. That gap, not a better topic, is what stands between this and the goal.
