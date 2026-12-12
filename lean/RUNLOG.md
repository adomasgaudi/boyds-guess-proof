# RUNLOG: every verification run (append-only)

Machine: the user's Windows 11 Pro PC (no WSL distribution, no `bwrap`), Git Bash + PowerShell. Toolchain `leanprover/lean4:v4.36.0` (611c117b). Foundation `1a233b4f` (Mathlib v4.36.0 via Foundation). `lake-manifest.json` sha256 `9a0896ef…8c2f2d`. Not a clean clone: the existing `.lake` cache was reused.

**Mode legend.** *sandboxed* = run inside `bwrap` (the standard). *NO-SANDBOX* = `--inadvisably-no-sandbox`: the same kernel checks, but the project's own build code runs unconfined. That is fine for our own code but **not** a guarantee against a malicious project, so it is recorded as the weaker pass.

| Date | Command | Mode | Result | Notes |
|---|---|---|---|---|
| 2026-12-08 | `lake comparator` | sandboxed | **could not start** (exit 2) | "`lake comparator` sandboxes the code it checks with `bwrap`, which needs Linux namespaces." Same for `lake check`. |
| 2026-12-08 | `lake comparator --inadvisably-no-sandbox` | NO-SANDBOX | **PASS** (exit 0), 42 s | Challenge `Challenge` vs solution `GodelMonodromy`, 13 theorems (4 starter + 9 ProductLiar). "Lean default kernel accepts the solution. Your solution is okay!" |
| 2026-12-08 | negative control: `below_threshold` hypothesis `p ≤ 3/4` changed to `p ≤ 4/5` in `Challenge/ProductLiar.lean`, then `lake comparator --inadvisably-no-sandbox` | NO-SANDBOX | **REJECTED** as it should be (exit 1) | "Challenge and solution theorem statement do not match: 'GodelMonodromy.ProductLiar.below_threshold'". File restored; sha256 identical before and after (`46ce097f…`). |
| 2026-12-08 | `lake check --inadvisably-no-sandbox` | NO-SANDBOX | **PASS** (exit 0), 48 min 55 s | Default targets `GodelMonodromy` + `Smoke` (so all of Foundation and the Mathlib it uses are exported and replayed). "Lean default kernel accepts the solution. Uses axioms: propext, Quot.sound, Classical.choice". |
| 2026-12-08 | `lake check --inadvisably-no-sandbox --paranoid` | NO-SANDBOX | __PARANOID__ | Runs all checkers bundled with the toolchain besides Lean's kernel: `leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche`, `con-ron`. |
| 2026-12-08 | `scripts/check_frozen.sh` | local | **PASS**; tamper test **caught** | A one-line edit of `GodelMonodromy/Defs/Starter.lean` gave "FAILED … FROZEN: CHANGED", exit 1; then reverted. |
| 2026-12-08 | `lake env lean scripts/check_axioms.lean` | local | **PASS** | 29 declarations, all ⊆ {propext, Classical.choice, Quot.sound}; `no_bool_liar` uses none. |
| 2026-12-08 | `scripts/statements.lean` + `statements.mjs` | local | **PASS** | `STATEMENTS.md`: 29 declarations, all with docstrings, a Side classification and clean axioms. |
| 2026-12-08 | `lake build GodelMonodromy` with `SchinzelZassenhaus/He.lean` (He leg) | local | **PASS** (18262 jobs, 8 min) | See `HE-LEG.md`. No sorry. |
| 2026-12-08 | `lake env lean scripts/check_axioms.lean` | local | **PASS** | 60 declarations, all ⊆ {propext, Classical.choice, Quot.sound}. |
| 2026-12-08 | `lake comparator --config=<scratch: comparator.json + he_product_ineq, house_ge_of_not_reciprocal, house_ge_of_not_unit> --inadvisably-no-sandbox` | NO-SANDBOX | **PASS** ("Your solution is okay!", 16 names) | `comparator.json` itself not edited (frozen file; names still to be added by the statement author). Negative control, the same config plus the unproved `house_ge_doubled`: rejected, exit 1 (missing constant). |
| 2026-12-08 22:06 Vilnius | `check_frozen.sh`; `lake build`; `check_axioms.lean`; `lake comparator --inadvisably-no-sandbox` | NO-SANDBOX | **PASS** (comparator exit 0, 1,705 s) | Theorem J leg added: `Vendor` lib (10 vendored files), `GodelMonodromy/TheoremJ/`. 14 theorems incl. `GodelMonodromy.TheoremJ.theorem_J`: "Lean default kernel accepts the solution. Your solution is okay!" `check_all.sh` step 4 (STATEMENTS.md) fails on missing `statements-meta.json` entries for the He leg (`GodelMonodromy.He.*`), not on Theorem J; see `THEOREM-J-LEG.md`. |
| 2026-12-09 01:30 Vilnius | `lake env lean GodelMonodromy/SchinzelZassenhaus/TheoremRNumerics.lean`; `scripts/port_all.sh` (76 vendored files, sequential) | local | numerics **PASS** (no errors, no `sorry`); port **44 of 76** build so far | Assembly session (`ASSEMBLY.md`). `house_ge_doubled` NOT proved; `Assembly.lean` (conditional form) not yet compiled. `check_all.sh` and comparator not rerun this session. |

