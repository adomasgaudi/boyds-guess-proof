> AI-only, unrefereed. Archive part 4 (Lean). Sources: owner messages and coordinator relays in the coordinator
> transcript `454a3a68-fa6a-4bc0-b79e-2849a30c0de7.jsonl` (UTC → local FLEST = UTC+2), `lean-team/TEAM-BRIEF.md`,
> `lean-team/PHASE2-BRIEF.md`, `STATUS.md`, `AUDIT.md`, the team and phase-2 reports, and the helper findings
> collected in the files of this folder (each row cites its source).

# Decisions that shaped the Lean formalisation

Summary. Three kinds of decision steered the Lean work: the **owner's** (what to aim at and how code must look),
the **coordinator's** (who works on what, memory rules, when to relaunch), and the **agents'** design choices
(how to state hypotheses so they cannot be vacuous, how to split kernel checks, what to fix in the data versus in
the statement). Owner quotes are verbatim, typos included. Agent decisions are in the second half.

## A. Owner decisions (verbatim quotes, local time)

| Local time | Decision (quote) | Effect | Source |
|---|---|---|---|
| 12 Dec 21:10 | "okay so what is the strategy stop all agents and have them create diagrams and visual and explanations in detail why they are failing and what strategies they've tried and plan to try" | All numerical runs stopped by their own agents (search checkpointed at d = 32 ~90 %, OPUC d = 41 run stopped); seven `explain/*.md` explainers and the "Why it's stuck" board | coordinator 19:10Z, 19:12Z |
| 21:11 | "and lets assemble the lean prrofs for what we have" | Lean-assembly agent → `BoydAssembly.lean` with named hypotheses | coordinator 19:11Z |
| 21:10–21:12 (relayed in briefs) | "brains only" / no numerical number crunching | TEAM-BRIEF rule 2: no numerical computations apart from what a Lean proof does (`norm_num`, `decide`). Blocked the split-tree re-runs (C5) and Arb work until 13 Dec 07:49 | TEAM-BRIEF.md rule 2; coordinator summary |
| 22:08 | "i want 10 agents on lean so that i have formal proof for everything so far" | Ten agents T1–T10 with TEAM-BRIEF.md; T10 = integrator | coordinator 20:08Z–20:09Z |
| 22:11 | "dont cap work overnight" | 3-hour cap removed; hourly report updates; idle agents pick the most valuable unowned hypothesis (announced first) | TEAM-BRIEF.md "No time cap (owner, 22:00)" |
| ~21:55 (brief) | Purpose: "OTHER PEOPLE can check for themselves that what we have is correct" | Plain-language docstrings on every row theorem and hypothesis (team tree), prefer kernel checks over trusted programs, one-command builds; `VERIFY.md` checker's guide | TEAM-BRIEF.md "Purpose (owner, added 21:55)" |
| 23:38 | "set scheduled checkers to ensure that you keep working over night, as you finish what you can in lean, then start organising the code, decomplecting it, making it beautiful clean code to read, have separate grader agents and the goal is to makit it easy to explain to other people once lean is simple enough we'll convert that to a research paper, so if you can't intuitively explain in lean you won't in the paper. try to find hidden connections, patterns, like langlands, and quantum mec[hanics]" | Scheduled coordinator checks (:17/:52, later ~every 30 min); phase 2: architect, rewriters, two graders that never grade their own code, an insight agent | owner 21:38Z; PHASE2-BRIEF.md |
| 23:38 | "and make sure laptop doesn't go to sleep when lid closed" / "forever" | keep-awake set | owner 21:38Z |
| 13 Dec 00:06 | "Dont sacrifice analogies and homotopy and langlands for loc, this is creativity … dont mistake decomplecting from decresing number of things duplicates might actually be making things simpler. Iterate create versions, compare evaluate, experiment, learn, have a strict boring version, have a long interesting one that lead nowhere but touches an intuitive i trigue! … create a curiosity + <all i just said> agent" | STRICT and EXPLORE tracks in `BoydClean`; duplicates allowed if each explains something; CURIOSITY agent with periodic rounds | owner 22:06Z; [phase2/OWNER-STYLE.md](phase2/OWNER-STYLE.md) |
| 00:07 | "Of course lowering loc is also pruning reptitive, imprecisions so its good too" | Balance rule added to PHASE2-BRIEF: merge plain repetition, keep a duplicate only if it explains | owner 22:07Z; coordinator 22:07Z |
| 00:09 | "And no coments in code whatsoever and dont explain code too to new agents. If code is unclear we need to see that by leting agents fihmgure out how it works" | No comments or docstrings in the clean tree (overriding the team-tree docstring rule); graders read **cold** (Lean files only) | owner 22:09Z; coordinator 22:10Z |
| 07:48–07:49 | "Progress?" / "Continue don't wait, make it beautiful" | Coordinator took "don't wait" as re-approval of computation (TEAM-BRIEF "Computation re-approved (owner, 13 Dec ~07:50)"): split-tree re-runs, float tests, search and OPUC resumed; BEAUTY pass | coordinator 05:49Z |
| 07:59 | "So if you were to explain your proof is there anything that you couldnt have done wihout my advice? Be critically brutally honest" | Coordinator's answer: no new degree proved overnight; the owner's advice changed direction (Lean, readability, two tracks), not the mathematics | coordinator 05:59Z |
| 08:04 | "From the things we've peoved on paper, what have we still not formalized in lean?" | Gap list (Theorem T analytic part; search completeness 10–31; certificate bounds; acceptance on adaptive stages) | coordinator 06:05Z |
| 08:28 | "Get all the partial lean proofs to be full lean" | Two agents: reciprocal row → [runs/THEOREMT.md](runs/THEOREMT.md); k = 4/5 certificate bounds in the kernel → [runs/K45CERTS.md](runs/K45CERTS.md) | coordinator 06:29Z |
| 08:30 | "And use 2 new fable agents to try to tackle k4 to proove it compeltely not by force but by new insight" | Fable A, Fable B (archive part 3) | coordinator 06:30Z |
| 08:51 | Tools: "anything below 20eur/mon is a no brainer if its good and anything above 20 ask me" | Research-only `lean-team/TOOLS.md`; nothing bought or installed | coordinator 06:51Z, 06:58Z |
| 10:37 | "createa a detailed archive md reports so that future amthematicians can track all agent thinking sequences" | this archive | owner 08:37Z |

