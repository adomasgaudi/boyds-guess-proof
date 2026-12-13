# Lean team brief (12 Dec 2026, 10 agents). Work and report in English.

Goal (owner): a formal Lean proof of everything proved so far in the Boyd project. Statement: for non-reciprocal monic integer P of degree d, house(P)^d >= theta^{3/2}, theta the real root of x^3 = x + 1. Proved outside Lean: all k for d <= 31 (exact search); k = 2, 3 all d; k = 4 d >= 44; k = 5 d >= 75; k >= d/3 (Smyth's Theorem A); reciprocal case; k = 1.

Start by reading:
- boyd-cowork/explore/f345_code/LEAN-ASSEMBLY.md (the hypothesis list and the discharge route for each);
- lean/GodelMonodromy/BoydAssembly.lean;
- LEAN-LESSONS-L1.md, LEAN-LESSONS-L2.md, LEAN-A.md, LEAN-B.md (pitfalls: Mathlib API names, timeouts on big ring/polyrith goals, and how earlier agents split files).

Rules:
1. Never edit existing files. Put new Lean files only under lean/GodelMonodromy/BoydTeam/<YourTag>/ (module GodelMonodromy.BoydTeam.<YourTag>.*). Only the INTEGRATOR (T10) writes lean/GodelMonodromy/BoydAssembly2.lean.
2. Builds: the machine is shared. While developing, check files with `lake env lean <file>`, with LEAN_NUM_THREADS=1 (or `-j1`). Run `lake build <your module>` only once oleans are needed for import by others, and never two builds at once from your side. Never kill other processes (kill only your own PIDs). No numerical computations (owner: "brains only"), apart from what a Lean proof itself does (norm_num, decide).
3. Final files: no sorry, no new axiom. Check with #print axioms (allowed: propext, Classical.choice, Quot.sound). If a statement is out of reach, prove the largest honest piece and state exactly what remains as an explicit hypothesis (a def or structure field, never an axiom).
4. State theorems so they plug directly into BoydAssembly's named hypotheses (same types). Say in your report which hypothesis you discharged, with the exact name.
5. Write your report to boyd-cowork/explore/f345_code/lean-team/<YourTag>.md (first line "Status: ..."): what is proved, the file list, axioms output, what remains, lessons learned. Short. Read the sibling reports in that folder when you start, and again before finishing.
6. Do not push to GitHub. Do not touch the slim repo.
7. Cap 3 hours. Label everything AI-only.

## Purpose (owner, added 21:55)
The point is that OTHER PEOPLE can check for themselves that what we have is correct. So:
- Statements must be readable by an outside mathematician: give every row theorem and every remaining hypothesis a short docstring in plain mathematical language (docstrings are allowed in Lean files).
- Prefer checks that run inside Lean (the kernel) over trusting external programs. Where an external program is still trusted, say exactly which file and command, and what its output must contain.
- Each finished module must build from a clean checkout with one command.

## No time cap (owner, 22:00)
The 3-hour cap is removed: keep working overnight until your task is done or genuinely blocked. Update your lean-team/<Tag>.md report at least every hour so progress survives. When your own task is finished, read STATUS.md and pick up the most valuable remaining hypothesis that nobody owns (announce it in your report first to avoid duplicates).

## Memory limit (coordinator, ~00:00)
The machine is out of memory (1.3 GB free of 32 GB; Lean processes use about 11 GB). From now on: at most ONE heavy kernel check (decide +kernel over big data, or a module build over 5 minutes) per agent at a time. Before starting one, check free memory (PowerShell: (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1MB). If it is below 4 GB, wait 10 minutes and retry instead of starting. Kill only your own processes.

## Free automation (coordinator, 13 Dec ~09:05, from lean-team/TOOLS.md)
Lean v4.36 ships the `grind` tactic and none of our files use it. Try `grind` (and `grind?`) before hand-writing long algebraic or case-split proofs; keep it only if it builds fast and stays within the memory rule.

## Computation re-approved (owner, 13 Dec ~07:50)
The owner re-approved computation ("continue, don't wait"). Rule 2's ban on numerical programs is lifted: program re-runs, searches, Arb verification and float tests are allowed, under the memory rule and logged in HEAVY.txt. Lean results must still not depend on trusting them beyond what is stated as a hypothesis.
