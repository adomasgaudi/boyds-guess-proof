# board/goal: the GOAL frame

Shows the user's `/goal` (the only hook allowed), the latest Stop-hook verdict, whether the hook is on or cleared, and what the verdict says is still missing, each row quoting the verdict and linking its file.

Files: `build-goal.js` (generator), `checklist.json` (hand-kept rows), `verify-goal.js` (PASS/FAIL), `GOAL-CHECK.md` (last check), `out/` (built frames + `publish.json`).

## Refresh steps

1. Find the newest verdict: `node board/goal/build-goal.js` prints the latest goal, hook state (ON / OFF + clear time), verdict, and warnings (e.g. a `.md` the verdict names that no row links). The log is `C:\Users\fresh prince\.claude\projects\C--\bdff118c-4a51-4ac6-b917-eae72b257af8.jsonl` (UTC); `/goal clear` counts as a clear, not a goal.
2. If the verdict is new, edit `checklist.json`: one row per gap, `quote` = exact verdict words (the build stops if a quote is not in the verdict), `kind` ours/outside, `file` to link, `done`.
3. Rebuild: `node board/goal/build-goal.js - [goalHeight] [notesHeight]` (defaults 1240/1240). Measure: open `out/Goal.dc.html` in the browser pane, set body width 1600, read the root's height; heights ≥ the measure.
4. Pre-check: copy `out/*.dc.html` and the live `project/canvas.json` into `<tmp>/project/`, run `node board/goal/verify-goal.js <tmp> - <measured>`.
5. Publish once: `get_artifact`/`list_files`, then `publish_files` (slug `19f537fd-baf6-47e5-a9e5-1a64af31b90c`, mode patch, base = live version) with every entry of `out/publish.json`, nothing else. Never `canvas.json`.
6. New `GoalSrc-*` frame or new height → request in `board/LAYOUT-REQUESTS.md` (free spots: check overlaps against live canvas.json).
7. Re-read live files (`read_file` paths), compare with `out/`, run `verify-goal.js <live folder>`, update `GOAL-CHECK.md`.
