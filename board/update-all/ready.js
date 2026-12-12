// Writes the "Board - Update All" section of board/READY-TO-PUBLISH.md (appends; replaces only its own section).
'use strict';
const fs = require('fs'), path = require('path'), crypto = require('crypto');
const D = __dirname, OUT = path.join(D, 'out'), LIVE = path.join(D, 'live');
const BASE = process.argv[2] || '1796765763-1e9a';
const sha = p => crypto.createHash('sha256').update(fs.readFileSync(p)).digest('hex');
const files = fs.readdirSync(OUT).filter(f => /\.dc\.html$/.test(f)) /* media in out/ are local-preview copies only: they go up as assets in step 0 */.sort();
const ABS = p => 'C:\\Users\\fresh prince\\Desktop\\coding\\godel-monodromy\\board\\update-all\\out\\' + p;
const A = 'C:\\Users\\fresh prince\\Desktop\\coding\\godel-monodromy\\board\\update-all\\assets\\';
const now = new Date().toLocaleTimeString('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit' });
let total = 0;
const rows = files.map(f => {
  const s = fs.statSync(path.join(OUT, f)).size; total += s;
  const live = path.join(LIVE, f);
  return `| \`board/update-all/out/${f}\` | \`project/${f}\` | ${fs.existsSync(live) ? sha(live).slice(0, 12) + '…' : 'new file'} | ${sha(path.join(OUT, f)).slice(0, 12)}… | ${(s / 1024).toFixed(0)} KB |`;
});
const sec = `<!-- BEGIN Board - Update All -->
## Board - Update All (section written ${now} Vilnius, 8 Dec, by the "Board - Update All" senior)

**Artifact:** Gödel board, slug \`19f537fd-baf6-47e5-a9e5-1a64af31b90c\` (https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b). **Base version read:** \`${BASE}\` (the user's editor save at about 23:36 Vilnius: Record group moved to the archive column, TimelineMockA deleted). **Publish only after the daily cap resets, 02:00 Vilnius** (HTTP 429 \`frame_daily_push_cap_reached\` before then).
**Check table:** \`board/UPDATE-ALL-CHECK.md\` (one row per frame, 70 frames). **Facts applied:** \`board/update-all/FACTS.md\`.
This batch **includes and replaces** the blocked publishes of "Board - Sticky Play Controls" (\`board/sticky/out/\`: Record and Findings were rebuilt, AgentTimelineV2 and RecordRace are byte-identical to that fix), "Board - Design pass" (\`board/ds/out2/\`: Strategy, Timeline, PostDraft, PostDraft2, PostDraft5 used as the base) and the open \`LAYOUT-REQUESTS.md\` entries (Goal and Goal-notes h 1240, three GoalSrc frames, Rules h + title, PostDraft5 placed, drafts 1–2 archived, Paper-notes h). Do not also send those older folders.

### Steps (one publish)
0. **Video assets first** (fixes "video doesn't play" on Post draft 5, reported by the user ~23:55): \`upload_asset\` slug above, these 6 files (name ← absolute path), all in \`${A}\`: \`PostDraft5.mp4\` (= post/post-draft-5-video.mp4, 3.3 MB, 1:16), \`PostDraft5-poster.jpg\`, \`Video-chalk.mp4\` (6.8 MB), \`Video-chalk-poster.jpg\`, \`Video-spacetime.mp4\` (6.7 MB), \`Video-spacetime-poster.jpg\`. Write the returned urls VERBATIM to \`board/update-all/assets/blobs.json\` as {"PostDraft5.mp4":"/_blob/…", …}, run \`node board/update-all/set-blobs.js board/update-all/assets/blobs.json\` (must print no FAIL), then \`node board/ds/jscheck.js board/update-all/out/PostDraft5.dc.html board/update-all/out/Videos.dc.html\` and \`node board/update-all/ready.js\` (refreshes the sha column). Why it did not play (most likely cause, to confirm live): the frame used \`&lt;video src="./PostDraft5.mp4"&gt;\`, a plain project file, while the Design type serves media to a frame as an uploaded asset url (\`/_blob/&lt;id&gt;\`, type SKILL.md step 3: never a filename); and the editor had auto-placed the frame without \`is_interactive\`, so its controls took no clicks on the canvas (the new canvas.json sets it).
1. \`get_artifact\`; if the version is not \`${BASE}\`, \`list_files\` and compare the sha256 of every file below with the "base sha" column. For any file whose live sha differs (someone saved it after ${BASE}), re-read it, re-apply that frame's script from \`board/update-all/\` (fix-*.js, build-*.js, archive-more.js, J-RESEARCH-A/B.md list the edits) to the new live copy, and re-run \`node board/update-all/check.js\`.
2. Always re-read the live \`project/canvas.json\` (the user moves frames by hand) and rebuild: \`node board/update-all/build-canvas.js <live canvas.json> board/update-all/out/canvas.json\`; it must print \`overlaps: none | order = boards: true | over 8000: none\`. Read the "move"/"place" lines: only frames below a grown frame may move.
3. \`publish_files\` slug above, \`base_version\` = the version just read, \`mode: "patch"\`, the ${files.length} files below plus \`project/canvas.json\` ← \`${ABS('canvas.json')}\`, long path form (\`C:\\Users\\fresh prince\\…\`, not FRESHP~1). Total ≈ ${(total / 1048576).toFixed(1)} MB, well under the 64 MB / 256-file limits.
4. Live checks afterwards: \`read_file paths\` every sent file into \`board/update-all/live-after/\` (32 per call), then \`node board/update-all/check.js board/update-all/live-after\` (every sent file must read "live = local (sha256)"); \`node board/gen3/verify-findings.js\`-style check with \`node board/update-all/verify-findings-lima.js live-after/Findings.dc.html\` → ALL PASS; \`node board/goal/verify-goal.js <folder with live project/ files>\` → only PASS; open the board in Claude in Chrome: page 1 (GOAL, Map, Timeline, Lean, Strategy, Findings), page 2 (all research frames), page 5 (in Play, with the PC muted: PostDraft5 and both Videos have a /_blob source, duration 75.9 / 351.2 / 428.5 s (read with javascript_tool, no sound), play starts; drafts 1–2 show the red ARCHIVE outline), page 6 (Paper-notes note); in Play, scroll the Record and Findings and check their buttons stay visible and work; re-run until nothing fails, or name each FAIL with its reason in \`board/UPDATE-ALL-CHECK.md\`.

### Files (local → served path)
| Local file | Served as | Base sha (live ${BASE}) | New sha | Size |
|---|---|---|---|---|
${rows.join('\n')}
| \`board/update-all/out/canvas.json\` | \`project/canvas.json\` | rebuild at publish time (step 2) | – | – |

### Known FAILs that this batch does not fix (named in the check table)
- \`RecordTopics\`: the PCA still covers the Record's rows up to 18:46; its stamp now says so. Needs a recompute of \`board/record-topics.json\`.
- \`Paper\` parts: the paper text (paper/main.tex) still says the Lean check is in progress and 0.37807; Paper-notes states the newer facts. Owner: QUEUE #3 "Docs - Tonight's Results Honest".
- \`PostDraft5\` and \`Videos\`: "waits for publish" until step 0 uploads the videos as assets; then check each video live (a /_blob source and the right duration).
<!-- END Board - Update All -->
`;
const P = path.join(D, '..', 'READY-TO-PUBLISH.md');
let cur = fs.existsSync(P) ? fs.readFileSync(P, 'utf8') : '# READY TO PUBLISH (after the 02:00 Vilnius reset)\n\nEach senior appends its own section; nobody overwrites another section.\n\n';
cur = /<!-- BEGIN Board - Update All -->[\s\S]*<!-- END Board - Update All -->\n?/.test(cur) ? cur.replace(/<!-- BEGIN Board - Update All -->[\s\S]*<!-- END Board - Update All -->\n?/, sec) : cur + (cur.endsWith('\n') ? '' : '\n') + sec;
fs.writeFileSync(P, cur);
console.log(files.length, 'files', (total / 1048576).toFixed(1), 'MB');
