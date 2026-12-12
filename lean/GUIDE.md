# GUIDE: how the Lean side is organized and how to add a theorem

> For any agent or person writing or checking Lean in this project. Read before touching `lean/`. Modeled on the layout the FLT formalization and the Alpöge/Sernau runs relied on: what is claimed is kept apart from how it is proved, and both are kept apart from what is merely known.

## 1. Three kinds of file

| Folder | Holds | Who may edit | Checked by |
|---|---|---|---|
| `GodelMonodromy/Defs/*.lean` | **Definitions only** (no theorems). Shared by statements and proofs, so both talk about the same objects. Every definition has a plain-words docstring. | The statement author only. A human should read every line (audit card, ADOPTION #6). | `scripts/check_frozen.sh` (hashes) |
| `Challenge/*.lean` (+ `Challenge.lean`) | **Frozen statements**, each with a plain-language docstring, every proof `sorry`. Not a default build target. | The statement author only, **never the proving session**. Change = rerun `scripts/freeze.sh` + a line in `RUNLOG.md`. | `scripts/check_frozen.sh`; `lake comparator` |
| `GodelMonodromy/*.lean` (+ `GodelMonodromy.lean`) | **Proofs**: the same theorem names and statements as in `Challenge/`, plus helper lemmas (each with a docstring). | Proving sessions. | `lake build`, `scripts/check_axioms.lean`, `lake comparator`, `lake check` |

## 2. Known results vs our own argument (the Lib/New split)

The split is kept as a **column** (`Side`) in `STATEMENTS.md`, set in `statements-meta.json`. Files are not split into `Lib/` and `New/` folders: the project's paper documents (`explore/`, `math/`) link to the current file paths.
- **Def**: a definition. Its fidelity to the paper is a human judgement; no proof can check it.
- **Lib**: known mathematics that we only formalize (the real quadratic family, monotone interval maps, algebra). Give its source in the `paper` field. A Lib theorem being proved in Lean says nothing about novelty.
- **New**: this project's own argument or reading (e.g. "the doubled classical liar converges to the Boolean oscillation"). These are the rows a reader of a write-up should check first, and the only ones that can carry a claim of novelty.
- **Sanity**: sanity checks with no content (the proposal's starter).

`scripts/statements.mjs` fails if a declaration has no entry or no docstring, so the table cannot silently fall behind the code.

## 3. Adding a theorem (the workflow)

1. **Author (not the prover):** put any new definitions in `GodelMonodromy/Defs/<Topic>.lean`, each with a docstring. Write the statement in `Challenge/<Topic>.lean` with a plain-language docstring and `:= by sorry`. Import it in `Challenge.lean`. Run a silly-case hunt: is the statement satisfiable, is it trivially true (empty hypotheses, `p = 0`, constant maps), is its negation provable?
2. **Author:** add the theorem name to `comparator.json` and entries to `statements-meta.json`, run `bash scripts/freeze.sh`, and record the freeze in `RUNLOG.md`.
3. **Prover:** write `GodelMonodromy/<Topic>.lean` importing the Defs file, with the **same names and statements**, and import it in `GodelMonodromy.lean`. Do not touch frozen files: `check_frozen.sh` will fail if you do.
4. **Anyone:** run `bash scripts/check_all.sh` (frozen hashes, build, axioms of every declaration, `STATEMENTS.md`, comparator). Record the run in `RUNLOG.md`, including the comparator mode (sandboxed or no-sandbox).
5. Before a headline claim: `lake check --paranoid` (several independent kernels; see `RUNLOG.md`), and a human reads `GodelMonodromy/Defs/` and the `Challenge/` docstrings against the paper.

## 4. What each check does and does not show

| Check | Shows | Does not show |
|---|---|---|
| `lake build` | Everything elaborates and the Lean kernel accepts it. | That the statements mean what the paper says. |
| `scripts/check_axioms.lean` | No declaration in any `GodelMonodromy.*` module uses an axiom outside {propext, Classical.choice, Quot.sound} (this catches `sorry`). It finds declarations automatically, with no hand list. | Anything about `native_decide`-free proofs beyond the axiom list (`native_decide` shows up as the `Lean.ofReduceBool` axiom, so it *is* caught). |
| `scripts/check_frozen.sh` | Statement files, definitions and `comparator.json` are byte-identical to the last freeze. | That the freeze itself was right. |
| `lake comparator` | Each named theorem in the solution has **exactly** the frozen statement and permitted axioms, and is accepted by the kernel (negative control in `RUNLOG.md`: a weakened hypothesis is rejected). | Fidelity of the statement to the mathematics (human audit). With `--inadvisably-no-sandbox`, it also does not protect against a malicious project. |
| `lake check --paranoid` | The exported project replays in several independent kernels (`leanchecker-paranoid`, `lean4lean`, `nanoda`, `con-leche`, `con-ron`). | Same limits as above. |

## 5. Files at a glance

`STATEMENTS.md` (generated statement graph) · `RUNLOG.md` (every verification run, with mode) · `FROZEN.sha256` · `comparator.json` · `statements-meta.json` · `scripts/` (`check_all.sh`, `check_frozen.sh`, `freeze.sh`, `check_axioms.lean`, `statements.lean`, `statements.mjs`).
