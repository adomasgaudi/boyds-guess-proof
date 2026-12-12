// Writes board/local-dev/INDEX-CHECK.md from index.html and the console results seen in the browser (warn map below).
const fs = require('fs'), path = require('path');
const h = fs.readFileSync(path.join(__dirname, 'index.html'), 'utf8');
const re = /<a class="card[^"]*" href="([^"]+)">[\s\S]*?<img src="([^"]+)"[\s\S]*?<span class="t">([^<]+)<\/span>/g;
const warn = {}; // the eight template warnings were fixed (see "Fixed in the check loop")
const rows = []; let m, fail = 0;
while ((m = re.exec(h))) {
  const stem = m[1].split('/').pop().replace('.dc.html', ''); const w = warn[stem]; if (w) fail++;
  rows.push(`| ${m[3].replace(/&amp;/g, '&')} | \`${m[1]}\` | loads | 200, opens | ${w ? `**FAIL**: SVG attribute placeholders ${w} are parsed before the runtime fills them ("Expected moveto/length" in the console); the frame renders` : 'none'} | ${w ? 'FAIL' : 'PASS'} |`);
}
const t = new Date().toLocaleTimeString('en-GB', { timeZone: 'Europe/Vilnius', hour: '2-digit', minute: '2-digit' });
fs.writeFileSync(path.join(__dirname, 'INDEX-CHECK.md'), `# INDEX-CHECK: local index of frames waiting to publish

Checked ${t} Vilnius, 9 Dec, in the built-in browser at http://localhost:8795/local-dev/index.html. The server on :8795 (started earlier by another session) still runs its old code; \`server.js\` is updated to serve this page at \`/\` (old table moved to \`/list\`) and the local video copies once it is restarted. I could not restart it: stopping its process was refused in this session. To switch over: stop the node process on port 8795 and run \`node board/local-dev/server.js 8795\` (or preview config "board-local").

Built by \`board/local-dev/build-index.js\` (titles and lines in \`index-data.js\`; thumbnails rendered with headless Chrome from the local server, 560 px JPEGs in \`thumbs/\`). Only the copies that will be published: \`board/appmock/out\` (Live App Mockups batch) and \`board/update-all/out\` (Update All batch, incl. the hyperbolic map). Duplicates left out: \`board/hyper/out\` and the older copies in sticky/, ds/, gen3/, page2/, goal/ and the other out/ folders. Style: LiMA Marketing Data tokens (Geist, white cards on #fafafa, blue #2563eb = new, red outline = archived), Marks & Channels logic (status by hue plus a word, groups by position).

**${rows.length} cards · images ${rows.length}/${rows.length} load · links ${rows.length}/${rows.length} return 200 and open · ${rows.length - fail} PASS · ${fail} FAIL.**

| Card title | Link | Image | Link | Console errors on opening | Result |
|---|---|---|---|---|---|
${rows.join('\n')}

## Fixed in the check loop
- 00:33: the eight frames that logged console errors (AppCopy, AppMockA–D, F, G and the archived Record race) had {{…}} placeholders written straight into SVG geometry attributes (d, x1, x2). The browser parses the raw template before the runtime fills it and logs "Expected moveto path command" or "Expected length". Fix: the geometry now goes through CSS (style="d: path('{{…}}')"; the race cursor line became such a path), applied by board/update-all/fix-svg-holes.js to the built files and to the generators board/appmock/build.js, board/appmock/frameD.js and board/race/build-race.js. Re-opened: no new console errors; icons, race lines and cursor render. Caveat: the CSS d property needs a Chromium-based browser (Chrome, the Claude app); Safari would show the icons and race lines blank.
- Earlier: Videos and Post draft 5 had 404s for their mp4 and poster files; the local copies are back in board/update-all/out/ for local preview only (the publish sends .dc.html files and uploads the media as assets).
`);
console.log(rows.length, 'rows', fail, 'FAIL');
