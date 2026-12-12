# lean/ — GodelMonodromy Lake project (WS-B)

**Status (2026-12-08): DONE — WS-B complete. `lake build` green (starter + Foundation smoke), axioms clean, no `sorry`.**

**Verification layer (2026-12-08): statements frozen in `Challenge/`, definitions in `GodelMonodromy/Defs/`, proofs in `GodelMonodromy/`. `lake comparator` PASS in no-sandbox mode (no WSL here). One command: `bash scripts/check_all.sh`. Read `GUIDE.md` first; every run is logged in `RUNLOG.md`; the statement graph is `STATEMENTS.md`.**

Progress log:
- [x] elan installed (toolchain `leanprover/lean4:v4.36.0`, commit 611c117b), ~3.3 GB in ~.elan
- [x] Lake project written, depends on Foundation `1a233b4f` (master, 2026-12-08), which brings Mathlib v4.36.0
- [x] `lake update` + `lake exe cache get` done (9117 Mathlib files, 404 s)
- [x] `lake build` green (all 18904 jobs)
- [x] axioms check clean: all ⊆ {propext, Classical.choice, Quot.sound}; `no_bool_liar` uses none; no `sorry`
- [x] `import Foundation` smoke test builds (Foundation compiled from source: 857 s, 3033 jobs; `#check incomplete` OK)
- [x] `lake build GodelMonodromy` green (158 s; 18254 jobs, Mathlib from cache). Only warning: Mathlib suggests `module` header (harmless)

## Layout
| File | Purpose |
|---|---|
| `lean-toolchain` | `leanprover/lean4:v4.36.0` (= Foundation's) |
| `lakefile.toml` | requires Foundation at a pinned commit; libs `GodelMonodromy`, `Smoke` |
| `GodelMonodromy.lean` | imports every proof file (so `lake build` covers them) |
| `GodelMonodromy/Defs/*.lean` | definitions only, shared by statements and proofs (frozen; human audit) |
| `GodelMonodromy/Starter.lean` | proposal §4 starter + `Circle` version of `no_static_liar` |
| `GodelMonodromy/ProductLiar.lean` | doubled liar in product semantics: dynamics theorem (explore/MANDELBROT-LIAR.md) |
| `GodelMonodromy/LehmerParadox.lean` | hidden liar / Lehmer system (another session; not yet imported or frozen) |
| `Challenge.lean`, `Challenge/*.lean` | frozen statements with plain docstrings, proofs `sorry`; lib `Challenge`, not a default target |
| `comparator.json` | challenge `Challenge` vs solution `GodelMonodromy`, 13 theorem names, permitted axioms |
| `FROZEN.sha256` | hashes of Challenge files, Defs and comparator.json (`scripts/freeze.sh`, `scripts/check_frozen.sh`) |
| `STATEMENTS.md`, `statements-meta.json` | generated statement graph; hand-kept Def/Lib/New/Sanity classification |
| `GUIDE.md`, `RUNLOG.md` | how to add a theorem; log of every verification run with its sandbox mode |
| `Smoke.lean` | `import Foundation` + `#check FFL.FirstOrder.Arithmetic.incomplete` |
| `scripts/check_axioms.lean` | axioms of **every** `GodelMonodromy.*` declaration, found automatically; errors on anything outside the three |
| `scripts/statements.lean`, `scripts/statements.mjs` | export of the statement graph to `STATEMENTS.md` |
| `scripts/check_all.sh` | frozen, build, axioms, statements, comparator; prints the sandbox mode |

## Install (once, user profile, ~5–10 GB total with caches)
In PowerShell:
```powershell
curl.exe -sSfL -o $env:TEMP\elan-init.ps1 https://raw.githubusercontent.com/leanprover/elan/master/elan-init.ps1
powershell -ExecutionPolicy Bypass -File $env:TEMP\elan-init.ps1 -NoPrompt 1 -DefaultToolchain leanprover/lean4:v4.36.0
```
Then open a new terminal so `~\.elan\bin` is on PATH.

## Build
```powershell
cd "$HOME\Desktop\coding\godel-monodromy\lean"
lake update                 # resolves Foundation + Mathlib, writes lake-manifest.json
lake exe cache get          # Mathlib .olean cache (Foundation itself builds from source)
lake build                  # GodelMonodromy + Smoke (Smoke compiles all of Foundation: slow first time)
lake env lean scripts/check_axioms.lean
bash scripts/check_all.sh   # (Git Bash) the full verification, see GUIDE.md
```
Acceptance: `bash scripts/check_all.sh` exits 0: frozen files unchanged, `lake build` green, the axioms of every declaration ⊆ {propext, Classical.choice, Quot.sound}, `STATEMENTS.md` regenerated without problems, `lake comparator` accepts. Record the run and its sandbox mode in `RUNLOG.md`.

## Starter changes vs PROPOSAL.md §4
- Wrapped in `namespace GodelMonodromy`; the `example` is now named `no_bool_liar` so its axioms can be printed.
- Added `no_static_liar_circle (z : Circle) : (z : ℂ) ≠ -(z : ℂ)` via `no_static_liar` and `simp` (`Circle.norm_coe`).
- Proof bodies unchanged from the proposal: all compiled first try on v4.36.0.

## Disk and time (first setup, 2026-12-08)
- `~\.elan`: 3.3 GB. `lean\.lake` (Mathlib cache + Foundation build): 7.7 GB. Total ≈ 11 GB.
- `lake update` + `cache get`: 404 s. Starter build: 158 s. Foundation smoke build: 857 s. Total ≈ 24 min.
- Rebuilds after editing a file under `GodelMonodromy/` take seconds to a few minutes.
