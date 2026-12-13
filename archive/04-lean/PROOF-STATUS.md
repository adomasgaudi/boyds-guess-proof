> AI-only, unrefereed. Archive part 4 (Lean). Sources: `lean/GodelMonodromy/BoydAssembly2.lean` (v25, built
> 13 Dec 10:01 local), `lean/GodelMonodromy/BoydClean/**` (read 13 Dec ~10:50 local), `lean-team/STATUS.md`,
> `lean-team/VERIFY.md`, `lean-team/T*.md`, `TREES.md`, `THEOREMT.md`, `K45CERTS.md`. Nothing was built for this
> archive: build and axiom outcomes are the ones the integrator and the rewriters logged.

# Proof status: the definitive table (as of 13 Dec 2026, ~10:50 local)

**Summary.** Boyd's guess is *not* proved in Lean. There are two final theorems, both conditional on a named
bundle of hypotheses (Lean `structure` fields / `def`s, never `axiom`s; `#print axioms` reports only
`[propext, Classical.choice, Quot.sound]` in both, per the build logs):

| Tree | Final theorem | Hypothesis bundle | Build (logged) |
|---|---|---|---|
| Team tree (phase 1) | `BoydAssembly2.boyd_on_proved_rows2 : θ³ = θ + 1 → RowInputs2 θ → Admissible P → ProvedRow P → BoydIneq θ P` ([BoydAssembly2.lean](../../lean/GodelMonodromy/BoydAssembly2.lean)) | `RowInputs2 θ`: `thmT`, `search`, `F2`, `F3`, `fc4448`, `F4`, `F5` | v25, 13 Dec 10:01, 34 axiom lines all standard (STATUS.md) |
| Clean tree (phase 2) | `BoydClean.mainTheorem : (∃ trees, TrustedInputs trees) → MainTheoremStatement` ([MainTheorem.lean](../../lean/GodelMonodromy/BoydClean/MainTheorem.lean)) | `TrustedInputs trees`: `potentialTheory`, `searchOutput`, `standardCertificates`, `annulusCertificates`, `leavesAccepted`, `annulusLeavesAccepted`, `annulusTopAccepted` ([TrustedInputs.lean](../../lean/GodelMonodromy/BoydClean/Appendix/TrustedInputs.lean)) | BEAUTY round 10 (13 Dec morning): umbrella + 12 CrossCheck + 13 Explore modules exit 0, standard axioms, no sorry (phase2/BEAUTY.md) |

Both theorems cover the same rows (`ProvedRow P`): `P` reciprocal; `|P(0)| ≥ 2`; `d ≤ 31`; `d ≤ 3k`; `k = 1`;
`k = 2`; `k = 3`; `k = 4 ∧ d ≥ 44`; `k = 5 ∧ d ≥ 75` — with `P` monic, irreducible, `P(0) ≠ 0`, non-cyclotomic
(`Admissible`), `d = deg P`, `k = kIn P` = number of roots in `|z| < 1`. **Not covered by any Lean row (and not
claimed proved on paper either):** `k = 4, 32 ≤ d ≤ 43`; `k = 5, 32 ≤ d ≤ 74`; `k ≥ 6` with `3k < d`, `d ≥ 32`.

**How to read "fully kernel-checked".** The final theorems take the whole bundle at once, so formally *every*
row is conditional on *every* field. The column "standalone?" says whether a separate theorem exists that proves
that row with no hypothesis at all (then the row is genuinely unconditional in Lean). "Pieces kernel-checked"
means the trusted program output was re-done inside the kernel for that part, and the bundle no longer asks it,
but the row still sits inside the conditional final theorem.

## The table (team tree, BoydAssembly2 v25)

