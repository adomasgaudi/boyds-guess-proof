> AI-only, unrefereed. Archive part 4 (Lean). Sources: `boyd-cowork/explore/f345_code/lean-team/TREES.md`, `lean-team/trees/` (gen_trees.py, chain2.sh, chainA.out, chainB.out, chain2_spec.out, chain2_pipe.out, trees_region.log, tree JSONs), `lean-team/AUDIT.md` (C5, §38, §47 and its 10:06+ update), `lean-team/T10b.md`, `lean-team/HEAVY.txt`, `lean/GodelMonodromy/BoydTeam/T10b/Trees/*.lean`, `lean/GodelMonodromy/BoydAssembly2.lean`, transcript of the split-trees re-run agent `afd10551ad295bb51`.

**Summary.** Audit concern C5 said that the adaptive region stages (k = 3, d = 32, 33, 34; k = 4, d = 44–48 and 49–53) had been proved by programs that split x-cells, but only the *number* of splits was logged, not the trees, so the Lean hypothesis that takes the split trees as data could not be discharged honestly. On 13 Dec (07:49–09:56 local) one agent wrote a recording wrapper `f345_code/tree_region.py` around the original region programs, re-ran all 9 adaptive stages with no cache (every run "(Arb-proved only) ... PROOF OK"), and generated Lean data files `BoydTeam/T10b/Trees/*` in which `decide +kernel` proves that the trees' leaves equal the logged leaves and cover each split cell. T10b wired them into BoydAssembly2 v25 (10:00–10:01 local) as `Trees.TsK3` / `Trees.TsK4`; the auditor closed C5 and opened a residual concern C11 ("no split" on k4 54–∞ and k5 rests only on log lines). A follow-up chain (from 10:03) confirmed 0 splits on every k = 4 stage from 54 to ∞ and two k = 5 fixed-grid stages; the k = 5 `spec_region` stages were still running when this file was written (read at 10:46–10:51 local, 13 Dec). The trees fix *which* leaves the program accepted; acceptance on those leaves remains a program claim.

## Sources

| Kind | Path / id |
|---|---|
| Report | [`lean-team/TREES.md`](../../../boyd-cowork/explore/f345_code/lean-team/TREES.md) (Status DONE, 09:56) |
| Run data | [`lean-team/trees/`](../../../boyd-cowork/explore/f345_code/lean-team/trees/): `trees_region.log`, `chainA.out`, `chainB.out`, `chain2.sh`, `chain2_spec.out`, `chain2_pipe.out`, `<tag>.json` (one per re-run), `gen_trees.py` |
| Driver | `boyd-cowork/explore/f345_code/tree_region.py` (new file, read only) |
| Audit | [`lean-team/AUDIT.md`](../../../boyd-cowork/explore/f345_code/lean-team/AUDIT.md) lines 98–102 (C5 raised), §38 (resumed-run counters), §47 (v25, C5 closed, C11) and "§47 (update, 10:06)" |
| Integrator | [`lean-team/T10b.md`](../../../boyd-cowork/explore/f345_code/lean-team/T10b.md) ("Incoming (TREES, 13 Dec 09:56)", v25 entry) |
| Lean | [`lean/GodelMonodromy/BoydTeam/T10b/Trees/`](../../../lean/GodelMonodromy/BoydTeam/T10b/Trees/), [`BoydTeam/T10b/RowsT.lean`](../../../lean/GodelMonodromy/BoydTeam/T10b/RowsT.lean), [`BoydAssembly2.lean`](../../../lean/GodelMonodromy/BoydAssembly2.lean) |
| Transcript | subagent `afd10551ad295bb51` (13 Dec 05:49Z–08:33Z = 07:49–10:33 local; still waiting on a monitor at the end) |

## Background: what C5 was

