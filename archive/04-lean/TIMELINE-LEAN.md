> AI-only, unrefereed. Archive part 4 (Lean). Sources: the coordinator session transcript
> `454a3a68-fa6a-4bc0-b79e-2849a30c0de7.jsonl` (owner messages and the coordinator's own relays, UTC in the file,
> converted here to local time FLEST = UTC+2), `lean-team/STATUS.md`, `BoydAssembly2.lean` version notes.
> Times are the machine clock; agents' own report timestamps sometimes run ahead of it (STATUS.md says so).

# Lean timeline, 12 Dec 21:00 → 13 Dec 10:50 (local)

Summary. The owner stopped all number crunching at 21:10 on 12 Dec ("brains only") and asked for "the Lean proofs
for what we have". A single assembly agent produced `BoydAssembly.lean` by 21:42 (only the |P(0)| ≥ 2 row
unconditional). At 22:08 the owner asked for "10 agents on lean"; the team T1–T10 worked overnight with no time cap,
an auditor (T9) watching every statement, and an integrator (T10, then T10b from 00:22) rebuilding
`BoydAssembly2.lean` 25 times. From 23:38 a phase-2 track rewrote the proof as a clean, comment-free tree
(`BoydClean`) graded by cold readers. At 07:49 on 13 Dec the owner re-approved computation; split-tree re-runs
closed audit concern C5 (v25, 10:01). For the detail behind each line see the linked files.