| # | Row (k, d-range) | Status | Lean theorem(s) | File(s) | Still rests on (exact field) |
|---|---|---|---|---|---|
| 1 | `|P(0)| ≥ 2` (non-unit), all d | **PROVED, standalone, no hypothesis** | `BoydAssembly.boyd_of_not_unit` | [BoydAssembly.lean](../../lean/GodelMonodromy/BoydAssembly.lean) | — |
| 2 | `d ≤ 3k` (Smyth's Theorem A), non-reciprocal unit P | **PROVED, standalone** (Smyth's `M(P) ≥ θ` formalised) | `BoydTeam.T8.thmA_proved` | [T8/SmythProof.lean](../../lean/GodelMonodromy/BoydTeam/T8/SmythProof.lean) (+ SmythCore, SmythBlaschke, Row) | — |
| 3 | `k = 1`, d ≥ 9 (used for d ≥ 32) | **PROVED, standalone** (audit C9 closed, v14) | `BoydTeam.T8.boyd_k1_proved`; DP tree depth 8 below 61/40 `BoydTeam.T8.dpTree_proved` (`decide +kernel`) | [T8/DPRow.lean](../../lean/GodelMonodromy/BoydTeam/T8/DPRow.lean), [T8/DPTreeProof.lean](../../lean/GodelMonodromy/BoydTeam/T8/DPTreeProof.lean) | — |
| 4 | all k, `d ≤ 9` (non-reciprocal unit) | **PROVED, kernel enumerator** (v15 d ≤ 8, v18 d ≤ 9) | `BoydTeam.T5.searchClass_le9` + `BoydAssembly.boyd_of_search`; glue `BoydTeam.T10b.search_field_ge10c` | [T5/SearchSmall.lean](../../lean/GodelMonodromy/BoydTeam/T5/SearchSmall.lean), [T10b/SearchLe9.lean](../../lean/GodelMonodromy/BoydTeam/T10b/SearchLe9.lean) | — (but delivered through the bundle's search glue) |
| 5 | all k, `10 ≤ d ≤ 31` | **CONDITIONAL**: Newton, scaling, reductions, start-up check on ρ, survivor classification PROVED (`T5.search_field_of_certs`) | `BoydTeam.T10b.search_field_ge10c`, `BoydTeam.T5.search_field_of_certs` | [T5/Rho.lean](../../lean/GodelMonodromy/BoydTeam/T5/), [T5/SearchCert.lean](../../lean/GodelMonodromy/BoydTeam/T5/SearchCert.lean) | `RowInputs2.search`: per d a tag list with `T5.CertOK d cert = true` (Lean-checkable) **and** `T5.SearchComplete d (rhoTab d) …` (completeness = output of `rigor_search.js`). Audit C4: the tag certificates have not been generated. |
| 6 | reciprocal P, all d | **CONDITIONAL on Theorem T** (an AI-only project result, audit C2). Kronecker + the row argument PROVED | `BoydTeam.T9.thmT_input'` | [T9/Kronecker.lean](../../lean/GodelMonodromy/BoydTeam/T9/Kronecker.lean) | `RowInputs2.thmT : BoydTeam.T9.TheoremT` (cites BOYD-RECIP3.md §4.4, Haliste 1989, Robinson 1968, Dimitrov 2019) |
| 7a | `k = 2`, d = 32..40 (stage 31–41) | **Pieces fully kernel-checked**: acceptance of all cells (v21, T2 `k2_doneA`) and the 16 certificate bounds of `k2_d31.json` (v20, T6 `S31.all_valid` → `T10b.k2_31_obound`) | `BoydTeam.T2.k2_doneA`, `BoydTeam.T10b.k2_doneO`, `BoydTeam.T10b.CellsKB.toP`, `BoydTeam.T2.boyd_of_AFRow` | [T2/K2Accept.lean](../../lean/GodelMonodromy/BoydTeam/T2/K2Accept.lean), [T10b/K2Stage31.lean](../../lean/GodelMonodromy/BoydTeam/T10b/K2Stage31.lean), [T6/Stage31.lean](../../lean/GodelMonodromy/BoydTeam/T6/Stage31.lean) | Nothing for this stage, but no standalone theorem: the row is reached through `F2`, whose `obound` field is still asked on stage 41–∞. (d = 41 lies in both stages 31–41 and 41–∞; which stage the row proof uses for d = 41 was not checked for this archive.) |
| 7b | `k = 2`, d ≥ 41 (stage 41–∞) | **CONDITIONAL on 48 certificate bounds**; acceptance kernel-checked (v21) | same as 7a | [T6/Stage41.lean](../../lean/GodelMonodromy/BoydTeam/T6/Stage41.lean) (T6's kernel check, not wired into v25) | `F2.obound` on stage 41–∞: (C0)–(C2) for the 48 certificates of `k2_d41.json` (Arb, `verify.py`). No split trees needed (k = 2 had no splits). |
| 8a | `k = 3`, d = 35..∞ (12 uniform stages) | **Acceptance fully kernel-checked** (v17–v24: T7 `K3S04`…`K3S15` `stage_ok`, bridge `T10b.stage_leafAccept3`) | `BoydTeam.T10b.k3_done` (list `T10b.k3Done`), `BoydTeam.T10b.CellsKC.toP` | [T10b/K3Stages.lean](../../lean/GodelMonodromy/BoydTeam/T10b/K3Stages.lean), [T10b/Stage3Bridge.lean](../../lean/GodelMonodromy/BoydTeam/T10b/Stage3Bridge.lean), [T7/K3S04..K3S15](../../lean/GodelMonodromy/BoydTeam/T7/) | `F3.obound`: the certificate bounds of every k = 3 stage (Arb). T2 is moving these into the kernel (13 Dec 10:30: stage d = 35 certificates #0, #2–#7 valid, #8–#11 building, #1 re-planned). |
| 8b | `k = 3`, d = 32, 33, 34 (adaptive stages) | **CONDITIONAL**; split trees now FIXED to logged no-cache re-runs (v25, C5 closed), leaves kernel-checked equal to logged leaves | `BoydTeam.T10b.Trees.TsK3`, `T10b.CellsKCT` | [T10b/Trees/K3D32..34.lean](../../lean/GodelMonodromy/BoydTeam/T10b/Trees/), [T10b/RowsT.lean](../../lean/GodelMonodromy/BoydTeam/T10b/RowsT.lean) | `F3.accepted` on these three stages (program's acceptance of each leaf; T7 queued these after k4) and `F3.obound`. |
| 9a | `k = 4`, d = 44..48 (annulus certificates) | **CONDITIONAL**; confinement lemma (fc_NOTE Lemmas A, B) PROVED (T4 `annulus_obound`), validity of the annulus bound PROVED (`T10b.ann_bound`), bound restricted to program candidates (C10, v12); trees fixed (v25) | `BoydTeam.T10b.boyd_k4_4448`, `T10b.CellsEP.toE` | [T10b/AnnStageP.lean](../../lean/GodelMonodromy/BoydTeam/T10b/AnnStageP.lean), [T4/ConfineA, ConfineP, ConfineMode](../../lean/GodelMonodromy/BoydTeam/T4/) | `fc4448 : T10b.CellsEPT …`: `acceptedLow` (program test for m < 4), `annValid` (Lemma B per annulus certificate), `obound` (standard certificate bounds), `top` (m = 4 at the configuration; not yet derived from a box-level program claim). |
| 9b | `k = 4`, d ≥ 49 | **CONDITIONAL**; trees fixed (tree of 49–53; "no split" on 54–∞ rests on log lines) | `BoydTeam.T2.boyd_of_AFRow` via `F4.toP` | [T10b/RowsT.lean](../../lean/GodelMonodromy/BoydTeam/T10b/RowsT.lean), [T10b/Trees/K4D49.lean](../../lean/GodelMonodromy/BoydTeam/T10b/Trees/) | `F4 : T10b.CellsKPT …`: `accepted` (T7's k4 stage 54–55 `K4S06` was building at 09:35), `obound` (K45 agent: estimated ~250 kernel-hours for k = 4). |
| 10 | `k = 5`, d ≥ 75 | **CONDITIONAL** | `BoydTeam.T2.boyd_of_AFRow` via `F5` | — | `F5 : CellsKP θ 5 …`: `Ts` (still a FREE field; "no split" claimed by log lines, some from cache-resumed runs, AUDIT §38), `accepted`, `obound` (K45: ~600 kernel-hours). |
| — | Shared machinery for rows 7–10 | **PROVED, no hypothesis** | `T1.noUnimodularInput`; `T4.schurChains`, `T10.datum_I/O/S/m`, `T10.k2_obound_iff` (B1 fix, v6); `T2.affineUpTo4`, `T3.affine5`, `T10.affineAll5`; `T2.progStage_covers`, `T2.progStage_sh`; `T10.leaf_mode`, `T3.datum_mode_direct`, `T3.datum_bb3`; cover/wf of all stage lists (`cover_K2_32`, `cover_K3_32`, `cover_K4_49`, `T2.cover_K5`) | `BoydTeam/T1, T2, T3, T4, T10` | — |

## The clean tree (BoydClean) — same rows, re-proved and re-packaged

| Row | Clean theorem | Trusted field of `TrustedInputs` |
|---|---|---|
| non-unit | `row_nonunit` ([Rows/NonUnit.lean](../../lean/GodelMonodromy/BoydClean/Rows/NonUnit.lean)) | — |
| `d ≤ 3k` | `row_many_inside` ([Rows/Smyth/Row.lean](../../lean/GodelMonodromy/BoydClean/Rows/Smyth/Row.lean)) | — |
| `k = 1` | `row_one_inside_proved` ([Appendix/DufresnoyPisotTree.lean](../../lean/GodelMonodromy/BoydClean/Appendix/DufresnoyPisotTree.lean)) | — |
| `d ≤ 9` | `TrustedInputs.searchClass` uses `BoydTeam.T5.searchClass_le9` ([Appendix/RowInputs.lean](../../lean/GodelMonodromy/BoydClean/Appendix/RowInputs.lean)) | — |
| `10 ≤ d ≤ 31` | `row_small_degree` ([Rows/Search/Row.lean](../../lean/GodelMonodromy/BoydClean/Rows/Search/Row.lean)) | `searchOutput` (`CertOK` + `SearchProgramOutput`) |
| reciprocal | `row_reciprocal`, `citedTheoremT_of_potentialTheory` ([Rows/Reciprocal/](../../lean/GodelMonodromy/BoydClean/Rows/Reciprocal/)) | `potentialTheory : PotentialTheoryInput` — **narrower than v25's `thmT`**: the arithmetic layer of Theorem T (Dimitrov irrationality, Graeffe/even reduction, roots of unity, Kronecker) is now proved; what remains is the analytic "cut systems" input (Robinson/Pritsker, Haliste, Lemma S, needle formulas; THEOREMT.md) |
| k = 2..5 cert rows | `row_certificate` + `TrustedInputs.cellCertificate` | `standardCertificates` (all certificate lists except `kernelCheckedCertificates = [k2_31_41]`), `annulusCertificates` (k4 44–48), `leavesAccepted` (all stages except `G.kernelChecked`: `T2.k2DoneA` for k = 2, `T10b.k3Done` for k = 3, none for k = 4, 5), `annulusLeavesAccepted`, `annulusTopAccepted` |

**Difference to note.** In `BoydClean.mainTheorem` the split trees are an existential parameter
(`∃ trees, TrustedInputs trees`): the clean tree does *not* (as of the files read) pin the trees to the logged
`T10b.Trees.TsK3/TsK4` that v25 uses. This is not unsound (any family of trees whose leaves are all accepted
suffices, the cover is proved for every tree), but a checker of the clean tree must supply trees; the v25 bundle
is the more concrete statement. In the other direction, the clean tree's reciprocal hypothesis is narrower.

## What is trusted outside the kernel, by program (both trees)

| Program | Feeds | Expected output (VERIFY.md §3.3) |
|---|---|---|
| `boyd-cowork/explore/rigor_code/rigor_search.js` | search, 10 ≤ d ≤ 31 | completeness of the candidate lists |
| `f_code/verify.py` (Arb) on `k2_d41.json`, `certsK3`, `certsK4`, `certsK5` | `obound` / `standardCertificates` | "(C0)–(C2) … PROOF OK" per certificate |
| `unified/spec_region.py`, `f7_region.py`, `fc_region.py` | `accepted` on k3 d = 32–34, all k4, all k5 | "Arb-proved only … PROOF OK" stage lines |
| annulus certificate checks (fc_NOTE.md Lemma B) | `annValid` / `annulusCertificates` | per certificate |
| none (mathematics) | `thmT` / `potentialTheory` | Theorem T (BOYD-RECIP3.md), AI-only result |

## Results proved outside Lean on 13 Dec, not in any Lean row

- **d = 32, every k** — the exact search (`rigor_search.js`) certified d = 32 at 08:30 local (5.56 billion nodes;
  every survivor a cyclotomic product). Not in Lean: the Lean search row stops at d ≤ 31. d = 33, 34 running.
- **k = 4, d = 41** — "Arb-proved only … PROOF OK" at 10:20 local (152 coupled + 30 standard certificates;
  coupled Schur bound plus R(z⁴) keys), refereed once by an AI referee ("sound, with fixes", 10:36). Not in Lean;
  `ProvedRow` still starts k = 4 at d = 44. See [runs/LATE-REFEREE.md](runs/LATE-REFEREE.md) and archive part 3.

## Audit concern C11 ("no split" log lines), progress after v25

The coordinator's relays (13 Dec, local): no-cache re-runs confirmed 0 splits with counters identical to the logs
for every k = 4 stage from d = 54 up (54–55 at 10:05 … 130–∞ at 10:17), and for k = 5 d = 75 and 76–77 (the
auditor notes stages 75, 76–77, 101–120, 161–∞ use a program with no splitting code at all). At 10:48 local five
k = 5 stages were still to re-run: 78–80, 81–84, 85–90, 91–100, 121–160. These confirmations are not yet in a
BoydAssembly2 version (v25 still leaves `F5.Ts` free and uses `.leaf` for k4 54–∞ by the log lines). See
[runs/TREES.md](runs/TREES.md).

## Work in flight at archive time (not reflected in v25)

- T6: k = 2 stage 41–∞ certificates (`T6/Stage41.lean`, `T6/S41/`), not yet wired (R5d 13 Dec: "T6 Stage41 not built").
- T2: k = 3 certificate bounds in the kernel, stage d = 35 first.
- T7: k = 4 stage 54–55 (`T7/K4S06`), then adaptive k = 3 stages 32–34.
- K45 agent: k = 4 / k = 5 certificate bounds; ~850 kernel-hours estimated in total (K45CERTS.md).
See [runs/](runs/) and the team files for details.
