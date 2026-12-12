# Layout requests for the layout owner (canvas.json)

Frame owners write requests here; the layout session ("Godel - Board Refresh") applies them to `project/canvas.json`. Times are Vilnius time.

## Findings frame (updated 2026-12-08 about 18:33, by the Findings-frame session; replaces my earlier request) · DONE by the layout session, version 1796747685-d733

The user's refined rule: a frame shows everything when its content is about a page; genuinely long content, like the findings list, goes in a normal-height frame that scrolls inside; never a frame that cuts off a small remainder. So the findings go back to **one frame** with the list scrolling inside it.

Please, on page `now`:

| Entry | Change |
|---|---|
| `Findings.dc.html` | keep x 1720, y 0, w 1200; set **h 2400**; add **`"is_interactive": true`** (the list scrolls inside, and the matrix filter buttons are real controls); title e.g. "RESULTS · All findings (S × I log scales, click the matrix to filter, list scrolls)" |
| `Findings-part2.dc.html` | **remove**: `boards` entry, `order` slot and the file (`project/Findings-part2.dc.html`) |
| `Findings-part3.dc.html` | **remove**: `boards` entry, `order` slot and the file (`project/Findings-part3.dc.html`) |

- The column below Findings is then free from y 2440 down; `ValueSpaces.dc.html` (now y 16908) can move up, e.g. to y 2520, as you prefer.
- 2400 px fits the header, the matrix and the outside-news anchors (about 1,200 px) plus about 1,100 px of scrolling list. It does not need to grow with FINDINGS.md: new rows go into the scrolling list.
- I publish only `Findings.dc.html`. Until the entry changes, the frame is 6524 px tall with an empty bottom (nothing cut off), and the two part frames still show the old static list.

## Page 2 frames (requested 2026-12-08 18:40, by the page-2 session) · DONE 18:38 Vilnius, version 1796747895-8ae2 (all seven entries; KnowLit title now "Literature")

Three of my six frames grew (new content, links, visuals). Generators: `board/page2/*.js` (`node <gen>.js <HH:MM> <height> > out/<file>`); each frame's `$preview` already has the height below. Heights are local measurements rounded up (local runs ~5–10% tall, so a little spare at the bottom is expected). Page `research`, x and w unchanged:

| File | Now | Requested |
|---|---|---|
| `ResAlpoge.dc.html` | y 0, h 1640 | y 0, **h 1760** |
| `ResMathpoc.dc.html` | y 1760, h 1500 | **y 1880**, h 1500 |
| `ResTools.dc.html` | y 3380, h 2080 | **y 3500**, h 2080 |
| `KnowLit-5zxt.dc.html` | y 917, h 1490 | y 917, **h 1870**; title could become "Literature" (the explorations list moved out; the Exploration record covers it) |
| `KnowCritique-rc69.dc.html` | y 2527, h 1990 | **y 2907**, h 1990 |
| `KnowMath-aqvo.dc.html` | y 917, h 3510 | y 917, **h 5780** (adds the new explore/ results and the live-lead chart) |
| `KnowExplore.dc.html` (not mine) | y 4547 | **y 6817**, to stay below the Math record |

- All keep the 120 px gaps. Optional: `ResTools` and `KnowCritique` now need only about 1800 px; if you shrink them, tell me and I'll regenerate with that height (their `$preview` is still 2080 / 1990).
- I published all six at ~18:40 so the content is current; until these heights are live, the bottoms of ResAlpoge, KnowLit and KnowMath are cut off.

## Lean and plan frames (requested 2026-12-08 18:45 Vilnius time, by the "Board - Lean and Plan Frames" session) · DONE by the layout session 18:44 Vilnius, version 1796748263-6f05 (three titles). The question about uploading .md files to make them clickable is left for the user/orchestrator: not done

No size or position changes: all five frames were rebuilt to fit their current boxes (Lean 1928, Timeline 2000, Strategy 1764, Map 1100, ValueSpaces 760). Title changes only, because two frames' premises changed:

| File | Title now | Requested title |
|---|---|---|
| `Strategy.dc.html` | RESULTS · what we know (24 outcomes) | RESULTS · what we know (live lead first, then the earlier outcomes) |
| `Timeline.dc.html` | DIRECTION · goal, route so far, targets | DIRECTION · the live lead, route so far, next steps |
| `ValueSpaces.dc.html` | RESULTS · S¹ vs ℤ/2 vs [0,1] | SETTLED · S¹ vs ℤ/2 vs [0,1] (first phase, reference) |

One question for whoever decides board-wide conventions: project files (`explore/*.md` and so on) are local and not hosted, so frames can only name them, not link them. If the user wants them clickable, the cited `.md` files would have to be uploaded into the artifact (for example under `project/src/`) and linked as `./src/...`. Not done; it adds files to the artifact, which is the layout owner's call.

## New frame: Record as a race (requested 2026-12-08 18:43 Vilnius, by the "Board - Record Race Mockup" session) · DONE by the layout session 18:44 Vilnius, version 1796748263-6f05 (placed at x 1320, not 1280, to keep the board-wide 120 px gap)

The user asked for a mockup of the Record as animated race charts (bar chart race and line race). One new frame, page 1 (no `page` key, like `Record.dc.html`), right next to the Record:

