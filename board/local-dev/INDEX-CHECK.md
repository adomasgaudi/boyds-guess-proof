# INDEX-CHECK: local index of frames waiting to publish

Checked 00:34 Vilnius, 9 Dec, in the built-in browser at http://localhost:8795/local-dev/index.html. The server on :8795 (started earlier by another session) still runs its old code; `server.js` is updated to serve this page at `/` (old table moved to `/list`) and the local video copies once it is restarted. I could not restart it: stopping its process was refused in this session. To switch over: stop the node process on port 8795 and run `node board/local-dev/server.js 8795` (or preview config "board-local").

Built by `board/local-dev/build-index.js` (titles and lines in `index-data.js`; thumbnails rendered with headless Chrome from the local server, 560 px JPEGs in `thumbs/`). Only the copies that will be published: `board/appmock/out` (Live App Mockups batch) and `board/update-all/out` (Update All batch, incl. the hyperbolic map). Duplicates left out: `board/hyper/out` and the older copies in sticky/, ds/, gen3/, page2/, goal/ and the other out/ folders. Style: LiMA Marketing Data tokens (Geist, white cards on #fafafa, blue #2563eb = new, red outline = archived), Marks & Channels logic (status by hue plus a word, groups by position).

**62 cards · images 62/62 load · links 62/62 return 200 and open · 62 PASS · 0 FAIL.**

| Card title | Link | Image | Link | Console errors on opening | Result |
|---|---|---|---|---|---|
| App - Live status today | `/appmock/out/AppCopy.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Topic lanes | `/appmock/out/AppMockA.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Request tracks | `/appmock/out/AppMockB.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Topic map | `/appmock/out/AppMockC.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Desks tree | `/appmock/out/AppMockD.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Line race | `/appmock/out/AppMockE.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Time per agent | `/appmock/out/AppMockF.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Goal view | `/appmock/out/AppMockG.dc.html` | loads | 200, opens | none | PASS |
| Topics - Hyperbolic map | `/update-all/out/HyperTopics.dc.html` | loads | 200, opens | none | PASS |
| Agents - Timeline | `/update-all/out/AgentTimelineV2.dc.html` | loads | 200, opens | none | PASS |
| Findings - All rows | `/update-all/out/Findings.dc.html` | loads | 200, opens | none | PASS |
| Knowledge - Critique | `/update-all/out/KnowCritique-rc69.dc.html` | loads | 200, opens | none | PASS |
| Knowledge - Explorations | `/update-all/out/KnowExplore.dc.html` | loads | 200, opens | none | PASS |
| Knowledge - Literature | `/update-all/out/KnowLit-5zxt.dc.html` | loads | 200, opens | none | PASS |
| Knowledge - Math record | `/update-all/out/KnowMath-aqvo.dc.html` | loads | 200, opens | none | PASS |
| Lean - Checked proofs | `/update-all/out/Lean.dc.html` | loads | 200, opens | none | PASS |
| Links - Decks archive | `/update-all/out/Links-archive.dc.html` | loads | 200, opens | none | PASS |
| Links - Decks page 1 | `/update-all/out/Links-now.dc.html` | loads | 200, opens | none | PASS |
| Links - Decks page 2 | `/update-all/out/Links-research.dc.html` | loads | 200, opens | none | PASS |
| Links - Decks team | `/update-all/out/Links-team.dc.html` | loads | 200, opens | none | PASS |
| Deck - Theorem J | `/update-all/out/Links-thmJ-goal.dc.html` | loads | 200, opens | none | PASS |
| Deck - Theorem J (paper) | `/update-all/out/Links-thmJ-paper.dc.html` | loads | 200, opens | none | PASS |
| Deck - Theorem J (sources) | `/update-all/out/Links-thmJ-src.dc.html` | loads | 200, opens | none | PASS |
| Core - How it fits | `/update-all/out/Map.dc.html` | loads | 200, opens | none | PASS |
| Paper - Part 2 | `/update-all/out/Paper-part2.dc.html` | loads | 200, opens | none | PASS |
| Paper - Part 1 | `/update-all/out/Paper.dc.html` | loads | 200, opens | none | PASS |
| Post - Draft 5 video | `/update-all/out/PostDraft5.dc.html` | loads | 200, opens | none | PASS |
| Record - Asked and done | `/update-all/out/Record.dc.html` | loads | 200, opens | none | PASS |
| Record - By topic | `/update-all/out/RecordTopics.dc.html` | loads | 200, opens | none | PASS |
| Research - Alpöge | `/update-all/out/ResAlpoge.dc.html` | loads | 200, opens | none | PASS |
| Research - Mathpocalypse | `/update-all/out/ResMathpoc.dc.html` | loads | 200, opens | none | PASS |
| Research - Math tools | `/update-all/out/ResTools.dc.html` | loads | 200, opens | none | PASS |
| Rules - All 63 | `/update-all/out/Rules.dc.html` | loads | 200, opens | none | PASS |
| Results - What we know | `/update-all/out/Strategy.dc.html` | loads | 200, opens | none | PASS |
| Direction - Route so far | `/update-all/out/Timeline.dc.html` | loads | 200, opens | none | PASS |
| Settled - Value spaces | `/update-all/out/ValueSpaces.dc.html` | loads | 200, opens | none | PASS |
| Video - Two explainers | `/update-all/out/Videos.dc.html` | loads | 200, opens | none | PASS |
| Notes - Old agent timeline | `/update-all/out/AgentTimeline-dvew-notes.dc.html` | loads | 200, opens | none | PASS |
| Source - Post draft 3 | `/update-all/out/GoalSrc-POST-DRAFT-3.dc.html` | loads | 200, opens | none | PASS |
| Source - Prior art 3 | `/update-all/out/GoalSrc-PRIOR-ART-3.dc.html` | loads | 200, opens | none | PASS |
| Post - Draft 1 | `/update-all/out/PostDraft.dc.html` | loads | 200, opens | none | PASS |
| Post - Draft 2 | `/update-all/out/PostDraft2.dc.html` | loads | 200, opens | none | PASS |
| Mockup - Record race | `/update-all/out/RecordRace.dc.html` | loads | 200, opens | none | PASS |
| Notes - Old timeline mockups | `/update-all/out/TimelineMock-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - App mockups | `/appmock/out/AppMock-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Agent timeline | `/update-all/out/AgentTimelineV2-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Findings | `/update-all/out/Findings-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Hyperbolic map | `/update-all/out/HyperTopics-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Critique | `/update-all/out/KnowCritique-rc69-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Explorations | `/update-all/out/KnowExplore-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Literature | `/update-all/out/KnowLit-5zxt-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Math record | `/update-all/out/KnowMath-aqvo-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Lean | `/update-all/out/Lean-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Paper | `/update-all/out/Paper-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Post draft 1 | `/update-all/out/PostDraft-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Post draft 2 | `/update-all/out/PostDraft2-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Record | `/update-all/out/Record-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Alpöge | `/update-all/out/ResAlpoge-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Mathpocalypse | `/update-all/out/ResMathpoc-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Math tools | `/update-all/out/ResTools-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Results | `/update-all/out/Strategy-notes.dc.html` | loads | 200, opens | none | PASS |
| Notes - Direction | `/update-all/out/Timeline-notes.dc.html` | loads | 200, opens | none | PASS |

## Fixed in the check loop
- 00:33: the eight frames that logged console errors (AppCopy, AppMockA–D, F, G and the archived Record race) had {{…}} placeholders written straight into SVG geometry attributes (d, x1, x2). The browser parses the raw template before the runtime fills it and logs "Expected moveto path command" or "Expected length". Fix: the geometry now goes through CSS (style="d: path('{{…}}')"; the race cursor line became such a path), applied by board/update-all/fix-svg-holes.js to the built files and to the generators board/appmock/build.js, board/appmock/frameD.js and board/race/build-race.js. Re-opened: no new console errors; icons, race lines and cursor render. Caveat: the CSS d property needs a Chromium-based browser (Chrome, the Claude app); Safari would show the icons and race lines blank.
- Earlier: Videos and Post draft 5 had 404s for their mp4 and poster files; the local copies are back in board/update-all/out/ for local preview only (the publish sends .dc.html files and uploads the media as assets).
