# Board handoff: Gödel × Monodromy progress board

Rewritten 2026-12-08 at 18:14 Vilnius and updated 18:28 by the board-refresh session that took the board over at 17:54. All times are Vilnius time. **Correction:** an earlier copy of this file said "18:50", and frames published before 18:22 carried hand-typed stamps up to 18:46 that ran ahead of the real clock. Every frame was restamped from the system clock at 18:22. Always take times from `date`.

- Board URL: https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b
- Artifact slug: `19f537fd-baf6-47e5-a9e5-1a64af31b90c`, made from the claude.ai **Design** type (canvas), type slug `bcd2878f-a88d-4094-a616-8e39d8a5fd8a`.
- Design system: "Marks & Channels" (https://claude.ai/artifact/91bawBwaVZCX7MgzorSeUW, slug `40de6c4f-8fa1-453f-997e-fc36cf9bbae7`); tokens installed at `project/ds/marks-channels/tokens.json`.
- My last publish: version `1796747055-cdc5` (18:24). Right after it the user saved a layout change from the editor (version `1796747224-cb75`): they moved the Team and process group and the O-4 sticky to x ≈ −5320, y ≈ 7408. That is their arrangement; keep it.
- Local copies of every frame as I last published them: `board/frames/*.dc.html`. Treat the live files as the truth; re-read before editing.
- `board/NOTES.md` is older still and partly stale.

---

## 1. How the board is built and published

### 1.1 What the artifact holds
- `project/canvas.json` is the layout index: `pages`, `boards` (one entry per frame: `x, y, w, h, title, page`, optional `is_interactive`), `order`, `notes` (stickies, title labels), `launch`. A board entry with **no `page` key lives on the first page** (`now`).
- `project/<Name>.dc.html` holds one frame each (a "Design Component" page). Rules that bite:
  - Keep `<script src="./support.js"></script>` in the head exactly.
  - Markup lives inside `<x-dc>`; logic in `<script type="text/x-dc" data-dc-script data-props='…'>` with `class Component extends DCLogic { renderVals() {…} }`. `{{hole}}` is a plain lookup only.
  - `$preview` in `data-props` must match the frame's `w`×`h`. Frames cap at 8000 px.
  - On the canvas a frame does **not** scroll: content taller than `h` is clipped. Long lists use a fixed-height root with an inner `overflow-y: auto` box and `is_interactive: true` (Findings does this).
- Old unlisted files (`KnowMath.dc.html`, `Archive.dc.html`, and so on) may still exist. Leave them; deletions are the user's call.

### 1.2 Tools (claude-artifacts MCP server)
- `get_artifact` → live version id. `list_files` → every file's sha256: compare with what you last read to see who changed what.
- `read_file` with `paths: [...]` saves live files to the scratchpad.
- `publish_files` with `slug`, `base_version` = live version, `mode: "patch"`, files as `{as: "project/X.dc.html", path: "<absolute path>"}`. **Use the long path form** `C:\Users\fresh prince\…`; the 8.3 short form `FRESHP~1` was refused before.
- `edit_version` with `path: "project/canvas.json"` and exact old/new strings is the safe way to change a frame **title** without touching layout (used at 18:11 for two titles).

### 1.3 Generators
- `board/gen/` holds the first session's scripts and data (see the table in its README-like comments; constants `OUT=`/`P=` point at a dead scratchpad).
- `board/gen2/` holds this session's versions:
  - `agents.js`: agent rows (start/end in **UTC** internally, converted on output), updated to 18:14 Vilnius, including reused sessions and Board Refresh.
  - `build.js`: writes `AgentTimeline.dc.html` (plus old `Agents`/`Findings` you must **not** publish). After running it, post-process as I did: rows `min-height: 40px` → `37px` (`position: relative; height: 40px` too), root and `$preview` height → `1671`, re-insert the `<!--stamp-->` block from the live file, and replace the hard-coded "in 90 minutes" headline. Publish as `project/AgentTimeline-dvew.dc.html`.
  - `build5.js`: writes `Findings.dc.html` from FINDINGS.md. It sets the root to 2000 px; **change both `height: 2000px` and `"height":2000` to 1800** to match the frame.
  - `rep.js` (`node rep.js <file> <pairs.json>`: exact, unique string replacements) and `patch-timeline.js` (the 18:02 Direction patch, for reference).
  - `OUT` in `build.js`/`build5.js` points at my scratchpad; change it.

### 1.4 Safe publishing procedure
1. `get_artifact`; if the version moved since your last publish, `list_files` and compare sha256 of the files you will send and of `canvas.json`. Merge, never overwrite someone's newer file.
2. Publish only the frames you changed. Don't publish `canvas.json`; change titles with `edit_version` string edits.
3. Check the live canvas. Claude in Chrome works but the canvas page is heavy: screenshots often time out for 30–60 s after a load; retry, then select a frame and press Shift+2 to zoom to it. The built-in browser pane is **not signed in** to claude.ai.
4. Local height checks (opening a frame file in the built-in browser and measuring the root) **overestimate by about 5–10%** (fonts) but are useful for comparing before/after.

### 1.5 Pitfalls
- Several sessions save to this artifact (post session, paper session, the Design type itself). Version ids move often; most moves touch other files.
- Time zones: the orchestrator log and `date -u` are UTC; file mtimes in Git Bash `ls` are already Vilnius. Convert once, where you read.
- Links and filter buttons work only in Play/full screen.

---

## 1.6 Full-height rule (user, 18:15): frames never scroll
- Every frame must be as tall as its content, fully visible on the canvas, with no scrolling inside. Content over ~8000 px is split into stacked parts (part 1, 2, 3) placed directly under each other.
- **How to measure heights reliably:** serve the frame files locally (`node board/gen2/serve.js <folder>` on 127.0.0.1:8765) and open them in Claude in Chrome (it loads the Inter web font). Inject `/render.js` (`board/gen2/render.js`: expands `<sc-for>` and `{{holes}}` from `renderVals()`), then call `await __measure(<frame width>)`. Set the frame `h`, root `min-height` and `$preview` to that value plus ~24 px. The built-in browser pane measures 5–10% too tall (fallback fonts).
- `board/gen2/relayout.js in.json out.json` grows frames, carves the Findings parts and checks overlaps. It moves a frame below only as far as needed to keep its gap (capped at 120 px). Re-read the live canvas.json first: the user edits layout by hand.
- Findings is now three frames (`Findings.dc.html` part 1 with the S × I grid, `Findings-part2`, `Findings-part3`), built by `build5.js` then `build6.js <outdir> [95,85]`. Rows are grouped by S × I cell, most notable first. The click filter was removed because it needed a scrolling list.
- Big link-tile frames (`Links-now`, `Links-team`, `Links-research`, `Links-archive`, built by `gen2/links.js`): plan deck, results deck, Mandelbrot deck, the paper page (`#page-paper`, checked: it opens page 6) and the post page (`#page-post`). Each sits in the free space beside a group title.

## 2. Pages and frames (live layout as read at 18:11, version `1796746259-c110`)

Pages: `now` "1 · Live project map", `research` "2 · Research: AI and math today", `post` "5 · LinkedIn post drafts (not posted)", `paper` "6 · Research paper draft (not submitted)". The user deleted pages 3 and 4 earlier; their frames were re-homed (team-and-process on page 1 below y ≈ 4184; knowledge archive on page 2). That arrangement is kept; I changed no position, size, page or order.

"Updated" = the stamp line at the top of each frame (Vilnius time).

### 2.1 Page 1, top cluster
| Frame file (title) | Updated | From | State and what changed at 17:54–18:50 |
|---|---|---|---|
| `Map.dc.html` (CORE · How it fits) | 18:08 | HANDOFF, STRATEGY, FINDINGS, lean/README, DIMITROV-CONSTANT, PRIOR-ART-2, linked sessions | "Next target?" node now "Live lead: Dimitrov constant 0.173 → 0.223?"; "Agents · 4 running". Node labels are hand-placed |
| `Timeline.dc.html` (DIRECTION) | 18:46 | DIMITROV-CONSTANT (17:35), PRIOR-ART-2 (17:54), DIMITROV-CONSTANT-CHECK (17:56), POST-DRAFT-2 (18:11), WEYL-FEASIBILITY, TARGETS-2, HANDOFF | Where-it-stands names the live lead; route gains 17:07 Weyl dropped, 17:35 kill test, 17:54 prior art, 17:56 check, 18:07 post draft 2, "now" proof scripts; target 1 Weyl struck through, target 2 marked LIVE LEAD; new "Next on the live lead" (PRIOR-ART-2 recommendation); old HANDOFF §3 steps relabelled as older. Route rows tightened to 29 px to fit 2000 |
| `Strategy.dc.html` (RESULTS · 24 outcomes) | 18:46 | math, explore, review, dimitrov, DIMITROV-CONSTANT(-CHECK), PRIOR-ART-2 | New "still open" row: Dimitrov constant live lead. Rows tightened to 34 px. Canvas title changed 23 → 24 outcomes |
| `Lean.dc.html` (TECHNICAL) | 18:20 | lean/README, RUNLOG (17:56), STATEMENTS, comparator.json, ADOPTION | RUNLOG now exists: lake check PASS (no-sandbox, 49 min); --paranoid not recorded yet. LehmerParadox still not imported |
| `Findings.dc.html` (all findings, Play) | 17:55 | FINDINGS.md saved 17:54, 257 rows | Regenerated with build5. FINDINGS.md keeps growing (rows F258+ will come) |
| `ValueSpaces.dc.html` | 18:30 | CORE §5.1, REVIEW-1 F2, O4 verdict | ω-consistent naive truth on S¹: "open" → yes for the canonical Q only, fails with expanding ops (O4 Thm 5–6) |
| `Agents.dc.html` (running) | 18:46 | linked session list 18:10, orchestrator log to 17:55 | 4 running: the session that began as Mandelbrot Liar (check done 17:56, now two-length proof scripts; inferred), Plan Explainer Deck (voiceover tooling), Mandelbrot Liar Deck (voiceover), Board Refresh. Goes stale fast |
| `NeedsYou.dc.html` (10) | 18:46 | HANDOFF, ADOPTION, ADVICE-AUDIT-1, POST-DRAFT-1/2, PRIOR-ART-2, RETHINK-1 | Item 1 covers both post drafts; item 10 is now "live lead needs a human with library access (Dubinin sources, Russian reader)" |
| notes `fringe-o4`, `fringe-video`, `title` | – | – | Unchanged, current |

### 2.2 Page 1, "Team and process" cluster (no `page` key)
| Frame | Updated | State |
|---|---|---|
| `AgentTimeline-dvew.dc.html` | 18:16 | 35 agents on a 15:40–18:20 Vilnius axis; reused sessions have notes; Board handed over 17:56; Board Refresh running. Shade still uses the old S 0–3 ramp (open item) |
| `Archive-8e7u.dc.html` (Finished agents) | 18:18 | 30 finished tasks: added scout Weyl check, docs/paper, Lehmer → Dimitrov test, results deck, prior art 2, first board session |
| `Decisions-g1vp.dc.html` | 18:38 | 20 decisions: added 17:07 drop Weyl, 17:35 keep Dimitrov constant as lead (file times), 17:54 natural voiceover voices (you) |
| `AuditCost.dc.html` | 17:14 | Current for cost/SUBSCRIPTION.md (17:10) and the 16:42 audit. `cost/tokens.json` changed 18:10; SUBSCRIPTION.md did not. Refresh when SUBSCRIPTION.md changes |
| `Main-wgaa.dc.html` | 17:14 | Content unchanged. Canvas title fixed: was "superseded, 14:10 UTC", now "Status at a glance (workstreams A–H; superseded by Direction since 16:10 Vilnius)" |
| `Transcript-jqyo.dc.html` | 18:36 | Now 15:32–18:01: added your messages 16:40–18:01 from the orchestrator log (read 18:07), rows 28 px |

### 2.3 Page 2
| Frame | Updated | State |
|---|---|---|
| `ResAlpoge`, `ResMathpoc` | 16:36, 16:35 | Current for research/*.md (unchanged since 16:32) |
| `ResTools` | 18:32 | Gap bars and top-changes list updated to the tooling now done (RUNLOG, ADOPTION) |
| `KnowMath-aqvo` | 17:33 | Current for math/*.md (unchanged since 16:38). Results deck tag now "23 slides, voiced" |
| `KnowLit-5zxt` | 16:42 | Current for lit/LITMAP.md (unchanged since 16:20) |
| `KnowCritique-rc69` | 17:08 | Current for review/, rethink/, ledger/ |
| `KnowExplore` | 18:46 | Added Weyl dropped, Dimitrov constant (with 17:56 check), Conjecture A prior art; TARGETS-1 Annals row "Tried, dropped" |

### 2.4 Pages 5 and 6 (other sessions)
- Page 5 now has `PostDraft.dc.html` (draft 1, Mandelbrot liar) and `PostDraft2.dc.html` (draft 2, Dimitrov constant, 18:07), both NOT POSTED. Owned by the post session; I didn't touch them.
- Page 6 `Paper.dc.html`, owned by the paper session; not touched.

### 2.5 Presentations (linked in Direction, Results, Map, Math record)
- Plan: https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH (16 slides, voiced).
- Results: https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j (23 slides, voiced, per deck/NARRATION-MATH.md).
- Mandelbrot liar: https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K (20 slides; voiceover being added at 18:10).
- Paper link `…#page-paper` is still **unverified** (the editor uses hashed page ids like `#page-eb1342500c7d`).

---

## 3. Open requests and known gaps

| # | Request | State at 18:50 |
|---|---|---|
| 1 | "Update all boards that need updating" | Done 17:55–18:46 for every frame (see §2). Fast-stale frames: Agents, Agent timeline, Finished agents, Direction "now" row, Findings |
| 2 | Every frame says when it was updated and from what, in Vilnius time | Done on all my frames. Pages 5–6 not mine |
| 3 | All times Vilnius, labelled | Done, including the Main-wgaa canvas title |
| 4 | Keep the user's arrangement | Kept: no position/size/page/order change. Only two title strings edited in canvas.json, via `edit_version` |
| 5 | Clickable links instead of plain source names | **Not done** this round: research frames, Results, Exploration record, Math record, Literature still show plain file names |
| 6 | Bertin: agent timeline shade on the new S scale (0–4) | **Not done**: still the old 0–3 ramp |
| 7 | Board opened on page 6 once | Not investigated; `launch.page` is `now` |
| 8 | Live-canvas check | Seen live at 18:24: the overview layout (Findings column of three parts, link strip above the top cluster, no overlaps). Zoomed-in views render grey on this heavy page, so frame contents were checked with real-font local measurement, not on the canvas |
| 9 | Frames never scroll (18:15) | Done 18:24 for all my frames: nine grown to measured height, Findings split into three parts. Post drafts 1 and 2 fit their frames. **The paper frame (page 6, 8000 px, scrolls in Play) breaks the rule**; reported to the orchestrator for its owner |
| 10 | Big links to presentations in every group (18:15) | Done 18:24 with four link-tile strips (pages 1 and 2). Pages 5 and 6 belong to other sessions |

## 4. Design rules (unchanged; from the user)
Marks & Channels (Bertin): encode with position, length, size, value, shape; blue `#0072b2` working/open, ink `#1b1c20` done, grey `#c4c2bb` not started/closed, vermillion for blockers, orange `#e69f00` only for Fable and outside anchors. Text light. Page-like widths, flow down, no horizontal scroll, no clipping. Mind-map layout. Every frame stamped with update time and sources in Vilnius time. Sources as links where possible. Show every finding. Invent nothing; write "unknown". Fable stands out. Goals keep moving. Keep the user's hand edits.

---

## 5. Update 18:33 Vilnius: the merged Record (read this first)

- **Scope now (orchestrator, 18:30):** the board-refresh session owns only the team-and-process group on page 1 and `canvas.json`/layout for everyone. Other frames belong to: "Board - Lean and Plan Frames" (Lean, Timeline, Strategy, Map, ValueSpaces), "Board - Findings Frame" (Findings), "Board - Research Page Frames" (page 2), "Paper - Add Dimitrov Lead" (paper page). They file size and new-frame requests in `board/LAYOUT-REQUESTS.md` (didn't exist yet at 18:33); apply them in `canvas.json`, re-reading the live file first.
- **Merged at 18:31 (version `1796747503-9323`)**, at the user's request ("all these into one"): `Archive-8e7u`, `Decisions-g1vp`, `Main-wgaa`, `Transcript-jqyo`, `AuditCost` were removed (boards entries and files) and replaced by **`Record.dc.html`**, at x −4000, y 7708, 1200 × 3540, where the group sat after the user's own move.
  - Top: **Live status** from `board/STATUS.md` (working / waiting / nobody working on), with the status time large. Rebuild and republish this first whenever the orchestrator says STATUS.md changed. The 18:25 build showed the file time (18:25) because the file's own header said "19:00", which was ahead of the clock.
  - Then a cost line (cost/SUBSCRIPTION.md snapshot 17:10; per-task tokens aren't measured), a legend, and 90 rows in time order: Q (you asked), D (you decided), A (agent task, with model, minutes and a time bar on a 15:30–19:00 axis, which is the trial merge of the agent timeline). Each row has a status mark (done / partly / running / open / closed / can't tell, from audit/ADVICE-AUDIT-1.md and the files) and a result (a link for decks and board pages, a file path otherwise).
  - Sort buttons (Time, Status, Kind, Model, Duration) work in Play only. Sorting only reorders, so the height stays fixed and nothing scrolls.
- **Generator:** `board/gen2/build-record.js <out.html> <HH:MM now> <HH:MM status time>`. It reads `gen/agents.js` (copy in gen2), board/STATUS.md and its own hand-kept list `R` of requests and decisions (add new user requests there, kept short). After building, set the root `min-height` and `$preview` height to the measured height (method in §1.6) and update `h` in canvas.json.
- **Agent timeline** (`AgentTimeline-dvew`) is kept as the user asked ("keep the separated version too for now"); it was last regenerated at 18:22.
- **Not done yet:** a live-canvas look at the Record (the canvas showed only its grey loading view at 18:32); the Agent timeline has no rows for the agents started after 18:14 (they are in the Record); the hunt for other duplicate frames on pages owned by other agents is theirs now. Candidate duplicates seen: Agents (running list) against the Record's live status. Agents is in the top cluster (now owned by "Board - Lean and Plan Frames"? not listed); flag it to the orchestrator before removing.

## 6. Update 18:35 Vilnius
- New height rule (user, via orchestrator): a page-sized frame shows everything; a genuinely long list gets ONE normal-height frame that scrolls inside (`is_interactive: true`); never cut off a small remainder; don't stack long content into several tall frames. §1.6's "split into stacked parts" is superseded.
- Applied 18:34 (version `1796747685-d733`) on the Findings agent's request: Findings h 2400, interactive, Findings-part2/-part3 removed (entries, order, files), ValueSpaces moved up to y 2520.
- ARCHIVE rule (user): anything superseded that is kept gets "ARCHIVE" in its title and a red outline. Not yet applied anywhere; nothing currently kept is superseded except possibly "Agents running" (duplicates the Record's live status; the orchestrator decides).
- The five merged frames were deleted, not archived; the artifact's version history (`1796747224-cb75`) holds them.

## 7. Update 18:45 Vilnius (layout owner "Board - Layout Keeper")
- Record is now ONE normal-height frame: h 2000, `is_interactive: true`, the 96-row list scrolls inside (header, live status, cost, legend and sort buttons stay fixed). Generator `gen2/build-record.js <out> <HH:MM now> <HH:MM status> [height=2000]` now reads `gen2/agents.js` (the gen/ copy was stale: it showed finished agents as running), adds every agent in STATUS.md "Working now" as running, and ends Board Refresh at 18:33. Backup of the old generator: `gen2/build-record.bak-1835.js`.
- Live status in Record rebuilt from STATUS.md 18:35 (publish 1796747877-949d).
- "Agents running" frame removed (entry, order slot, file): it repeated the Record's live status.
- Agent timeline kept as ARCHIVE: canvas title starts "ARCHIVE ·", red 8 px outline (#cc0000) and a red banner inside the frame; h 1860.
- Other pages checked for kept outdated frames: none found besides the Agent timeline (post drafts 1 and 2 are separate drafts, not versions of each other).
- Applied: page-2 sizes (7 entries), Findings title, Lean/plan titles (3), RecordRace at x 1320, y 5471, 1200 × 1640, interactive.
- The user moved the team group to x −1320..1200, y 5171+ around 18:37; kept.
- Live check 18:40–18:43 in Claude in Chrome: the canvas area stayed solid grey (canvas view, fit-to-all, page 1 and Play view all grey); frame contents could not be seen. The Record's sort logic was run in Node: all five sorts reorder the 96 rows and a button click sets the sort.

## 8. Update 18:55 Vilnius (layout owner)
- Placed RecordTopics (x 0, y 7591, 1200 × 1580) and the paper's four stacked parts (page 6; Paper.dc.html no longer interactive).
- Record (version 1796748895-33d4): topic colour bar per row from `record-topics.json`, sixth sort "Topic", five filter chips with counts (Play only). Live status from STATUS.md 18:53, now with a "Finished this evening" list.
- STATUS.md changed format at 18:53 (columns Agent | Task | Model, bullet lists). `build-record.js` now parses either format by header and bullets.
- New `gen2/status-agents.json` remembers every agent ever listed as working, so agents that leave STATUS.md stay in the Record (done if in "Finished", open if in "Waiting", else can't tell). Generator backups: `build-record.bak-1853.js`, `build-record.bak-1856.js`.
- Rebuild: `node gen2/build-record.js <out> $(date +%H:%M) <STATUS time> 2000`, then publish as project/Record.dc.html.
- Not seen on the live canvas (Chrome shows only grey); sort, topic filter and chips checked by running the frame's code in Node.

## 8. Update 18:56 Vilnius: tool and explanation separated (session "Board - Declutter")
- User: "move out all explanations … so that I have it on the side but it's not cluttering the main view of the tool". Scheme and rules: `board/declutter/RULES.md`. Each frame `X.dc.html` keeps title, stamp (time + source files + "notes ▶"), marks and their labels, swatch legend, controls; everything else moved verbatim to `X-notes.dc.html` (440 px wide, 40 px right of the frame), built by `node board/declutter/notes.js specs/X.json out/X-notes.dc.html <h>`. `board/declutter/verify.js X` checks every removed word is in the notes.
- Published 18:52–18:54 (versions 1796748739-1ba8, 1796748801-1331, 1796748858-edc7): 15 frames + 15 notes frames. NeedsYou had nothing to move. Links-* tiles untouched.
- Placement requested in `LAYOUT-REQUESTS.md` (Declutter section). Until applied, the editor shows the notes frames in an auto-placed strip at the top right of page 1 (seen live 18:55 in Claude in Chrome; the canvas rendered, not grey).
- **Generators now put the moved text back if rerun:** gen2/build-record.js (Record), gen2/build.js (AgentTimeline), build5.js (Findings; its owner was told), page2/*.js (Res*, KnowLit, KnowMath, KnowCritique). Drop those blocks when you next regenerate; the line references are in each spec and in the declutter agents' notes.
- Other owners' frames (post drafts, paper, race chart, topics): suggestions in `board/DECLUTTER-NOTES.md`, not edited.

## 9. Update 18:57 Vilnius (layout owner)
- Declutter layout applied (version 1796749015-a7a1): 15 notes frames 40 px right of their frames, columns shifted as the declutter session listed, KnowExplore up to y 6697. Overlap check (gen script in scratchpad, same rule as relayout.js) found none.
- build-record.js now leaves the explanations out (they live in `project/Record-notes.dc.html`) and ends its stamp with "notes ▶". Any explanation added to the Record goes in Record-notes, not the frame.

## 10. Update 19:10 Vilnius (layout owner "Board - Layout requests")
- Sole editor of `project/canvas.json` now. Applied in version 1796749739-354b: RecordRace h 2640; RecordRace-notes (x 3080, y 5471, 640 × 1190); Rules (x **3840**, y 5471, 1200 × 3420; the requested x 3240 collided with RecordRace-notes); declutter round 2 (RecordTopics-notes, Paper-notes, PostDraft-notes, PostDraft2-notes, PostDraft2 x 1720, AgentTimeline-notes h 520, post-title maxW 3400); Team-and-process title maxW 6840.
- How I publish canvas.json: re-read live (`read_file` paths), apply requests with a script that reads positions from the live file (so the user's moves carry over), check overlaps per page (an entry with no `page` key is page `now`) and that `order` matches `boards`, then `publish_files` with `as: project/canvas.json`, `base_version` = the version just read, mode patch. The base_version check refuses the publish if anyone saved in between. Scripts: scratchpad copies are temporary; the logic is ~30 lines (`set` entry, `ord` insert after its frame, pairwise rectangle test).
- Page 1 team group now runs x −1800 … 5040 at y 5471: AgentTimeline (+notes), Record (+notes), RecordTopics (+notes) below the Record, RecordRace (+notes), Rules. The next free spot to the right is x 5160.
- Requests still expected this evening: notes frames from the declutter check, three timeline mockup frames, a possible new RecordTopics height. Check `LAYOUT-REQUESTS.md` for headings without "DONE".
- 19:17: placed TimelineMockA/B/C + TimelineMock-notes (x 1800 / 3080, y 8231…13165, under RecordRace) and Goal + Goal-notes (page now, x −880 / 760, y −1580, first in `order`). The user moved the archived Agent timeline to x −3000 at ~19:12; its notes frame followed to x −1760. The editor truncates long titles on save (Paper titles were cut by it); not a layout bug.
- **Publish quota:** at 19:17 the server said 44 publishes left today for this user across all sessions (resets ~7 h later). Batch canvas changes into one publish.

## 11. Update 19:23 Vilnius: GOAL frame (session "Board - Goal frame")
- User: "the only allowed hook is the goal and it should be added to the board". `Goal.dc.html` (centre of page 1, x −880, y −1580, 1600 × 920) shows the /goal in the user's words, MET / NOT MET from the latest "Stop hook feedback" in the orchestrator log, a tick strip of every hook check, and the still-missing checklist. Explanations in `Goal-notes.dc.html`.
- Refresh: `node board/goal/build-goal.js` → publish every file in `board/goal/out/publish.json` (patch). Then `node board/goal/verify-goal.js <folder with live project/ files from read_file paths>` must print only PASS.
- The checklist is hand-kept in `board/goal/checklist.json` (the script warns if the verdict names a .md no item links).
- Links: frame links to project files (relative `./x.md`) do NOT open on the canvas; claude.ai links do. So each linked file is a read-only frame `GoalSrc-<file>.dc.html` and the Goal links to `#play-GoalSrc-<file>`. A new linked file needs a boards entry (request in LAYOUT-REQUESTS.md).
- 19:23: Claude Science deck link: two tiles built by `board/science/build-link.js <outdir> <HH:MM>` (`Links-science` page research under ResTools; `Links-science-team` page 1 right of Rules, x 5160). Outside-facts style (orange #e69f00 border). TimelineMockC h 2220.
- 19:23: GoalSrc-PRIOR-ART-3 / REFEREE-SN / POST-DRAFT-3 at x −5320, y 0 / 1720 / 3440 (page now). Reserved: GoalSrc-PREPRINTS-CHECK at x −5320, y 5160 when the Goal session uploads it.
- 19:25: TimelineMockB h 1550, TimelineMockC y 11445 h 2248 (version 1796750750-b013).
- 19:36: no new requests for 10 minutes; all sections in LAYOUT-REQUESTS.md marked DONE/SUPERSEDED. Live canvas.json (sha 0da4a0a8…, unchanged in version 1796750805-00ba) has no overlaps and `order` matches `boards`. Not done: no visual look at the canvas this round (checks were on canvas.json only). 25 publishes were left at 19:25.

## 12. Update 20:03 Vilnius (layout owner "Board - Layout owner", started 20:00)
- Check loop: `node board/thmj/check.js <live canvas.json> board/LAYOUT-CHECK.md <version> <HH:MM>` checks every LAYOUT-REQUESTS.md entry (later requests win; user moves accepted where noted), overlaps per page, `order` = `boards`, no frame over 8000 px. Add a line to its list `R` for every new request.
- Found by hand after earlier placements, kept: TimelineMockA/B/C moved by the user (A x 3534 y 12386, B x 240 y 12323, C x 1840 y 12255); Paper parts resized/moved (h 5750/5780/4890/5840, y 0/5870/11770/16780, 120 px gaps; still taller than measured content) though their `$preview` says 5950; Goal is first among page-1 entries in `order`, not first overall.
- Theorem J deck: three "ours" tiles placed (version 1796752984-48b8). 16 publishes were left at 20:03.

## 13. Update 20:20 Vilnius (layout owner): archive column and Agent timeline V2
- The user had moved the team group to x ≈ −14680…−7440, y 9186+ (and the GoalSrc column to x −8960, RecordTopics to x 5767, y 2890) around 20:05; kept.
- Version 1796753994-6eb8: ARCHIVE banner + red 8 px outline + "ARCHIVE ·" title on AgentTimeline-dvew(+notes), RecordRace(+notes), TimelineMockA/B/C, TimelineMock-notes, NeedsYou; all moved into one column at page 1 far left (x −15960, notes x −14720, title note "Archive · …" at y −300). Each archived frame grew 48 px for its banner ($preview too).
- AgentTimelineV2 at x −9880, y 9486 (1200 × 1600, interactive), notes x −8640 (640 × 1000): the main agent/time spot beside the Record. Scripts: `board/archive/label.js`, `place.js`, `verify.js` → `board/ARCHIVE-CHECK.md`.
- 13 publishes were left at 20:20. Claude in Chrome not connected, so nothing seen live.

## Hand-over 21:43 Vilnius
Presentation sub-orchestrator retired; Orchestrator - One takes over. Open briefs, layout owner and publish count: `board/BRIEFS-WAITING.md` (end section).

## 14. Update 21:47 Vilnius: design pass (session "Board - Design pass")
- User: "adjust all boards by the design systems" (LiMA Marketing Data for the look, Marks & Channels for the logic). Map: `board/DESIGN-SYSTEM-MAP.md`; per-frame table: `board/DESIGN-PASS-CHECK.md` (57/57 current frames pass; archived frames untouched).
- Published in ONE batch, version `1796759111-ef51` (21:45): 57 frames + `project/ds/lima-marketing-data/{tokens.json,README.md}`. Only colours, fonts (Geist / Geist Mono) and one shadow changed; visible text identical; no height, position or canvas.json change.
- **Every generator now runs the pass**: `board/ds/hook.js` is required on line 1 of each current generator (wraps fs.writeFileSync for *.dc.html and stdout for page2 / gen3-plan). New frames: add `try { require(require('path').join(__dirname, '<rel>/ds/hook.js')); } catch (e) {}` at the top, or run `node board/ds/lima-pass.js <files>` (idempotent). Check: `node board/ds/check.js <dir> <pre-pass dir>`.
- LiMA artifact itself (3cTRkT2eKqpJiRT1wBudF7) is not reachable from this account; tokens recovered from a 6 Dec transcript (`board/ds/lima-*`). canvas.json `designSystems` still lists only Marks & Channels (layout owner's file).
- Not seen on the canvas: Chrome timed out loading it. 6 publishes were left after mine (21:45).

## Update 21:52 Vilnius: GOAL refreshed ("Board - Goal Refresh")
- Goal frame shows the last verdict (20:01, NOT MET) and that the user cleared the goal at 20:01 (hook off). Published version 1796759492-255f (1 publish left today after it). Needs from the layout owner: Goal and Goal-notes h 1240; place GoalSrc-KAPPA-BOUND / -POST-DRAFT-5 / -HE-LEG (LAYOUT-REQUESTS.md). Details: board/goal/GOAL-CHECK.md, refresh steps board/goal/README.md.
- 22:08: my pass broke the scripts of Record, Findings, AgentTimelineV2 (quote rewrite; "Board - Sticky Play Controls" fixes those) and left bad SVG font attributes in Strategy, Timeline, PostDraft, PostDraft2. Fixed in lima-pass.js; fix files ready in `board/ds/out2/` (plus PostDraft5 restyled) but NOT published: daily publish cap reached (resets 02:00 Vilnius). See the end of `board/DESIGN-PASS-CHECK.md`.

## 23:51 Vilnius: "Board - Update All" batch built, NOT published
- Every frame on every page brought up to tonight's facts (`board/update-all/FACTS.md`), locally in `board/update-all/out/` + canvas builder `board/update-all/build-canvas.js`. Publish steps (after 02:00): `board/READY-TO-PUBLISH.md`, section "Board - Update All". Check table: `board/UPDATE-ALL-CHECK.md`.
- Media on a Design canvas must be uploaded assets (`/_blob/<id>`), not `./file.mp4`: that is why Post draft 5's video did not play. Step 0 of the publish uploads it and the two explainer videos.
- New tools: `board/update-all/measure.js <width> <files>` (headless Chrome, real fonts: content height and width), `check.js` (the table), `build-canvas.js` (heights, placements, minimal push-down, overlap check).
