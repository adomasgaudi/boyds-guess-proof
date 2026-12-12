# Sticky play controls: check table

Task "Board - Sticky Controls" (user: "all play controls should be sticky as i can't use them if i scroll"). Started 21:45 Vilnius, 8 Dec. Live version read: `1796759111-ef51` (21:45).

## How the frames were found
Every `project/*.dc.html` on the live board (63 files incl. notes, GoalSrc, Links, Paper parts 1–4) was downloaded and searched for `<button>`, `<input>`, `<select>`, `onClick`/`onInput`, `<details>`, `<audio>`, `<video>`. Only 7 frames have controls. `Rules*`, `Goal*`, `Map*` have none, so nothing is "owner to apply". Decks: out of scope.

## Test
Local harness (`board/sticky/harness.js`: renders the frame, wires its real `renderVals()` handlers), served on 127.0.0.1:8791, built-in browser at 1200 × 900 (a Play-view-sized window, so the page scrolls). For each control: scroll the page AND every inner scroll box to the very bottom, check the control's centre is on screen and not covered (`elementFromPoint`), press it (or move the slider), check the frame state changed. Fonts: fallback fonts in the built-in pane (Geist not loaded), so heights are ±5–10 %.

## Table

| Frame file | Controls | Sticky before? | Change | Scrolled to bottom: visible + works | Result |
|---|---|---|---|---|---|
| `Record.dc.html` | 6 sort buttons, 6 topic chips | No (in flow above the scrolling list; page scroll in Play took them away). **Also dead live:** script syntax error from the 21:45 design pass (`\'Geist Mono'\'`) | Sort + Topic rows wrapped in one sticky bar (`position: sticky; top: 0`, white); root `overflow: hidden` → `overflow: clip` (same clipping, lets sticky follow the page); quote bug fixed (2×) | 12/12 visible, 10/12 changed state (Time and All are already the current choice) | PASS |
| `Findings.dc.html` | 4 "Show" buttons, 42 matrix buttons (All cells, 6 I columns, 5 S rows, 30 cells) | No. **Also dead live:** same quote bug (1×) | "Show" row sticky at top 0, filter line ("Showing … rows") sticky at top 36 px; quote bug fixed | Show 4/4 visible and working; filter line visible. Matrix 42 buttons scroll away with the page | PASS for Show + filter line. Matrix **deliberately not sticky**: it is ~700 px tall and would cover the whole list in a 900 px window (tried first, screenshot showed no list left). To pick a cell, scroll up |
| `AgentTimelineV2.dc.html` | Play/Replay, time slider, 1×/2×/4× | Bar had `position: sticky` but the root's `overflow: hidden` pinned it to the frame, so it scrolled away with the page. **Also dead live:** unescaped `'Geist Mono'` in the tick labels (syntax error) | root `overflow: hidden` → `overflow: clip`; quote bug fixed | 5/5 visible and working | PASS |
| `RecordRace.dc.html` (ARCHIVE) | Play, slider, 1×/2×/4×, By agent / By topic | No | Play bar sticky at top 0; section-3 heading with the By agent / By topic toggle sticky at top 74 px (under the play bar) | 7/7 visible and working | PASS |
| `TimelineMockA.dc.html` (ARCHIVE) | Play, slider, 1×/2×/4× | Yes (19:28) | none | 5/5 | PASS |
| `TimelineMockB.dc.html` (ARCHIVE) | same | Yes | none | 5/5 | PASS |
| `TimelineMockC.dc.html` (ARCHIVE) | same | Yes | none | 5/5 | PASS |

Layout: nothing moved or resized; sticky only acts once scrolled, `overflow: clip` clips like `hidden`. No content changed. Diffs: `node board/sticky/apply.js board/sticky/live board/sticky/out` (exact, counted replacements).

The design-pass session ("Board - Design System Pass") was told at ~21:53 about the three broken scripts and asked not to send these four files.

## Publish: NOT DONE (blocked), 21:56 Vilnius
- `publish_files` (base `1796759530-d5ac`, the 4 files' live sha256 unchanged since 21:45) was refused: HTTP 429 `frame_daily_push_cap_reached` (200/day for the plan), resets 00:00 UTC = **02:00 Vilnius, 9 Dec**. Not retried.
- So the live board still has the old frames, and **Record, Findings and AgentTimelineV2 buttons are dead live** (syntax errors from the 21:45 design pass) until this lands.
- Ready files: `board/sticky/out/{Record,Findings,AgentTimelineV2,RecordRace}.dc.html` (sha256 ee6dfab7…, 76a7dd89…, bcaf9098…, c3e95b0f…).

## Hand-over: how to finish (after 02:00 Vilnius)
1. `get_artifact`; `read_file paths` the 4 files into `board/sticky/live/` (overwrite). If any live sha256 differs from the 21:45 set (Record ac84d914…, Findings a58e1dca…, AgentTimelineV2 b3e6c025…, RecordRace 6423fc96…), someone changed it: rerun `bash board/sticky/mk.sh 36px` (applies `apply.js` to the new live copies; it stops with FAIL/FIXFAIL if a pattern moved — then adjust the pattern; if FIXFAIL says 0, the quote bug was already fixed: drop that FIX entry).
2. `node board/sticky/syncheck.js board/sticky/out` must print nothing.
3. `publish_files` slug `19f537fd-baf6-47e5-a9e5-1a64af31b90c`, mode patch, base = live version, the 4 files from `board/sticky/out/` (long path form). Only these 4.
4. Re-read the 4 live files; sha256 must equal `board/sticky/out/`. Fill in "Live check" below.
5. Local test again if step 1 rebuilt: preview config `sticky-test` (in `C:\.claude\launch.json`, serves `board/sticky/test` on :8791), page width 1200, viewport 1200 × 900, run the check script in `board/sticky/check-in-page.js` (wrapped as `window.__chk`).

Coordination (~22:00): "Board - Design System Pass" confirmed the quote bug, fixed its font-swap script (`board/ds/lima-pass.js`, check `board/ds/jscheck.js`). It will NOT send Record, Findings, AgentTimelineV2 or RecordRace. Its own blocked publish (Strategy, Timeline, PostDraft, PostDraft2: malformed SVG font-family attributes) waits in `board/ds/out2/`. Both publishes can go out after 02:00 Vilnius, because they touch different files.

## Live check
- Before publishing, at 21:55: Claude in Chrome opened `#play-Record`; the Play view stayed solid grey, then the renderer froze (screenshot timed out after 30 s). Nothing could be seen live. The grey may be the Record's script error; unconfirmed.
- After publish: not done (publish blocked).
