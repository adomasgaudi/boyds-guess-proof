// ARCHIVE banner + red 8 px outline (same look as board/archive/label.js) on frames superseded tonight.
// node archive-more.js  -> out/<name>.dc.html ; root height set to the given new height
const L = require('./lib');
const F = {
  'PostDraft': ['image-based post draft 1, replaced by post draft 5 (video) on this page (kept for reference)', null],
  'PostDraft-notes': ['notes for the archived post draft 1', 1490],
  'PostDraft2': ['image-based post draft 2, replaced by post draft 5 (video) on this page; its 0.2228 headline is also overtaken by the November preprints (kept for reference)', null],
  'PostDraft2-notes': ['notes for the archived post draft 2', null],
  'GoalSrc-PRIOR-ART-3': ['copy of explore/PRIOR-ART-3.md made 19:24; no longer linked from the GOAL frame (kept for reference)', null],
  'GoalSrc-POST-DRAFT-3': ['copy of post/POST-DRAFT-3.md made 19:24; post draft 3 is superseded by draft 5 (kept for reference)', null],
};
const ADD = 48, out = {};
for (const [n, [txt, newH]] of Object.entries(F)) {
  const o2 = require('path').join(__dirname, '..', 'ds', 'out2', n + '.dc.html');
  let s = require('fs').existsSync(o2) ? require('fs').readFileSync(o2, 'utf8') : L.load(n + '.dc.html');
  if (s.includes('8px solid #cc0000')) throw new Error(n + ' already archived');
  const i = s.indexOf('</helmet>'); const j = s.indexOf('<div', i); const k = s.indexOf('>', j);
  let tag = s.slice(j, k + 1);
  const dark = /#0f0f10|#141519/.test(tag);
  const pv = s.match(/"\$preview":\{"width":(\d+),"height":(\d+)\}/);
  const h0 = +pv[2], h1 = newH || h0 + ADD;
  tag = tag.replace(/(min-height|height): ?\d+px/, (m, p) => `${p}: ${h1}px`).replace(/style="/, 'style="outline: 8px solid #cc0000; outline-offset: -8px; ');
  const ban = `<div style="font-size: 15px; line-height: 20px; font-weight: 600; color: ${dark ? '#ff8a80' : '#cc0000'}; background: ${dark ? '#141519' : '#ffffff'}; border: 2px solid #cc0000; padding: 8px 12px">ARCHIVE · ${txt}</div>`;
  s = s.slice(0, j) + tag + ban + s.slice(k + 1);
  s = s.replace(pv[0], `"$preview":{"width":${pv[1]},"height":${h1}}`);
  L.save(n + '.dc.html', s); out[n] = [h0, h1];
}
console.log(JSON.stringify(out));