## Freezes

| Date | By | Files | Why |
|---|---|---|---|
| 2026-12-08 | MANDELBROT-LIAR session (also the prover, see caveat) | `Challenge.lean`, `Challenge/Starter.lean`, `Challenge/ProductLiar.lean`, `GodelMonodromy/Defs/Starter.lean`, `GodelMonodromy/Defs/ProductLiar.lean`, `comparator.json` | First freeze. **Caveat:** these statements were written after their proofs, by the same session, so PLAN §4 Q3 ("author ≠ prover") is not met for them. A human read of `Challenge/` and `Defs/` (ADOPTION #6) closes that gap. |
| 2026-12-08 20:20 Vilnius | Task 1 freezing session (NEXT-TARGET.md; **not** the prover, wrote statements before reading He.lean) | new `Challenge/DoubledSZ.lean` (`66dbe629…`), `Challenge.lean` (import added, `5cb7b2ad…`); 7 files in `FROZEN.sha256` | Doubled Schinzel–Zassenhaus statements `he_product_ineq`, `house_ge_of_not_reciprocal`, `house_ge_of_not_unit`, `house_ge_doubled`. `lake build Challenge` PASS (sorry only); `check_frozen.sh` OK before and after. `comparator.json` **not** updated (outside this session's scope). Checks and diffs: `FREEZE-DOUBLED.md`. |
| 2026-12-08 21:07 Vilnius | "Lean - Theorem J Leg" session (`local_49a7996f`). **Same session is freezer and prover**: statement written and frozen before any proof line | new `Challenge/TheoremJ.lean` (`5fe91bbd…`), `Challenge.lean` (import added, `8719f553…`), `comparator.json` (+ `GodelMonodromy.TheoremJ.theorem_J`, `fc0ca4ee…`); 8 files in `FROZEN.sha256` | Theorem J (SN-ATTEMPT §3.2) in the boundary-product chart. `lake env lean Challenge/TheoremJ.lean`: sorry warning only. Silly-case hunt `theorem-j-sanity.js` (equality cases n = ½ and n = 1, 200 random configs, negative control). `check_frozen.sh` OK before (apart from the new file) and after. Details: `THEOREM-J-LEG.md`. |
| 2026-12-08 23:30 Vilnius | Lean - Assemble Doubled SZ (senior, not the He prover) | `comparator.json` (+ `he_product_ineq`, `house_ge_of_not_reciprocal`, `house_ge_of_not_unit`; hash `325bff13…`) | Stage 0 of `ASSEMBLY.md`: bind the He leg's three proved frozen names (GUIDE §3 step 2). `check_frozen.sh` OK (8 files) before; `freeze.sh` then changed only the comparator hash; Challenge files untouched. `statements-meta.json`: 31 He entries added; 9 docstrings added to helper lemmas in `He.lean` (comments only). |

## How to rerun

```bash
cd lean && bash scripts/check_all.sh          # frozen, build, axioms, STATEMENTS.md, comparator (picks the mode)
lake check --inadvisably-no-sandbox           # ~50 min here (replays Foundation + Mathlib)
lake check --inadvisably-no-sandbox --paranoid
```
On Linux/WSL with `bubblewrap` installed, drop `--inadvisably-no-sandbox` and record the run as *sandboxed*.
