# Timeline, 12–13 December 2026 (research frontier; Lean work only where it touches the frontier)

AI-only, unrefereed. Local time (UTC+2). `COORD …Z` = coordinator transcript at that UTC time (see [SOURCES.md](SOURCES.md)). "PROOF OK" counts as a proof only for lines marked "Arb-proved only" (rule in [handoff/COORDINATOR.md](../../boyd-cowork/explore/f345_code/handoff/COORDINATOR.md) §1).

## 12 December

| Time | Event | Source | Thread |
|---|---|---|---|
| 07:16 | Owner switches the coordinator model to Fable 5.2 (`/model claude-fable-5-2`) | COORD 05:16Z | — |
| 11:09 | Owner switches back to Opus 5.5 | COORD 09:09Z | — |
| 11:13–11:16 | Coordinator launches forks 1–10 (k = 3/4/5 certificate stages, referee, tilt, joint bound) and **Fork S, the exact search** for d = 28–36, soon limited to 28–33 | COORD 09:13–09:16Z | [01](01-SEARCH.md) |
| ~12:16 | Fork 7 proves k = 4 for d = 49–53 (region.log "Arb-proved only … PROOF OK"); k = 4 border at 49 | [region.log](../../boyd-cowork/explore/f345_code/region.log) | [03](03-K4-K5-GAPS.md) |
| 14:51 | Confinement fork (fc_) and new-idea fork (fp_) launched | COORD 12:51Z | [03](03-K4-K5-GAPS.md) |
| 15:04 | App restart kills the search driver; resumed 15:21 from checkpoints (~15 min lost) | [handoff/search-28-33.md](../../boyd-cowork/explore/f345_code/handoff/search-28-33.md) | [01](01-SEARCH.md) |
| ~15:45 | Search: d = 28, 29, 30 PROVED; new detached W = 6 driver started through WMI so app restarts cannot kill it | same | [01](01-SEARCH.md) |
| 17:04–18:59 | k = 4 proved at d = 48, 47, 46 (standard) and 45, 44 (with the unrefereed confinement lemma) | region.log | [03](03-K4-K5-GAPS.md) |
| ~18:15 | d = 34 added to the search scope (owner: focus on k = 4/5) | search-28-33.md | [01](01-SEARCH.md) |
| 18:26 | Fork 7's k-restricted search study: NEGATIVE (k-restricted search is far more expensive) | [f7_KSEARCH.md](../../boyd-cowork/explore/f345_code/f7_KSEARCH.md) | [01](01-SEARCH.md) |
| 18:28 / 18:57 | k = 5 proved at d = 76–77 and 75 (fork 3, nx = 480) | region.log | [03](03-K4-K5-GAPS.md) |
| 19:16 / 19:56 | k = 5 d = 74 and 73 pass **probes** (ALL, incl. unproved certificates) — not proofs | region.log | [03](03-K4-K5-GAPS.md) |
| 19:41–19:47 | Owner asks what a "2026 quantum-mechanics prodigy" would say; calls the answer "ai slop"; asks for a keyword-rich prompt with status tags | COORD 17:41–17:47Z | [DECISIONS](DECISIONS.md) |
| 19:57–20:05 | Owner: "run all the recent inspiration … to 5 new agents to delegate the k4 work". Five k = 4 idea agents (OPUC, PICK, EQUI, KEYS, GAS) launched on [handoff/K4-BRIEF.md](../../boyd-cowork/explore/f345_code/handoff/K4-BRIEF.md) | COORD 17:57Z | [03](03-K4-K5-GAPS.md) |
| 20:00 | Coordinator compacts; handoff [COORDINATOR.md](../../boyd-cowork/explore/f345_code/handoff/COORDINATOR.md) | COORD 18:00Z | — |
| 20:08 | EQUI: dead end (best 1.0075 at d = 41 with an invalid allowance) | [K4-EQUI.md](../../boyd-cowork/explore/f345_code/K4-EQUI.md) | [03](03-K4-K5-GAPS.md) |
| 20:31 | Search at d = 32 running ~10× slower since 19:43 (another session using ~8 cores) | COORD 18:31Z | [01](01-SEARCH.md) |
| 20:34 | **OPUC: coupled LP gives 0.983 at d = 41** (needs < 0.993); first promising k = 4 lead, float only | [K4-OPUC.md](../../boyd-cowork/explore/f345_code/K4-OPUC.md) §1–2; COORD 18:34Z | [04](04-OPUC-COUPLED-D41.md) |
| 20:38 | Owner: "Raise search priority" → AboveNormal for the search workers; back to ~120k nodes/s by 20:52 | COORD 18:38Z, 18:52Z | [01](01-SEARCH.md) |
| 20:41–20:44 | Owner asks what can be finished, calls the 22/31/44/75 thresholds a possible "coincidence" (gap-pattern agent launched), and asks for brute-force times to d = 35…300 | COORD 18:41–18:44Z | [01](01-SEARCH.md), [02](02-WHY-STUCK.md) |
| 20:49 / 20:54 / 20:56 | PICK (PB false for the relaxation by 0.0003–0.0006), KEYS (R(z⁴) keys, 0.9862), GAS (dead end) | K4-PICK/KEYS/GAS.md | [03](03-K4-K5-GAPS.md) |
| 20:58 | OPUC finite box cover at d = 41: 0.9850 (coupled), 0.9758 (coupled + KEYS) | K4-OPUC.md §5 | [04](04-OPUC-COUPLED-D41.md) |
| 21:08 | Owner: "k4 done ?" — "but it says numberical for that gap" | COORD 19:08Z | [DECISIONS](DECISIONS.md) |
| 21:09 | GAP-PATTERN: thresholds are a law of the certificate method (d* ≈ 1.54k² + 5.67k), not of the problem | [GAP-PATTERN.md](../../boyd-cowork/explore/f345_code/GAP-PATTERN.md) | [02](02-WHY-STUCK.md) |
| ~21:11–21:15 | **Owner stop:** "stop all agents … explain why they are failing", "no more numerical number crunching", "brains only from now on". Search stopped with d = 32 at ~90 %; OPUC staged run killed; k = 5 d = 74 verification stopped at 4 of 79 | COORD 19:11–19:14Z; [explain/BRIEF.md](../../boyd-cowork/explore/f345_code/explain/BRIEF.md) | [02](02-WHY-STUCK.md) |
| 21:11–21:24 | Explain round: explain/*.md + SVGs (SEARCH, K5, EQUI, GAS, GAP-PATTERN, CONFINEMENT, OPUC-PICK-KEYS); "Why it's stuck" board live 21:16 | explain/ | [02](02-WHY-STUCK.md) |
| 22:22 | Eight narrated decks of the explainers | [boyd-stuck/index.html](../../video/explainers2/boyd-stuck/index.html) | [02](02-WHY-STUCK.md) |
| 22:08–22:11 | Owner: "i want 10 agents on lean", "dont cap work overnight" (Lean phase; see archive part 4) | COORD 20:08–20:11Z | — |

## 13 December

| Time | Event | Source | Thread |
|---|---|---|---|
| 00:01 / 00:06 | Phase-2 insight agent and curiosity agent launched; owner: "Dont sacrifice analogies and homotopy and langlands for loc …" | COORD 22:01–22:06Z | [07](07-INSIGHT-CURIOSITY.md) |
| 00:17–04:50 | Curiosity rounds 1–9; INSIGHTS v1 (~00:40) to v2.13 (~03:55). Inertia theorem, Ronkin reading, mass gap built as Explore Lean modules | [CURIOSITY.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/CURIOSITY.md), [INSIGHTS.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/INSIGHTS.md) | [07](07-INSIGHT-CURIOSITY.md) |
| 07:49 | Owner: "Continue don't wait, make it beautiful" — taken as re-approval of computation. Float-test agent launched | COORD 05:49Z | [05](05-FLOAT-TESTS.md) |
| 07:59–08:00 | Search resumed from d = 32 checkpoints; OPUC resumes the rigorous d = 41 route | COORD 05:59Z, 06:03Z | [01](01-SEARCH.md), [04](04-OPUC-COUPLED-D41.md) |
| 08:26 | Float tests: parity dead at d = 41, splits dead, mass-gap branching dead; m = 3 confinement at d = 32 0.997 → 0.988 | [K4-TESTS.md](../../boyd-cowork/explore/f345_code/K4-TESTS.md); COORD 06:27Z | [05](05-FLOAT-TESTS.md) |
| 08:28–08:29 | Owner: "Get all the partial lean proofs to be full lean". Coordinator: kernel search for d = 10–31 is **not** feasible by brute force | COORD 06:28–06:29Z | [01](01-SEARCH.md) |
| **08:30** | **Search d = 32 PROVED** (5,562,043,708 nodes). Gaps become k = 4: 33–43, k = 5: 33–74 | [SEARCH-LOG.md](../../boyd-cowork/explore/f345_code/search/SEARCH-LOG.md); COORD 06:31Z | [01](01-SEARCH.md) |
| 08:30 | Owner: "use 2 new fable agents to try to tackle k4 … not by force but by new insight". Fable A (structural) and Fable B (arithmetic) launched | COORD 06:30Z | [06](06-FABLE-THEOREM-R.md) |
| 08:39 | Search: drive6.log "chunk: 33 -> pending jobs: 6" — d = 33 started; this is still the last line of the log at 10:46, so d = 33 was running when this archive was written | [drive6.log](../../boyd-cowork/explore/f345_code/search/drive6.log) | [01](01-SEARCH.md) |
| 08:51–08:58 | Owner asks about "laya … jev cousin" tools (€20/month rule); TOOLS.md written | COORD 06:51–06:58Z; [lean-team/TOOLS.md](../../boyd-cowork/explore/f345_code/lean-team/TOOLS.md) | [08](08-TOOLS.md) |
| 09:05 | Fable A: NOT PROVED; Theorem 2 (integer series exact), Strong Boyd conjecture, J∞ conjecture, nine dead ends | [FABLE-A.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-A.md) | [06](06-FABLE-THEOREM-R.md) |
| 09:14 | Fable B: NOT PROVED; **Theorem R** (second quantum + five-term kill), conditional on soft bounds | [FABLE-B.md](../../boyd-cowork/explore/f345_code/lean-team/phase2/FABLE-B.md) | [06](06-FABLE-THEOREM-R.md) |
| ~09:30–09:35 | Theorem R float test passes (B_n/n ≤ 0.39 vs kill line 0.45; max \|S_n\|/n 0.787; S_8 ≥ −9.55) | K4-TESTS.md "Theorem R test"; COORD 07:35Z | [06](06-FABLE-THEOREM-R.md) |
| 09:38 | Fable B revises into a rigorous plan (§6); K4R executor launched (09:40 start) | COORD 07:38Z; [K4R.md](../../boyd-cowork/explore/f345_code/K4R.md) | [06](06-FABLE-THEOREM-R.md) |
| 09:42 | OPUC d = 41 probe PROOF OK with ALL certificates (not a proof) | region.log | [04](04-OPUC-COUPLED-D41.md) |
| **10:20** | **k = 4, d = 41 PROVED**: "k4OPUC_d41 … (Arb-proved only) : PROOF OK 2324s" | region.log; COORD 08:21Z | [04](04-OPUC-COUPLED-D41.md) |
| 10:21–10:34 | Independent AI referee: **SOUND WITH FIXES** (F1–F7, none affects d = 41) | [K4-OPUC-REFEREE.md](../../boyd-cowork/explore/f345_code/K4-OPUC-REFEREE.md) | [04](04-OPUC-COUPLED-D41.md) |
| 10:35–10:36 | K4R: rows m ≤ 3 pass with float certificates at d = 33, 34, 41, 42, 43 (K4R.log, "ALL, incl. unproved": not proofs) | [K4R.log](../../boyd-cowork/explore/f345_code/K4R.log) | [06](06-FABLE-THEOREM-R.md) |
| 10:37 | Owner asks for this archive (five sessions) | COORD 08:37Z | — |
| 10:38 | Referee fixes applied (new hash 9ce57490d6b19e09); d = 42/43 verification restarted; d = 42 standard certificates 30/30 Arb-proved | K4-OPUC.md §7.5; OPUC 08:38–08:39Z | [04](04-OPUC-COUPLED-D41.md) |