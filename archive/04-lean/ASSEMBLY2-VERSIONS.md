> AI-only, unrefereed. Archive part 4 (Lean). Sources: lean/GodelMonodromy/BoydAssembly2.lean (v25, read 13 Dec); lean-team/STATUS.md ("Batch" notices, integration notices), T10.md (integration log), T10b.md, AUDIT.md (§§1–47); transcripts of T10 (abdd2727a15bf7988) and T10b (a600667c29d03b588), including every edit of BoydAssembly2.lean recovered from the tool calls. Times are LOCAL (FLEST = UTC+2), taken from the transcripts, `date` and HEAVY.txt, not from the agents' self-reported header times.

# BoydAssembly2: version history v0–v25 and the final hypothesis list

**Summary.** `lean/GodelMonodromy/BoydAssembly2.lean` is the integration file of the Lean team. T10 wrote v0–v11
(12 Dec 22:17 – 13 Dec 00:18) and T10b wrote v12–v25 (13 Dec 00:29 – 10:01). Each version replaced hypothesis
fields of `RowInputs2` by theorems that had landed, or made a field closer to recomputable program output. Every build
listed in the table was reported clean, with every `#print axioms` line `[propext, Classical.choice, Quot.sound]`;
v0 and v5 are the exceptions noted in the table. The final theorem `BoydAssembly2.boyd_on_proved_rows2` is still
conditional on `RowInputs2 θ`:
- `thmT` (reciprocal row);
- `search` for 10 ≤ d ≤ 31;
- `F2`–`F5` and `fc4448`: program acceptance on some stages, and certificate bounds on most stages.

Companion narrative: [teams/T10-T10b-INTEGRATION.md](teams/T10-T10b-INTEGRATION.md).

## 1. Sources

- [BoydAssembly2.lean](../../lean/GodelMonodromy/BoydAssembly2.lean). Its docstring keeps the notes for "Version
  11" to "Version 25". Earlier notes were overwritten; v0–v10 were reconstructed from the edit commands in T10's
  transcript.
- [STATUS.md](../../boyd-cowork/explore/f345_code/lean-team/STATUS.md),
  [T10.md](../../boyd-cowork/explore/f345_code/lean-team/T10.md) ("Integration log"),
  [T10b.md](../../boyd-cowork/explore/f345_code/lean-team/T10b.md),
  [AUDIT.md](../../boyd-cowork/explore/f345_code/lean-team/AUDIT.md),
  [TREES.md](../../boyd-cowork/explore/f345_code/lean-team/TREES.md).
- Transcripts: `454a3a68-…\subagents\agent-abdd2727a15bf7988.jsonl` (T10) and `agent-a600667c29d03b588.jsonl` (T10b).

## 2. Version table

"Audit" refers to AUDIT.md items: B = bug, C = concern, § = section. **AUDIT numbers T10's versions differently**:
its "v6", "v7", "v8", "v9" in §18, §23, §27, §28 are T10's v8, v9, v10, v11. The table uses the integrators'
numbering, which is the one written in the file.

