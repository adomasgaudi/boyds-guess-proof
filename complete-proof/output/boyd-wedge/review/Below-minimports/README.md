# Minimized imports for the 29-row cone

This folder holds a copy of the 410 hand-written Lean files behind `BoydClean.boyd_nonreciprocal_units_29_native`, with smaller imports. No statement or proof changed. The published folders are untouched. The toolchain and Mathlib revision are the pinned ones: Lean v4.36.0, Mathlib `fc4f59e577`.

## Result

File-level closure covers Mathlib, its packages and Lean core:

| Cone | Characters | Lines | Files |
| --- | ---: | ---: | ---: |
| Published | 126,394,683 | 3,139,232 | 11,542 |
| This copy | 67,906,389 | 1,700,131 | 5,175 |

| Import change | Module |
| --- | --- |
| `import Mathlib` → 5 Mathlib modules | `GodelMonodromy.BoydF345Chain.Chain` |
| `import Mathlib` → `Cyclotomic.Basic`, `Complex.Polynomial.Basic` | `GodelMonodromy.BoydAssembly` |
| `import Mathlib` removed | `GodelMonodromy.BoydTeam.T1.NoUnimodular` |
| `import Lean` removed | `BelowCertTaylorCompute` |

All 158 downstream modules then recompiled from this copy through the final export, in addition to the four changed modules. The export's axiom audit matches the published one: the same 1,028 axioms, namely `propext`, `Classical.choice`, `Quot.sound` and 1,025 native-decision axioms. [Audit log](logs/final-audit.log)

Three compute modules and 30 Taylor arithmetic packs now import only Lean's `Init`. Before, they pulled in all of Lean core. No other cone module is Mathlib-free.

- **Floor.** Three imports must stay. The statement uses `Polynomial.cyclotomic` and `mahlerMeasure`, and the `X^4 + 1` factor uses Mathlib's cyclotomic irreducibility from `Cyclotomic.Roots`. `MahlerMeasure` and `Cyclotomic.Roots` alone close over 5,136 files and 67,444,144 characters. Tightening every other import could save at most 39 files and 0.46 M characters. That would mean recompiling the whole cone, so it was not done.
- **Modules that resist.** The inward, scalar, circle, factor and mod-p modules state facts about `Row`, which stores polynomials in `ℤ[X]`, or about `Irreducible` over `ZMod p`. Making them Mathlib-free would change their statements or data types.

[results/closure.json](results/closure.json) gives the closure for each module before and after. [results/rebuild.jsonl](results/rebuild.jsonl) records each check.

## Declaration level

[declscan](declscan/) starts from the final theorem and follows every constant in each declaration's type and value. It then measures each declaration's source text once. Generated lemmas count as their parent.

- **Total.** 8,327,556 characters, 165,615 lines and 59,823 declarations, or 2,776 pages.
- **Packages.** Mathlib accounts for 7.15 M characters, Lean `Init` 1.16 M and Batteries 23 K.
- **Method.** Loading the full environment of the final module needed more than 4 GiB. Instead, `Integrated29` and the 29 row modules were scanned one at a time and merged. The final module's own glue constants came from its object file.

The result is in [dependency-closure.json](../../../../t3-live-status/proof-structure/dependency-closure.json).

## Reproduce

Run these from this folder. Every Lean run goes through the shared guard and is killed above a 4 GiB working set.

```powershell
python -B tools/cone.py before-cone.json
python -B stage.py --helper --retry
python -B tools/minimize.py GodelMonodromy.BoydAssembly
python -B tools/minimize.py GodelMonodromy.BoydTeam.T1.NoUnimodular
python -B tools/rebuild.py Smyth BelowCertTaylorCompute --jobs 1 --skip-built
python -B tools/measure_cone.py
python -B declscan/gen.py
bash declscan/runscans.sh
python -B declscan/measure.py
python -B tools/write_closure_json.py
```

- **Shadow tree.** `objects/GodelMonodromy` holds hard links to the original objects, so rebuilt modules can shadow them.
- **Probe.** `tools/lean/PlainMinImports.lean` reports ImportGraph's `#min_imports` result as a plain list, also for non-module files. Probes run bottom-up, because an upstream `import Mathlib` hides what a module needs.
- **Suspect imports.** `minimize.py` first drops ten suggested Mathlib modules that come only from simp-attribute and tactic-extension records. If the compile fails, it adds them back.
