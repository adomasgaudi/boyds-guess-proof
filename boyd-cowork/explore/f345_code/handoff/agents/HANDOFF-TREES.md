# HANDOFF — TREES (split trees of the adaptive region stages, audit C5). AI-only, unrefereed. Stopped 13 Dec 2026 11:00 (owner's STOP order).

## Done

1. **C5 trees (task 1, finished; wired by T10b into BoydAssembly2 v25).** Complete no-cache re-runs with the split
   tree logged, all "(Arb-proved only) ... PROOF OK":
   k3 d32, 33, 34 (f7_region, maxd 3; splits 38/22/6, counters identical to the logged runs); k4 d44..48
   (fc_region, code bc57af29fd49; splits 9/15/19/26/34, larger than region.log because the logged runs reused
   cached cells); k4 d49–53 (unified/spec_region; splits 189, counters identical). Certificate hashes match AUDIT §15
   (cache keys recomputed, git HEAD / mtimes for the f7 files), and were unchanged by every run.
   Lean data `lean/GodelMonodromy/BoydTeam/T10b/Trees/` (Common, K3D32..K3D34, K4D44..K4D49, All: `TsK3`, `TsK4`),
   each stage proving by `decide +kernel` that its trees' leaves equal the logged leaves, cover check, depth check,
   `specsKx[i]? = some sp`. Built, 36 axiom lines clean. Report: `lean-team/TREES.md`; note in `lean-team/T10b.md`.
2. **Follow-up (coordinator: k4 d ≥ 54 and all k5 stages), partly done.** Pre-run hash checks: all 16 certificate
   files match AUDIT §15 (unified cache keys present with full cells; pipe/f3 files: mtimes before their runs, HEAD
   equal except `proved`). Finished, all "(Arb-proved only) ... PROOF OK", NO cache:
   - k4 54–55, 56–60, 60–66, 66–76, 76–95, 95–130, 130–∞ (unified/spec_region): **splits 0 each**, B&B and box
     counters identical to unified/region.log 16:29–16:38. The "no split" claim for k4 54–∞ is CONFIRMED.
   - k5 75 (pipe.region fixed grid ns 1 nx 480): PROOF OK 1254 s, B&B 151, boxes 591274.
   - k5 76–77 (same, ns 1 nx 480): PROOF OK 1442 s, B&B 150, boxes 582169.
   pipe.region (used by f3_region.py / pipe.py for k5 75, 76–77, 101–120, 161–∞) has NO split path in its code, so
   those stages are uniform by construction; the re-runs only re-confirm PROOF OK without cache.

## Running when stopped (killed 11:00, logged in lean-team/HEAVY.txt)

- chain2 spec: k4 all done; was running k5 85–90 (first k5 stage of that chain), unfinished. Not run: k5 81–84,
  78–80, 121–160, 91–100.
- chain2 pipe: k5 75, 76–77 done; was running k5 101–120, unfinished. Not run: k5 161–∞.
- No partial output is written by an unfinished run (JSON is written only on completion).

## Resume (from `boyd-cowork/explore/f345_code`, 1 core each, ≥ 5 GB free, log in lean-team/HEAVY.txt)

```
python -u tree_region.py spec certs/k5_d85_90_L3.json 5 85 90      # ~1-5 min each (logged 14s-632s with cache effects)
python -u tree_region.py spec certs/k5_d81_84_L3.json 5 81 84
python -u tree_region.py spec certs/k5_d78_80_M.json 5 78 80
python -u tree_region.py spec certs/k5_d121_160_L2.json 5 121 160
python -u tree_region.py spec certs/k5_d91_100_M.json 5 91 100
python -u tree_region.py pipe certs/k5_d101_120_M.json 5 101 120 160 3
python -u tree_region.py pipe certs/k5_d161_inf_L2.json 5 161 inf 160 6   # long: logged 4 x ~500 s with cache
```
(or `bash lean-team/trees/chain2.sh spec|pipe`, which re-runs the whole chain incl. finished stages.)
Then regenerate and build the Lean data (gen_trees.py already knows all k4/k5 stages and adds `TsK5`; it uses only
stages whose JSON exists):
```
python lean-team/trees/gen_trees.py ../../../lean/GodelMonodromy/BoydTeam/T10b/Trees
cd ../../../lean && LEAN_NUM_THREADS=1 lake build GodelMonodromy.BoydTeam.T10b.Trees.All
```
NOTE: `Trees/All.lean` is imported by BoydAssembly2 (v25); regenerating changes `TsK4` (explicit `.leaf` branches
for 54–∞, same value) and adds `TsK5`, so tell T10b and rebuild BoydAssembly2. The Lean files were NOT regenerated
for the follow-up yet (they are the v25 state). Then update lean-team/TREES.md and tell T10b in lean-team/T10b.md.
Hash checks: `python <scratch keys2.py>` was a scratchpad script; equivalent check = recompute spec_region cache keys
as in AUDIT §15(b) (code hash f5241ec083) and compare pipe files with git HEAD except `proved`.

## Files made or changed

- New: `f345_code/tree_region.py` (driver; modes f7, fc, spec, pipe), `f345_code/lean-team/TREES.md`,
  `f345_code/lean-team/trees/` (gen_trees.py, chain2.sh, chainA/B.out, chain2_spec/pipe.out, trees_region.log, one
  JSON per finished stage: k3_d32..34_f7, k4_d44..48_fc, k4_d49_53_spec, k4_d54_55 .. k4_d130_inf_spec,
  k5_d75_75_pipe, k5_d76_77_pipe), `lean/GodelMonodromy/BoydTeam/T10b/Trees/*.lean` (11 files), this file.
- Appended: `f345_code/lean-team/T10b.md` (landing note), `f345_code/lean-team/HEAVY.txt` (TREES lines).
- No existing script, certificate, cache or region.log was edited.

## Open problems

- k5 78–80, 81–84, 85–90, 91–100, 121–160 (unified/spec_region, adaptive): "no split" still rests on log lines until
  the runs above finish (some logged runs were resumed from cache, AUDIT §38).
- k5 101–120, 161–∞: fixed grid by construction; no-cache PROOF OK re-confirmation not done.
- TREES.md does not yet record the follow-up results (they are in trees_region.log and this file).
- k4 49–53 tree is that of the cited spec_region run; the f7_region run (12:16) of the same stage was not compared.
- The trees fix which leaves the programs accepted; acceptance itself is still the program claim (or T7's checkers).