| v | Local time (source → build) | What changed in `RowInputs2` / the proof | Row / hypothesis affected | Audit item answered | Build / axioms |
|---|---|---|---|---|---|
| 0 | 12 Dec 22:17 → build started 22:17 | First file: copy of `BoydAssembly.RowInputs` (`thmT`, `thmA`, `k1`, `search`, `red`, `nounim`, `F3..F5 : FRowInputs`), with `F2 : T10.K2RowInputs θ 22` (k = 2 cell model with bounds per `(m, sig)`, explicit index bound, Schur closed forms; `mode_k2` proved). At 22:22 changed to `K2RowInputs θ 32` with a chooser `R` (one chosen datum) | k = 2 | none (pre-audit) | build output at 22:23 shows only warnings; exit status unclear in sources |
| 1 | 22:26 → 22:27 | `red : ReductionInput` dropped; each certificate row carries its own chosen datum. `F3..F5 : T10.FRowGInputs θ k dmin` (bounds per `(m, sig)`; `FRowGInputs.ofFRow` shows the new form is never stronger than the old) | k = 2..5, shared reduction | — | clean (STATUS: "v1 built clean at 22:27") |
| 2 | 22:31 → 22:33 | `nounim` removed (T1 `noUnimodularInput`); `S2..S5 : T2.SchurChooser k`; `k1` → `dp : T9.DufresnoyPisot θ` (+ `T9.k1_input`); `F2 : K2Rest`, `F3..F5 : FRowRest` with `R := chooserRD5 S_k` (affine formula m ≤ 5 PROVED, `affineAll5`; index bound and k = 2 closed forms PROVED, `chooserRD5_index`, `chooserRD5_k2schur`). An attempt to replace `thmA` by `smyth : T8.SmythHyp` was reverted at 22:33 because T8/Row.lean did not build | no-unimodular, k = 1, k = 2..5 | — | clean 22:33 |
| 3 | 22:38 → ~22:40 | `F2 : T10.K2ARest`, `F3..F5 : T10.AFRowRest` over T2's program stages (`progStage`: uniform grid refined by split trees; cover, L0, p2, numerics, `sinh(x2) ≤ sh` PROVED by T2); `K2ARest.toAF` (k = 2 acceptance ⟹ modes) | k = 2..5 | — | built (RowsA axioms clean; BoydAssembly2 built, only linter warnings shown) |
| 4 | 22:40 → 22:42 | `thmT : T9.TheoremT` (Theorem T's inequality; Kronecker and row argument PROVED, `T9.thmT_input'`); `search` in certificate form `∃ cert, T5.CertOK d cert = true ∧ T5.SearchComplete d (rhoTab d) …` for 1 ≤ d ≤ 31 (`T5.search_field_of_certs` proves Newton, scaling, reductions, start-up check, classification) | reciprocal, d ≤ 31 | — | clean 22:42 |
| 5 | 22:50 → build ~22:50–23:05 | `S2..S5` replaced by one field `chains : T10.ChainsInput`, with `chainChooser` built by `Classical.choice` (T10/Chains.lean, first version) | k = 2..5 reduction | — (this is the version the first audit pass read; it **caused** B1) | output shows linter warnings only; explicit result unclear in sources |
| 6 | 23:08 → 23:10 | **B1 fix**: field `chains` removed; the datum is `T10.datum k = chooserRD5 (T4.schurChooser k)`, built from T4's explicit `schurChains` with no hypothesis; `datum_I/O/S/m` and `k2_obound_iff` PROVED | k = 2..5 (all `obound` and B&B boxes now about the actual `Oout P n`, `Iin P n`) | **B1** (AUDIT §3, §6, §12 final "B1 CLOSED") | clean, all axiom lines standard |
| 7 | 23:11 → 23:13 | `thmA` removed: row d ≤ 3k PROVED (`T8.thmA_proved`, Smyth's theorem formalised) | k ≥ d/3 | **C3** (AUDIT §13, §18) | clean |
| 8 | 23:17 → 23:24 | `F2 : CellsK2 θ specsK2 (datum 2 _)`, `F3..F5 : CellsK θ k specsKk (datum k _)` (T10/RowsS.lean): stage lists fixed to T2's LOGGED `specsK*`; `wf_K*`, `cover_K*` kernel-checked. Remaining per row: `Ts`, `Bs`, `cells` | k = 2..5 | AUDIT §10 (program stages); audited as "v6" in §18 | clean (T10.md log 23:24) |
| 9 | 23:31 → 23:41 | Cell bounds FIXED to the programs' bounds: `progB` = T7's `cellBQ` on T2's `certsK2..K5` (`CellsK2Q`, `CellsKQ`, T10/RowsQ.lean); only `Ts` left free | k = 2..5 | AUDIT **§18 suggestion**; audited as "v7" in §23, which raised **C8** | clean, 20 axiom lines |
| 10 | 00:07 → 00:12 | `F2..F5 : T10.CellsKP` (`Ts`, `accepted` = `LeafAccept k` with program rationals, `obound` = certificate bounds on the actual `Oout P n`); `leaf_mode` PROVED (T10 `mode_k2`, T3 `datum_mode_direct`, `datum_bb3/4/5`); `progB` uses T7 `cellBQstd` (standard certificates only). k = 4 split: new field `fc4448` = the row conclusion `BoydIneq θ P` for 44 ≤ d ≤ 48 (labelled, "to be replaced by T4's annulus mode"), and `F4` over `specsK4.drop 5` (`wf_K4_49`, `cover_K4_49`) | k = 2..5; k4 44–48 | **C8 (i)** closed (cellBQstd); **C8 (ii)** by explicit labelling (AUDIT §23 update, §27 "v8") | clean |
| 11 | 00:16 → 00:18 | `fc4448 : T10.CellsE θ 4 (specsK4.take 5) (datum 4 _)`: per leaf ∃ B' with `sig·O_m ≤ B'` and a mode (T4's confinement lemma formalised, `annulus_obound`); `boyd_of_CellsE_at`, `k4_4448_stage` | k4 44–48 | C6 partly (AUDIT §28 "v9"), which raised **C10** | clean, 24 axiom lines (T10's last) |
| 12 | 00:28 → 00:29 (T10b) | `fc4448 : T10b.CellsEP θ (specsK4.take 5) (certsK4.take 5)`: fields `Ts`, `acceptedLow` (program test m < 4), `annValid` (Lemma B per annulus certificate, `T4.CertValidAnn`), `obound`, `top` (m = 4: `AccMS` std, or `Mode` std, or `Mode` with `annBQ a` of a candidate whose exact confinement test `AnnConfirmed` holds); `CellsEP.toE`, `ann_bound`, `boyd_k4_4448` PROVED | k4 44–48 | **C10** (AUDIT §28 update: "C10 resolved") | clean, 26 lines |
| 13 | 00:31 → 00:32 | `F2` over `specsK2.drop 3` (stages 31–41, 41–∞), `F3` over `specsK3.drop 1` (from 32); `cover_K2_32`, `cover_K3_32`, `wf_K2_32`, `wf_K3_32` by `decide` | k = 2, 3 (fewer trusted stages) | own initiative; AUDIT §30 "correct" | clean, 26 lines |
| 14 | 00:36 → 00:39 | Field `dp` removed; k = 1 uses `T8.boyd_k1_proved` (d ≥ 9; `T8.dpTree_proved` by `decide +kernel`), placed after the d ≤ 31 split | k = 1 | **C9** closed (AUDIT §29, §30) | clean, 27 lines |
| 15 | → 01:15 | `search` only for 9 ≤ d ≤ 31: d ≤ 8 PROVED in the kernel (`T10b.searchClass_le8` from T5 `searchClass_le6`, `searchClass7`, `searchClass8`; glue `T10b.search_field_ge9`) | d ≤ 31 | **C4** narrowed (AUDIT §32) | clean, 29 lines |
| 16 | 01:24 → 01:26 | `F3 : T10b.CellsKC θ 3 … [K3S10.sp]`: stage k3 41–44 accepted by the kernel (T7 `K3S10.stage_ok`, bridge `T10b.stage_leafAccept3`, `k3_41_44_accepted`; T10b/K3Stage41.lean) | k = 3 (`accepted`) | AUDIT §33, §34 OK | clean, 31 lines |
| 17 | 03:03 → 03:04 | `F3`'s done list = generated `T10b.k3Done` (T10b/K3Stages.lean, generator `gen_k3.py`): d = 35 (`K3S04`) and 41..44 (`K3S10`); K3Stage41.lean superseded | k = 3 | AUDIT §36, §37 OK | clean, 31 lines |
| 18 | 03:58 → 03:59 | `search` only for 10 ≤ d ≤ 31: d ≤ 9 PROVED (`T5.searchClass_le9`; glue `T10b.search_field_ge10c`, keeps the certificate form; T10b/SearchLe9.lean supersedes SearchLe8.lean); `k3Done` += d 36, 37 (`K3S05`, `K3S06`) | d ≤ 31; k = 3 | C4 narrowed; AUDIT §39 OK | clean, 31 lines |
| 19 | 04:56 → 04:56 | `k3Done` += d 38, 39, 40 (`K3S07..09`) | k = 3 | AUDIT §40 OK | clean, 31 lines |
| 20 | 05:27 → 05:38 | `F2 : T10b.CellsKB θ 2 (specsK2.drop 3) (certsK2.drop 3) [] k2DoneO`: certificate bounds of stage k2 31–41 PROVED in the kernel (T6 `S31.obound`, 16 certificates; bridge `T10b.k2_31_obound`, `k2_doneO`; new T10b/RowsB.lean: `CellsKB`, `OBoundOn`, `CellsKB.toP`) | k = 2 (`obound`) | AUDIT §41, §42 OK | clean, 33 lines (built with 9.3 GB free despite >1 open HEAVY job) |
| 21 | 05:55 → 05:55 | `F2`'s `doneA := T2.k2DoneA` (both stages; T2 `k2_doneA`, 1,440 cells by `decide +kernel`): row k = 2 acceptance PROVED; k = 2 trusts only `obound` on 41–∞ | k = 2 (`accepted`) | AUDIT §43 OK | clean, 34 lines |
| 22 | 06:47 → 06:47 | `k3Done` += 44–50, 50–60 (`K3S11`, `K3S12`) | k = 3 | AUDIT §44 OK | clean, 34 lines |
| 23 | 07:44 → 07:44 | `k3Done` += 60–80, 80–120 (`K3S13`, `K3S14`) | k = 3 | AUDIT §45 OK | clean, 34 lines |
| 24 | 08:40 → 08:42 | `k3Done` += 120–∞ (`K3S15`): all 12 uniform k = 3 stages kernel-checked | k = 3 | AUDIT §46 OK | clean, 34 lines |
| 25 | 10:01 → 10:01 | Split trees FIXED: `F3 : T10b.CellsKCT … k3Done Trees.TsK3`, `fc4448 : T10b.CellsEPT … Trees.TsK4`, `F4 : T10b.CellsKPT … Trees.TsK4` (T10b/RowsT.lean, generated from the old structures' source; `Trees.TsK3/TsK4` with leaves kernel-checked against no-cache re-runs, TREES.md). `F5` unchanged (free `Ts`) | k = 3 (32–34), k = 4 (44–53) | **C5** closed for the 9 adaptive stages; raised **C11** (`.leaf` on k4 54–∞, k5), closed for k4 by no-cache re-runs at 10:05–10:18 (AUDIT §47 update); open for the k5 stages run by `spec_region.py` | clean, 34 lines |

Timing notes:
- v15: the source time is not given separately (T10b.md: "built 01:15").
- v8: the build time 23:24 comes from T10.md's log. The STATUS header written at 23:42 names v9.
- All axiom-line counts are those reported by the integrators (STATUS/T10b.md). The full v25 list is in STATUS.md
  "Axioms (v25 build)".

## 3. The final theorem (v25, exactly as stated in the file)

```lean
/-- **All proved rows (assembly 2).** -/
theorem boyd_on_proved_rows2 {θ : ℝ} (hθ : θ ^ 3 = θ + 1) (H : RowInputs2 θ) {P : ℤ[X]}
    (hP : Admissible P) (hrow : ProvedRow P) : BoydIneq θ P := by
  have Hnu := BoydTeam.T1.noUnimodularInput
  by_cases hrec : Reciprocal P
  · exact BoydTeam.T9.thmT_input' hθ H.thmT P hP hrec
  by_cases hu : IsUnit (P.coeff 0)
  swap
  · exact boyd_of_not_unit hθ hP hu
  by_cases hd31 : P.natDegree ≤ 31
  · obtain ⟨ρ, hρ, hy1, hyc, hs⟩ :=
      BoydTeam.T10b.search_field_ge10c hθ H.search P.natDegree (natDegree_pos hP) hd31
    exact boyd_of_search hθ hP ρ hρ hy1 hyc hs
  push Not at hd31
  rcases hrow with h | h | h | h | h | h | h | h | h
  · exact absurd h hrec
  · exact absurd hu h
  · omega
  · exact BoydTeam.T8.thmA_proved hθ P hP hrec hu h
  · exact BoydTeam.T8.boyd_k1_proved hθ hP hu hrec h
      (BoydTeam.T1.noUnimodularRoot_of_not_reciprocal hP hrec) (by omega)
  · exact boyd_of_AFRow hθ (((H.F2.toP BoydTeam.T2.k2_doneA (BoydTeam.T10b.k2_doneO hθ)).toQ (by norm_num) le_rfl).toK.toRest wf_K2_32 cover_K2_32 32
      le_rfl).toAF Hnu hP hu hrec h (by omega)
  · exact boyd_of_AFRow hθ (((H.F3.toKC.toP BoydTeam.T10b.k3_done).toQ (by norm_num) (by norm_num)).toK.toRest wf_K3_32 cover_K3_32 32
      le_rfl).toAF Hnu hP hu hrec h (by omega)
  · by_cases h48 : P.natDegree ≤ 48
    · exact BoydTeam.T10b.boyd_k4_4448 hθ H.fc4448.toEP hP hu hrec h.1 h.2 h48
    · exact boyd_of_AFRow hθ ((H.F4.toP.toQ (by norm_num) (by norm_num)).toK.toRest wf_K4_49 cover_K4_49 49
        le_rfl).toAF Hnu hP hu hrec h.1 (by omega)
  · exact boyd_of_AFRow hθ ((H.F5.toQ (by norm_num) (by norm_num)).toK.toRest BoydTeam.T2.wf_K5
      BoydTeam.T2.cover_K5 75 le_rfl).toAF Hnu hP hu
      hrec h.1 h.2
```

`#print axioms BoydAssembly2.boyd_on_proved_rows2` gives `[propext, Classical.choice, Quot.sound]` (v25 build,
10:01). In words, the case split runs in this order:
1. reciprocal → `T9.thmT_input' hθ H.thmT`;
2. non-unit → `boyd_of_not_unit`;
3. `d ≤ 31` → `T10b.search_field_ge10c hθ H.search` and `boyd_of_search`;
4. otherwise, by `ProvedRow`:
   - `d ≤ 3k` → `T8.thmA_proved`;
   - `k = 1` → `T8.boyd_k1_proved`;
   - `k = 2` → `boyd_of_AFRow` via `H.F2.toP T2.k2_doneA (T10b.k2_doneO hθ)`;
   - `k = 3` → `boyd_of_AFRow` via `H.F3.toKC.toP T10b.k3_done`;
   - `k = 4`, `d ≤ 48` → `T10b.boyd_k4_4448 hθ H.fc4448.toEP`;
   - `k = 4`, `d ≥ 49` → `boyd_of_AFRow` via `H.F4.toP`;
   - `k = 5` → `boyd_of_AFRow` via `H.F5`.

Here `ProvedRow P` (BoydAssembly.lean:516) = reciprocal ∨ `|P(0)| ≥ 2` ∨ `d ≤ 31` ∨ `d ≤ 3k` ∨ `k = 1` ∨ `k = 2` ∨
`k = 3` ∨ (`k = 4 ∧ 44 ≤ d`) ∨ (`k = 5 ∧ 75 ≤ d`). `k = kIn P` counts the roots strictly inside the unit circle.

Kernel-checked side theorems in the file: `wf_K2_32`, `cover_K2_32`, `wf_K3_32`, `cover_K3_32`, `wf_K4_49` and
`cover_K4_49`, all `by decide`.

## 4. The fields of `RowInputs2` (v25), field by field

| Field | Exact type (v25) | Row served | Status |
|---|---|---|---|
| `thmT` | `BoydTeam.T9.TheoremT` | reciprocal P | **remaining hypothesis.** Theorem T's inequality, an AI-only project result (BOYD-RECIP3.md, resting on Haliste 1989, Robinson 1968, Dimitrov 2019; audit C2). The row argument around it (Kronecker for s = 0, `T9.thmT_input'`) is PROVED |
| `search` | `∀ d : ℕ, 10 ≤ d → d ≤ 31 → ∃ cert : List (List ℤ × BoydTeam.T5.Tag), BoydTeam.T5.CertOK d cert = true ∧ BoydTeam.T5.SearchComplete d (BoydTeam.T5.rhoTab d) (cert.map Prod.fst)` | non-reciprocal unit P, 10 ≤ d ≤ 31 | **remaining hypothesis** (program `rigor_search.js` output; certificates not generated, audit C4). d ≤ 9 PROVED (`T5.searchClass_le9`) |
| `F2` | `BoydTeam.T10b.CellsKB θ 2 (BoydTeam.T2.specsK2.drop 3) (BoydTeam.T2.CertData.certsK2.drop 3) BoydTeam.T2.k2DoneA BoydTeam.T10b.k2DoneO` | k = 2, d ≥ 32 | **partly remaining.** `F2.accepted` is required for no stage (`k2DoneA` = both stages; PROVED by `T2.k2_doneA`). `F2.obound` is required for stage 41–∞ only (31–41 PROVED, `T10b.k2_doneO`). `F2.Ts` is a field but plays no role (all stages are in `doneA`, `tsC` uses `.leaf`) |
| `F3` | `BoydTeam.T10b.CellsKCT θ 3 (BoydTeam.T2.specsK3.drop 1) (BoydTeam.T2.CertData.certsK3.drop 1) BoydTeam.T10b.k3Done BoydTeam.T10b.Trees.TsK3` | k = 3, d ≥ 32 | **remaining hypotheses** `F3.accepted` for the 3 stages not in `k3Done` (d = 32, 33, 34, with the logged trees `TsK3`), and `F3.obound` for all 15 stages. Acceptance on the 12 uniform stages PROVED (`T10b.k3_done`) |
| `fc4448` | `BoydTeam.T10b.CellsEPT θ (BoydTeam.T2.specsK4.take 5) (BoydTeam.T2.CertData.certsK4.take 5) BoydTeam.T10b.Trees.TsK4` | k = 4, 44 ≤ d ≤ 48 | **remaining hypotheses**: `acceptedLow`, `annValid`, `obound` and `top`, on the 5 stages d = 44, 45, 46, 47, 48 (trees fixed to `TsK4`). The validity of the annulus bound is PROVED (`T10b.ann_bound` from `T4.annulus_obound`), and so is the step to the row (`T10b.boyd_k4_4448`, `CellsEP.toE`) |
| `F4` | `BoydTeam.T10b.CellsKPT θ 4 (BoydTeam.T2.specsK4.drop 5) (BoydTeam.T2.CertData.certsK4.drop 5) BoydTeam.T10b.Trees.TsK4` | k = 4, d ≥ 49 | **remaining hypotheses** `accepted` and `obound` on the 8 stages 49–53, 54–55, 56–60, 60–66, 66–76, 76–95, 95–130, 130–∞ (trees fixed; `.leaf` on 54–∞ confirmed by no-cache re-runs, AUDIT §47 update) |
| `F5` | `CellsKP θ 5 BoydTeam.T2.specsK5 BoydTeam.T2.CertData.certsK5` (i.e. `BoydTeam.T10.CellsKP`) | k = 5, d ≥ 75 | **remaining hypotheses** `Ts` (free trees; C11 open for the `spec_region.py` stages), `accepted` and `obound` on the 9 stages 75, 76–77, 78–80, 81–84, 85–90, 91–100, 101–120, 121–160, 161–∞ |

**Fields removed over the versions.** Each was replaced by a PROVED theorem:

| Field | Removed in | Replaced by |
|---|---|---|
| `thmA` | v7 | `T8.thmA_proved` |
| `k1` → `dp` | v2 → v14 | `T8.boyd_k1_proved` |
| `red` | v1 | per-row datum, then `T10.datum` |
| `nounim` | v2 | `T1.noUnimodularInput` |
| `S2..S5` | v5 | `chains` |
| `chains` | v6 | `T10.datum` from `T4.schurChains` |

## 5. Per-row proof status in v25

Paths are relative to `lean/GodelMonodromy/`.

| Row (ProvedRow disjunct) | d-range used | Theorems (path) | Remaining hypothesis fields |
|---|---|---|---|
| reciprocal | all d | `BoydTeam.T9.thmT_input'` (BoydTeam/T9/Kronecker.lean:71) | `thmT` |
| \|P(0)\| ≥ 2 | all d | `BoydAssembly.boyd_of_not_unit` (BoydAssembly.lean:184) | none |
| d ≤ 31 (non-reciprocal unit) | 1..9 | `BoydTeam.T5.searchClass_le9` (BoydTeam/T5/SearchSmall.lean:23), `BoydTeam.T10b.search_field_ge10c` (BoydTeam/T10b/SearchLe9.lean:21), `BoydAssembly.boyd_of_search` (BoydAssembly.lean:492) | none |
| d ≤ 31 | 10..31 | same glue, plus `BoydTeam.T5.searchClass_of_cert` (BoydTeam/T5/SearchCert.lean:378) | `search` |
| d ≤ 3k | d ≥ 32 | `BoydTeam.T8.thmA_proved` (BoydTeam/T8/SmythProof.lean:314) | none |
| k = 1 | d ≥ 32 (theorem holds for d ≥ 9) | `BoydTeam.T8.boyd_k1_proved` (BoydTeam/T8/DPRow.lean:21), `BoydTeam.T8.dpTree_proved` (BoydTeam/T8/DPTreeProof.lean:124), `BoydTeam.T1.noUnimodularRoot_of_not_reciprocal` (BoydTeam/T1/NoUnimodular.lean:85) | none |
| k = 2 | 32..41 (stage 31–41) | `BoydTeam.T2.k2_doneA` (BoydTeam/T2/K2Accept.lean:41), `BoydTeam.T10b.k2_31_obound` / `k2_doneO` (BoydTeam/T10b/K2Stage31.lean:28, 58), `BoydTeam.T10b.CellsKB.toP` (BoydTeam/T10b/RowsB.lean:43), `BoydTeam.T10.leaf_mode` (BoydTeam/T10/ModesK.lean:74), `BoydTeam.T2.boyd_of_AFRow` (BoydTeam/T2/Adaptive.lean:254) | none on this stage, given T6's `S31` certificates (kernel-checked) |
| k = 2 | ≥ 41 (stage 41–∞) | same | `F2.obound` (stage 41–∞, 48 certificates of `k2_d41.json`) |
| k = 3 | 32, 33, 34 | `BoydTeam.T10b.CellsKCT.toKC`, `CellsKC.toP` (BoydTeam/T10b/RowsT.lean:37, Stage3Bridge.lean:173), `leaf_mode`, `boyd_of_AFRow`; trees `BoydTeam.T10b.Trees.TsK3` (BoydTeam/T10b/Trees/All.lean:26) | `F3.accepted`, `F3.obound` |
| k = 3 | 35..40, 41..∞ | `BoydTeam.T10b.k3_done` (BoydTeam/T10b/K3Stages.lean:131; T7 `K3S04..K3S15.stage_ok`), `BoydTeam.T10b.stage_leafAccept3` (Stage3Bridge.lean:119) | `F3.obound` only |
| k = 4 | 44..48 | `BoydTeam.T10b.boyd_k4_4448` (BoydTeam/T10b/AnnStageP.lean:374), `CellsEP.toE` (:319), `ann_bound` (:290), `BoydTeam.T4.annulus_obound` (BoydTeam/T4/ConfineMode.lean:34), `BoydTeam.T10.boyd_of_CellsE_at` (BoydTeam/T10/AnnStage.lean:48), `CellsEPT.toEP` (BoydTeam/T10b/RowsT.lean:98) | `fc4448.acceptedLow`, `fc4448.annValid`, `fc4448.obound`, `fc4448.top` |
| k = 4 | ≥ 49 | `CellsKPT.toP` (RowsT.lean:54), `CellsKP.toQ` (BoydTeam/T10/RowsP.lean:40), `leaf_mode`, `boyd_of_AFRow`, `cover_K4_49`, `wf_K4_49` (BoydAssembly2.lean:183–184) | `F4.accepted`, `F4.obound` |
| k = 5 | ≥ 75 | `CellsKP.toQ`, `leaf_mode`, `boyd_of_AFRow`, `T2.wf_K5`, `T2.cover_K5` | `F5.Ts`, `F5.accepted`, `F5.obound` |
| (not claimed) | k = 4, d = 32..43 | — | — |

Shared machinery, all PROVED and used by every certificate row:
- `BoydTeam.T10.datum` (BoydTeam/T10/Chains.lean:33), from `BoydTeam.T4.schurChains` (BoydTeam/T4/SchurOfP.lean:112);
- `datum_O`, `datum_I`, `datum_S`, `datum_m` (Chains.lean:37–48);
- `BoydTeam.T10.mode_k2` (BoydTeam/T10/K2Glue.lean:99);
- `BoydTeam.T10.affineAll5` (BoydTeam/T10/Rows.lean:29) and `BoydTeam.T10.chooserRD5` (Rows.lean:40);
- `BoydTeam.T1.noUnimodularInput` (BoydTeam/T1/NoUnimodular.lean:93).

## 6. Open points

- **v0 and v5.** Their build outcomes are not stated explicitly in the sources.
- **v3.** The build time is approximate (~22:40).
- **AUDIT.md numbering.** It uses different version numbers for T10's v8–v11; see §2.
- **No new version was recorded after v25 up to the end of T10b's transcript (10:32).** Expected next wirings
  (K45CERTS.md):
  - `F2.obound` on 41–∞ (T6 `Stage41`);
  - `fc4448.annValid` (`K45.K4Ann.k4_4448_annValid`);
  - `fc4448.obound` (`K45.k4_4448_obound`);
  - `k4DoneO`, `k5DoneO`.
