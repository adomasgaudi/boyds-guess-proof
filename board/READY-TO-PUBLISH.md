# READY TO PUBLISH (after the 02:00 Vilnius reset)

Each senior appends its own section; nobody overwrites another section.

<!-- BEGIN Board - Update All -->
## Board - Update All (section written 00:30 Vilnius, 8 Dec, by the "Board - Update All" senior)

**Artifact:** Gödel board, slug `19f537fd-baf6-47e5-a9e5-1a64af31b90c` (https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b). **Base version read:** `1796765763-1e9a` (the user's editor save at about 23:36 Vilnius: Record group moved to the archive column, TimelineMockA deleted). **Publish only after the daily cap resets, 02:00 Vilnius** (HTTP 429 `frame_daily_push_cap_reached` before then).
**Check table:** `board/UPDATE-ALL-CHECK.md` (one row per frame, 70 frames). **Facts applied:** `board/update-all/FACTS.md`.
This batch **includes and replaces** the blocked publishes of "Board - Sticky Play Controls" (`board/sticky/out/`: Record and Findings were rebuilt, AgentTimelineV2 and RecordRace are byte-identical to that fix), "Board - Design pass" (`board/ds/out2/`: Strategy, Timeline, PostDraft, PostDraft2, PostDraft5 used as the base) and the open `LAYOUT-REQUESTS.md` entries (Goal and Goal-notes h 1240, three GoalSrc frames, Rules h + title, PostDraft5 placed, drafts 1–2 archived, Paper-notes h). Do not also send those older folders.

### Steps (one publish)
0. **Video assets first** (fixes "video doesn't play" on Post draft 5, reported by the user ~23:55): `upload_asset` slug above, these 6 files (name ← absolute path), all in `C:\Users\fresh prince\Desktop\coding\godel-monodromy\board\update-all\assets\`: `PostDraft5.mp4` (= post/post-draft-5-video.mp4, 3.3 MB, 1:16), `PostDraft5-poster.jpg`, `Video-chalk.mp4` (6.8 MB), `Video-chalk-poster.jpg`, `Video-spacetime.mp4` (6.7 MB), `Video-spacetime-poster.jpg`. Write the returned urls VERBATIM to `board/update-all/assets/blobs.json` as {"PostDraft5.mp4":"/_blob/…", …}, run `node board/update-all/set-blobs.js board/update-all/assets/blobs.json` (must print no FAIL), then `node board/ds/jscheck.js board/update-all/out/PostDraft5.dc.html board/update-all/out/Videos.dc.html` and `node board/update-all/ready.js` (refreshes the sha column). Why it did not play (most likely cause, to confirm live): the frame used `&lt;video src="./PostDraft5.mp4"&gt;`, a plain project file, while the Design type serves media to a frame as an uploaded asset url (`/_blob/&lt;id&gt;`, type SKILL.md step 3: never a filename); and the editor had auto-placed the frame without `is_interactive`, so its controls took no clicks on the canvas (the new canvas.json sets it).
1. `get_artifact`; if the version is not `1796765763-1e9a`, `list_files` and compare the sha256 of every file below with the "base sha" column. For any file whose live sha differs (someone saved it after 1796765763-1e9a), re-read it, re-apply that frame's script from `board/update-all/` (fix-*.js, build-*.js, archive-more.js, J-RESEARCH-A/B.md list the edits) to the new live copy, and re-run `node board/update-all/check.js`.
2. Always re-read the live `project/canvas.json` (the user moves frames by hand) and rebuild: `node board/update-all/build-canvas.js <live canvas.json> board/update-all/out/canvas.json`; it must print `overlaps: none | order = boards: true | over 8000: none`. Read the "move"/"place" lines: only frames below a grown frame may move.
3. `publish_files` slug above, `base_version` = the version just read, `mode: "patch"`, the 53 files below plus `project/canvas.json` ← `C:\Users\fresh prince\Desktop\coding\godel-monodromy\board\update-all\out\canvas.json`, long path form (`C:\Users\fresh prince\…`, not FRESHP~1). Total ≈ 2.9 MB, well under the 64 MB / 256-file limits.
4. Live checks afterwards: `read_file paths` every sent file into `board/update-all/live-after/` (32 per call), then `node board/update-all/check.js board/update-all/live-after` (every sent file must read "live = local (sha256)"); `node board/gen3/verify-findings.js`-style check with `node board/update-all/verify-findings-lima.js live-after/Findings.dc.html` → ALL PASS; `node board/goal/verify-goal.js <folder with live project/ files>` → only PASS; open the board in Claude in Chrome: page 1 (GOAL, Map, Timeline, Lean, Strategy, Findings), page 2 (all research frames), page 5 (in Play, with the PC muted: PostDraft5 and both Videos have a /_blob source, duration 75.9 / 351.2 / 428.5 s (read with javascript_tool, no sound), play starts; drafts 1–2 show the red ARCHIVE outline), page 6 (Paper-notes note); in Play, scroll the Record and Findings and check their buttons stay visible and work; re-run until nothing fails, or name each FAIL with its reason in `board/UPDATE-ALL-CHECK.md`.

### Files (local → served path)
| Local file | Served as | Base sha (live 1796765763-1e9a) | New sha | Size |
|---|---|---|---|---|
| `board/update-all/out/AgentTimeline-dvew-notes.dc.html` | `project/AgentTimeline-dvew-notes.dc.html` | 898ab11dbcaa… | 433ad5997baf… | 4 KB |
| `board/update-all/out/AgentTimelineV2-notes.dc.html` | `project/AgentTimelineV2-notes.dc.html` | 7b802fe18362… | 97791a014787… | 5 KB |
| `board/update-all/out/AgentTimelineV2.dc.html` | `project/AgentTimelineV2.dc.html` | b3e6c025f5c3… | dcb4e87569fc… | 68 KB |
| `board/update-all/out/Findings-notes.dc.html` | `project/Findings-notes.dc.html` | 2ee91b1727bf… | 3502ce44957c… | 10 KB |
| `board/update-all/out/Findings.dc.html` | `project/Findings.dc.html` | a58e1dca9852… | f0be1af139df… | 134 KB |
| `board/update-all/out/GoalSrc-POST-DRAFT-3.dc.html` | `project/GoalSrc-POST-DRAFT-3.dc.html` | 532bafa27ed0… | cf7a131cb97b… | 19 KB |
| `board/update-all/out/GoalSrc-PRIOR-ART-3.dc.html` | `project/GoalSrc-PRIOR-ART-3.dc.html` | 939736af85c8… | a816a8199c74… | 18 KB |
| `board/update-all/out/HyperTopics-notes.dc.html` | `project/HyperTopics-notes.dc.html` | new file | 194e16057ba3… | 12 KB |
| `board/update-all/out/HyperTopics.dc.html` | `project/HyperTopics.dc.html` | new file | b95becc5e837… | 62 KB |
| `board/update-all/out/KnowCritique-rc69-notes.dc.html` | `project/KnowCritique-rc69-notes.dc.html` | 5e80c5a2012e… | 5d016cbcca68… | 5 KB |
| `board/update-all/out/KnowCritique-rc69.dc.html` | `project/KnowCritique-rc69.dc.html` | b9ecf66fc706… | 06b91cf05366… | 31 KB |
| `board/update-all/out/KnowExplore-notes.dc.html` | `project/KnowExplore-notes.dc.html` | 8fb14ca072e0… | ee09b599e93e… | 4 KB |
| `board/update-all/out/KnowExplore.dc.html` | `project/KnowExplore.dc.html` | 58e4c5be6135… | 63686224e7c8… | 33 KB |
| `board/update-all/out/KnowLit-5zxt-notes.dc.html` | `project/KnowLit-5zxt-notes.dc.html` | c507c87bdb57… | 51667bc462b2… | 4 KB |
| `board/update-all/out/KnowLit-5zxt.dc.html` | `project/KnowLit-5zxt.dc.html` | 0b301c7c6e6e… | 339c6aa860ca… | 33 KB |
| `board/update-all/out/KnowMath-aqvo-notes.dc.html` | `project/KnowMath-aqvo-notes.dc.html` | 57e866a0d96c… | 1c2518a564a7… | 6 KB |
| `board/update-all/out/KnowMath-aqvo.dc.html` | `project/KnowMath-aqvo.dc.html` | a17e39f103d8… | c9678976809a… | 101 KB |
| `board/update-all/out/Lean-notes.dc.html` | `project/Lean-notes.dc.html` | a2e759fa3e31… | 9f8e34f4e5fb… | 6 KB |
| `board/update-all/out/Lean.dc.html` | `project/Lean.dc.html` | 5282ecbede2f… | d8aed7a1c373… | 29 KB |
| `board/update-all/out/Links-archive.dc.html` | `project/Links-archive.dc.html` | bf130eede115… | 1532d3ef89bb… | 6 KB |
| `board/update-all/out/Links-now.dc.html` | `project/Links-now.dc.html` | 5e57ec82ddb5… | 23cbf274bc07… | 6 KB |
| `board/update-all/out/Links-research.dc.html` | `project/Links-research.dc.html` | 5e57ec82ddb5… | 23cbf274bc07… | 6 KB |
| `board/update-all/out/Links-team.dc.html` | `project/Links-team.dc.html` | 5e57ec82ddb5… | 23cbf274bc07… | 6 KB |
| `board/update-all/out/Links-thmJ-goal.dc.html` | `project/Links-thmJ-goal.dc.html` | cd33afb04b5f… | d2adf49d43c4… | 2 KB |
| `board/update-all/out/Links-thmJ-paper.dc.html` | `project/Links-thmJ-paper.dc.html` | cd33afb04b5f… | d2adf49d43c4… | 2 KB |
| `board/update-all/out/Links-thmJ-src.dc.html` | `project/Links-thmJ-src.dc.html` | b65885785fc8… | 298b09452af0… | 2 KB |
| `board/update-all/out/Map.dc.html` | `project/Map.dc.html` | 4a0e410bc2b8… | ce2c2fac4430… | 28 KB |
| `board/update-all/out/Paper-notes.dc.html` | `project/Paper-notes.dc.html` | 55eec42f6c65… | d1ef2b5411b2… | 3 KB |
| `board/update-all/out/Paper-part2.dc.html` | `project/Paper-part2.dc.html` | 960a29bd60a5… | f06dbbb4ccf4… | 1296 KB |
| `board/update-all/out/Paper.dc.html` | `project/Paper.dc.html` | 40b42e96bb4b… | bdc89cd55c62… | 498 KB |
| `board/update-all/out/PostDraft-notes.dc.html` | `project/PostDraft-notes.dc.html` | 11b1c58e2df5… | 20336d145058… | 7 KB |
| `board/update-all/out/PostDraft.dc.html` | `project/PostDraft.dc.html` | 70d0f9722bca… | cfc2c6c2019a… | 21 KB |
| `board/update-all/out/PostDraft2-notes.dc.html` | `project/PostDraft2-notes.dc.html` | 8671507a6ab6… | 3db57610bfdd… | 7 KB |
| `board/update-all/out/PostDraft2.dc.html` | `project/PostDraft2.dc.html` | cfe53363b058… | c8bc6e98622e… | 57 KB |
| `board/update-all/out/PostDraft5.dc.html` | `project/PostDraft5.dc.html` | e79deddbcfc3… | b5bd24cb4864… | 12 KB |
| `board/update-all/out/Record-notes.dc.html` | `project/Record-notes.dc.html` | 903a8dd51bc3… | 176e54a40dbd… | 4 KB |
| `board/update-all/out/Record.dc.html` | `project/Record.dc.html` | ac84d914f97c… | 628e7144b9d0… | 40 KB |
| `board/update-all/out/RecordRace.dc.html` | `project/RecordRace.dc.html` | 6423fc9626bb… | 0b1014a8d91e… | 89 KB |
| `board/update-all/out/RecordTopics.dc.html` | `project/RecordTopics.dc.html` | 1259e62898a3… | 58c4c7d1634b… | 33 KB |
| `board/update-all/out/ResAlpoge-notes.dc.html` | `project/ResAlpoge-notes.dc.html` | 357a580f3c77… | 357a580f3c77… | 3 KB |
| `board/update-all/out/ResAlpoge.dc.html` | `project/ResAlpoge.dc.html` | 3064fa898e0d… | cc00e7af61e6… | 21 KB |
| `board/update-all/out/ResMathpoc-notes.dc.html` | `project/ResMathpoc-notes.dc.html` | 20bdca2da0e2… | 20bdca2da0e2… | 3 KB |
| `board/update-all/out/ResMathpoc.dc.html` | `project/ResMathpoc.dc.html` | 0f25e825a93c… | 6d4b5d3c2a05… | 20 KB |
| `board/update-all/out/ResTools-notes.dc.html` | `project/ResTools-notes.dc.html` | cad873097f3f… | f7483b391341… | 5 KB |
| `board/update-all/out/ResTools.dc.html` | `project/ResTools.dc.html` | 076308d87819… | 606856011dcf… | 28 KB |
| `board/update-all/out/Rules.dc.html` | `project/Rules.dc.html` | 7dfdfc75a5fb… | 4d3b69cdc57a… | 107 KB |
| `board/update-all/out/Strategy-notes.dc.html` | `project/Strategy-notes.dc.html` | 87c3b29d3a5a… | 351013473f6a… | 7 KB |
| `board/update-all/out/Strategy.dc.html` | `project/Strategy.dc.html` | f463d4c7ddca… | f3b6a369e5f4… | 35 KB |
| `board/update-all/out/Timeline-notes.dc.html` | `project/Timeline-notes.dc.html` | c04ea415e0c4… | 224ccd467b79… | 6 KB |
| `board/update-all/out/Timeline.dc.html` | `project/Timeline.dc.html` | 3477287a4989… | e9f15ebd35ec… | 53 KB |
| `board/update-all/out/TimelineMock-notes.dc.html` | `project/TimelineMock-notes.dc.html` | e08e7ab09bf4… | 17eacec30682… | 6 KB |
| `board/update-all/out/ValueSpaces.dc.html` | `project/ValueSpaces.dc.html` | 09dfa0aeb8fa… | 4dd23e6759a4… | 7 KB |
| `board/update-all/out/Videos.dc.html` | `project/Videos.dc.html` | new file | ee2c3eab0561… | 4 KB |
| `board/update-all/out/canvas.json` | `project/canvas.json` | rebuild at publish time (step 2) | – | – |

### Known FAILs that this batch does not fix (named in the check table)
- `RecordTopics`: the PCA still covers the Record's rows up to 18:46; its stamp now says so. Needs a recompute of `board/record-topics.json`.
- `Paper` parts: the paper text (paper/main.tex) still says the Lean check is in progress and 0.37807; Paper-notes states the newer facts. Owner: QUEUE #3 "Docs - Tonight's Results Honest".
- `PostDraft5` and `Videos`: "waits for publish" until step 0 uploads the videos as assets; then check each video live (a /_blob source and the right duration).
<!-- END Board - Update All -->

<!-- BEGIN Board - Live App Mockups -->
## Board - Live App Mockups (section rewritten 00:05 Vilnius, 9 Dec, by the "Board - Live App Mockups" senior)

**Artifact:** Gödel board, slug `19f537fd-baf6-47e5-a9e5-1a64af31b90c`. Nine **new** frames, no existing file changed: a copy of the Live Agent Status app as it is, seven mockups (A–C for the user's 23:28 request; D, E, F, G for the 23:31, 23:32, 23:32 and 23:33 requests), one dark notes frame. **Publish only after the 02:00 reset**, ideally inside the "Board - Update All" batch (same `publish_files` call, `mode: "patch"`). Check table: `board/APP-MOCKUPS-CHECK.md`. Placement: `board/LAYOUT-REQUESTS.md`, section "Live App Mockups" (one row right of AgentTimelineV2, x −14720 … −3840, y 14874; empty in canvas 1e9a and in update-all/out/canvas.json at 00:04).

| Local file | Served as | sha256 (first 12) | Size |
|---|---|---|---|
| `board/appmock/out/AppCopy.dc.html` | `project/AppCopy.dc.html` | 70423d1b1f39 | 110 KB |
| `board/appmock/out/AppMockA.dc.html` | `project/AppMockA.dc.html` | 9b9ad14b843f | 106 KB |
| `board/appmock/out/AppMockB.dc.html` | `project/AppMockB.dc.html` | 1252385bd777 | 107 KB |
| `board/appmock/out/AppMockC.dc.html` | `project/AppMockC.dc.html` | 55aa8fd0ecd3 | 110 KB |
| `board/appmock/out/AppMockD.dc.html` | `project/AppMockD.dc.html` | 78cd832b9094 | 113 KB |
| `board/appmock/out/AppMockE.dc.html` | `project/AppMockE.dc.html` | 763f798a6037 | 168 KB |
| `board/appmock/out/AppMockF.dc.html` | `project/AppMockF.dc.html` | f0f2f6c04c08 | 206 KB |
| `board/appmock/out/AppMockG.dc.html` | `project/AppMockG.dc.html` | 41212d89e03d | 117 KB |
| `board/appmock/out/AppMock-notes.dc.html` | `project/AppMock-notes.dc.html` | 3aab41915809 | 15 KB |

**Updated 00:30 Vilnius by "Board - Update All"** (executive's request): the {{…}} placeholders in SVG `d` attributes logged console errors when a frame loads. AppCopy and AppMockA–D, F, G now draw their icons through CSS (`style="d: path('…')"`), applied by `board/update-all/fix-svg-holes.js` to these files and to `board/appmock/build.js` and `frameD.js` (a rebuild keeps it). The sha values above are the fixed files; originals in `board/update-all/bak-svg/`.

Do **not** send `board/appmock/out/support.js` (local stand-in only). Paths in long form: `C:Usersresh princeDesktopcodinggodel-monodromyoardappmockout…`.
Optional fresher data before sending (about 3 min): `cd board/appmock && node ../live/derive.js --tl > tl.json && node fixtl.js tl.json && node extract.js tl.json raw.json && node roots.js && node prep.js && MINDF=3 node pca.js pca-in.json pca-out.json && node prep.js && node activity.js && node build.js out && node build-notes.js out HH:MM`; new requests after 23:38 then need a label line in `HAND` in prep.js (prep prints any unlabelled one). If you rebuild, update the sha column.
Live check after publishing: open each frame in Play on the canvas; press Play (content moves), hover a row (card with the prompt), flip the Orchestrators switch (A–D, F), By agent / By topic (E); write the result into `board/APP-MOCKUPS-CHECK.md` under a "Live" heading.
<!-- END Board - Live App Mockups -->

<!-- BEGIN Board - Hyperbolic Topic Map -->
## Board - Hyperbolic Topic Map (section written 23:59 Vilnius, 8 Dec, by the "Board - Hyperbolic Topic Map" senior)

Two **new** files (nothing existing is changed), checked locally: `board/HYPERBOLIC-PCA-CHECK.md` (all PASS, local preview only).

| Local file | Served as | sha256 | Size |
|---|---|---|---|
| `C:\Users\fresh prince\Desktop\coding\godel-monodromy\board\hyper\out\HyperTopics.dc.html` | `project/HyperTopics.dc.html` | 186533e6aa9b… | 63 KB |
| `C:\Users\fresh prince\Desktop\coding\godel-monodromy\board\hyper\out\HyperTopics-notes.dc.html` | `project/HyperTopics-notes.dc.html` | 194e16057ba3… | 12 KB |

Steps: send both in the same `publish_files` call as the Update All batch (mode patch), with the two `boards` entries from `board/LAYOUT-REQUESTS.md` ("Prompts on a hyperbolic disk") added to `canvas.json` and to `order` after `RecordTopics.dc.html`. Do not send `board/hyper/test/` (local stand-in runtime). After publishing: open the board, press Play on the new frame, click three pair buttons and watch the marks glide (about 2 s), hover a mark (panel fills), click it (link appears); then add the live result to `board/HYPERBOLIC-PCA-CHECK.md`.
<!-- END Board - Hyperbolic Topic Map -->