## B. Coordinator decisions

| Local time | Decision | Why | Source |
|---|---|---|---|
| 12 Dec 22:08 | Split the work into ten disjoint pieces T1–T10 along `LEAN-ASSEMBLY.md`'s hypothesis list; only T10 writes `BoydAssembly2.lean` | avoid edit conflicts; each piece discharges named hypotheses | TEAM-BRIEF.md rules 1, 4 |
| 22:59 | Give T9, whose own task was done and whose help T8 declined, the job of **statement auditor** | find vacuous hypotheses, silently excluded cases, over-strong citations | coordinator 20:59Z |
| 22:48 | Tell T3 to stop duplicating T1's Schur-parameter lemma; T1 to help T4 | duplicate work spotted | coordinator 20:48Z |
| ~00:00 | **Memory rule**: one heavy kernel job per agent, ≥ 4 GB free before starting, log in HEAVY.txt | 1.3 GB free of 32 GB, Lean using ~11 GB | TEAM-BRIEF.md "Memory limit"; [VERIFY-AND-MEMORY.md](VERIFY-AND-MEMORY.md) |
| 00:21 | Start **T10b** from T10's handover when T10 ran out of context | integrator role must continue | coordinator 22:21Z |
| 01:27 | Postpone R3 (certificate chapter) | free memory 2.0 GB | coordinator 23:27Z |
| 01:45 | Stop T7's runaway m = 4 build (17.4 GB; the coordinator reports "I found and stopped a runaway build") | other agents' builds were dying | coordinator 23:45Z |
| 02:20, 03:46, 04:43, 05:44 | Relaunch rewriters from handovers when context ran out (R2 → R4b, R5 → R5b → R5c → R5d) | context exhaustion | coordinator relays |
| 07:49 | Treat "don't wait" as approval for held computations; each new run ≤ 2 cores and waits for 5 GB free | the owner's words; protect T6/T7 kernel jobs | coordinator 05:49Z |
| 07:59 | Resume the search (d = 32 checkpoint) and OPUC (k = 4, d = 41) | "the only ones that can prove new degrees" | coordinator 05:59Z |
| 10:39 | Five archive/board sessions | owner request | coordinator 08:39Z |

## C. Agent design decisions (statement and proof engineering)

See the per-team files for the full reasoning; the most consequential ones:

| Local time | Who | Decision | Why | Source |
|---|---|---|---|---|
| 12 Dec 21:42 | assembly agent | State every unproved input as a named hypothesis (structure field / def), never an `axiom` | keeps `#print axioms` clean and all conditionality visible | `BoydAssembly.lean`; TEAM-BRIEF rule 3 |
| 23:08 | T10 (B1 fix) | Build the reduction datum from T4's explicit chains (`T10.datum k`) instead of `Classical.choice`; add sanity theorems `datum_I/O/S/m`, `k2_obound_iff` | a hypothesis about an arbitrary chain may be unsatisfiable → vacuous theorem | [AUDIT-TRAIL.md](AUDIT-TRAIL.md) |
| 23:33 | T10 (v7) | Fix cell bounds to the programs' own `cell_B` rationals on transcribed certificate lists | per-cell hypotheses must be about explicit, recomputable data (audit §18) | BoydAssembly2 v11 notes |
| 00:28 | T10b (v12, C10) | Restrict the k = 4, d = 44–48 bound to program candidates (`CellsEP`) and prove their validity | an unrestricted real bound made the field say only "no counterexample here" | [AUDIT-TRAIL.md](AUDIT-TRAIL.md) |
| 00:31 | T10b (v13) | Send every d ≤ 31 to the search row; use certificate stages only from d = 32 | fewer program outputs trusted; drops k = 2 stages 22–31 from the critical path | STATUS.md v13 |
| ~00:00 | T6, T7, T2, T5 | Split every big `decide +kernel` into many small theorems / part files (e.g. 28 parts for a stage, 72 declarations for 1,440 cells) | a whole-stage kernel check took 11 GB; 17.4 GB for one m = 4 cell | team files |
| 01:26 | T7 / T10b | Do not trust the program's task list: compute each B&B task in Lean from the cell (`taskOf`) | soundness independent of how the list was produced | STATUS.md v16 |
| 02:43 | R5b | Cut stages by the degree where they *end*, not where they start | a start-based cut would drop the k = 2 stage covering d = 32–41 | coordinator 00:43Z |
| 10:01 | T10b (v25) | Make split trees a *parameter* fixed to logged no-cache re-runs (`RowsT`, `Trees.TsK3/TsK4`) | C5: trees were free data; now recorded and kernel-checked against logs | [runs/TREES.md](runs/TREES.md) |

Further agent decisions are listed at the end of each team and phase file.
