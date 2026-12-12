// Findings-notes and Record-notes: counts and sources after the 23:4x rebuilds.
const L = require('./lib'); const t = process.argv[2] || L.now();
let n = 'Findings-notes.dc.html', h = L.load(n);
h = L.rep(h, [
  ['Where we stand (updated 20:02 Vilnius, after the findings audit', `Where we stand (updated ${t} Vilnius; first written 20:02 after the findings audit`],
  ['8 rows are new discoveries of ours', '11 rows are new discoveries of ours (since 20:02 added: F342 Theorem J checked in Lean, F334 and F341 Corollary RZ); He’s inequality in Lean (F337, F338) is his theorem, so only our check is ours, novelty not searched'],
  ['20:02 Vilnius build: 335 rows', `${t} Vilnius build: 362 rows, F001–F357 (F333 now parsed; rows read by hand: board/update-all/FINDINGS-REVIEW.md)`],
], n);
L.save(n, h);
n = 'Record-notes.dc.html'; h = L.load(n);
h = L.rep(h, [
  ['102 rows', '124 rows'],
  ['15:30–19:00', '15:30–24:00'],
  ['board/STATUS.md, written by the orchestrator', `board/update-all/STATUS-NOW.md (${t}: the app’s session list, because board/STATUS.md still says 18:53 at its top); your requests after 18:35 added from the task files; agents started after 18:20 are listed without start times`],
], n);
L.save(n, h);
for (const [f, a, b] of [['Findings-notes.dc.html', 1250, 1430], ['Record-notes.dc.html', 640, 744]]) {
  let x = require('fs').readFileSync(require('path').join(L.OUT, f), 'utf8'); x = L.setHeight(x, a, b, f); L.save(f, x);
}
