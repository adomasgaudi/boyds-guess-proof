# GOAL-CHECK: the Goal frame against its sources

Checked 2026-12-08 21:51 Vilnius on the LIVE board, version `1796759492-255f` (my one publish, 21:51), by "Board - Goal Refresh". Live files re-read after publishing: all 7 sent files are byte-identical to `board/goal/out/` (live = local). `canvas.json` unchanged by me (sha 4656cc98…).

## The verdict shown

- Latest `/goal` hook verdict: **NOT MET**, 2026-12-08 **20:01 Vilnius** (18:01:50 UTC), the 77th check; 0 of 77 checks said met.
- At **20:01:52 Vilnius** the user typed `/goal clear` ("Goal cleared: …"). No `/goal` and no hook check since (log searched to its end, 21:44 Vilnius). So the hook is **off**; the frame shows the last verdict before the clear and says "HOOK OFF".

## Each line on the frame → source → result

| Frame line | Source | Result |
|---|---|---|
| Stamp "Updated 21:49 … latest hook verdict 20:01 … goal cleared by you 20:01" | build time; log entries 18:01:50 and 18:01:52 UTC | PASS |
| "Set 16:38 · reworded 16:39 · reworded 16:40 · set again 16:41 · cleared 20:01" | the five `/goal` commands in the log | PASS |
| Goal text in quotes | `/goal` of 16:41 Vilnius, verbatim (typos kept) | PASS |
| NOT MET block | verdict 20:01 (no "met/satisfied" in its first sentence) | PASS |
| "Latest verdict 20:01 · 0 of 77 hook checks met" | 77 "Stop hook feedback" entries | PASS |
| "HOOK OFF · you cleared the goal at 20:01; no check has run since" | `/goal clear` 20:01:52, none after | PASS |
| Tick strip, 77 ticks, blue set lines, grey clear line | same log entries | PASS |
| "The hook's words, 20:01: …" | verdict, verbatim (485 chars) | PASS |
| Row: Preprints checked against our work (done) · OURS | verdict "PREPRINTS-CHECK.md says"; `explore/PREPRINTS-CHECK.md` | PASS |
| Row: Others' preprints already give 0.3466 for all α: beat it · OUTSIDE FACT | verdict "two unrefereed November 2026 preprints already give (log 2)/2 = 0.3466 for all α"; PREPRINTS-CHECK.md | PASS |
| Row: A result newsworthy on its own · OURS | verdict quotes "a modest, unrefereed technical result, not newsworthy on its own" (PREPRINTS-CHECK.md L16) | PASS |
| Row: The κ (Salem-like) bound of more than low interest · OURS | verdict "KAPPA-BOUND.md rates the Salem-like bound 'low' interest" (`explore/KAPPA-BOUND.md` Verdict 5) | PASS |
| Row: A human checks the work · OURS | verdict "No human has checked the work"; `explore/REFEREE-SN.md` (AI referee only) | PASS |
| Row: Lean check of He's leg has a result file · OURS, + "file changed 20:54, after this verdict; not judged (goal cleared)" | verdict "lean/HE-LEG.md has no result file yet"; file mtime 20:54 | PASS |
| Row: A post verified new and ready · OURS, + "file changed 21:46 …" | goal text "to post on linkedin" (the 20:01 verdict names no post); `post/POST-DRAFT-5.md` newest draft | PASS |
| Header "6 of 7 · 5 ours, 1 outside fact" | the rows | PASS |

## Links (HANDOFF §11: frame links open only claude.ai URLs, so each file is a `GoalSrc-*` frame opened by `#play-…`)

| Link | Frame file live | Placed on canvas | Result |
|---|---|---|---|
| PREPRINTS-CHECK.md | yes (copy as saved 19:22) | x −8960, y 5061 | PASS |
| KAPPA-BOUND.md | yes (19:57) | **no** | **FAIL until placed** |
| REFEREE-SN.md | yes (19:02) | x −8960, y 1621 | PASS |
| HE-LEG.md | yes (20:54) | **no** | **FAIL until placed** |
| POST-DRAFT-5.md | yes (21:46) | **no** | **FAIL until placed** |

Not checked: clicking the links on the live canvas (no signed-in browser used this round). Earlier verify notes say `#play-<frame>` opens a live but unplaced frame; not confirmed by me.

## Style and fit

- Ours vs outside: ours rows have a solid blue left edge and the label OURS; the outside-fact row has a dashed orange edge, tinted background and the label OUTSIDE FACT. PASS.
- Width 1600, no horizontal scroll (Goal); no element wider than its box in any of the 5 source frames at 1000 px. PASS.
- Height: Goal content measured 1232 px at 1600 px (local, fallback fonts, runs 5–10 % tall); `$preview` 1240. Notes 1143 → 1240. **FAIL on the canvas until the layout owner sets `h` 1240 for Goal and Goal-notes** (now 920 / 1100, so the bottom rows are cut off).

## Still failing after the one publish (all need `canvas.json`, which only the layout owner edits)

1. `Goal.dc.html` h 920 → 1240 and `Goal-notes.dc.html` h 1100 → 1240.
2. Place `GoalSrc-KAPPA-BOUND`, `GoalSrc-POST-DRAFT-5`, `GoalSrc-HE-LEG` (spots in `board/LAYOUT-REQUESTS.md`, section "GOAL frame refreshed…", 21:55).
3. Only **1 artifact publish is left today** for all sessions (server, 21:51); the layout change needs it.
4. `GoalSrc-PRIOR-ART-3` and `GoalSrc-POST-DRAFT-3` are no longer linked (stale 19:24 copies); left live, archive is the layout owner's call.

`node board/goal/verify-goal.js <live folder>` on version 1796759492-255f: 38 PASS, 4 FAIL (items 1–2 above).