- The Lean row hypotheses for the certificate rows (`CellsKP`, `CellsEP`, T2's `progStage` in `BoydTeam/T2/Adaptive.lean`) take a family of split trees `T i j : SplitTree` per stage: grid cell (i, j) is either a `.leaf` or is bisected at its midpoint, recursively. The hypothesis "the program accepted every leaf" is only meaningful with the real trees.
- AUDIT line 102 (C5): the logs recorded only split counts (k3 d 32: 38, d 33: 22, d 34: 6; k4 49–53: 189). "With no-split trees it would claim that the program's failed parent cells are valid, which is false." So F3 (d 32–34) and F4 (49–53) were "not backed by recorded program output". AUDIT line 324 extended C5 to the five fc stages k4 d 44–48 (all split adaptively, maxdepth 8).
- AUDIT §38 (03:42 local): a *resumed* run (after a crash on a cache-file lock, `PermissionError [WinError 5]`) reports counters only for the cells it computed in its last invocation; cached cells are skipped and not counted. This is the "cache-resume caveat": any logged "splits 0" could hide splits made in an earlier, crashed invocation.

## Chronology (local time = UTC+2, 13 Dec 2026)

| Time | Step | Result | Why next |
|---|---|---|---|
| 07:49 | Coordinator brief to `afd10551ad295bb51`: owner re-approved computation ("continue, don't wait"); produce the missing split trees for k3 32–34, k4 44–48 (fc_region.py), 49–53 (spec/f7_region); log leaves in a NEW copy of the script; cache moved aside; Lean data with a cover check; confirm PROOF OK and AUDIT §15 hashes; ≤ 2 cores, ≥ 5 GB free, HEAVY.txt. | Agent read VERIFY.md, AUDIT §15/§38/C5, T10b.md, STATUS.md, `T2/Adaptive.lean` (`StageSpec`, `progSpec`, `SplitTree`). | Needed the exact Lean shape of `T i j`. |
| 07:51 | Wrote `f345_code/tree_region.py`: imports the original modules (`f7_region`, `fc_region`, `unified/spec_region`) and wraps the module-level `check`, which recurses through the module global, so every call at every depth is recorded and the original code runs unchanged. No cache read or written (caches left in place, not moved), no time limit (`FC_TMAX` unused), nothing appended to `region.log`. | Decision: wrap rather than edit (rule: never edit existing scripts) and bypass the cache instead of moving it. | Run the cheap stages first. |
| 07:51 | k3 d 32/33/34 re-runs (f7_region.py, nx 160, maxd 3). | PROOF OK in 1 s each; splits 38 / 22 / 6, B&B 212 / 162 / 114, boxes 4684 / 3554 / 2582: **identical** to the logged 16:02 / 15:56 / 15:51 (12 Dec) runs. | Identical counters show it is the same computation. |
| 07:52 | Recomputed AUDIT §15 cache keys from current files: spec code `f5241ec083`, k4 49–53 key `a30595b7bb5ca5cef5a6d82e` (480 cells); fc code `bc57af29fd49`, base key `7c9d9de010ad2295` (800 = 5 × 160 cells); k3 files 12/12 proved, only `proved` differs from git HEAD. | §15(b),(c) hold. | Launch the long runs in two background chains (≤ 2 cores). |
| 07:52 | Chain A (49–53, then fc 46, 44) and chain B (fc 48, 47, 45) started. | — | Meanwhile write the Lean generator. |
| 07:53–08:05 | `lean-team/trees/gen_trees.py` written; Lean files generated and built one at a time. Failures fixed: `Decidable (k3d34_sp ∈ specsK3)` could not be synthesised → replaced by an index statement `specsK3[idx]? = some …` (`rfl`); a `ring` failure on rational leaves in K4D49 → leaves encoded as naturals and mapped by `ofRaw`. | `Common`, `K3D32..34`, `K4D49` build (about 20–30 s each). | Wait for fc runs. |
| 07:58 | k4 49–53 (unified/spec_region.py, ns 3, maxd 8): PROOF OK 350 s, splits 189, B&B 2113, boxes 378056, plus a `stuck` statistics entry. | **Identical** to the cited unified 16:28 run (12 Dec). The `stuck` entry is a B&B attempt that gave up before the cell was split; same in the logged run; not a failure. | — |
| 08:35–09:53 | fc stages k4 d 48 (08:35, 2559 s), 46 (08:38, 2445 s), 44 (08:56, 1060 s), 47 (09:18, 2604 s), 45 (09:53, 2079 s); all "std certs 24 of 24, annulus certs 10 of 10 (Arb-proved only) … NO cache, trees logged : PROOF OK". | Splits 34 / 19 / 9 / 26 / 15, **larger** than the logged 8 / 5 / 6 / 6 / 5. Cause (TREES.md, AUDIT §47): the logged 12 Dec runs took 11–15 top cells from cache and did not count splits inside them; these runs computed all 160 cells. Same mechanism as §38. | Generate the final Lean data. |
| 08:59 | Intermediate build of `Trees.All` with 7 of 9 stages (HEAVY "TREES done 08:59 / 09:00"); a generator syntax error (`set_option linter.unusedSimpArgs false in` inside a string) was fixed. | Build exit 0. | — |
| 09:55 | Final build `LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydTeam.T10b.Trees.All`, exit 0; 36 `#print axioms` lines all within [propext, Classical.choice, Quot.sound]; no `sorry`, `native_decide`, `axiom`. | Trees landed; not imported by BoydAssembly2 (left to T10b). | Report. |
| 09:56 | TREES.md written; landing note appended to T10b.md. Caveats stated: `.leaf` on k4 54–∞ and k5 rests on log lines (cache-resume, §38); 49–53 tree is that of spec_region, not of the earlier f7_region run (12 Dec 12:16, splits 189, B&B 2112), not compared; trees do not check acceptance. | — | T10b wires. |
| 10:00–10:01 | T10b: BoydAssembly2 **v25**. New `T10b/RowsT.lean` with `CellsKCT`, `CellsKPT`, `CellsEPT`, which take the trees as a parameter; fields `F3`, `fc4448`, `F4` set to `Trees.TsK3` / `TsK4`. `F5` left with free trees (k5 "logged no split"). | AUDIT §47 (checked 10:05): build OK, `boyd_on_proved_rows2` axioms standard; **C5 closed** for the 9 adaptive stages; **C11** opened; rule note (re-runs are numerical computation outside Lean). | Coordinator asks for the follow-up. |
| 10:01 | Coordinator to the agent: trees wired into v25; do the no-cache re-runs of every k = 4 stage from d = 54 and every k = 5 stage; generate TsK4 updates and a new TsK5; same resources. | Agent found 12 stages use `spec_region` (can split) and 4 k = 5 stages use `pipe.region` (fixed grid). Pre-run hashes of all 16 certificate files matched AUDIT §15. Added a `pipe` mode to tree_region.py. | Launch `chain2.sh spec` and `chain2.sh pipe` (1 core each, wait for 5 GB free before each run). |
| 10:05–10:17 | k4 54–55, 56–60, 60–66, 66–76, 76–95, 95–130, 130–∞: all PROOF OK, **splits 0**, counters identical to the logged unified runs (e.g. 54–55: B&B 594, boxes 89840). | AUDIT "§47 (update)": `.leaf` confirmed on each; **C11 closed for row k = 4 (d ≥ 49)**; the rule note resolved (TEAM-BRIEF records "Computation re-approved (owner, 13 Dec ~07:50)"). | k5 stages next, gated on memory ("waiting for 5 GB free 10:17"). |
| 10:24 | k5 d 75 (pipe.region, fixed grid ns 1, nx 480): PROOF OK 1254 s, B&B 151, boxes 591274, 50 of 50 certificates. | Auditor: `pipe.region` has no split path at all, so `.leaf` holds by construction for k5 75, 76–77, 101–120, 161–∞; remaining C11 = k5 spec stages 78–80, 81–84, 85–90, 91–100, 121–160. | — |
| ~10:48 | k5 d 76–77 (pipe): PROOF OK 1442 s, B&B 150, boxes 582169 (`chain2_pipe.out`). | Not yet in trees_region.log at 10:46 read; in chain2_pipe.out at 10:51. | — |
| 10:51 (read time) | Running: `tree_region.py spec certs/k5_d85_90_L3.json 5 85 90` (started 10:18) and `tree_region.py pipe certs/k5_d101_120_M.json 5 101 120 160 3` (started 10:48). Queued: k5 81–84, 78–80, 121–160, 91–100 (spec) and 161–∞ (pipe). | `gen_trees.py` already lists the k4 54+ and k5 stages (IDX 6.. for k4, 0..8 for k5) but the Lean files in `T10b/Trees/` (mtime 09:53) do not yet contain them; no `TsK5` exists. | — |

## Lean content (verified in the tree)

Directory `lean/GodelMonodromy/BoydTeam/T10b/Trees/` (namespace `BoydTeam.T10b.Trees`, generated by `gen_trees.py`):

- `Common.lean`: `treesOf`, `leavesOf`, `chainOK`, `ofRaw`, `treeDepth`, `coverOK`, `depthOK`, `treesOf_lookup`.
- Stage files `K3D32 K3D33 K3D34 K4D44 K4D45 K4D46 K4D47 K4D48 K4D49` (K4D49 = stage 49–53). Per stage, e.g. K3D32: `k3d32_sp := progSpec 32 (some 32)`, `k3d32_splits`, `k3d32 := treesOf k3d32_splits`, `k3d32_leavesRaw`, `k3d32_leaves`, and the theorems
  - `k3d32_leaves_eq : leavesOf 3 k3d32_sp k3d32_splits = k3d32_leaves` (`decide +kernel`),
  - `k3d32_cover : coverOK 3 k3d32_sp k3d32_splits = true` (`decide +kernel`),
  - `k3d32_depth : depthOK 3 k3d32_splits = true`,
  - `k3d32_sp_eq : specsK3[1]? = some k3d32_sp` (`rfl`).
- `All.lean`: `TsK3`, `TsK4 : StageSpec → ℕ → ℕ → SplitTree` (an if-chain on `sp.d0`, `sp.d1`, `sp.ns`, `sp.nx = 160`; `fun _ _ => .leaf` otherwise), and `TsK3_k3d32 … TsK4_k4d49` (`TsK4 k4d49_sp = k4d49`, by `simp`).
- Split statistics (split cells, internal nodes): K3D32 (22, 38), K3D33 (22, 22), K3D34 (6, 6), K4D44 (9, 9), K4D45 (12, 15), K4D46 (15, 19), K4D47 (19, 26), K4D48 (20, 34), K4D49 (42, 189).
- Use: `BoydAssembly2.lean` imports `GodelMonodromy.BoydTeam.T10b.Trees.All`; `RowInputs2.F3 : CellsKCT θ 3 (specsK3.drop 1) (certsK3.drop 1) k3Done Trees.TsK3`, `fc4448 : CellsEPT θ (specsK4.take 5) (certsK4.take 5) Trees.TsK4`, `F4 : CellsKPT θ 4 (specsK4.drop 5) (certsK4.drop 5) Trees.TsK4`, `F5 : CellsKP θ 5 specsK5 certsK5` (trees still free).

## Final state

- **Proved / fixed in Lean:** the split trees of the 9 adaptive stages are kernel-checked data equal to the program's logged leaves (`kXdY_leaves_eq`, `kXdY_cover`, `kXdY_depth`, `kXdY_sp_eq`), and the row hypotheses `F3`, `fc4448`, `F4` are instantiated with them (v25). C5 closed (AUDIT §47).
- **Confirmed outside Lean, no Lean change needed:** k4 54–∞ has 0 splits (no-cache re-runs with identical counters), so `.leaf` in `TsK4` is the program's tree. C11 closed for k = 4.
- **Still open at read time:**
  - k = 5: `F5`'s trees are free in `CellsKP`; pipe stages (75, 76–77, 101–120, 161–∞) cannot split by construction (75 and 76–77 re-run OK); spec stages 78–80, 81–84, 85–90, 91–100, 121–160 not yet confirmed (85–90 running). `TsK5` not yet generated.
  - Acceptance on each leaf is still the program's claim (fields `leavesAccepted` etc. in the clean `TrustedInputs`; `CellsKP*` fields in BoydAssembly2), except where T7/T2 kernel-checked whole stages.
  - k4 49–53: the f7_region tree (12 Dec 12:16) and the spec_region tree were never compared; only the spec_region one (the cited run) is used.
- **Lessons:** (1) counters from cached/resumed runs undercount (§38), so "splits 0" in a log is weak evidence; a no-cache re-run with a recorder is cheap (1–44 min per stage) and settles it. (2) Wrapping the original module's recursive `check` keeps the program unedited and makes the recorded tree exactly the program's. (3) Identical counters (splits, B&B calls, boxes) are a good same-computation test.

## Open questions / unclear points

- Whether T10b will add `TsK5` and fix `F5`'s trees once the k5 runs end: not yet in the sources (10:51).
- TREES.md still says "Status: DONE" and does not mention the follow-up chain; its results are only in `trees_region.log`, the chain `.out` files and AUDIT "§47 (update)".
- The meaning of the `stuck` statistics entry in the 49–53 run is explained only in TREES.md ("a B&B attempt that gave up on a cell before that cell was split"); no deeper check in the sources.
