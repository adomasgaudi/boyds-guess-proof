board/live/ — automatic live status (see board/LIVE-STATUS.md)
derive.js   reads ~/.claude/projects/C--/*.jsonl, derives per-session state; --watch streams changes (--ev: db ops, --status: full JSON)
render.js   builds the Record frame's snapshot block from derive.js output
splice.js   puts that block between <!--live--> markers in a copy of project/Record.dc.html
index.html  the live page (artifact https://claude.ai/artifact/HJY3aasrzpCQrhEUN7kipC, slug 8404fe96-5cc5-467b-8111-52046aae15ed)
derive.js --tl  adds the timeline data (per-session state history, quiet stretches, parent, request label) used by the page's timeline view
request-labels-extra.json  hand-written "Category - Name" labels for requests after board/REQUEST-LABELS.json ends; key "<orchestrator title>|HH:MM"
index.html (21:34)  Tutorial button with popups; rows animate 1 s; 10 newest agents + long tail (see board/LIVE-STATUS.md "App polish")

2026-12-09 (Status - Fix Live Agents): derive.js reads every folder under ~/.claude/projects (not only C--), watches it recursively, keeps every session (no godel-monodromy filter), and takes lineage from the log: the "derived-from" line (last entry = direct parent) or, for a fork, the parent's repeated lines, which it skips so a fork's bars start at the fork. index.html draws one tree, newest first, children under their parent. Backups: *.bak-2026-12-09.
2026-12-09 23:29: the Allow card reads the real permission state: waits while "unavailable" (new version not known yet), shows the Permissions dialog when "denied", starts by itself once Full access is on. Sessions active in the last hour always stay visible.
