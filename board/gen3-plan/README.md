# Lean and plan frames: generator (2026-12-08, Vilnius time)

Owner: the "Board - Lean and Plan Frames" session. Frames: `Timeline`, `Strategy`, `Map` (built from scratch), `Lean`, `ValueSpaces` (patched from the live file in `live/`).

Rebuild (argument = Vilnius time for the stamp):
```
N=18:45; node timeline.js $N > out/Timeline.dc.html; node strategy.js $N > out/Strategy.dc.html; node map.js $N > out/Map.dc.html; node lean-patch.js $N; node vs-patch.js $N
```
Before patching Lean/ValueSpaces again, download the live files into `live/` (they may have changed). Data is hard-coded in each script (events, lead results, targets); update from `explore/`, `board/STATUS.md`, `lean/RUNLOG.md`.

Map rebuilt 21:49 by "Board - Map Refresh" (check: `board/MAP-CHECK.md`; old generator `map.bak-2135.js`); its notes frame is hand-edited from the live file.

Heights measured locally in the built-in browser (fonts fall back, so real heights are a little smaller): Timeline 1995/2000, Strategy 1735/1764, Lean 1916/1928, Map fixed 1100. ValueSpaces uses DC templates and can't be measured locally.

Published 18:35 as version `1796747714-dedf`. Live-canvas check NOT done: in Claude in Chrome the canvas stayed grey for several minutes (frames never painted), so nothing was seen live.

Stale soon: `explore/SN-ATTEMPT.md` (attempt 2, not written at 18:35), `explore/DUBININ-SOURCES.md`, the n = 5, 6 search (placeholders in DIMITROV-CONSTANT-CHECK.md), the Fable decision, `lean/RUNLOG.md` --paranoid row.
