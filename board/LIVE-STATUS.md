# Live status: design, measured latency, what needs your OK

Written 2026-12-08 ~19:25 Vilnius by the session "Board - Truly Live Status". Code in `board/live/` (see `README.txt` there). Timeline view added 20:21 by "Live - Timeline in App" (next section).

## App polish (21:34 and 21:51, artifact versions 1796758456-1434 then 1796759489-63da, by "Live - App Polish")

What the user asked (21:15): explanations behind a "Tutorial" button with popups, smooth 1 s moves, finished agents not hidden, "top 10 list plus longtail".

- **Tutorial button** (next to Timeline / Lists): 13 short popups with an arrow, each outlining the part it explains (stamp, data source, views, clock, Play/Live, slider, speed, window, orchestrator row, agent row, a bar with the full colour key, long tail). Back / Next / ✕, arrow keys, Esc. The explanation paragraph and both legends are gone from the main view.
- **Order**: orchestrators pinned on top (oldest first) with their "No agent yet" requests; then **AGENTS · THE 10 NEWEST**, newest first by start time, working or finished; everything older folds into one "N older agents: show" button (the long tail). Nothing depends on state any more, so an agent finishing never moves a row. Each agent's second line is "<orchestrator> · <Category - Name>". Rows have a fixed height (54 px), so label text never changes a row's height.
- **Motion**: rows are kept elements; every position change animates over 1 s (FLIP with the Web Animations API), new rows fade in over 1 s, rows that leave (pushed into the long tail, or a request whose agent started) fade out over 1 s where they were. Reduced-motion setting turns this off.
- **derive.js**: a copy/fork of an orchestrator log renamed "… v2" counts once (it showed as a second Godel orchestrator); it also gets the original's labels. Who-started-whom now takes the latest start_session call, so an earlier refused attempt by another orchestrator no longer claims the agent (fixed "Scout - Theorem J Uses", now under Godel).
- **Labels**: every request up to 21:27 is labelled (9 new lines in `live/request-labels-extra.json`); 0 "not labelled yet" left at 21:33. Later requests need new lines.
- **LiMA look + Marks & Channels encoding (21:51, version 1796759489-63da)**: the LiMA artifact is not reachable from this account; its tokens were recovered by "Board - Design pass" into `board/ds/lima-tokens.json` (map: `board/DESIGN-SYSTEM-MAP.md`). Applied: Geist / Geist Mono, LiMA neutrals (bg, rail, fg, fg-2, fg-3, line, line-2) in light and dark, segmented controls on a rail track, ink primary button, hairline borders, 12 px cards, sentence-case headings, LiMA easing (stretched to 1 s). Encoding kept per Marks & Channels: x = time, hue = state: working = acc-blue #2563eb, asked you = needs-you red #b91c1c (was orange), hatch = turn open but log quiet; ink triangle / tick, dotted line. The controls stay sticky. Requests 21:42 and 21:47 labelled.
- Re-check after the restyle: 2 h replay at 60×, 15 min window, 1000 px: 0 snaps (272 animated moves), 0 pops, 0 vanishing rows, 0 order changes; no horizontal scroll; dark theme checked (forced, ground #0f0f10); 0 unlabelled rows.

Checks (local copy of the page fed with the real `derive.js --tl` output through a stub for the desktop bridge, built-in browser, 1000 px wide like the user's window; the pane was hidden, so frames came at 4–30 per second):

| Check | Result |
|---|---|
| Replay of the last 2 h at 60×, 15 min window: any row whose screen position changes with no move animation running | PASS: 0 snaps (163 animated moves, 152 frames) |
| Same replay: row appearing without a fade, row vanishing without a fade-out, order of rows present in consecutive frames | PASS: 0, 0, 0 (53 arrivals, 38 departures, 877 frames) |
| Layout changes whose screen position jumped more than a 1 s ease allows | PASS: 0 of 385 |
| Tutorial: all 13 steps reach their target, popup stays inside the window at 1000 px and 375 px, follows rows that are redrawn | PASS |
| Long tail opens and closes (76 older agents), fading in / out | PASS |
| No horizontal scroll at 1000 and 375 px; Lists view still works | PASS |
| Published file = local file (sha256 0f161bb8…) | PASS |

Not checked: the installed Windows app itself (no screen access) and animation smoothness by eye at full frame rate (the pane was hidden). **After this update the app asks again for log access: press "Allow reading the session logs" and choose Allow**; if the window still shows the old layout, close and reopen it.

## Timeline view (main view since 20:21, artifact version 1796754094-9513; order, fold and legend replaced by "App polish" above)

The page now opens on a timeline; the old two lists ("Working now", "Turn ended in the last hour") are the second view (button "Lists", or `#lists` in the link).

- **One row per agent, a bar that grows live**: blue while a turn is open, orange while it asks you, hatched blue while a turn is open but its log is quiet 10+ min, a thin line while idle. No worked/waited numbers.
- **Order never jumps**: orchestrators (oldest first) are pinned on top; under each, its requests with no agent yet, then its agents newest first (by first log line). New agents appear at the top of their group and push older ones down. Agents with nothing in the zoomed window fold into one "N earlier agents … show" button at the bottom of their group (this removes rows, never reorders them).
- **Each agent shows the request it was born from** ("Category - Name") and a ▼ mark at the time the request was given, with a dotted line until the agent started. Orchestrator rows show a tick per request of yours.
- **"No agent yet" rows**: a request whose orchestrator turn is still open and has started no agent yet (dashed orange line from the time it was given).
- **Sticky control bar**: Timeline/Lists, clock, Play/Pause, Live, scrub slider over the day, speed 1×/10×/60×, zoom 15 min/30 min/1 h/3 h/Day, colour key, time axis.
- **Data**: `derive.js --tl` adds a `tl` array to each STATUS line: per session its state changes (`hist`), quiet stretches (`gaps`), who started it (a `start_session` call with its title, child's first line within 10 min), its group (root orchestrator), `given` and `label`; per orchestrator its requests. Without `--tl` the output is as before. A forked copy of a log (same title, same first minute) counts once.
- **Labels**: requests up to 19:12 use `board/REQUEST-LABELS.json` (matched by minute and by its `agents` lists, as the board does); later ones use `board/live/request-labels-extra.json` (`"<orchestrator title>|HH:MM": "Category - Name"`, written by hand). A request not in either shows "not labelled yet", never its raw text. Add a line to the extra file to label it; the app picks it up on the next change.
- **Other devices** (browser, phone): the app writes the timeline to the database doc `live/tl` at most once a minute; the page extends it with the per-change states from `live/status` and `ev/`.

Checks (20:15–20:21, local copy of the page driven by the real `derive.js --watch --status --tl` through a test stub for the desktop bridge, in the built-in browser):

| Check | Result |
|---|---|
| Real state change arrives and the stamp updates | PASS: "Board - Agent Timeline V2: idle → working", 19 ms; "Orchestrator - Presentation: working → idle", 13 ms |
| Order never jumps: whole day (15:32 → now) scrubbed in 20 s steps at every zoom, 861 frames each, relative order of rows present in consecutive frames | PASS: 0 violations at 15 min, 30 min, 1 h, 3 h, Day |
| Order during live updates (80 s, 105 redraws, including a state change) | PASS: 0 violations |
| Nothing cut off, 1280×800 and 375×812: no horizontal scroll, no clipped name/label/control, axis labels never overlap | PASS at every zoom |
| Lists view still works (counts, rows, change log, `#lists`) | PASS |
| Stamp no longer resets to "loaded …" when only the order of sessions changes (fixed: such snapshots now update rows only) | PASS |

Not checked: the installed Windows app itself (no screen access granted this session). Its old page (started 20:03) keeps running until it reloads; see "Installed app" below.

### Installed app

No reinstall needed: the app shows the published artifact. But the open window did **not** switch by itself: 5 minutes after the publish (20:26) its log reader was still the old one (`derive.js --watch --status`, started 20:03, no `--tl`). Close and reopen the app window once; the new page then starts `derive.js --watch --status --tl`, which is how to confirm it (Task Manager → node → command line). Not verified on the app itself (no screen access this session). **Permission after every update (found 20:29):** the desktop app asks for "full access" again for each new version of the page (the platform's rule: "can ask on first use and on each new version"). Until it is granted no `derive.js` runs and the page is empty. Since version 1796754650-f9b3 (20:30) the page shows this as one big card where the timeline goes ("One step: let this app read the agents' logs" + a large "Allow reading the session logs" button); after Allow the timeline appears (tested with a stub: grant → 20 rows within 5 s; deny → the card stays with "press again and choose Allow"). So every republish of this page costs the user one click: keep republishes rare. Not tested: the browser/phone path (`live/tl` database doc), because only the installed app writes it.

## Short answer

True millisecond latency **on the board frame** is impossible: a Design-canvas frame cannot read live data (no database, no network; its type's own rules forbid it) and changes only when a Claude session republishes it, which takes seconds and uses up a shared quota of about 40–46 publishes a day for all sessions together.

So the live status now lives on its own page, **Live Agent Status**: https://claude.ai/artifact/HJY3aasrzpCQrhEUN7kipC (slug `8404fe96-5cc5-467b-8111-52046aae15ed`). The board's Live status block (in `project/Record.dc.html`) is a dated snapshot with a big link to it.

## Where the status comes from (no hand typing)

`board/live/derive.js` reads the session logs in `C:\Users\fresh prince\.claude\projects\C--\*.jsonl` (main session files only, sessions that mention `godel-monodromy`, titles from the logs' `custom-title` lines):

| State | Rule |
|---|---|
| working | the last log event opens or continues a turn (your/a session's message, a tool call, a tool result) |
| asking | the open turn's last tool call is AskUserQuestion |
| silent | working, but no log line for over 10 minutes (stuck, a permission prompt, or a long command) |
| idle (turn ended) | the last assistant message ended the turn (`stop_reason: end_turn`) |

"On what": the in-progress step of the session's own task list (`update_plan`), e.g. "step 2/5: Read both preprints"; else its last tool call. "Since": when the turn started. For ended turns: the session's wrap-up recap. With `--watch` it uses `fs.watch` on the log folder and reads only the appended bytes.

Not detectable from the logs: whether a session was archived or stopped by you (it just shows as idle), and which sessions belong to this project if they never mention its folder.

## Measured latency (real sessions changing state, 19:19–19:22)

| Leg | Measured |
|---|---|
| A. Log line written → change detected on the PC (`fs.watch` + parse) | 6, 11, 106, 114 ms |
| B. Detected on the PC → shown on the live page in Chrome, with a Claude session copying each change into the page's database (Monitor → `db_write`) | 5.6, 6.9, 9.5, 9.6, 13.0 s (median 9.5 s; the spread is how busy the relaying session was); 3.1 s for a tiny test write |
| C. Database write → page update (onSnapshot) | under ~1 s; cannot resolve finer because the server clock and the PC clock differ by about 0.4 s |
| D. Publish of the board frame (whole Record.dc.html) | one publish ≈ 10–20 s of tool calls, plus the canvas's own refresh; limited by the daily publish quota |

**Best number achievable now, without any approval: 6–13 s, median 9.5 s** (leg B), and only while a Claude session keeps a watcher running and copies each change — that costs tokens for every change and keeps a session busy.

**Best number with your OK: about 0.1 s on the PC** (leg A plus a render), and about 1 s on other devices (leg A + C): install the Live Agent Status page as a desktop app. In the app the page starts `node derive.js --watch --status` itself, renders each change directly, and copies it into the shared database (at most once a second) so a phone or browser sees it ~1 s later. No Claude session in the loop, no tokens. Not yet tested, because installing it and granting it "full access" are yours to approve.

## What needs your OK (pick one)

1. **Install the page as a desktop app** (recommended): open https://claude.ai/artifact/HJY3aasrzpCQrhEUN7kipC in the Claude desktop app, choose "Install as app" (the page shows a button), then press "Allow reading the session logs" and grant full access. Full access lets that page run programs and read files on this PC; it only runs `node board/live/derive.js`. It stops when you close its window.
2. **Keep a watcher session running**: a Claude session runs `derive.js --watch` under Monitor and writes each change (~6 s). Costs tokens per change; needs your OK to leave it running.
3. **Board frame refresh on a timer**: a scheduled task republishes the snapshot every N minutes. Each run costs one of the ~40 daily publishes; at N = 30 that is ~16 a day of evening work. Not recommended.

Nothing is left running now: the test watcher was stopped at 19:22. The board block was republished at 19:22 as a snapshot with the link and checked on the live canvas. Publishes left today for all sessions: 34 (resets in about 7 h).

## Files

- `board/live/derive.js`: status from the logs (`node board/live/derive.js` prints it once).
- `board/live/index.html`: the live page source. Database layout: `live/status` (full snapshot) and `ev/<time>-<n>` (one small doc per state change); the page merges them, newest wins.
- `board/live/render.js`, `splice.js`: make the snapshot block for `project/Record.dc.html` between `<!--live-->` markers.
