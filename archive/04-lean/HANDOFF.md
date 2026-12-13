> AI-only, unrefereed. Archive part 4 (Lean). Hand-off written 13 Dec 2026 ~11:00 local, when the owner ordered all work stopped.

# HANDOFF: archive part 4 (Lean), partial

## Done (written and complete)
| File | What |
|---|---|
| [PROOF-STATUS.md](PROOF-STATUS.md) | the definitive per-row table (BoydAssembly2 v25 and BoydClean), with theorem names, paths and remaining hypotheses; results outside Lean; C11 progress |
| [TIMELINE-LEAN.md](TIMELINE-LEAN.md) | Lean timeline 12 Dec 21:00 → 13 Dec 10:50, local time |
| [DECISIONS.md](DECISIONS.md) | owner decisions (verbatim), coordinator decisions, key agent design decisions |
| [ASSEMBLY2-VERSIONS.md](ASSEMBLY2-VERSIONS.md) | BoydAssembly2 v0–v25 table, the final theorem, every RowInputs2 field |
| [teams/T10-T10b-INTEGRATION.md](teams/T10-T10b-INTEGRATION.md) | the integrators T10 and T10b |
| [teams/T6.md](teams/T6.md), [T7.md](teams/T7.md), [T9.md](teams/T9.md) | certificates in the kernel; region/B&B checker; k = 1 / reciprocal rows and the auditor role |
| [AUDIT-TRAIL.md](AUDIT-TRAIL.md) | AUDIT.md §1–§47, concerns B1, C1–C11 |
| [VERIFY-AND-MEMORY.md](VERIFY-AND-MEMORY.md) | VERIFY.md as a checker's guide, HEAVY.txt, memory incidents, TOOLS.md |
| [phase2/GRADING.md](phase2/GRADING.md) | cold-read graders G1, G2 and GRADES.md |
| [runs/TREES.md](runs/TREES.md), [runs/THEOREMT.md](runs/THEOREMT.md), [runs/K45CERTS.md](runs/K45CERTS.md), [runs/LATE-REFEREE.md](runs/LATE-REFEREE.md) | 13 Dec supporting runs |

The helpers wrote T6, T7, T9, AUDIT-TRAIL, VERIFY-AND-MEMORY and GRADING; they were stopped by the order before
they sent their final reports. The files end with their own "open questions" sections and look complete, but
nobody has proof-read them against the sources.

## Missing (planned, not written)
- `01-PREHISTORY.md` (LEAN-A/B, L1/L2, LEAN-ASSEMBLY, BoydAssembly.lean; agent aa621142975049361) and
  `teams/T1.md`–`T5.md`: the helper was stopped while reading T2's transcript.
- `teams/T8.md` (Smyth's theorem, k = 1 / DP tree; agents a0b9a70086785b2e8, a4bbf85c672d064d7, afbf6b6dd0b2b0213).
- `phase2/ARCHITECT-AND-REWRITES.md`, `phase2/BOYDCLEAN-TREE.md`, `phase2/OWNER-STYLE.md` (architect, R1–R5d, the clean
  tree, the owner's style rules; [DECISIONS.md](DECISIONS.md) §A already has the owner's quotes).
- `phase2/BEAUTY.md`, `phase2/INSIGHT-CURIOSITY-ROUCHE.md`.
- `DEAD-ENDS.md`: raw material is in `_resume/C1.txt` and `_resume/E.txt` and at the end of each written file.
- `README.md` of this folder; the master `GLOSSARY.md` (draft terms: `_resume/glossary_lean_draft.md`).
- Merging the sibling parts' timelines and glossaries into the master INDEX (no sibling sent an `INDEX-*.md` note).
Some links in TIMELINE-LEAN.md and DECISIONS.md point to these missing files.

## How to resume
1. Read `_resume/COMMON-BRIEF.md`. It holds the rules, the sources, the agent-id map and the file format.
2. To turn a transcript into a readable narrative, run
   `python -I _resume/extract.py <agent.jsonl> <out.md>`. It stream-reads, and the files are under
   `C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding-godel-monodromy\454a3a68-…\subagents\`.
   `_resume/owner_lean2.md` has the owner's Lean-era messages (UTC).
3. Write the missing files listed above, one helper per group: (prehistory + T1–T5), (T8), (phase 2 ×2).
4. Then write DEAD-ENDS.md, the folder README, and the master GLOSSARY and INDEX.
5. Recheck PROOF-STATUS.md against the newest STATUS.md: T6 stage 41–∞, T2 k = 3 certificates, T7 k4 and k3 32–34,
   K45 and C11 were all still running at hand-off.