| Local time | Event | Detail in |
|---|---|---|
| 12 Dec 21:08 | Coordinator to owner: k = 4 is proved for d ≤ 31 and d ≥ 44; 32–43 open; "numerical" on the boards means *not proved* | part 3 |
| 21:10–21:12 | Owner: "stop all agents and have them create diagrams … why they are failing"; "lets assemble the lean proofs for what we have". All number crunching stops (search checkpointed at d = 32, ~90 %) | [DECISIONS.md](DECISIONS.md) |
| 21:11 | Lean-assembly agent started ("brains only", no numerical computation) | [01-PREHISTORY.md](01-PREHISTORY.md) |
| 21:42 | `BoydAssembly.lean` builds; only the |P(0)| ≥ 2 row is unconditional; per-row "% formalised" table (search ~45 %, k = 3/4 ~35 %) | [01-PREHISTORY.md](01-PREHISTORY.md) |
| 22:07 | Owner: "so which parts are we working on in lean now?" — coordinator: no Lean work running | — |
| 22:08 | Owner: "i want 10 agents on lean so that i have formal proof for everything so far". T1–T10 launched with `TEAM-BRIEF.md` | [teams/](teams/) |
| 22:11 | Owner: "dont cap work overnight" — 3-hour cap removed; hourly report rule; pick-up-unowned-hypothesis rule | [DECISIONS.md](DECISIONS.md) |
| 22:32 | T2: affine Schur formula + slope for m ≤ 4 proved; StageNumerics proved (Taylor bound, no Arb) | [teams/T2.md](teams/T2.md) |
| 22:36 | T2: split-cell cover lemma (`T2/Adaptive.lean`); finds that split trees were never logged (later C5) | [teams/T2.md](teams/T2.md) |
| 22:48 | T1: no root on the unit circle; index bound m ≤ min(k, d − k) via IVT only | [teams/T1.md](teams/T1.md) |
| 22:49 | Reduction data for k = 2..5 proved from P (T4 with T1, T3) | [teams/T4.md](teams/T4.md) |
| 22:56 | T9: k = 1 and reciprocal rows reduced to one cited theorem each (Dufresnoy–Pisot; Theorem T) | [teams/T9.md](teams/T9.md) |
| 22:59 | T9 becomes the statement **auditor** (T8 declined help) | [AUDIT-TRAIL.md](AUDIT-TRAIL.md) |
| 23:03 | **Audit bug B1**: a datum chosen by `Classical.choice`, not tied to P, could make the final theorem vacuous | [AUDIT-TRAIL.md](AUDIT-TRAIL.md) |
| 23:08–23:10 | B1 fixed at the source (T10's datum from T4's explicit chains); v6 builds, B1 closed | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 23:10 | T3: m = 5 Schur recursion (files of 10–25 s instead of > 9.5 min timeouts); crude remainder bound | [teams/T3.md](teams/T3.md) |
| 23:11 | T8: Smyth's theorem and the row k ≥ d/3 fully proved; audit confirms (23:12) | [teams/T8.md](teams/T8.md) |
| 23:13–23:16 | T2: all Arb-proved certificates as exact rational Lean data; check that no certificate changed after it was proved | [teams/T2.md](teams/T2.md) |
| 23:20–23:30 | T6: first real certificate (k2_d22 #1) end to end; audit finds it faithful | [teams/T6.md](teams/T6.md) |
| 23:26 | BoydAssembly2 v6 milestone: k ≥ d/3 needs no hypothesis | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 23:33 | v7: per-cell bounds = the programs' own bounds; audit C8 raised (k = 4, d = 44–48) | [AUDIT-TRAIL.md](AUDIT-TRAIL.md) |
| 23:38 | Owner: overnight checks, then "organising the code, decomplecting it, making it beautiful … separate grader agents … if you can't intuitively explain in lean you won't in the paper … hidden connections … langlands, and quantum" | [phase2/OWNER-STYLE.md](phase2/OWNER-STYLE.md) |
| 23:42 | T8: k = 1 via a Schur walk of the Dufresnoy–Pisot tree (concern C9 raised); T4: confinement lemma (fc_NOTE Lemmas A, B) formalised | [teams/T8.md](teams/T8.md), [teams/T4.md](teams/T4.md) |
| 23:46 | **Memory crisis**: 1.3 GB free of 32 GB; an agent crashed; auditor watcher died (process slots) | [VERIFY-AND-MEMORY.md](VERIFY-AND-MEMORY.md) |
| ~23:50–23:57 | Session restart stopped every agent; all resumed, nothing lost | [VERIFY-AND-MEMORY.md](VERIFY-AND-MEMORY.md) |
| 13 Dec 00:01 | Phase-2 architect's design doc `phase2/ARCHITECT-1.md` | [phase2/ARCHITECT-AND-REWRITES.md](phase2/ARCHITECT-AND-REWRITES.md) |
| 00:06–00:10 | Owner: "Dont sacrifice analogies … creativity … strict boring version … long interesting one"; "no coments in code whatsoever and dont explain code too to new agents" | [phase2/OWNER-STYLE.md](phase2/OWNER-STYLE.md) |
| 00:16 | INSIGHT agent: one picture behind every row (two layered media, echoes agree m − 1 steps) | [phase2/INSIGHT-CURIOSITY-ROUCHE.md](phase2/INSIGHT-CURIOSITY-ROUCHE.md) |
| 00:17 | T6: first certificate fully in the kernel (no `native_decide`) | [teams/T6.md](teams/T6.md) |
| 00:21 | T10 out of context after v11; **T10b** takes over as integrator | [teams/T10-T10b-INTEGRATION.md](teams/T10-T10b-INTEGRATION.md) |
| 00:31 | R1: clean Schur chapter; affine law for every m (133 lines vs ~1500 generated) | [phase2/ARCHITECT-AND-REWRITES.md](phase2/ARCHITECT-AND-REWRITES.md) |
| 00:31 | Audit C10 resolved (v12) | [AUDIT-TRAIL.md](AUDIT-TRAIL.md) |
| 00:35–00:41 | **k = 1 row proved for d ≥ 9** (DP tree by `decide +kernel`); C9 closed; v14 | [teams/T8.md](teams/T8.md) |
| 00:37 | First cold-read grade (G1, Schur chapter): mostly 3–4/5 | [phase2/GRADING.md](phase2/GRADING.md) |
| 01:17 | Search row proved in the kernel for d ≤ 8 (T5); v15 | [teams/T5.md](teams/T5.md) |
| 01:26 | v16: first kernel-checked region stage (k = 3, d = 41–44; 480 cells, 280 B&B tasks) | [teams/T7.md](teams/T7.md) |
| 01:43 | Schur chapter passes grading (all modules ≥ 4/5) | [phase2/GRADING.md](phase2/GRADING.md) |
| 01:45 | Runaway build stopped (T7 m = 4 cell at 17.4 GB; 1.3 GB free) | [VERIFY-AND-MEMORY.md](VERIFY-AND-MEMORY.md) |
| 02:20 | R2 out of context → R4b | [phase2/ARCHITECT-AND-REWRITES.md](phase2/ARCHITECT-AND-REWRITES.md) |
| 02:32 | INSIGHT: the curiosity agent's inertia theorem is false ((z − 2)(z − 3)); corrected form proved | [phase2/INSIGHT-CURIOSITY-ROUCHE.md](phase2/INSIGHT-CURIOSITY-ROUCHE.md) |
| 02:57 | Certificate chapter passes grading | [phase2/GRADING.md](phase2/GRADING.md) |
| 03:05 | v17: k = 3 d = 35 wired; generated stage list `T10b.k3Done` | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 03:24 | **`BoydClean.mainTheorem` exists** (one `TrustedInputs` hypothesis, P-free fields) | [phase2/BOYDCLEAN-TREE.md](phase2/BOYDCLEAN-TREE.md) |
| 03:57–04:00 | T5: whole search re-checked in the kernel for d ≤ 9 (d = 9: 3 h 10 min, 8 part files); v18 | [teams/T5.md](teams/T5.md) |
| 04:11 | Schur–Cohn inertia theorem proved (homotopy argument, 226 lines) | [phase2/INSIGHT-CURIOSITY-ROUCHE.md](phase2/INSIGHT-CURIOSITY-ROUCHE.md) |
| 05:03 | Ronkin picture a Lean theorem (exploratory) | [phase2/INSIGHT-CURIOSITY-ROUCHE.md](phase2/INSIGHT-CURIOSITY-ROUCHE.md) |
| 05:25 | **First whole stage of certificates in the kernel**: all 16 of k = 2, d = 31–41 (T6) | [teams/T6.md](teams/T6.md) |
| 05:33 | v20: stage 31–41 certificate bounds wired | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 05:44 | Inertia and Ronkin promoted to the strict track | [phase2/ARCHITECT-AND-REWRITES.md](phase2/ARCHITECT-AND-REWRITES.md) |
| 05:54–05:56 | T2: k = 2 acceptance of all 1,440 cells in the kernel; v21; row k = 2 trusts only stage 41–∞ certificates | [teams/T2.md](teams/T2.md) |
| 05:59 | Scrubber: k = 2 at d = 32–41 "Lean single kernel" — first certificate range with no trusted input | — |
| 06:14 | Clean main theorem "essentially complete" (outside the clean tree only kernel-checked leaves) | [phase2/BOYDCLEAN-TREE.md](phase2/BOYDCLEAN-TREE.md) |
| 06:48 | v22: k = 3 stages 44–50, 50–60 | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 07:44 | v23: k = 3 stages 60–80, 80–120 | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 07:48–07:49 | Owner: "Progress?" / "Continue don't wait, make it beautiful" — taken as approval to resume computation | [DECISIONS.md](DECISIONS.md) |
| 07:59 | Owner: "is there anything that you couldnt have done wihout my advice? Be critically brutally honest" — coordinator: no new degree proved overnight; owner's advice changed direction, not mathematics | [DECISIONS.md](DECISIONS.md) |
| 08:04 | Owner: "what have we still not formalized in lean?" | [PROOF-STATUS.md](PROOF-STATUS.md) |
| 08:24 | All 12 uniform k = 3 stages kernel-checked (T7) | [teams/T7.md](teams/T7.md) |
| 08:28–08:30 | Owner: "Get all the partial lean proofs to be full lean"; "use 2 new fable agents to try to tackle k4 … not by force but by new insight" | [runs/](runs/), part 3 |
| 08:31 | Search certifies **d = 32 for every k** (paper/program, not Lean) | part 3 |
| 08:32 | BEAUTY: the clean proof reads as one book (umbrella file, 110 strict files) | [phase2/BEAUTY.md](phase2/BEAUTY.md) |
| 08:35 | G1's whole-book cold read: 4/5 | [phase2/GRADING.md](phase2/GRADING.md) |
| 08:42 | v24: k = 3 120–∞; every uniform k = 3 stage in the kernel | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 09:01 | Reciprocal row: arithmetic layer of Theorem T formalised (661 lines); potential theory remains | [runs/THEOREMT.md](runs/THEOREMT.md) |
| 09:31 | T7: closed-form m = 4 leaf test proved sound (1024 → 90 leaves, 577 s → 49 s) — "k = 4 bottleneck broken" | [teams/T7.md](teams/T7.md) |
| 09:57 | Audit C5 resolved: all 9 adaptive stages re-run no-cache with logged trees, all PROOF OK | [runs/TREES.md](runs/TREES.md) |
| 10:01 | **BoydAssembly2 v25**: split trees fixed to the logged ones (`Trees.TsK3`, `TsK4`); 34 axiom lines standard | [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) |
| 10:05–10:17 | C11: every k = 4 stage from d = 54 re-run no-cache, 0 splits, identical counters | [runs/TREES.md](runs/TREES.md) |
| 10:13 | K45 pipeline (k = 4, 5 certificate bounds in the kernel) built; runs started; ~850 kernel-hours estimated | [runs/K45CERTS.md](runs/K45CERTS.md) |
| 10:20 | **k = 4, d = 41 proved** by Arb ("Arb-proved only … PROOF OK"); referee "sound, with fixes" at 10:36. Not in Lean | [runs/LATE-REFEREE.md](runs/LATE-REFEREE.md) |
| 10:37 | Owner asks for this archive ("big task - 5 agents") | [../README.md](../README.md) |
| 10:48 | k = 5 d = 76–77 no-cache confirmed; five k = 5 stages remain under C11 | [runs/TREES.md](runs/TREES.md) |
