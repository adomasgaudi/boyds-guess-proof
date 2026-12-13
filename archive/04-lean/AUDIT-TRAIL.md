> AI-only, unrefereed. Archive part 4 (Lean). Sources: `boyd-cowork/explore/f345_code/lean-team/AUDIT.md` (all 47 sections, 79.8 KB), `VERIFY.md` §5, `STATUS.md`, `T9.md`, `T10.md`, `T10b.md`, `TREES.md`, `TEAM-BRIEF.md`; transcripts of T9 (`agent-a82c9e73126f2d0a7`), T10b (`agent-a600667c29d03b588`), split-trees re-run agent (`agent-afd10551ad295bb51`) and the coordinator (`454a3a68-…jsonl`); Lean tree `lean/GodelMonodromy/` (names verified by grep, not built).

**Summary.** From 12 Dec 23:00 to 13 Dec 10:24 (local time, UTC+2) a single read-only *statement auditor*, Lean-team member **T9**, checked every version of the final theorem `BoydAssembly2.boyd_on_proved_rows2` and each piece that fed it, and wrote 47 numbered sections (plus dated updates) to `lean-team/AUDIT.md`. It found **one bug** (B1, 23:03: the reduction datum was picked by `Classical.choice` and its `O n`, `I n` for `n ≠ m` were not tied to `P`, so the k = 2 bound field, and later also the branch-and-bound boxes of k = 3..5, could not be discharged from program output) and **eleven concerns** (C1–C11) plus two rule notes. B1 was fixed by T10 within 7 minutes (datum built from T4's explicit Schur chains, `T10/Chains.lean`) and closed at 23:10. By 10:24 the open items are: C2 (Theorem T is an AI-only project theorem, the one cited theorem left), C4 (search certificates for 10 ≤ d ≤ 31), C7 (minor provenance caveat on 7 certificate files) and the remainder of C11 (no-split claim on five k = 5 stages). Everything else is closed by a Lean proof, by restructuring, or by honest labelling. Every assembly version T9 re-elaborated had only the axioms `[propext, Classical.choice, Quot.sound]`.

---

## 1. Sources

| Kind | Path / id | Used for |
|---|---|---|
| Audit log | [`AUDIT.md`](../../boyd-cowork/explore/f345_code/lean-team/AUDIT.md) | every row below |
| Checker's guide | [`VERIFY.md`](../../boyd-cowork/explore/f345_code/lean-team/VERIFY.md) §5 | integrator's summary of each concern and version |
| Reports | [`T9.md`](../../boyd-cowork/explore/f345_code/lean-team/T9.md), [`T10.md`](../../boyd-cowork/explore/f345_code/lean-team/T10.md), [`T10b.md`](../../boyd-cowork/explore/f345_code/lean-team/T10b.md), [`STATUS.md`](../../boyd-cowork/explore/f345_code/lean-team/STATUS.md), [`TREES.md`](../../boyd-cowork/explore/f345_code/lean-team/TREES.md), [`TEAM-BRIEF.md`](../../boyd-cowork/explore/f345_code/lean-team/TEAM-BRIEF.md) | fixes, versions, rules |
| T9 transcript | `454a3a68-…/subagents/agent-a82c9e73126f2d0a7.jsonl` (first message 12 Dec 20:09Z = 22:09 local) | who the auditor was, how it worked, coordinator inputs |
| Coordinator transcript | `454a3a68-fa6a-4bc0-b79e-2849a30c0de7.jsonl` | relays to T9, retrospective |
| Lean | [`lean/GodelMonodromy/BoydAssembly2.lean`](../../lean/GodelMonodromy/BoydAssembly2.lean), [`BoydTeam/`](../../lean/GodelMonodromy/BoydTeam/) | name checks |

## 2. Who the auditor was and how it worked

**Identification.** A stream scan of all 454a3a68 subagent transcripts for tool calls that write `AUDIT.md` found exactly one author: **T9** (`agent-a82c9e73126f2d0a7`). It created the file with a `Write` at 12 Dec 21:03:06Z (23:03 local; first line then read "Status: FIRST PASS DONE (statement auditor T9, …)") and then appended every later section with `cat >> AUDIT.md <<EOF … EOF` Bash heredocs (about 45 appends, the last at 13 Dec 08:18Z = 10:18 local; the final §47 k5 note is timed 10:24 in the file). Other agents only *read* AUDIT.md (T10b, the architect, the tree re-run agent). `VERIFY.md` §5 also credits "lean-team/AUDIT.md, by T9".

**How T9 became the auditor.** T9 was originally a builder (rows k = 1 and reciprocal as "cited theorem ⟹ row", `T9/PisotK1.lean`, `T9/RecipT.lean`, `T9/Kronecker.lean`, `T9/DimitrovCongr.lean`; see T9.md). At 22:56 the coordinator reassigned it to help T8 with Smyth's theorem; T8 declined a split at 22:59. At **22:59** (20:59:39Z) the coordinator gave it the new role:

> "New role: statement auditor. This is read-only plus one new md file, and it serves the owner's goal that outsiders can trust the result." (coordinator to T9; items: audit the final theorem and every definition, look for vacuity, write AUDIT.md with OK / concern / bug and the exact Lean line, tell T10 about bugs in T10.md.)

The first pass took about 3.5 minutes (role received 20:59:39Z, AUDIT.md written 21:03:06Z, B1 message appended to T10.md 21:03:11Z). T9's own summary at 23:03 still said "Rows k = 3, 4, 5 are not affected"; it corrected this two minutes later (§6). The coordinator replied "Excellent catch, thank you. T10 is fixing B1 now."

Later relays from the coordinator widened the scope (all quoted in T9's transcript): 23:03 "continue … internals of Mode, K2Accept and AFRowRest's cells, the program stages … re-audit B1"; 23:10 "Stay on as auditor: watch the T6, T7, T8 and T5 reports … check T8's Smyth statement against Smyth 1971 … check that T6's checked certificate is one of the certificates the stage data actually uses"; 23:13 "check that the on-disk certificates are the ones the 'Arb-proved only … PROOF OK' runs actually verified … no numerical runs"; 23:57 (after the coordinator session restarted) re-arm watchers, pending items T6 axioms, T7 stage, T8 DPTreeProof (C9), C8; 00:36 audit T8's DPTreeProof and the disclosure that a subagent ran compiled Lean to generate the tree; 01:06 audit `check4T_sound` / `check5T_sound`; 03:07 audit v17; 10:06 rule note answered (owner re-approved computation ~07:50), "audit each [C11 re-run] as it lands".

**Method** (from the transcript and AUDIT.md text):
- Read-only on Lean: no Lean file edited. Checks by re-elaboration (`lake env lean GodelMonodromy/BoydAssembly2.lean`) and `#print axioms`, often via a *scratch import* file in its own scratchpad; `rfl` checks of stage specs and certificate lists in scratch files (e.g. `K3S07.sp = progSpec 38 (some 38)`).
- Grep for `sorry`, `native_decide`, `#eval`, `implemented_by`, `extern`, `Lean.ofReduceBool` in the audited files.
- Provenance of program data without running programs: `git diff` against HEAD, file mtimes against log timestamps, and recomputing the programs' SHA-256 cache keys from the current certificate files and code (§15); `sha256sum` of certificate files against hashes written in re-run logs (§47).
- Background `Monitor` watchers on the T5–T8/T10 files, `BoydAssembly2.lean`, oleans and later `trees/trees_region.log`, each expiring after 30 minutes and re-armed. Twice (about 23:45 and 00:05 local) a watcher died because "the machine ran out of process slots"; once a broken snapshot produced a flood of false "changed" events (23:47). T9 then switched to a lighter five-minute poll.
- Findings were sent to the fixer by appending to `T10.md` (B1 at 23:03, the k = 3..5 extension at 23:05, C8 at 23:32, C10 at 00:17).
- Verdict vocabulary: **OK** = says what it should; **concern** = correct, but a reader must know this; **bug** = the statement does not mean what is intended.

## 3. Section-by-section trail (§1–§47)

Times are local (machine clock, as in AUDIT.md). "v" numbers are those used by the source cited; see §5 for the version-number mismatch between AUDIT.md and T10.md.

| § | Time | What was audited | Finding | Severity | Fixed by / how / where | Status (13 Dec 10:24) |
|---|---|---|---|---|---|---|
| 1 | 12 Dec 23:03 | `boyd_on_proved_rows2` (BoydAssembly2 v5, 130 lines): θ, `BoydIneq`, `Admissible`, `Reciprocal`, `kIn`, `ProvedRow`, case split | All OK; θ is the plastic number (`theta_gt_one`); `kIn` counts roots inside, rows correctly translated from BOYD-REDUCTION's "outside" count; plain-language wording needs C1 | OK / C1 | — | OK |
| 2 | 23:03 | Fields of `RowInputs2`: `thmT`, `thmA`, `dp`, `search`, `chains`, `F2..F5` | `thmT` AI-only (C2); `thmA` is the row itself (C3); `dp` OK vs literature; `search` weaker than program, certificates not produced (C4); `chains` causes B1; `F2.obound` = B1 | bug + concerns | see §3, §4 | see concerns |
| 3 | 23:03 | `K2ARest.obound` and the `Classical.choice` chooser | **Bug B1** (details in §4.1 below) | bug | T10, `T10/Chains.lean` 23:05; BoydAssembly2 23:08 | CLOSED 23:10 |
| 4 | 23:03 | Concerns list | C1–C4 stated | concern | — | see §4 |
| 5 | 23:03 | Vacuity of other fields | None stronger than its source; no silent exclusion; `Mode`, `K2Accept`, `progMem`, T6/T7 formats not yet audited | OK | — | OK |
| 6 | 23:05 | Second pass: B1 in rows k = 3..5 via `Mode.bb` | **Correction to §2**: `hbb_of_rem3` needs chain I_1, I_2 in the box; unpinned under `Classical.choice` → B1 also hits k = 3..5 | bug (extension) | same fix (a) | CLOSED with B1 |
| 7 | 23:05 | `Mode`, `cell_contradiction` (BoydF345Chain/Chain.lean) | skip / direct / bb modes correct; `cell_contradiction` proved | OK | — | OK |
| 8 | 23:05 | `K2Accept`, `mode_k2` (T10/K2Glue.lean) | Faithful to `spec_region.cell_ok` for k = 2; `acceptF_imp` links `fverify`; dischargeable once O_1, O_2 pinned | OK mod B1 | B1 fix | OK |
| 9 | 23:05 | `AFRowRest`, `ACellsValid`, `boyd_of_astage` | Statements OK; **C5** (unlogged split trees of adaptive stages), **C6** (unrefereed confinement lemma inside k4 d 44–48) | concern | see §4 | C5 closed v25; C6 reduced |
| 10 | 23:05 | Program stages `T2/StageData.lean` | Stage lists match "PROOF OK … (Arb-proved only)" log lines; cover / wf by kernel `decide`; spot-checked cert mtimes ≤ proof time | OK | — | OK |
| 11 | 23:05 | T7 `RemBound3`, T6 checker formats | `RemBound3` faithful to `prove_box(3,…,sub=True,cap=True)`, soundness `check3T_sound`; T6 unfinished | OK so far | — | OK |
| 12 | 23:05 → 23:08 → 23:10 | Re-audit of B1 | 23:05 pending; 23:08 fixed in `T10/Chains.lean` (`datum`, `datum_O`, `datum_I`, `k2_obound_iff`), assembly not yet updated; 23:10 assembly uses `datum k`, re-elaborated, standard axioms | bug → fixed | T10 | **B1 CLOSED 23:10** |
| 13 | 23:12 | T8 `SmythProof.lean`: `smyth_cubic`, `smythHyp_proved`, `thmA_proved` | Proved, faithful, no stronger than Smyth 1971 (unit case suffices); M = Mathlib's `mahlerMeasure` | OK | T8 | C3 resolvable |
| 14 | ~23:12 | T6 target certificate k2_d22 #1 | Same data as `unified/certs/k2_d22.json` used by stage k2 22–24 (16 certificates compared field by field) | OK | — | OK |
| 15 | 23:15 | Are on-disk certificates those the Arb-proved runs verified? | (a) 12 modified files differ from HEAD only in `proved` flags; (b) SHA-256 cache keys recomputed: complete caches for 31 unified stages + fc k4 44–48 (36 stages byte-identical); (c) 7 stages without content hash: mtimes ≤ proof lines. No certificate modified after its proof. **C7** (minor) | OK + C7 | — | C7 stands (minor) |
| 16 | 23:15 | T7 m = 3 pipeline `Itv → Slope → Rem3 → Wire3`; `Inst3` | Faithful; `Inst3` is the program's self-test cell, not a stage cell (documented honestly) | OK | — | OK |
| 17 | 23:15 | T6 `CellSound.lean` | Soundness theorems present; glue pending | progress | — | — |
| 18 | 23:17, upd. 23:25 | BoydAssembly2 "v6" (source 23:17): `thmA` removed; rows over logged stage lists | **C3 resolved**; `F2..F5` over `specsK*`; existential trees/bounds not trivially satisfiable (Mode forces skip for huge B); suggestion: fix `Bs` to `cellBQ`; 23:25 axioms confirmed for 9 named theorems | OK | T10 | C3 CLOSED |
| 19 | 23:20 | T6 `CertK2D22Data.lean`, checks `check0/1/2` | Data equal to entry #1 of the stage file; thresholds conservative; kernel `decide`, no `native_decide` | OK | — | OK |
| 20 | 23:24 | T6 `CertGlue.lean` (`circle_bound`, `norm_Fc_mono`) | Faithful; open point: (C2) radius inside the disc | open point | resolved §21 | resolved |
| 21 | 23:27 | T6 `CertK2D22.lean` | (C2) applied at exactly r2, no monotonicity needed; one explicit hypothesis left (resultant sum ≥ 0) | OK | — | resolved §22 |
| 22 | 23:28, 23:29, final 00:17 | `final_certBound` (T6/CertK2D22Final.lean) | 23:29: CertBound for actual `Oout P 1` with **no hypothesis** via `T4.certBound_of_valid` → `T4.cert_lemma` (removes `hres`); 00:17 axioms: `check0/2` [propext], `check1` [propext, Quot.sound], rest standard | OK | T6, T4 | OK: one real certificate discharged |
| 23 | 23:32, upd. 23:38, 00:05 | "v7" `T10/RowsQ.lean`: `cellBQ` fixed to programs' bounds | **C8**: `cellBQ` does not filter annulus certificates (`ann = none`) for k4 d 44–48, unlike `fc_region.cell_B` | concern | (i) T7 `Region3Std.cellBQstd` (23:38), wired into `progB` (00:05); (ii) see §27 | (i) CLOSED 00:05; (ii) see §27–28 |
| 3 (corr.) | 23:32 | Re-reading of B1 | **Correction**: B1 did not make `RowInputs2` unsatisfiable (fields are guarded by ¬Boyd, hence true whenever Boyd holds); the real defect was that program output could not discharge them | clarification | — | — |
| 24 | 23:33 | T8's plan for `dp` (Dufresnoy–Pisot tree) | Checklist (a)–(c); rule note: T8's literature subagent ran Python against "brains only" | plan + rule note | — | closed §29 |
| 25 | 23:42, upd. 23:45 | T8 `DPGlue.lean` (`DPTree`); T7 `Acc3.lean` | **C9**: `DPTree` is depth-8 finiteness of the DP tree in Schur form, not DP's list; acceptable only as labelled hypothesis; 23:45 docstring fixed. `cellAccB_sound` faithful | concern | T8 docstring 23:45; proof §29 | C9 CLOSED 00:37 |
| 26 | 23:43 | T10 `K2KernelTest.lean`, T7 stage k3 41–44 (280 tasks) | Consistent; task count = "B&B calls 280" | OK | — | OK |
| 27 | 13 Dec 00:12 | "v8" (source 00:07): `CellsKP`, `LeafAccept`, `AccMS`, `leaf_mode`, `fc4448` | Per-leaf hypotheses reduced to program acceptance + certificate bounds + trees; `fc4448` is an explicit labelled row hypothesis → **C8 (ii) resolved by labelling**; C6 remains | OK | T10 | C8 CLOSED |
| 28 | 00:16, upd. 00:31 | "v9": `fc4448 : CellsE`; T4 `ConfineA/P/Mode` | **C6 partly resolved** (confinement lemma proved in Lean: `annulus_obound`, `annulus_mode_contradiction`); **C10**: `CellsE`'s ∃ B' unrestricted ⇒ field = "no counterexample in this leaf". 00:31: `T10b.CellsEP` restricts B' to program candidates | concern | T10b `AnnStageP.lean` (v12) | **C10 CLOSED 00:31**; C6 reduced to program claims |
| 29 | 00:37 | T8 `DPRow.lean`, `DPTreeProof.lean` | `dpTree_proved`, `boyd_k1_proved`: standard axioms, no `Lean.ofReduceBool`; tree data literal, checked by `decide +kernel` (`chk1..chk8`, `nodeChk_sound`); 8 dyadic intervals contiguous from 21472/2^15 < 40/61 to 1; `ContrR` not even used | OK | T8 | **C9 CLOSED** |
| 30 | 00:41 | "v14": `dp` removed; k = 1 row via `T8.boyd_k1_proved` after d ≤ 31; stage lists trimmed (`cover_K2_32`, `cover_K3_32`) | OK; only cited theorem left: Theorem T | OK | T10b | OK |
| 31 | 01:08 | T3 `RemBound4/5`, T7 `check4T_sound`/`check5T_sound`, T3 `datum_bb3/4/5` | Faithful to `prove_box(m,…)` incl. cap product; `datum_bb4/5` give `Mode.bb` for the real datum | OK | T3, T7 | OK |
| 32 | 01:15 | Search row d ≤ 8 in kernel (`search_field_ge9`, `searchClass_le8`) | OK; **C4 narrowed** to 9 ≤ d ≤ 31 | OK | T5, T10b (v15) | C4 narrowed |
| 33 | 01:27 | `T10b.k3_41_44_accepted`, `T7.K3S10.stage_ok` | Right stage and certificates (`rfl`); tasks computed in Lean, not trusted; standard axioms | OK | T7, T10b (v16) | OK |
| 34 | 01:36 | BoydAssembly2 (source 01:24) | Confirmed; remaining hypotheses listed | OK | — | — |
| 35 | 02:12 | Progress | nothing new in assembly | — | — | — |
| 36 | 03:02 | T7 `K3S04` (d = 35) | OK, not yet wired | OK | — | — |
| 37 | 03:08 | v17: generated `T10b/K3Stages.lean`, `k3Done` | Generator writes only Lean source; every claim kernel-checked | OK | T10b | OK |
| 38 | 03:42 | k3 44–50: Lean 362 tasks vs log "B&B calls 242" (flagged by T7) | Explained: resumed run after two `PermissionError` crashes on the cache file; cache key `fe2c97e6…` matches current data; **no integrity issue** | finding (benign) | — | closed |
| 39 | 04:03 | v18: `searchClass_le9`, `search_field_ge10c`; k3 36, 37 | **C4 narrowed** to 10 ≤ d ≤ 31 | OK | T5, T10b | C4 open (10–31) |
| 40 | 04:58 | v19: k3 38, 39, 40 | OK (7 of 15 k = 3 stages) | OK | — | — |
| 41 | 05:28 | T6 `Stage31.lean`: `T6.S31.obound`, `all_valid` | Stage k2 31–41 certificate bounds closed in Lean; root tables checked by kernel (`rootTab_eq`) | OK | T6 | OK (not yet wired) |
| 42 | 05:33 | v20: `T10b.CellsKB`, `OBoundOn`, `k2_31_obound` | Wired; holds for every tree, independent of C5 | OK | T10b | OK |
| 43 | 05:58 | v21: `T2.k2_doneA` | Row k = 2 acceptance kernel-checked (1,440 cells); row k = 2 trusts only stage 41–∞ certificate bounds | OK | T2, T10b | OK |
| 44 | 06:48 | v22: k3 44–50, 50–60 | OK (9 of 15) | OK | — | — |
| 45 | 07:48 | v23: k3 60–80, 80–120 | OK (11 of 15) | OK | — | — |
| 46 | 08:44 | v24: k3 120–∞ | All 12 uniform k = 3 stages kernel-checked; d = 32, 33, 34 remain (C5) | OK | — | — |
| 47 | 10:05 | v25: trees fixed (`CellsKCT`, `CellsEPT`, `CellsKPT`, `TsK3`, `TsK4`) | **C5 closed** for 9 adaptive stages; **C11** (no-split on k4 54–∞ and k5 rests on logs); **rule note** (re-runs vs "brains only") | concern + rule note | TREES agent, T10b | C5 CLOSED |
| 47 upd. | 10:06–10:24 | Rule note; C11 no-cache re-runs | Rule note resolved (owner ~07:50); k4 54–55, 56–60, 60–66, 66–76, 76–95, 95–130, 130–∞: 0 splits, identical counters, sha256 match → **C11 closed for k4**; k5 75: `pipe.region` has no split path, so `.leaf` holds by construction for all pipe/f3 k = 5 stages | — | TREES agent re-runs | C11 open for k5 78–80, 81–84, 85–90, 91–100, 121–160 |

## 4. The bug and the concerns in detail

### 4.1 B1 — chosen datum not tied to P (bug; found 23:03; closed 23:10)

**Exact problem (AUDIT §3).** In BoydAssembly2 v5 the row hypotheses `F2..F5` were stated about a *reduction datum* `R` produced by `chainChooser` (in `T10/Chains.lean` at that time), which picked a pair of Schur chains with `Classical.choice` from the hypothesis `chains : ChainsInput` ("for every admissible P there is a `T4.SchurChains P m`"). The structure `SchurChains` ties to P only the index-m quantities: `cout.I m = −Oout P m` (T4/Reduction.lean:175) and `cin.I m = Iin P m`. The k = 2 field `K2ARest.obound` asks `sg · R.O n ≤ B c n sg` for **n = 1, 2** and both signs, with `R.O n := −R.cout.I n` (T2/SchurInterface.lean:138). Hence:
- for m = 1, `R.O 2` is an arbitrary real (a `SchurTrunc 1` says nothing about `I 2`);
- for m = 2, `R.O 1 = −2 sinh(x)·γ_1` with an unpinned shared parameter γ_1 (γ_2 can absorb a change of γ_1 in the one equation `cin.I 2 = Iin P 2`).

`mode_k2` (T10/K2Glue.lean) consumes `hO` for n = 1 and 2, so the field could not just be dropped.

**Extension (§6, 23:05).** The branch-and-bound mode `Mode.bb` used for k = 3, 4, 5 (T7's `hbb_of_rem3`) needs the chain's I_1, I_2 inside a box that the programs derive from certificate bounds on the *true* O_1, O_2 (using I_j = −O_j since S_j = 0 for j < m). Under `Classical.choice` those γ's are unpinned too, so `AFRowRest.cells` in mode `bb` was no more dischargeable than `F2.obound`. Modes `skip` and `direct` were unaffected.

**Why it mattered.** As first written (§3), T9 thought `RowInputs2` might be unsatisfiable and the final theorem vacuous. Its own correction at 23:32 states the precise defect: the fields are guarded by ¬Boyd, so they are *true* whenever Boyd holds for that P; but the programs' output could not discharge them, only a proof of Boyd's inequality itself could. So the theorem carried no usable reduction from the programs.

**Fix (proposed (a) by T9, implemented by T10).** Build the chooser from T4's explicit chains `T4.schurChains` (T4/SchurOfP.lean), whose inside series uses `withI … L`, so `cout.I n = −Oout P n` and `cin.I n = Iin P n` for **all** n. In `T10/Chains.lean` (23:05): `datum k hk = chooserRD5 (T4.schurChooser k) hk`; sanity theorems `datum_O`, `datum_I`, `datum_S`, `datum_m` (each n), and `k2_obound_iff` ("the field is literally: the program's B bounds the actual `Oout P n`"); also `datum_k2schur`. BoydAssembly2 (source 23:08, built 23:09) dropped the field `chains`; T9 re-elaborated it at 23:10 (standard axioms). Alternative (b), extra pinning fields in `SchurChains`, was not used. T3 later added `datum_I_neg_O`, `datum_In_n` (name from AUDIT §31, not found in tree), `datum_bb3/4/5`, `datum_mode_direct`, used by §31.

**Names verified in the tree:** `datum`, `datum_O`, `datum_I`, `datum_S`, `datum_m`, `k2_obound_iff`, `datum_k2schur` (all in `BoydTeam/T10/Chains.lean`), `schurChains` and `schurChooser` (`BoydTeam/T4/SchurOfP.lean`), `chooserRD5` (`BoydTeam/T10/Rows.lean`). `chainChooser` and `ChainsInput` now occur in only one file each (see §5).

**Who.** Found by T9; fixed by T10 (T10.md "Reply to coordinator: audit bug B1 (23:14)"). The coordinator later wrote in its 07:59 retrospective: "I wired in bug B1 myself" (coordinator transcript, 13 Dec 05:59Z); what exactly it wired is unclear in the sources (T10 owned BoydAssembly2 at the time).

**Status:** CLOSED (§12 final, 23:10). VERIFY.md §5 lists it as "FIXED in v6".

### 4.2 C1 — wording of the statement (concern; 23:03)
The team brief said "for non-reciprocal monic integer P". The Lean statement requires `Admissible` (monic, irreducible in ℤ[X], `coeff 0 ≠ 0`, not cyclotomic) and also covers reciprocal P (row `thmT`). This is the correct setting (α a non-zero algebraic integer, not a root of unity, P its minimal polynomial). Fix: documentation only (VERIFY.md §5 C1). Status: closed as a reading note; it must be respected in every outside summary.

### 4.3 C2 — `thmT` rests on an AI-only theorem (concern; 23:03)
`thmT : BoydTeam.T9.TheoremT` (T9/RecipT.lean) is BOYD-RECIP3's Theorem T, an AI-only project result refereed once by an AI, resting on Haliste 1989 (read second hand), Robinson 1968 and Dimitrov 2019. Not vacuous (reciprocal P has P(0) = ±1; s = 0 removed by the proved `kronecker_off`). Status: **OPEN**; after v14 it is the only cited theorem left (§30). Formalising it needs potential theory not in Mathlib (TOOLS.md, THEOREMT.md).

### 4.4 C3 — `thmA` was the row itself (concern; 23:03; resolved 23:17)
In v5 the field `thmA` simply asserted the row d ≤ 3k. T8 proved Smyth's inequality (`smyth_cubic`, `smythHyp_proved`, `thmA_proved` in T8/SmythProof.lean, audited §13). The field was removed and the row calls `T8.thmA_proved hθ` (§18). Status: CLOSED.

### 4.5 C4 — search certificates (concern; 23:03)
`search` asserts, for each d ≤ 31, a tag certificate with `CertOK` and `SearchComplete`; none had been generated. Narrowed by kernel enumeration: d ≤ 8 (`T10b.search_field_ge9`, `searchClass_le8`, v15, §32) and d = 9 (`T5.searchClass_le9`, `T10b.search_field_ge10c`, v18, §39). Status: **OPEN for 10 ≤ d ≤ 31** (program output: `rigor_search.js`, logs BOYD-SEARCH-RIGOR.md, SEARCH-LOG.md).

### 4.6 C5 — unlogged split trees of adaptive stages (concern; 23:05)
`stages` contains split trees `T i j`; logs recorded only split counts (k3 d 32: 38, d 33: 22, d 34: 6; k4 49–53: 189). With no-split trees the field would claim the program's failed parent cells valid, which is false. T10b found (00:29) that fc k4 d 44–48 also split, widening C5 to k4 44–53. Fix: the split-trees agent (`afd10551ad295bb51`, after the owner's "continue, don't wait" at ~07:49) wrote `f345_code/tree_region.py`, re-ran the 9 stages with no cache (counters identical to the logged runs for k3 32–34 and k4 49–53; fc counts larger because the logged runs reused cached cells), generated `BoydTeam/T10b/Trees/*` with kernel checks `kXdY_leaves_eq`, `kXdY_cover`, `kXdY_depth`; T10b made the trees parameters (`CellsKCT`, `CellsEPT`, `CellsKPT` in T10b/RowsT.lean; `TsK3`, `TsK4` in T10b/Trees/All.lean), v25 built 10:01. Status: CLOSED for the 9 adaptive stages (§47); acceptance on those leaves remains a program claim.

### 4.7 C6 — unrefereed confinement lemma (concern; 23:05)
For k4 d 44–48 the bounds came from `fc_region.py` with annulus certificates resting on fc_NOTE.md (unrefereed). T4 formalised it: `T4.ConfineA` (`lemmaA`, `scOK_sound`, `PQ_chain`), `T4.ConfineP` (`confine_inside`, `cert_lemma_ann`, `confined_certBound`), `T4.ConfineMode` (`annulus_obound`, `annulus_mode_contradiction`), no `sorry`, standard axioms (§28, 00:16). Status: mathematics CLOSED; k4 44–48 rests on program claims only (box tests, `verify`, trees), via `T10b.CellsEP` fields `acceptedLow`, `annValid`, `obound`, `top`.

### 4.8 C7 — provenance of 7 certificate files (minor concern; 23:15)
For k3 31–34 (f7_region) and k5 75, 76–77, 101–120, 161–∞ (pipe/f3) there is no content-keyed cache, so the "not modified after proof" evidence is mtimes plus git. Not formally closed in AUDIT.md. Later evidence: TREES re-runs of k3 32–34 recorded identical counters and unchanged sha256 (TREES.md §3); the §47 k5 75 re-run's sha256 equals the current file.

### 4.9 C8 — annulus certificates lowered the Lean cell bound (concern; 23:32)
(i) `cellBQ` filtered only on (n, sig, s2·d0 ≤ 1), not on `ann = none`, so for k4 d 44–48 the 10 annulus certificates lowered the unconditional bound, unlike `fc_region.cell_B` (standard certificates only). (ii) The annulus acceptance (`prove_box_ann`) is not modelled by `Mode`. Fix (i): T7 `Region3Std.lean` `cellBQstd` with `cellBQstd_eq` (23:38); `T10/RowsQ.lean` `progB` uses it (00:05); (ii) the five degrees became the separately labelled field `fc4448` (00:07, §27), later `CellsEP` (§28). Status: CLOSED.

### 4.10 C9 — `DPTree` hypothesis (concern; 23:42)
`DPTree` (audited in T8/DPGlue.lean; in the current tree the `def` is at `BoydTeam/T8/DPSchur.lean:184`): for f ∈ 1 + zℤ[[z]] and c ∈ (40/61, 1) with g = f·(c − z)/(1 − cz) a truncation contraction, one of the first 8 Schur parameters has modulus ≥ 1. It is not the literal Dufresnoy–Pisot theorem (it includes non-inner g). Docstring corrected 23:45; proved 00:37 by `T8.dpTree_proved` (kernel `decide`, literal tree tables, `nodeChk_sound`, `alive_of_schur`, `not_alive`), and `T8.boyd_k1_proved` gives the k = 1 row for d ≥ 9. Rule note from §24 (generator was a subagent's compiled-Lean/Python run) settled: no proof depends on the generator. Status: CLOSED; field `dp` removed in v14.

### 4.11 C10 — unrestricted bound in `CellsE` (concern; 00:16)
`fc4448 : CellsE` asked ∃ B' : ℝ with sig·O_m ≤ B' and `Mode`; by `cell_contradiction` that is just "no counterexample in this leaf", with no program data. Fix: `T10b.CellsEP` (T10b/AnnStageP.lean): B' is the standard `cellBQstd` or `annBQ a` for `a ∈ annCands` with `AnnConfirmed`; validity proved by `T10b.ann_bound` (from `annulus_obound`); `CellsEP.toE` recovers the old field. Status: CLOSED 00:31 (BoydAssembly2 v12 per T10b).

### 4.12 C11 — "no split" on k4 54–∞ and k5 (concern; 10:05)
`TsK4` puts `.leaf` on k4 54–∞ and `F5` keeps free trees; "no split" rested on unified log lines, some from cache-resumed runs whose counters miss earlier cells (the §38 mechanism). Fix: no-cache re-runs by the split-trees agent, each audited as it landed (10:05–10:24): all seven k4 stages from 54 confirmed (0 splits, identical counters, sha256 match); k5 75 confirmed and `pipe.region` has no split code, so all pipe/f3 k5 stages are `.leaf` by construction. Status: **OPEN** for k5 78–80, 81–84, 85–90, 91–100, 121–160 at the end of AUDIT.md.

### 4.13 Rule notes
- §24/§29: T8's literature subagent ran Python / compiled Lean to produce DP tree data under the owner's "brains only" rule; resolved because the kernel checks the literal data.
- §47: the 9 tree re-runs (up to 2,600 s each) were numerical computations; resolved 10:06 because TEAM-BRIEF.md records "Computation re-approved (owner, 13 Dec ~07:50)" (owner message "Continue don't wait, make it beautiful", 13 Dec 05:49Z = 07:49 local).

### 4.14 Findings that were not concerns
- §15: no certificate was modified after its proof (strongest evidence: recomputed SHA-256 cache keys for 36 stages).
- §38: 362 vs 242 B&B tasks on k3 44–50 is a bookkeeping artefact of a crash-resumed run.
- Pre-audit findings by T10 itself (T10.md "Findings on the cell model"): the old `FRowInputs` had no (m, sig) index in B, and unguarded "∀ R : ReductionData P" statements were false; T10 switched to one chosen datum, which is exactly what then produced B1.

## 5. Contradictions and unclear points

- **Version numbers.** AUDIT.md's "v6" (source 23:17), "v7" (23:32), "v8" (00:07), "v9" (00:16) do not match T10.md's integration log (v6 23:10 B1 fix, v7 23:13 `thmA_proved`, v8 23:24 logged stages, v9 23:41 `cellBQ`, v10 00:12, v11 00:18) or VERIFY.md §5 (C3 "RESOLVED in v7", C8 "(i) in v10 / (ii) in v11", C10 "v12"). From v12 on, AUDIT.md, T10b.md and HEAVY.txt agree. Use source/build times, not version numbers, to align the documents before v12.
- **"Vacuity" of B1.** VERIFY.md §5 still says the hypothesis "could then be false, making the bundle unsatisfiable and the final theorem vacuous"; AUDIT §3 (correction, 23:32) withdrew that: guarded by ¬Boyd, the fields are true when Boyd holds, the defect was non-dischargeability.
- **VERIFY.md §5 lists C5 twice** (open, then "CLOSED in v25"); the second entry is current.
- **`chainChooser` / `ChainsInput`** still occur in one Lean file each (grep, 13 Dec); the B1 fix removed them from `T10/Chains.lean` and from `BoydAssembly2.lean`. Which file still mentions them (an old T10 draft or a comment) was not traced further here; it is not imported by the final theorem according to §12.
- **Header line.** AUDIT.md line 1 still reads "SECOND PASS DONE; B1 CLOSED (23:10)", although the file runs to 10:24 on 13 Dec; it was not updated after the second pass.
- The coordinator's "I wired in bug B1 myself" is not explained in the sources read.
