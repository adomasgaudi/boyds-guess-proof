# HANDOFF: boards update (design board artifact + local boards), 13 Dec 2026 ~11:15

AI-only. Session "boards update", started by "Boyd: Master". Nothing committed.

## Live artifact
- Artifact 5f8d92f4-1d59-426d-996d-a089dd252a25 ("Boyd - Workspace v2", https://claude.ai/artifact/CoMpzTogtUAbK8cpoDquaU).
- Live version: **1797152349-6b10** (last good one; no publish was left half-done). Always republish with base_version from list_files.
- Source copies of every artboard + canvas.json, read from the live version: `board/artifact-src/project/`.
  Note: the live scrubber (`T3TimeB-Scrubber-tln1.dc.html`, sha c3b7c25a…, 92,863 B) differs from what this session last published (92,043 B), so someone edited it by hand afterwards. The copy in artifact-src is the live one.

## Done
1. 1797151750-d889:
   - The scrubber has 81 steps. Two were added: 13 Dec 10:01 (Lean v24/v25) and 10:34 (the AI referee rated k = 4, d = 41 "sound with fixes", so the row is now level R).
   - A new artboard, `HistoryGraphs-1213.dc.html` (5 graphs).
   - The status boxes on `WhyStuck.dc.html` are updated to 13 Dec.
   - `canvas.json` has an entry for the new artboard.
2. 1797152087-d7d3 + 1797152093-7657:
   - The scrubber slider now maps to real time, 8 Dec 00:00 → 13 Dec 11:00.
   - It has day and 6-hour tick marks plus one mark per event.
   - It shows the latest event at or before the dragged time.
   - Arrow keys, Home and End step by event.
   - The artboard is now 760 px high.
3. 1797152349-6b10 adds **smooth dragging**:
   - The slider runs in 1-minute steps, the thumb follows the pointer, and the label shows the dragged time live.
   - The label reads "Dragged to … · showing event N of 81 (event time)".
   - The logic was tested in Node with a stub runtime. It was NOT checked in the page: Chrome's extension timed out on the board, and the built-in browser is not signed in to claude.ai.
4. Local files:
   - `board/live/status.json` was regenerated with `derive.js`.
   - `board/snapshots/2026-12-13/` holds 5 SVGs, `data.json`, a README and the generators.

## Outstanding owner requests
- **Timeline accuracy audit ("this is deffinitely not accurate"). NOT DONE, nothing published for it.** Findings so far, all from primary evidence:
  | Step | Problem | Evidence | Fix |
  |---|---|---|---|
  | #0 "8 Dec ≈" | Shows Rhin–Wu d ≤ 28 as known from 8 Dec. The project first noted it on 10 Dec 03:42. | BOYD-LITERATURE.md, first write 10 Dec 03:42 | Start at 8 Dec 17:01 instead: Boyd's guess named as a target, Pritsker s = 1 cited (TARGETS-2.md). Move the d ≤ 28 literature band to a new 10 Dec 03:42 step. |
  | #1 Theorem K at "19:32 ≈" | Wrong time | KAPPA-BOUND.md, mtime 19:57, header "about 20:00" | Set 19:57 ≈ |
  | #3 float search ≤ 40 at 10 Dec 08:50 | Runs finished earlier | Last run files in `explore/boyd-verify-runs/v3`: d = 30 at 04:31, d = 40 at 07:55 | Use 07:55 ≈, and add a 04:31 ≈ step for d ≤ 30 |
  | #6 at 10 Dec 11:23 | Says k = 2 from d ≥ 1,400; at 11:23 it was 2,389 | `boyd-n2-certify-2389.log` 11:07, `-j3-5750.log` 11:21; BOYD-SUMMARY 12:13 says 2,389; the 1,400 value is in `boyd-n2-certify-1400B.log` 14:45 / BOYD-N2.md 14:47 | Set 2,389 at 11:23; add a new 14:47 ≈ step for 1,400 |
  | #10 two-cut s ≤ 0.992 at 12 Dec 06:30, level P | At that save it was a paper idea, not yet checked | BOYD-RECIP2.md status: "first save… NOT yet checked numerically" | Level A at 06:30, P at 07:49 (RECIP3) |
  | #14 F(2) extended to d ≥ 22 at "08:10" | The extension text already existed at 07:36 local, before #13 | Transcript 855b3f0d, 05:36Z; BOYD-REFEREE-F.md first write 07:36 | Move to 07:36 ≈, ahead of the search d ≤ 21 step at 08:07 (confirmed, transcript 06:07Z) |
  | #39 τ₂ wedge at "12:00 ≈" | Earliest evidence is later | First "0.289 d" text at 10:13Z = 12:13 | Use 12:13 ≈ |
  | #50 search d ≤ 30 at 14:18 | Lumps three proofs into one step | `f345_code/search/drive.log`: d = 28 at 11:55, d = 29 at 12:57, d = 30 at 14:18 | Split into three steps. archive/03 TIMELINE says "~15:45", which is the handoff-writing time, not the proof time |
  | #70 "Partly in Lean" at 19:25 | No source found for that time | LEAN-LESSONS-L2 11:48, L1 12:09, LEAN-B 16:00, LEAN-A 17:24 | Re-time or split |
  | #71 at 21:05 | k = 4 d = 41–43 "numerical" overstates: floats exist only for d = 41 (also d = 36, 32) | K4-OPUC §5 20:58; the k = 5 73–74 probes are region.log 19:16 / 19:56 | Split; mark only d = 41 numerical |
  | #72 at 21:45 | Wrong time | Owner stop 21:10–21:12; BoydAssembly.lean builds 21:42 | Re-time |
  | #76 at 05:59 | Should be 05:55 | v21 05:54–05:56 | Set 05:55 |
  - Confirmed as accurate:
    - **10 Dec:** 03:48, 09:07, 09:23, 12:01.
    - **12 Dec:** 05:55 ≈ (BOYD-F §10.5), 06:42, 07:49, 08:17, 08:42, 08:57 (Theorem U, transcript 06:59Z), 09:05, 09:06 (d ≤ 27, transcript 07:06Z), 11:25 (Theorem L, 09:25Z), 11:30 (L2, 09:29Z).
    - **12 Dec region.log steps:** every one checked matches the log lines (08:35 … 18:59); search d = 31 at 16:37 also matches.
    - **13 Dec:** 00:35, 03:59, 08:30, 10:01, 10:20, 10:34.
  - Early events to add, from `history-before-12dec.json` in the notes folder of session local_8862b538:
    - 8 Dec 17:01: target named.
    - 8 Dec 18:43: Theorems J and R give 0.378 for reciprocal α, short of Boyd's bound.
    - 8 Dec 19:12: restricted-coefficient search reaches Boyd's optimum; not a complete check.
    - 10 Dec 08:15: Theorem F, not effective.
    - 12 Dec 04:43: the wedge sessions W3–W7 start; lemmas only.
    - There was no Boyd work on 9 Dec or 11 Dec (no Boyd files dated those days), so those gaps are real.
  - Also still to do: attach a source to every step note, and re-check 12 Dec 05:40 ≈ (BOYD-F §0–4; time not pinned).
  - Method that works:
    - Rebuild the steps as ordered "paint" operations per row (differences between consecutive steps), then reorder and edit them.
    - Primary times come from region.log, `search/drive*.log`, log-file mtimes, and the transcripts.
    - To search the transcripts, use `board/artifact-src/audit-wip/grepts.py` (stream grep). Transcript timestamps are UTC; local = +2 h.
    - The current steps are listed in `board/artifact-src/audit-wip/scrubber-steps-dump.txt`.
- **Smooth dragging:** done (see item 3 above). It only needs an in-page check by someone who can open the board.

## Local files
- Artifact sources: `board/artifact-src/project/` (live copies).
- Snapshots: `board/snapshots/2026-12-13/`.
- Live board: `board/live/status.json`.
- Generator: `board/snapshots/2026-12-13/build.py`. Its paths point at a scratchpad, so adjust them before reuse.
