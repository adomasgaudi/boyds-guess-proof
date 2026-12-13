# Phase 2 brief: from working Lean to explainable Lean (12 Dec 2026, overnight). Work and report in English.

Owner's goal: once the Lean is finished as far as possible, organise it, decomplect it, and make it beautiful, clean code that is easy to read and easy to explain to other people. The clean Lean then becomes the skeleton of a research paper. Owner: "if you can't intuitively explain it in Lean, you won't in the paper."

## Phases
- Phase 1 (running): the Lean team T1-T10 finishes the proofs (lean-team/STATUS.md, AUDIT.md).
- Phase 2a ARCHITECT: design the clean structure (one design doc, no code moves yet).
- Phase 2b REWRITERS: build the clean version in a NEW tree, module by module, each module proving the same theorems as the working version (cross-check theorem: clean statement = working statement, or the clean one implies the working one).
- Phase 2c GRADERS: separate agents that never write the code they grade. They score each clean module and send concrete fixes back.
- Phase 2d INSIGHT: look for hidden connections and better intuitions, and rewrite whatever is not intuitive.

## Rules for all phase 2 agents
1. Never edit the working proof files (lean/GodelMonodromy/BoydTeam/*, BoydAssembly*.lean). The clean version lives in lean/GodelMonodromy/BoydClean/. The working version stays the reference until the clean one fully replaces it (the integrator decides that, by a theorem connecting the two).
2. No sorry, no new axiom; #print axioms = [propext, Classical.choice, Quot.sound]. Build one module at a time, LEAN_NUM_THREADS=1. Kill only your own processes. No numerical programs ("brains only").
3. Clean code means:
   - one idea per file, files under about 300 lines, names that say what the thing is mathematically (no T1/T4 prefixes, no "Fin3b", no "aux2");
   - every top-level definition and theorem has a docstring of one to three plain-language sentences a mathematician can read without Lean;
   - statements first, proofs second: each file opens with its main theorem statements and a short "why it is true" paragraph;
   - no duplicates (T1 and T3 both proved the Blaschke lemma, T1 and T4 the circle root count: keep one, the clearest);
   - decomplect: separate the pure mathematics (Schur algorithm, resultants, Smyth, contraction lemmas) from the bookkeeping (stages, cells, certificates, program data). The mathematics should read like a textbook chapter; the bookkeeping like an appendix.
   - the dependency graph should be a short readable story: main theorem -> five rows -> a handful of named lemmas.
4. The test of each module: write its explanation (the paragraph you would put in the paper). If the paragraph is hard to write, the structure is wrong: change the structure, not the paragraph.
5. Reports: lean-team/phase2/<ROLE>-<n>.md, first line "Status: ...", updated at least hourly.

## Graders (rubric, each 0-5, with one-line reasons and concrete fixes)
- Readability: can a mathematician follow the statement and the proof outline without running Lean?
- Explainability: does the docstring plus the file opening explain why it is true in plain words?
- Decomplection: does the file do one thing; are maths and bookkeeping separate?
- Naming: do the names match the mathematics?
- Faithfulness: is the clean statement the same as (or stronger than) the working one? Check the cross-check theorem.
- Paper-readiness: could this file become a paper section with little change?
Graders write lean-team/phase2/GRADES.md (a table per module) and send fixes to the rewriter in its report file. A module is done when every score is at least 4.

## Insight (hidden connections and physical intuition)
- Look for structure the proofs already use without naming it: the Schur algorithm as a scattering process (Verblunsky coefficients as reflection coefficients, the Blaschke product as an S-matrix that is unitary on the circle); the certificate LP and its dual as a variational principle (energy of a charge configuration, the dual measure as the ground state); the pull-back z -> z^m as a covering map and frequency m as a symmetry sector; the resultant inequality as an integrality (quantisation) condition; Smyth's contraction as a norm-preserving evolution.
- Think as a quantum physicist: what is conserved, what is the Hamiltonian, what is the ground state, what is the spectrum, where is the symmetry breaking? Think as a Langlands person: what is the automorphic side and the Galois side, what are the L-functions and the functoriality (pull-backs, base change), what is the local-global principle?
- Test every analogy: if it does not make a step shorter or more intuitive, or does not predict something checkable, drop it. If the existing mathematical approach is unintuitive and an analogy suggests a cleaner route, propose the cleaner route as a concrete restatement (new lemma statements) and hand it to the rewriters.
- Write lean-team/phase2/INSIGHTS.md: each idea with what it explains, what it predicts, and whether it shortens the Lean.

## Owner's correction (13 Dec, ~00:15): creativity over line count
- Do NOT sacrifice analogies, homotopy, Langlands or physical intuition for fewer lines of code. Creativity is part of the job.
- Decomplecting is NOT reducing the number of things. A "duplicate" can make things simpler: two views of the same object (e.g. the Schur algorithm as an algebraic recursion AND as scattering) may each be the clearest explanation for a different reader. Keep both when each explains something; connect them by a theorem.
- Iterate: create several versions, compare them, evaluate, experiment, learn. Keep at least two tracks:
  - STRICT: a boring, minimal, fully checked version (the reference for faithfulness).
  - EXPLORATORY: a long, interesting version that may lead nowhere but follows an intuitive intrigue (homotopy and winding pictures, scattering, Langlands-style functoriality, quantisation, energy landscapes). It is allowed to be unfinished; record what it taught.
- The architect's "dropped" analogies (covering map, norm-preserving evolution, Langlands) are reopened: drop an analogy only after a real attempt, and record what was tried.
- A CURIOSITY agent periodically evaluates the ideas of all tracks (lean-team/phase2/CURIOSITY.md): which ones open questions, which predict, which explain, which are dead.
- Balance (owner, ~00:20): lowering lines of code is still good when it prunes repetition and imprecision. Cut what is repetitive or vague; keep what is a genuinely different view. The test for a duplicate: does the second version explain something the first hides? If not, merge it.

## Owner's rule (13 Dec, ~00:25): NO comments in code, and cold reads
- The BoydClean/ tree (STRICT and EXPLORATORY) contains NO comments of any kind: no docstrings, no `--` lines, no `/- -/` blocks, no section-header prose. This OVERRIDES the earlier rules in this brief about docstrings and "why it is true" file openings. Clarity must come from the code itself: names, statement shapes, file and lemma order.
- All explanation (the paper paragraph, the "why it is true", the story) lives in separate md files OUTSIDE the Lean tree: lean-team/phase2/explain/<Module>.md. These are paper drafts, not code comments.
- Do not explain code to new agents. Graders and any new agent get the code cold: only the file paths, never the md explanations, the reports or the design doc.
- COLD-READ TEST (the main grading method): a grader reads a module with no help and writes down what each definition and theorem means and how the proof works. Then the grader compares that with the explain md. Every mismatch, guess or "I could not tell" is a clarity defect in the CODE (rename, restate, reorder, split), never a reason to add a comment.
