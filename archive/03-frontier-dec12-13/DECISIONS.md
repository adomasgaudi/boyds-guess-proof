# Decisions, 12–13 Dec (research frontier)

AI-only archive. **OWNER** marks a decision taken by the human owner of the project (quoted from the coordinator transcript `COORD` or its 13 Dec compaction summary, which lists every owner message verbatim). **AI** marks a decision taken by the coordinator or an agent. Times local (UTC+2). Owner quotes keep the owner's spelling.

## Owner decisions

| Id | Time | Decision (quote) | Effect on the frontier | Source |
|---|---|---|---|---|
| D-O1 | 12 Dec 07:16 / 11:09 | Switched the coordinator to `claude-fable-5-2`, then back to `claude-opus-5-5` (`/model`) | the 10 forks and Fork S (11:13–11:16) were launched under Opus | `COORD 05:16Z`, `09:09Z` |
| D-O2 | before 11:16 | Search for d = 28–36 approved, then limited to stop after 33; "later the user said focus on k = 4/5, so it was extended to 34". The approval came through the owner's main session ("approved by the owner's main session") | Fork S scope; d = 34 driver added ~18:15 | `COORD 2026-12-13T08:06Z` summary of the 12 Dec 20:00 compaction; [handoff/search-28-33.md](../../boyd-cowork/explore/f345_code/handoff/search-28-33.md) |
| D-O3 | 20:38 | "Raise search priority" (a button) | search workers (only the fork's own) to AboveNormal; rate back ×10 | `COORD 18:38Z` |
| D-O4 | 19:45 | "this sounds like ai slop, nothing a phd would recognise as deep udnerstanding, just sounds good" | coordinator commits to separating [S] standard / [C] conjecture / [A] analogy | `COORD 17:45Z` |
| D-O5 | 19:47 | "you still need to mention the keywords as agents get insights from keywords. so recreate the prompt so that they can get more insidghts" | the tagged keyword map of [K4-BRIEF.md](../../boyd-cowork/explore/f345_code/handoff/K4-BRIEF.md) | `COORD 17:47Z` |
| D-O6 | 19:57 | "adn run all the recent insipiration of qunatum and other relevant things to 5 new agents to delegate the k4 work" | OPUC, PICK, EQUI, KEYS, GAS agents | `COORD 17:57Z` |
| D-O7 | 20:43 | "seems like a pattern here - of what we couldn't proove - have an agent analyse this coincidence" | GAP-PATTERN agent | `COORD 18:43Z` |
| D-O8 | ~21:11 | "okay so what is the strategy stop all agents and have them create diagrams and visual and explanations in detail why they are failing and what strategies they've tried and plan to try", then "no more numerical number crunching", "brains only from now on" | all computation stopped (search at d = 32 ≈ 90 %, k = 5 at 74, OPUC staged run, d = 41 confinement probe); explain round | summary list; [explain/BRIEF.md](../../boyd-cowork/explore/f345_code/explain/BRIEF.md) |
| D-O9 | ~21:16 | "use these new voices create presentations" | narrated decks in `video/explainers2/boyd-stuck/` | summary list; `COORD 19:16Z` |
| D-O10 | late 12 Dec | "set scheduled checkers … keep working over night … try to find hidden connections, patterns, like langlands, and quantum mechanics physical intuition … if you see that your analogous math approach is not at all intuitive - change it" | phase 2 (Lean clean-up) with an insight agent | summary list |
| D-O11 | 13 Dec 00:06–00:07 | "Dont sacrifice analogies and homotopy and langlands for loc … have a strict boring version, have a long interesting one … create a curiosity + <all i just said> agent to evaluate for these ideas periodically"; "Of course lowering loc is also pruning reptitive, imprecisions so its good too" | curiosity agent; STRICT vs EXPLORATORY tracks; inertia, Ronkin, mass gap came from this track | `COORD 22:06–22:07Z` |
| D-O12 | 00:09 | "And no coments in code whatsoever and dont explain code too to new agents. If code is unclear we need to see that by leting agents fihmgure out how it works" | cold-read grading; curiosity's metaphor-naming rule | `COORD 22:09Z` |
| D-O13 | 07:49 | "Continue don't wait, make it beautiful" | interpreted by the coordinator as re-approval of computation (see D-A9) | `COORD 05:49Z` |
| D-O14 | 08:28 | "Get all the partial lean proofs to be full lean" | coordinator's answer that the d = 10–31 kernel search is infeasible; certificate agents for k = 4/5 in Lean | `COORD 06:28Z` |
| D-O15 | 08:30 | "And use 2 new fable agents to try to tackle k4 to proove it compeltely not by force but by new insight" | Fable A, Fable B → Theorem R | `COORD 06:30Z` |
| D-O16 | 08:51 | Tools: "anything below 20eur/mon is a no brainer if its good and anything above 20 ask me" | TOOLS.md price rule; Hetzner question pending | `COORD 06:51Z` |
| D-O17 | 10:37 | "update all boards … and also createa a detailed archive md reports so that future amthematicians can track all agent thinking sequences … - big task - 5 agents", "new agent sessions" | this archive | `COORD 08:37Z` |

Context, not frontier decisions: at 19:14 the owner said "the goal is not to find maths with ai, the goal is to use maths for neuroscience …" and asked for prompts phrased as "3 phds at ai, math and neuro" would; this led to the QM question (D-O4) but to no frontier change (`COORD 17:14Z`).

**Owner decisions still pending** (asked by the coordinator, no answer recorded): whether compiled Lean (`lake env lean --run`) breaks "brains only" (`COORD 22:35Z`); the Hetzner hourly machine capped at €20/month (asked 08:58, 10:13, 10:17); k = 1 as a certificate row to remove the Dufresnoy–Pisot citation (INSIGHTS A5, "owner decides").

## AI decisions (coordinator and agents)

| Id | Time | Who | Decision and reason | Source |
|---|---|---|---|---|
| D-A1 | 12 Dec 11:14 | coordinator | "none of the region checks run so far counts as a proof" (face-pruning bug); only "Arb-proved only … PROOF OK" lines after the bug marker count | `COORD 09:14Z`; [region.log](../../boyd-cowork/explore/f345_code/region.log) line 44 |
| D-A2 | ~15:45 | search fork | W = 6 workers per degree, detached driver started via WMI so app restarts cannot kill it; validated at d = 12, 13 | [search-28-33.md](../../boyd-cowork/explore/f345_code/handoff/search-28-33.md) |
| D-A3 | 20:05 | coordinator | K4-BRIEF rule "margin first": compute the value at (4, 41), (4, 36), (4, 32) before any tool; below ~0.993 at d = 41 or "dead end" with the number | K4-BRIEF.md |
| D-A4 | 20:41 | coordinator | told the owner the honest ranking: search, k = 5 at 73–74, OPUC as "the one real research bet"; "A full k = 4 with today's methods is unlikely" | `COORD 18:41Z` |
| D-A5 | 21:08 | coordinator | "'Numerical' on the board means **not proved**" | `COORD 19:08Z` |
| D-A6 | 20:38 | OPUC | added a cutting-plane loop after a samples-only box LP overfitted β (0.94 on a box containing 0) | [K4-OPUC.md](../../boyd-cowork/explore/f345_code/K4-OPUC.md) §5 |
| D-A7 | 21:11 | coordinator | wrote explain/BRIEF.md: own PIDs only, no runs "not even small float checks", fixed SVG style, sections goal/why/tried/plan/risk | explain/BRIEF.md |
| D-A8 | 23:33 | coordinator | declared a helper agent's exact-arithmetic Python a breach of "brains only"; "any check goes into Lean itself" | `COORD 21:33Z` |
| D-A9 | 13 Dec 07:49–07:59 | coordinator | "I've treated 'don't wait' as approval for the computations that were on hold"; restarted only the search and OPUC ("the only ones that can prove new degrees"), plus float tests, split-tree re-runs and the beauty pass; **did not restart k = 5 fork 3** | `COORD 05:49Z`, `05:59Z` |
| D-A10 | 08:29 | coordinator | refused to pretend the d = 10–31 kernel search is feasible; proposed k = 2 certificates for d = 22–31 to an idea agent instead (not done) | `COORD 06:29Z` |
| D-A11 | 09:14 | coordinator | sent Theorem R to the float-test agent with an explicit kill rule (B_n/n > 0.45) before any rigorous work | `COORD 07:14Z` |
| D-A12 | 09:34–09:38 | coordinator | asked Fable B for a rigorous plan with x-dependent inputs; launched K4R with its own log K4R.log, "Arb-proved only … PROOF OK" as the only proof standard, and "if a kill rule fires, stop that branch" | `COORD 07:34Z`, `07:38Z` |
| D-A13 | ~08:00–10:20 | OPUC | three probe-found bugs fixed before the final run (cap direction; joint (x, g) bound; mean-value Schur–Cohn); final run from an empty cache | K4-OPUC.md §7.3 |
| D-A14 | 10:21 | coordinator | "given how new this code is", an independent adversarial referee before claiming more degrees | `COORD 08:21Z` |
| D-A15 | 10:38 | OPUC | applied all seven referee fixes before any final check at d = 42, 43; the d = 41 line keeps its old hash | K4-OPUC.md §7.5 |
| D-A16 | 09:14 | Fable B | strategic pivot: "stops fighting that inequality. It accepts a_4 = ±1 and asks what the next integers a_5…a_8 can be" | [FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md) §0 |
| D-A17 | ~01:00 | curiosity | "A metaphor may appear in a STRICT name only if a theorem in the same file states the metaphor's defining property" | [CURIOSITY.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/CURIOSITY.md) R2.2 |
| D-A18 | 08:51 | tools agent | read "laya" as "an AI Lean prover … such as Lea, Leanstral or Aristotle" after finding no tool of that name | [TOOLS.md](../../boyd-cowork/explore/f345_code/lean-team/TOOLS.md) §0 |
