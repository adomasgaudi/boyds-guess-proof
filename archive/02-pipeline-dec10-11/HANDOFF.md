# HANDOFF: archive part 2 (pipeline), stopped 13 Dec 2026 ~11:00 Vilnius on the owner's order
> AI-only research record, unrefereed. Partial: the thread files were not written yet.

## Done
- `SOURCES.md`: transcript map (session ids, titles, UTC ranges) and file map for this part.
- **Dating finding** (in SOURCES.md and in the shared note `NOTE-archive-dec10-11-dating.md`):
  - 10 Dec holds the LOCAL precursors (`explore/BOYD-F-EFFECTIVE.md`, `BOYD-N2.md` etc.).
  - 11 Dec has no Boyd work in any local transcript.
  - The f345, Schur and wedge pipeline is from 12 Dec: the Cowork run from 04:15 Vilnius, then the Code sessions from 07:13 Vilnius.
- One fact is already checked in the transcript (T:C--/a0fd4d08):
  - The 10 Dec k = 2 ("j = 2") border went N(2) = 9 353 → 3 162 → 2 389 → 1 400 (L304, L545, L927, L1597).
  - N(3) went 38 162 → 8 769 → 5 750 over the same steps.
  - The orchestrator "Exec - Godel" (C--/06343b7d) paused this work at 10 Dec 12:47 UTC (L1601).
- `_resume/`: the shared brief for thread writers (`BRIEF-COMMON.md`) and the transcript reader `dump.py`.
  - `dump.py` stream-reads one transcript and prints only visible text: replies, user and orchestrator messages, and optionally tool calls.
  - It never prints hidden reasoning blocks. One helper agent tripped a safeguard by reading those, and the script was changed so it can't happen again.
  - Also in `_resume/`: `titles.py` and `titles.txt` (the session list).

## Missing (none written)
Planned thread files under `threads/`, each with its sources listed in `SOURCES.md`:
- 01 Theorem F made effective and the k = 2 border, 10 Dec (C--/a0fd4d08, C--/06343b7d).
- 02a… Other 10 Dec local threads: Smyth reduction, He push, verification to degree 40, Conjecture S, referee, reciprocal side, summary, CONJ-H.
  - The helper for this group was stopped by a safeguard and was not restarted.
- 03 Cowork Theorem F rebuild: k = 2 for d ≥ 41, 48 certificates (`boyd-cowork/explore/BOYD-F.md`, `STATE.md`, `TRANSCRIPT.md`, `MERGED.md`).
- 04 Referee of the F(2) certificates (GM/855b3f0d, `BOYD-REFEREE-F.md`).
- 05 f345 core: rigorous Schur remainder, affine law, certificate LP, k = 3 (`BOYD-F345.md`, `f345_code/f7…f10`, GM/454a3a68).
- 06 `f8_REFEREE-SCHUR.md`.
- 07 Confinement and region checks.
- 08 k = 5 certificate forks.
- 09 Playbook and coordination (`f345_code/handoff/*`).
- 10 Wedge Schur (GM/05cea069).
- 11 Wedge trade-off (GM/195a25cd).
- 12/13 Wedge groundwork and lenses triage (GM/2af2950d).
- Also not written: `README.md` (chronology), `DEAD-ENDS.md`, `DECISIONS.md`, `RESULTS.md`, and the INDEX note for archive-lean.
  - For the INDEX note, use the format in the shared notes folder: `INDEX-HANDOFF-FORMAT.md`.

## How to resume
1. Read `_resume/BRIEF-COMMON.md`. It holds the rules, the link convention, the thread template and the extract format.
   - Its paths point to the old scratchpad. Use `_resume/dump.py` instead, run as `python _resume/dump.py FILE --from … --grep …`.
2. Write one thread file per item above.
   - Work through the listed sources, one process at a time, stream-reading.
   - Never read thinking blocks.
3. Collect the threads' dead ends, decisions and results into `DEAD-ENDS.md`, `DECISIONS.md` and `RESULTS.md`, with status labels (PROVED-ON-PAPER, REFEREED-BY-AI, ARB-CHECKED, EXACT-RATIONAL, FLOAT-NUMERICAL, LEAN, REFUTED, OPEN).
4. Write `README.md` as the chronology, with true dates.
5. Send the INDEX entry to the shared notes folder as `INDEX-02-pipeline.md`.
Nothing is committed.
