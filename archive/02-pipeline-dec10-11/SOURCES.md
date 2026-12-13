# Sources for part 2 (pipeline): transcript map and file map
> AI-only research record, unrefereed. Written 13 Dec 2026 by an AI archivist from the sources linked below.

## Conventions
- Times in prose: Vilnius local (UTC+2). Transcript timestamps are UTC.
- Transcript reference: `T:<project>/<id8> L<line> @ <UTC>Z`.
  - project `C--` = `C:\Users\fresh prince\.claude\projects\C--\<id>.jsonl`
  - project `GM` = `C:\Users\fresh prince\.claude\projects\C--Users-fresh-prince-Desktop-coding-godel-monodromy\<id>.jsonl`
  - subagents: `<project>\<id>\subagents\agent-*.jsonl`
- Project files are linked relative to this folder (`../../explore/...` = LOCAL body, `../../boyd-cowork/...` = COWORK body).
- Transcripts were read only through their visible text (replies, user and orchestrator messages, tool calls), never hidden reasoning blocks.

## Dating finding (important)
The folder name says 10–11 Dec, but the sources show:
- **10 Dec (UTC 01:34–12:47)**: the LOCAL precursors (Theorem F made effective, k = 2 borders 9 353 → 1 400, Smyth reduction, verification to degree 40, Conjecture S, reciprocal side, referee). Files `../../explore/BOYD-*.md`.
- **11 Dec**: no Boyd or Gödel research activity in any local transcript (the 11 Dec sessions are unrelated owner projects). Nothing to archive for this day.
- **12 Dec 04:15–06:47 Vilnius**: Cowork run (W2/W2b) rebuilds Theorem F and proves k = 2 for d ≥ 41 (raw Cowork transcript not stored locally; `../../boyd-cowork/TRANSCRIPT.md` is a write-out by Claude).
- **12 Dec from 07:13 Vilnius**: Code sessions build the f345 pipeline, the k = 3 / k = 5 certificates, the referee reports, and the three wedge ideas.
No transcript mentions `BOYD-F345`, `WEDGE-*` or `f345_code` before 12 Dec 05:13 UTC.

## Transcripts used (Boyd-relevant, 10–12 Dec)
| UTC start–end | project/id | title (custom title) | used in |
|---|---|---|---|
| 12-09 15:34 – 12-10 14:37 | C--/06343b7d | Exec - Godel (orchestrator of 10 Dec) | threads/01 |
| 12-10 01:34 – 01:48 | GM/bf68b951 | Boyd - Smyth reduction, many-roots-out case | not covered (see README) |
| 12-10 01:34 – 01:50 | GM/623ab5ea | Boyd - push He's 0.3466 toward 0.4218 | not covered |
| 12-10 01:34 – 07:14 | GM/f2839046 | Boyd - verify for small degrees + literature | not covered |
| 12-10 06:01 – 06:15 | C--/05a31932 | Boyd - Conjecture S, two roots inside | not covered |
| 12-10 06:01 – 06:23 | C--/978a3ecb | Boyd - graded Smyth inequality (Conj S) | not covered |
| 12-10 06:43 – 07:23 | GM/168946d8 | Boyd - referee tonight's proofs | not covered |
| 12-10 06:43 – 10:01 | GM/87bebe52 | Boyd - reciprocal side (roots on circle) | not covered |
| 12-10 06:43 – 12:47 | C--/a0fd4d08 | Boyd - make Theorem F effective | threads/01 |
| 12-10 10:10 – 10:13 | GM/542b192c | Boyd - organise everything so far | not covered |
| 12-10 13:48 – 12-12 | C--/870dd899, C--/0ba5bceb, C--/0788b2f7 | Senior godel (orchestrators, active 12 Dec) | threads/03, 10, 11 |
| 12-12 05:13 – 07:05 | GM/855b3f0d | Boyd: referee Theorem F(2) certificates | threads/04 |
| 12-12 05:13 – 12-13 | GM/454a3a68 | Boyd: Master (k = 3, 4, 5; 73 subagents) | threads/05–09 |
| 12-12 05:13 – … | GM/ae3e27ea, GM/6c93cea2, GM/8125a0c8 | same start as Master (see threads/05) | threads/05 |
| 12-12 06:18 – 12:28 | GM/05cea069 | Wedge idea 1: linear range via Schur parameters | threads/10 |
| 12-12 06:18 – 12:17 | GM/195a25cd | Wedge idea 2: trade-off (T) and conjecture (S1) | threads/11 |
| 12-12 06:18 – 11:06 | GM/2af2950d | Wedge idea 3: fresh lenses, idea triage | threads/13 |

The 10 Dec deck/board/video sessions (e.g. GM/2abad08b "Deck - Boyd progress", GM/63884bb5) only present results; the boards are archived by the `boards-update` session.

## Main files
- LOCAL (10 Dec): `../../explore/BOYD-F-EFFECTIVE.md`, `../../explore/BOYD-N2.md`, `../../explore/BOYD-SUMMARY.md`, `../../explore/BOYD-REDUCTION.md`, `../../explore/BOYD-HE-PUSH.md`, `../../explore/BOYD-VERIFY.md`, `../../explore/BOYD-S-J2.md`, `../../explore/BOYD-S-SMYTH.md`, `../../explore/BOYD-CONJ-H.md`, `../../explore/BOYD-RECIPROCAL.md`, `../../explore/BOYD-REFEREE.md`.
- COWORK (12 Dec): `../../boyd-cowork/STATE.md`, `HANDOFF.md`, `TRANSCRIPT.md`, `MERGED.md`, `explore/BOYD-F.md`, `explore/BOYD-REFEREE-F.md`, `explore/BOYD-F345.md`, `explore/f345_code/**`, `explore/WEDGE-*.md`.
