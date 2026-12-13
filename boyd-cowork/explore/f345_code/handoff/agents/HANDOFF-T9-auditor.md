# HANDOFF: T9 (Lean rows k = 1 / reciprocal, then statement auditor)
AI-only, unrefereed. Written on the owner's stop order, 13 Dec 2026.

## Done
1. **Lean (lean/GodelMonodromy/BoydTeam/T9/), all with axioms [propext, Classical.choice, Quot.sound]:**
   - `PisotK1.lean`: the k = 1 row from the cited Dufresnoy–Pisot list (`DufresnoyPisot`, `k1_input`). Now superseded by T8's proved `boyd_k1_proved`.
   - `RecipT.lean`: the reciprocal row from Theorem T (`TheoremT`, `thmT_input`). The numerics are proved in Lean. The capacity bookkeeping (`CutData`, `theoremT_of_cut`) is proved, and the cited theorems are stated precisely (`HalisteStatement`, `RobinsonStatement`).
   - `Kronecker.lean`: Kronecker's theorem (`kronecker_off`) and `thmT_input'`. This is used by BoydAssembly2.
   - `DimitrovCongr.lean`: Dimitrov Prop. 2.2 for units (`dimitrov_congr`: P4 ≡ P2 mod 4; `graeffe_exists`; `dimitrov_prop22`: √(P2·P4) ∈ ℤ[[x]]).
2. **Statement audit: `boyd-cowork/explore/f345_code/lean-team/AUDIT.md`, §1–§47.**
   - Bugs found and fixed: B1 (unpinned Schur datum, §3/§6/§12).
   - Concerns resolved: C3 (§13), C8 (§23), C9 (§29), C10 (§28), C5 (§47), C6 (reduced to program claims, §28).
   - Integrity checks: certificate files against the proof runs (§15, by SHA-256 cache keys); the 362-versus-242 task count (§38, a resumed run).
   - Every BoydAssembly2 version up to v25 was re-elaborated and its axioms checked.

## Running when stopped
- Only a file watcher (Monitor) on `lean-team/trees/trees_region.log`. It has been stopped and logged in HEAVY.txt. T9 had no Lean or numeric process running.
- The C11 no-cache tree re-runs belong to the coordinator/T10b, not to T9. When stopped, T9 had audited:
  - k4 54–55, 56–60, 60–66, 66–76, 76–95, 95–130 and 130–∞: 0 splits, counters identical to the logged runs, sha256 matches;
  - k5 75 and 76–77: pipe.region has no split path.

## To resume the audit
- Re-elaborate the assembly and check axioms: `cd lean && LEAN_NUM_THREADS=1 lake env lean GodelMonodromy/BoydAssembly2.lean` (expect only `boyd_on_proved_rows2 … [propext, Classical.choice, Quot.sound]`).
- For each new C11 line in `lean-team/trees/trees_region.log`:
  - compare its counters with `unified/region.log` / `runA.log` / `runB*.log`;
  - compare its sha256 with `sha256sum boyd-cowork/explore/f345_code/certs/<file>`;
  - append to AUDIT.md §47.
- For new kernel-checked stages: check `sp = progSpec …` and `cs = certsKk.getD i []` by `rfl` in a scratch file importing the stage, plus `#print axioms`.

## Files made or changed by T9
- New Lean: `lean/GodelMonodromy/BoydTeam/T9/{PisotK1,RecipT,Kronecker,DimitrovCongr}.lean`.
- Reports: `lean-team/T9.md`, `lean-team/AUDIT.md`.
- Appended notes in `lean-team/T8.md` and `lean-team/T10.md` (messages and referee notes); one HEAVY.txt line.
- Scratch-only files in the session scratchpad (not part of the repo).

## Open problems (from AUDIT.md)
- **C2:** Theorem T (reciprocal row) is still a cited, AI-only project theorem (Robinson, Dimitrov, Haliste). `CutInput` would need potential theory.
- **C4:** the search output for 10 ≤ d ≤ 31 is trusted; its tag certificates were not generated.
- **C11 remaining:** the k5 stages proved by `unified/spec_region.py` (78–80, 81–84, 85–90, 91–100, 121–160) need no-cache tree re-runs. Then fix `F5`'s trees as was done for k3/k4.
- **Certificate bounds (`obound`):** proved only for k2 31–41 (T6, §41/§42). Still assumed for k2 41–∞, all k3, k4 and k5 stages.
- **Acceptance:** still assumed for k3 d = 32–34 (adaptive, trees now fixed), all k4 and all k5 stages; also `fc4448`'s program claims (annulus validity, box tests).
