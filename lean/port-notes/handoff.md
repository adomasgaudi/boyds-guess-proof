## Handoff (read first if you continue this)

Written 2026-12-09 ~01:30 Vilnius by "Lean - Assemble Doubled SZ" (context nearly full).

**Done:** Stage 0 (comparator binds the 3 He names; 31 meta entries + 9 docstrings; re-frozen, only the `comparator.json` hash changed). All 76 remaining vendored files copied with headers; fixes applied (port table below). `TheoremRNumerics.lean` [Lean, compiles with `lake env lean`, imported in `GodelMonodromy.lean`, meta entries added]. `Assembly.lean` written: `house_ge_doubled_of_recip`, `two_mul_natDegree_sq_le`, `natDegree_eq_card` (NOT compiled yet, NOT imported in `GodelMonodromy.lean`).

**Left, in order:**
1. Finish the port. A sequential driver `scripts/port_all.sh port-notes/run1` was still running at handoff (it marks dependents of a FAIL as BLOCKED; SymmetricIntegrality, AnalyticFormal, Faber, Hedgehog were fixed by hand after run1 recorded them, so their dependents need a rerun). Rerun from `lean/`: `bash scripts/port_all.sh port-notes/run3` (make sure no other `port_all.sh` is running first), fix each FAIL, then `node scripts/port_table.js` refreshes the table here. When all pass, add the 76 imports to `Vendor.lean`.
2. Compile `Assembly.lean` (`lake env lean GodelMonodromy/SchinzelZassenhaus/Assembly.lean`), fix, import it in `GodelMonodromy.lean`, add meta entries.
3. Stages 2a, 2b and the rest of 2c, as specified in "Stage 2" below: prove `∀ β, RecipDubininFor β`; then `house_ge_doubled` is a wrapper of `house_ge_doubled_of_recip`. Only then add `GodelMonodromy.SchinzelZassenhaus.house_ge_doubled` to `comparator.json` (+ `freeze.sh`, RUNLOG freeze row).
4. The brief's check loop: `check_all.sh`, comparator NO-SANDBOX, negative control (frozen copy with 2 → 3 rejected), `#print axioms house_ge_doubled`, RUNLOG and FINDINGS rows.

**Learned, not elsewhere:**
- Never run a parallel `lake build` of many vendored modules: 16 parallel Lean processes ran the PC out of memory ("failed to read file …olean.private"). 1–3 at a time is fine.
- `lake build <one module>` costs 10–60 s even when nothing changed; up to 6 min when other sessions build.
- Lean 4.36 / Mathlib breakages seen: `Finset.prod_le_prod` with a nonnegativity argument → `prod_le_prod₀`; `finset_sum`/`finset_prod` → `finsetSum`/`finsetProd`; `Matrix.mul_apply`, `Matrix.one_apply` now protected (a bare name under `open Matrix` silently picks another lemma); `Polynomial.coeff` is no longer a constant (write `q.coeff j`); `DifferentiableOn.div` / `ContinuousOn.div` conclude about `f / g` (use `DifferentiableOn.fun_div` / `ContinuousOn.div₀`; more heartbeats do NOT help there: Faber timed out at 1.6M); a `def` of a `Set ℂ` may need `noncomputable`; genuinely slow elaboration needs `set_option maxHeartbeats 1600000 in` (`scripts/port_heartbeats.js <Module> <log>` inserts it before each timing-out declaration).
- Juniors could not be started: after the first turn this session's turns were started by background events, and the app refuses `start_session` then.
- Shell trap: never put Markdown backticks inside a double-quoted `node -e "…"`; bash runs them as commands (this happened once here: it started a second port driver, stopped at once; no file was harmed).
- 2a: take Theorem J's real `n` = the degree, not the number of directions. 2c: choose `s = max(0.95, (1 + x/4)/2)`.

**Next concrete step:** `cd lean; bash scripts/port_all.sh port-notes/run3`, then fix the first FAIL.