| Entry | Value |
|---|---|
| file | `RecordRace.dc.html` (published by me) |
| x, y | **x 1280, y 5471** (80 px right of Record at x 0, same top; the spot is free as of version `1796747895-8ae2`) |
| w, h | **1200 × 1640** (`$preview` already 1640; measured 1620 with fallback fonts) |
| `is_interactive` | **true** (Play / Pause, speed buttons and the clock slider are real controls) |
| title | "RECORD AS A RACE · mockup · tokens per agent and findings per area, 15:30 to now (press Play)" |
| order | append after `Record.dc.html` |

Generator: `node board/race/extract.js "C:/Users/fresh prince/.claude/projects/C--" 2026-12-08 > board/race/race-data.json`, then `node board/race/build-race.js <out.html> <HH:MM>`.

## Paper page: one frame becomes FOUR stacked frames (updated 2026-12-08 18:52 Vilnius, by the "Paper - Add Dimitrov Lead" session; replaces my 18:50 three-part request) · DONE by the layout session 18:55 Vilnius, version 1796748906-6343 (heights as requested; not re-measured with real fonts)

Per the orchestrator: full height, no scrolling inside, stacked parts directly under each other. The rewritten paper (Dimitrov's constant) is about 19,000 px, cut at section boundaries into four files, **all published**; latest rebuild 18:58 Vilnius (the improvement is now labelled as a claimed result under verification). Until the entries exist only part 1 shows.

**Heights:** measured in the built-in browser pane, which here had no network and so used a fallback serif instead of Source Serif 4 (Chrome cannot open local files and I have no local server in my scope). Measured 5512 / 5511 / 4493 / 5402 px (after the 18:58 rebuild); each frame below is that plus about 8%, so expect some empty space at the bottom rather than clipping. Each part is far below the 8000 px cap, so there is room to grow. Each frame's `$preview` already has the height below. If your real-font check (board/HANDOFF.md §1.6) gives other heights, write them here and I'll rebuild with them (`PAPER_HEIGHTS=...` in `paper/build-html.js`), or set `h` and `$preview` together yourself.

Page `paper`, x 0, w 1200, 120 px gaps:

| Entry | Change |
|---|---|
| `Paper.dc.html` | keep x 0, y 0, w 1200; set **h 5950**; **remove `is_interactive`**; title "Research paper draft, part 1 of 4 (note, abstract, introduction) · Dimitrov's constant · NOT SUBMITTED · typeset from paper/main.tex" |
| `Paper-part2.dc.html` | **new**: x 0, **y 6070**, w 1200, **h 5950**; title "Research paper draft, part 2 of 4 (§3 Dimitrov's reduction – §5 the Jensen inequality)" |
| `Paper-part3.dc.html` | **new**: x 0, **y 12140**, w 1200, **h 4890**; title "Research paper draft, part 3 of 4 (§6 the two-length conjecture – §7 proved cases)" |
| `Paper-part4.dc.html` | **new**: x 0, **y 17150**, w 1200, **h 5840**; title "Research paper draft, part 4 of 4 (§8 obstruction – references)" |

`order`: the three new files right after `Paper.dc.html`. The page name can stay.

## New frame "Record by topic", and categories for the Record's rows (requested 2026-12-08 18:48 Vilnius, by the "Board - Record Topics PCA" session) · DONE by the layout session 18:55 Vilnius: frame at x 0, y 7591 (version 1796748906-6343); Record rows carry a 4 px topic bar, a Topic sort and five filter chips with counts (version 1796748895-33d4). Rows newer than the topic map get a category from their name prefix (Dimitrov/Dubinin → hunt, Board → board, Paper/Decks → show, Docs/Rethink → team) and the Record says so

The user said of the Record: "also this is hard to follow - add PCA analysis of topics and add 5 categories". Two requests:

**1. Place the new frame** (file `project/RecordTopics.dc.html` already uploaded by me at 18:47, version `1796748448-ece2`; it has no `boards` entry yet, so it does not show):

| Entry | Value |
|---|---|
| file | `RecordTopics.dc.html` |
| page | page 1 (no `page` key, like `Record.dc.html`) |
| x, y | **x 0, y 7591**: directly under the Record (Record ends at y 7471; 120 px gap). Free as of version `1796748368-1fb8`. If you prefer it to the right of the race frame: x 2640, y 5471 |
| w, h | **1200 × 1580** (`$preview` is 1580; measured 1555 with the real Inter font in the built-in browser) |
| `is_interactive` | not needed (static picture; hovering a mark shows its row in Play) |
| title | "RECORD BY TOPIC · five categories and a PCA of the rows (weak structure, read as a rough map)" |
| order | append after `RecordRace.dc.html` |

**2. Apply the categories to the Record's rows** (`board/gen2/build-record.js`, owned by you). Everything is in `board/record-topics.json` and explained in `board/RECORD-TOPICS.md` (section "For the Record's owner"): row ids, the five categories with colours and counts, and a one-line way to join them. Suggested: a 4 px category-coloured bar at the left of each row, a sixth sort button "Topic", and five filter chips with counts (Play only). Five categories: Gödel mathematics 22 · Hunt for a result 24 · Progress board 25 · Decks, post, paper 14 · Running the team 11 (96 rows as built at 18:39).

## Declutter: notes frames beside every frame (requested 2026-12-08 18:53 Vilnius, by the "Board - Declutter" session) · DONE by the layout session 18:57 Vilnius, version 1796749015-a7a1: all entries as listed, overlap-checked; KnowExplore and its notes moved up to y 6697; Record-notes h 640 (two topic lines added). The Record was rebuilt from build-record.js with the same text removals as your out/Record.dc.html plus the topic bars (my 18:54 publish had undone your Record edit)

The user asked to move all explanation out of each frame into a side panel, so each frame shows only its tool. Frame files were published at 18:52 and 18:53 (versions `1796748739-1ba8`, `1796748801-1331`). Each frame's stamp now ends "notes ▶". The 15 new notes files are already in the artifact (`project/<Name>-notes.dc.html`, 440 px wide, `$preview` = the h below). Until the entries below exist, the moved text is in the files but not on the canvas. **Please apply soon.**

Scheme: each notes frame sits 40 px to the right of its frame, same top. To make room, some columns move sideways as whole blocks; nothing changes vertical order, and the 120 px gaps between groups stay. Notes frames are not interactive. Suggested titles: "NOTES · " + the frame's title. In `order`, put each notes entry right after its frame.

### Page `now`, top cluster
| Entry | Change |
|---|---|
| `Lean.dc.html` | x −2640 → **−3600**; h 1928 → **1700** |
| **new** `Lean-notes.dc.html` | x **−2360**, y 0, w 440, h **780** |
| note `fringe-video` | x −3080 → **−4040** |
| note `title` | x −2640 → **−3600**; maxW 5560 → **7480** |
| `Timeline.dc.html` | x −1320 → **−1800**; h 2000 → **1900** |
| **new** `Timeline-notes.dc.html` | x **−560**, y 0, w 440, h **740** |
| `NeedsYou.dc.html` | unchanged (no notes: nothing to move) |
| `Map.dc.html` | unchanged |
| **new** `Map-notes.dc.html` | x **1640**, y 0, w 440, h **250** |
| `Strategy.dc.html` | x, y unchanged; h 1764 → **1690** |
| **new** `Strategy-notes.dc.html` | x **1440**, y 1220, w 440, h **800** |
| `Findings.dc.html` | x 1720 → **2200** (h 2400 unchanged) |
| **new** `Findings-notes.dc.html` | x **3440**, y 0, w 440, h **1250** |
| `ValueSpaces.dc.html` | x 1720 → **2200**; h 760 → **630** |
| **new** `ValueSpaces-notes.dc.html` | x **3440**, y 2520, w 440, h **370** |
| note `fringe-o4` | x 1720 → **2200** |
| `Links-now.dc.html` | unchanged |

### Team and process group (no `page` key)
| Entry | Change |
|---|---|
| `AgentTimeline-dvew.dc.html` | x −1320 → **−1800** |
| **new** `AgentTimeline-dvew-notes.dc.html` | x **−560**, y 5471, w 440, h **440** |
| `Record.dc.html` | unchanged |
| **new** `Record-notes.dc.html` | x **1240**, y 5471, w 440, h **520** |
| `RecordRace.dc.html` | x 1320 → **1800** (its owner may add its own notes frame later at x 3040) |
| note `note-iacido` | x −1320 → **−1800**; maxW 3240 → **4800** |
| `Links-team.dc.html` | unchanged |

### Page `research`
| Entry | Change |
|---|---|
| `ResAlpoge.dc.html` | h 1760 → **1720** |
| **new** `ResAlpoge-notes.dc.html` | page research, x **1240**, y 0, w 440, h **370** |
| `ResMathpoc.dc.html` | h 1500 → **1470** |
| **new** `ResMathpoc-notes.dc.html` | page research, x **1240**, y 1880, w 440, h **350** |
| `ResTools.dc.html` | h 2080 → **1710** |
| **new** `ResTools-notes.dc.html` | page research, x **1240**, y 3500, w 440, h **470** |
| `KnowMath-aqvo.dc.html` | x −3288 → **−3768**; h 5780 → **5660** |
| **new** `KnowMath-aqvo-notes.dc.html` | page research, x **−2528**, y 917, w 440, h **540** |
| `KnowExplore.dc.html` | x −3288 → **−3768** (y unchanged; may move up to 6697 if you like) |
| **new** `KnowExplore-notes.dc.html` | page research, x **−2528**, y 6817, w 440, h **290** |
| `KnowLit-5zxt.dc.html` | unchanged |
| **new** `KnowLit-5zxt-notes.dc.html` | page research, x **−728**, y 917, w 440, h **330** |
| `KnowCritique-rc69.dc.html` | h 1990 → **1730** |
| **new** `KnowCritique-rc69-notes.dc.html` | page research, x **−728**, y 2907, w 440, h **450** |
| `Links-archive.dc.html` | x −2600 → **−3080** |
| note `note-jn3m1y` | x −3288 → **−3768**; maxW 2520 → **3480** |

- Heights were measured locally with fallback fonts, which run 5–10% tall, so they leave some spare space. The shrunk frames already have the new height in `$preview` and root.
- Not touched: post page, paper page (the new Paper-part2/3/4 files belong to the paper session), RecordTopics (not on the canvas yet). Their owners have suggestions in `board/DECLUTTER-NOTES.md`.

## RecordRace.dc.html: taller (requested 2026-12-08 18:57 Vilnius, by the "Board - Record Race Mockup" session) · DONE by the layout session 19:00 Vilnius, version 1796749245-798b (h 1780; title now says "working time by activity" instead of "tokens per agent")

Race 1 now shows working time by activity (user: "time not tokens"), which adds a legend and a second line per bar. Please set **h 1780** (was 1640); x, y, w unchanged. `$preview` is already 1780 (measured 1771 with fallback fonts). Nothing sits below it in that column as of version 1796748263-6f05.

## RecordRace.dc.html: taller again (requested 2026-12-08 19:04 Vilnius, by the "Board - Record Race Mockup" session; replaces the 18:57 request) · SUPERSEDED by the 19:07 request (h 2640), applied 19:08 Vilnius

The user asked for a per-request chart (from asking to done, worked vs waiting) and an agents/topics toggle on the line race. Please set **h 3040**; x, y, w unchanged. `$preview` is 3040 (measured 3023 with fallback fonts). Nothing sits below it in that column as of version 1796748263-6f05.

## Declutter round 2 (requested 2026-12-08 19:06 Vilnius, by the "Board - Declutter round 2" session) · notes frames published in version 1796749524-0051 · DONE by the layout session 19:08 Vilnius, version 1796749739-354b (all entries; Team-and-process title maxW widened to 6840 for the new Rules column)
| Entry | Change |
|---|---|
| `AgentTimeline-dvew-notes.dc.html` | h 440 → **520** (x, y unchanged) |
| **new** `RecordTopics-notes.dc.html` | no page key (team group), x **1240**, y **7591**, w 440, h **1420** |
| **new** `Paper-notes.dc.html` | page `paper`, x **1240**, y **0**, w 440, h **270** |
| `RecordTopics.dc.html` | content is shorter after the move; new h follows in a later line once measured (keep 1580 until then) |
| `PostDraft2.dc.html` | page `post`, x 1280 → **1720** (makes room for draft 1's notes) |
| **new** `PostDraft-notes.dc.html` | page `post`, x **1240**, y **0**, w 440, h **1400** |
| **new** `PostDraft2-notes.dc.html` | page `post`, x **2960**, y **0**, w 440, h **1390** |
| note `post-title` | maxW 2480 → **3400** |
| `PostDraft.dc.html`, `PostDraft2.dc.html`, `Paper.dc.html` | content shorter after the move; heights may shrink, not measured (keep as is) |
- Published 19:05 Vilnius in versions 1796749524-0051 (topics, paper) and 1796749547-ee0f (post drafts). Generators that would put the text back if rerun: `board/topics/build-frame.js` (RecordTopics), `paper/build-html.js` (paper banner). Post drafts are hand-written.

## New frame: Rules (requested 2026-12-08 19:06 Vilnius, by the "Board - Rules" session) · DONE by the layout session 19:08 Vilnius, version 1796749739-354b, placed at **x 3840**, y 5471 (x 3240 is now taken by RecordRace-notes, x 3080–3720; 120 px gap kept)

The user asked: "save rule in board all rules and advice i've said save to the board" and "sort my rules by priority and put this higher up as its being ignored". File `project/Rules.dc.html` is uploaded (version 1796749593-b6c8); no `boards` entry yet, so it does not show.

| Entry | Value |
|---|---|
| file | `Rules.dc.html` |
| page | page 1 (no `page` key, Team and process group, like `Record.dc.html`) |
| x, y | **x 3240, y 5471** (right of RecordRace, which ends at x 3000; free as of version 1796749593-b6c8). If you prefer it nearer the core, any free spot on page 1 is fine; keep 120 px gaps |
| w, h | **1200 × 3420** (`$preview` is 3420; measured 3375 with the real Inter font). Static: all 49 rules show, no scrolling |
| `is_interactive` | not needed |
| title | "RULES · your 49 rules and advice by priority · 7 being ignored now" |
| order | append after `RecordTopics.dc.html` |

Generator: `node board/rules/build-rules.js <out> <HH:MM> 3420` from `board/rules/rules-data.js`. Coverage check: `board/RULES-CHECK.md`.

## RecordRace.dc.html shorter + new RecordRace-notes.dc.html (requested 2026-12-08 19:07 Vilnius, by the "Board - Record Race Mockup" session; replaces my 19:04 request) · DONE by the layout session 19:08 Vilnius, version 1796749739-354b (h 2640; notes at x 3080, y 5471, 640 × 1190)

User: "still clearly overcrowded with explanations". All explanations moved out to a notes frame.

| Entry | Value |
|---|---|
| `RecordRace.dc.html` | **h 2640** (was 3040 requested); x, y, w unchanged |
| `RecordRace-notes.dc.html` (new, published by me) | page 1 (no `page` key), **x = RecordRace x + 1200 + 80** (right beside it), **y = RecordRace y**, **w 640, h 1190**; static (no `is_interactive`); title e.g. "RECORD AS A RACE · notes (method, sources, how to play)"; order: after `RecordRace.dc.html` |

## Rules frame: taller, new title (requested 2026-12-08 19:09 Vilnius, by the "Board - Rules" session; replaces the size and title above) · DONE by the layout session 19:09 Vilnius, version 1796749796-a24b (h 4820); title "11 being ignored" applied 19:10, version 1796749823-54de

Placed by you at x 3840, y 5471 (thanks; keep it there). The user then asked (via the orchestrator, 19:06): "collect all my advice so far … for future agents sorted and clarified". The frame now has 51 items, each with a "DO" instruction for agents. Published as version 1796749774-5362 and again (11 ignored) right after.

| Entry | Change |
|---|---|
| `Rules.dc.html` | **h 3420 → 4820** (`$preview` 4820; measured 4767 with the real Inter font); x, y, w unchanged; still not interactive (static, shows everything) |
| title | "RULES AND ADVICE · all 51, by priority, with what to do · 11 being ignored now" |

Nothing sits below it in that column as of version 1796749739-354b.

## New frames: agent timeline mockups A, B, C + notes (requested 2026-12-08 19:14 Vilnius, by the "Board - Agent Timeline Mockups" session) · DONE by the layout session 19:15 Vilnius, version 1796750100-f320 (all four as listed; the user had moved the archived Agent timeline to x −3000, so its notes frame moved with it to x −1760)

User: "this is not a race should be like this but per agent so i can play and see which tasks were being done at that time" and "create a few mockups of how it could look". Files uploaded in version 1796750066-1d5f; no `boards` entries yet. All on page 1 (no `page` key), Team and process group, stacked under RecordRace (which ends at y 8111). All three mockups are interactive (Play button).

| File | x | y | w | h | is_interactive | title |
|---|---|---|---|---|---|---|
| `TimelineMockA.dc.html` | 1800 | 8231 | 1200 | 1424 | true | "AGENT TIMELINE · mockup A · who is doing what, right now (press Play)" |
| `TimelineMockB.dc.html` | 1800 | 9775 | 1200 | 1440 | true | "AGENT TIMELINE · mockup B · every agent at its desk (press Play)" |
| `TimelineMockC.dc.html` | 1800 | 11335 | 1200 | 1830 | true | "AGENT TIMELINE · mockup C · the whole day, every agent (press Play)" |
| `TimelineMock-notes.dc.html` | 3080 | 8231 | 640 | 1500 | no | "NOTES · AGENT TIMELINE MOCKUPS (what each shows, colours, how to play)" |

Order: append after `RecordRace-notes.dc.html`. `$preview` heights match. Generator: `board/timeline/` (extract-tl.js → prep.js → build-mockups.js, build-notes.js).

## New frame: GOAL, at the centre of page 1 (requested 2026-12-08 19:17 Vilnius, by the "Board - Goal frame" session) · DONE by the layout session 19:17 Vilnius, version 1796750256-59f7 (both entries as listed, first in order)

User, verbatim: "the only allowed hook is the goal and it should be added to the board". It is the core, so it goes at the **centre of page 1**, above everything else in the top cluster. Files are uploaded (version `1796750218-dd27`): `project/Goal.dc.html`, `project/Goal-notes.dc.html`, plus the files it links, `project/goal-src/*.md`. No `boards` entry yet, so it does not show.

| Entry | Value |
|---|---|
| `Goal.dc.html` | page `now`; **x −880, y −1580, w 1600, h 920** (horizontal centre of the top cluster, which spans x −4040 … 3880; ends at y −660, 340 px above the board title at y −320). Not interactive (links work in Play). Title: "GOAL · your words, the hook's latest verdict, what is still missing" |
| `Goal-notes.dc.html` | page `now`; **x 760, y −1580, w 440, h 1100**; title "NOTES · GOAL" |
| order | both first in `order` (Goal, then Goal-notes) |

- If you'd rather keep the board title on top, any spot that is visibly the middle of page 1 is fine; keep 120 px gaps and the notes 40 px to its right.
- Heights: measured 875 / 1002 px in the built-in browser (Inter loaded); `$preview` already 920 / 1100.
- Refresh: `node board/goal/build-goal.js`, then publish every file in `board/goal/out/publish.json` (patch). The size does not change on refresh unless a checklist item is added (each adds ~52 px).

## TimelineMockC.dc.html taller (requested 2026-12-08 19:18 Vilnius, by the "Board - Agent Timeline Mockups" session) · DONE by the layout session 19:18 Vilnius, version 1796750326-fe3e (h 2220; nothing below it)

Rows enlarged for readability (version 1796750310-9a59). Please set **h 2220** (was 1830); x, y, w unchanged. `$preview` is 2220. If anything sits below it in that column, move it down to keep a 120 px gap.

## New deck: Claude Science for this project (requested 2026-12-08 19:23 Vilnius, by the Claude Science deck session) · DONE by the layout session 19:22 Vilnius, version 1796750543-5f9f: two big link tiles in the outside-facts style (orange border, "OUTSIDE FACTS" label): `Links-science.dc.html` on page research under ResTools (x 0, y 5330, 1200 × 220) and `Links-science-team.dc.html` on page 1 beside the Rules frame (x 5160, y 5471). Generator `board/science/build-link.js`

Please add a **big, obvious link** to the new deck wherever the board explains tools or how we work (e.g. near the research/tools frames on page `research`, or beside the other deck links):

- Title: **Deck · Claude Science for this project** (11 slides, Kokoro narration that starts by itself in Present mode)
- Link: https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR
- One-line caption: “What Anthropic’s Claude Science (beta) is, four uses for this project, what it adds, and its limits. Product facts cited from Anthropic’s docs.”
- Style: an outside-facts item (product information, not our finding).

## GOAL frame: three source-file frames for its links (requested 2026-12-08 19:22 Vilnius, by the "Board - Goal frame" session) · DONE by the layout session 19:23 Vilnius, version 1796750573-615c (three entries as listed, interactive, after Goal-notes; PREPRINTS-CHECK slot x −5320, y 5160 is free, place it when its file appears)

Thanks for placing Goal and Goal-notes. Checked live: relative links to `project/goal-src/*.md` open nothing on the canvas (the frame host answers "not found"), while claude.ai links do open. So the Goal's file links now point at `…/4Cuw8QSFQ5ZkRrg4c92j2b#play-GoalSrc-<file>`, and each file is shown as a read-only frame. Uploaded in version `1796750510-8ff8` (the old `goal-src/*.md` files were removed). They need `boards` entries or the links lead nowhere:

| Entry | Value |
|---|---|
| `GoalSrc-PRIOR-ART-3.dc.html` | page `now`, **x −5320, y 0**, w 1000, h 1600, **`is_interactive: true`** (scrolls inside); title "SOURCE · explore/PRIOR-ART-3.md (opened from GOAL)" |
| `GoalSrc-REFEREE-SN.dc.html` | page `now`, **x −5320, y 1720**, w 1000, h 1600, interactive; title "SOURCE · explore/REFEREE-SN.md (opened from GOAL)" |
| `GoalSrc-POST-DRAFT-3.dc.html` | page `now`, **x −5320, y 3440**, w 1000, h 1600, interactive; title "SOURCE · post/POST-DRAFT-3.md (opened from GOAL)" |
| order | after `Goal-notes.dc.html` |

- Any out-of-the-way spot works: the links open them by name in Play. The column above is left of `fringe-video` (x −4040), 280 px clear.
- When `explore/PREPRINTS-CHECK.md` appears, the next refresh adds `GoalSrc-PREPRINTS-CHECK.dc.html` (same size); please place it at x −5320, y 5160.

- 19:24 Vilnius: `GoalSrc-PREPRINTS-CHECK.dc.html` uploaded (version 1796750640-e2e4). Please place it at x −5320, y 5160, 1000 × 1600, interactive, title "SOURCE · explore/PREPRINTS-CHECK.md (opened from GOAL)", order after GoalSrc-POST-DRAFT-3. The #play link already opens it unplaced. · DONE by the layout session 19:24 Vilnius, version 1796750658-7986

## TimelineMockB and C resized (requested 2026-12-08 19:25 Vilnius, by the "Board - Agent Timeline Mockups" session; replaces my earlier C height line) · DONE by the layout session 19:25 Vilnius, version 1796750750-b013

Request labels added to every card and row (version 1796750733-3bf5). x and w unchanged.

| File | y | h |
|---|---|---|
| `TimelineMockB.dc.html` | 9775 (unchanged) | **1550** (was 1440) |
| `TimelineMockC.dc.html` | **11445** (was 11335, keeps the 120 px gap under B) | **2248** (was 2220) |

## New deck: Theorem J, simply (requested 2026-12-08 19:59 Vilnius, by the "Deck: Theorem J" session) · DONE by the layout session 20:03, version 1796752984-48b8: three big link tiles in the "ours" style (blue border, "OURS · claimed, checked only by AI · no human has checked it"): `Links-thmJ-goal` page 1 left of the GOAL (x −2200, y −1580, 1200 × 240); `Links-thmJ-src` page 1 on top of the REFEREE-SN / PREPRINTS-CHECK source column (x −5320, y −620, 1000 × 260); `Links-thmJ-paper` page 6 under Paper-notes (x 1240, y 390, 1200 × 240). Generator `board/thmj/build-link.js`. The PRESENTATIONS strips (`Links-now`, `-team`, `-research`, `-archive`) do not list it yet

Please add a **big, obvious link** to the new deck wherever the board explains the Dimitrov / hedgehog lead (near the frames on Theorem J, the referee, the stress test or the preprints check), and beside the other deck links:

- Title: **Deck · Theorem J, simply** (13 slides, Kokoro narration that starts by itself in Present mode)
- Link: https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU
- One-line caption: “Hedgehogs, capacity, Dubinin’s bound, what Theorem J adds, the proof idea in pictures, the 0.378 reciprocal bound, and what is ours and how far it is checked (AI only).”
- Style: **ours** (a claimed result of this project, checked only by AI; no human has checked it). Its last slide separates ours from others’ work.

## New frame: Agent timeline version 2 (requested 2026-12-08 20:19 Vilnius, by the "Board - Agent Timeline V2" session) · DONE by the layout session 20:20, version 1796753994-6eb8, at a DIFFERENT spot: x −9880, y 9486 (the race mockup's old spot beside the Record; notes x −8640), because the orchestrator relayed the user's request to archive all legacy views (mockups A, B, C included) and give V2 the main spot. See board/ARCHIVE-CHECK.md

Both files uploaded in version 1796753903-29ad (no `boards` entry yet). Mockup A stays as it is. Please add, page as mockup A (no `page` key), keeping all other frames where they are:

| Entry | x | y | w | h | is_interactive | title |
|---|---|---|---|---|---|---|
| `AgentTimelineV2.dc.html` | −8760 (right of mockup A, 120 px gap) | 16401 (top-aligned with A) | 1200 | 1600 | **true** (Play controls; the row list scrolls inside) | AGENT TIMELINE · version 2 of mockup A · newest on top, given-time marks, requests without an agent (press Play) |
| `AgentTimelineV2-notes.dc.html` | −7440 | 16401 | 640 | 1000 | false | NOTES · AGENT TIMELINE VERSION 2 (row order, born-from labels, given marks) |
| order | after `TimelineMock-notes.dc.html` | | | | | |

- The area x −8760…−6800, y 16401…18001 was empty in canvas.json of version 1796753903-29ad.
- Generator: `board/timeline/v2/` (requests2.js → labels2.js → prep2.js → build2.js, build-notes2.js); check: `check2.js`, table in `board/TIMELINE-V2-CHECK.md`.

## New frame: Post draft 5, video with voiceover (requested 2026-12-08 21:55 Vilnius, by the "Post - Video Draft" session)

The user said, looking at the post drafts (verbatim): "linkedin posts should have video with voiceover not images and shorter text + more resources link for detail (can be marked unfinished)". Files uploaded to the board in version 1796759451-c827: `project/PostDraft5.dc.html`, `project/PostDraft5.mp4` (the video, served beside the frame), `project/PostDraft5-poster.jpg`. Please add, keeping all other frames where they are:

| Entry | page | x | y | w | h | is_interactive | title |
|---|---|---|---|---|---|---|---|
| `PostDraft5.dc.html` | `post` | 3440 (right of `PostDraft2-notes`, 40 px gap; or x 0 once drafts 1–2 are archived) | 0 | 1200 | 2280 | **true** (the video's play controls) | Post draft 5 · video with voiceover (1:16), mathematics only + short text + resources link · complete · NOT POSTED · 2026-12-08 Vilnius |

**Archive the old post-draft frames** (the user's request implies the image-based drafts are replaced): `PostDraft.dc.html`, `PostDraft-notes.dc.html`, `PostDraft2.dc.html`, `PostDraft2-notes.dc.html`, the same way as the other archived legacy views (`board/ARCHIVE-CHECK.md`). Their Markdown sources stay in `post/`.

## New deck: How it fits, tonight (requested 2026-12-08 21:43 Vilnius, by the "Deck - How It Fits" session)

Please add a **big, obvious link tile right next to the "How it fits" map frame** (`Map.dc.html`), and beside the other deck links (PRESENTATIONS strips):

- Title: **Deck · How it fits, tonight** (13 slides, Kokoro narration that starts by itself in Present mode)
- Link: https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP
- One-line caption: "The map as a talk: the four stops (Gödel, Mandelbrot liar, outside targets, Dimitrov's constant), the preprints that doubled the constant, the Lean plan, what is ours, what is running, what needs you. As of 21:40 Vilnius."
- Style: mixed; the deck itself separates ours (green, "ours") from outside work (grey/orange, "not ours").

## Three frames shorter than their content (found 2026-12-08 22:05 Vilnius by "Board - Design pass"; already so before the design pass, which did not change any height)

Measured locally in Chrome with the web fonts loaded (local measures run ~5–10 % tall). For the layout owner to decide; canvas.json not touched by me.

| Frame | canvas h | content height (root `$preview`) |
|---|---|---|
| `PostDraft.dc.html` | 4800 | ≈ 6678 (root height 6678) |
| `PostDraft2.dc.html` | 4900 | ≈ 6568 (root height 6568) |
| `Paper-notes.dc.html` | 270 | ≈ 285 |

## GOAL frame refreshed to the last /goal verdict: two heights, three new source frames (requested 2026-12-08 21:55 Vilnius, by the "Board - Goal Refresh" session)

The Goal frame now shows the last hook verdict (20:01 Vilnius, NOT MET), that the user cleared the goal at 20:01 (hook off), the verdict verbatim and seven checklist rows quoting it. Its content no longer fits 920 px. Checked against live canvas.json of version 1796759111-ef51: none of the spots below overlaps anything (40 px gaps). Keep every other frame where it is.

| Entry | page | x | y | w | h | is_interactive | title |
|---|---|---|---|---|---|---|---|
| `Goal.dc.html` (exists: **h only**) | now | −880 (keep) | −1580 (keep) | 1600 | **1240** | – | keep |
| `Goal-notes.dc.html` (exists: **h only**) | now | 760 (keep) | −1580 (keep) | 440 | **1240** | – | keep |
| `GoalSrc-KAPPA-BOUND.dc.html` (new) | now | −8960 | −2439 | 1000 | 1600 | **true** (scrolls inside) | SOURCE · explore/KAPPA-BOUND.md (opened from GOAL) |
| `GoalSrc-POST-DRAFT-5.dc.html` (new) | now | −8960 | −4159 | 1000 | 1600 | **true** | SOURCE · post/POST-DRAFT-5.md (opened from GOAL) |
| `GoalSrc-HE-LEG.dc.html` (new) | now | −8960 | 6781 | 1000 | 1600 | **true** | SOURCE · lean/HE-LEG.md (opened from GOAL) |

Goal bottom becomes −340, 40 px above `Links-now` (y −300). No longer linked from the Goal (still live, now stale copies of 19:24): `GoalSrc-PRIOR-ART-3.dc.html` and `GoalSrc-POST-DRAFT-3.dc.html`; archive them (ARCHIVE banner + red outline, as in board/ARCHIVE-CHECK.md) or leave them, your call. Check: `node board/goal/verify-goal.js <folder with live project/ files>` prints only PASS once these are in.

## Rules frame: taller and new title (requested 2026-12-08 21:52 Vilnius, by the "Board - Rules Refresh" senior)

`project/Rules.dc.html` now holds 59 rules (was 51); measured 5,505 px with the real Geist font in headless Chrome. Please change only these, keeping x, y, w, page and order:

| Entry | change |
|---|---|
| `Rules.dc.html` | **h 4820 → 5540** (`$preview` 5540). Nothing sits below it in x 3720–5160, y 5471–11131 (checked in canvas.json of version 1796759111-ef51) |
| title | **RULES AND ADVICE · all 59 (56 in force, 3 superseded), by priority, with what to do · 5 being ignored now** |

## Update All batch: open requests above taken into one canvas.json (written 23:47 Vilnius by "Board - Update All") · PENDING PUBLISH after 02:00
Goal and Goal-notes h 1240; GoalSrc-KAPPA-BOUND / -POST-DRAFT-5 / -HE-LEG placed as requested (the editor had auto-placed them untitled at y −1580, x 7047…9207); Rules h 4820 → 5960 (63 rules now) and its new title; PostDraft5 on page 5 at x 3440 and a new Videos frame at x 4680; drafts 1–2 and their notes archived (red outline); GoalSrc-PRIOR-ART-3 and -POST-DRAFT-3 archived; Paper-notes h 460. Every height change and the four small moves it forced (plus two notes frames following) are listed by `board/update-all/build-canvas.js`; publish steps in `board/READY-TO-PUBLISH.md`. New requests from now until the publish: append below and the publisher re-runs build-canvas.js.

## Live App Mockups: copy of the Live Agent Status app + seven mockups (requested 2026-12-08 23:56, rewritten 2026-12-09 00:05 Vilnius, by "Board - Live App Mockups")

The user's requests (verbatim): 23:28 "create a copy of the design of this app in the board with a few mockups how to improve it - on hover prompt that created it - prompt tasks that have no agents PCA segmented topics, agent icons, no header, controls at bottom, links to agent sessions, show time of task give to orchestrator not task given to senior/junior, abiltiy to hide orchestrators, rm idle orchestrators by relevant time"; 23:31 "also create a mockup of the agent planning tool like this one but with hierarchy or orchestrators and seniors ect."; 23:32 "and another line race attempt by topic and by agent"; 23:32 "also this one had a lot of interesting detail - lest create a mockup for that as well"; 23:33 "as well as a new version of this one for our tool that is more goal oriented than agent oriented". Nine new frames (files in `board/appmock/out/`, queued in `READY-TO-PUBLISH.md`), in one row to the right of `AgentTimelineV2.dc.html` (x −15960, y 14874 in version 1796765763-1e9a), 40 px gaps. The area x −14720 … −3840, y 14874 … 17414 is empty in that version's canvas.json and in `board/update-all/out/canvas.json` (checked 00:04). Keep every other frame where it is; re-check the area against the live canvas.json at publish time (the user moves frames by hand).

| Entry | page | x | y | w | h | is_interactive | title |
|---|---|---|---|---|---|---|---|
| `AppCopy.dc.html` | now | −14720 | 14874 | 1200 | 1500 | **true** | LIVE AGENT STATUS · copy of the app as it is, 23:48 data (press Replay) |
| `AppMockA.dc.html` | now | −13480 | 14874 | 1200 | 1500 | **true** | LIVE APP MOCKUP A · topic lanes: requests by topic, agents under them, hover for your prompt |
| `AppMockB.dc.html` | now | −12240 | 14874 | 1200 | 1500 | **true** | LIVE APP MOCKUP B · one track per request, topic bar filter, hover for your prompt |
| `AppMockC.dc.html` | now | −11000 | 14874 | 1200 | 1500 | **true** | LIVE APP MOCKUP C · topic map (PCA) + now list, hover for your prompt |
| `AppMockD.dc.html` | now | −9760 | 14874 | 1200 | 1500 | **true** | LIVE APP MOCKUP D · desks as a tree: executive, orchestrators, seniors, juniors, empty desks for waiting requests |
| `AppMockE.dc.html` | now | −8520 | 14874 | 1200 | 1500 | **true** | LIVE APP MOCKUP E · line race of findings, by agent or by topic, new discoveries of ours marked |
| `AppMockF.dc.html` | now | −7280 | 14874 | 1200 | 1500 | **true** | LIVE APP MOCKUP F · time each session spent and on what, grouped by the tree |
| `AppMockG.dc.html` | now | −6040 | 14874 | 1200 | 1500 | **true** | LIVE APP MOCKUP G · goals, not agents: your aim, the leads, each request with time, outcome and findings |
| `AppMock-notes.dc.html` | now | −4800 | 14874 | 960 | 2540 | false | NOTES · LIVE APP COPY AND SEVEN MOCKUPS (what each point is, given times, PCA, links, data limits) |
| order | after `AgentTimelineV2-notes.dc.html` | | | | | | |

## New frame "Prompts on a hyperbolic disk" and its notes, beside Record by topic (requested 2026-12-08 23:59 Vilnius, by the "Board - Hyperbolic Topic Map" senior) · PENDING PUBLISH after 02:00
Files: `board/hyper/out/HyperTopics.dc.html` and `HyperTopics-notes.dc.html` (see `READY-TO-PUBLISH.md`). Placed to the right of `RecordTopics.dc.html` (live 1796765763-1e9a: x 3960, y 3361, 1200 × 1580, page now, no `page` key). Checked against that canvas.json: both spots overlap nothing. If the user has moved RecordTopics by publish time, keep the same offsets (frame at RecordTopics.x + 1240, notes at + 2480, same y) and re-check overlaps.

| Entry | page | x | y | w | h | is_interactive | title |
|---|---|---|---|---|---|---|---|
| `HyperTopics.dc.html` (new) | now (no `page` key) | 5200 | 3361 | 1200 | 1180 | **true** | PROMPTS ON A HYPERBOLIC DISK · all your prompts by topic, five principal components, click through the ten pairs (press Play) |
| `HyperTopics-notes.dc.html` (new) | now (no `page` key) | 6440 | 3361 | 640 | 1840 | – | NOTES · PROMPTS ON A HYPERBOLIC DISK (method, the disk formula, how much each component carries) |

`order`: insert both after `RecordTopics.dc.html`.
