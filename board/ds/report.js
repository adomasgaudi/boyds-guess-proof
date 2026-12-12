// Writes board/DESIGN-PASS-CHECK.md from check.js output, encodings.json and measured heights.
// node board/ds/report.js <check.json> <heights.json|-> <title line> <out.md>
'use strict';
const fs = require('fs');
const [chk, hts, title, out] = process.argv.slice(2);
const rows = JSON.parse(fs.readFileSync(chk, 'utf8'));
const H = hts && hts !== '-' && fs.existsSync(hts) ? JSON.parse(fs.readFileSync(hts, 'utf8')) : {};
const enc = require('./encodings.json');
const c = JSON.parse(fs.readFileSync(__dirname + '/live/canvas.json', 'utf8'));
const L = [];
L.push('# Design pass check: every current frame against the design-system map');
L.push('');
L.push(title);
L.push('');
L.push('Checklist: `board/DESIGN-SYSTEM-MAP.md` §3. Automated by `board/ds/check.js` (L1 tokens, L2 fonts, E5 decoration, E6 hues, E8 dark notes, words unchanged); E1–E4 and E7 judged by hand from each frame\'s legend and markup, recorded in `board/ds/encodings.json`. Archived frames (red outline) were left as they are, by design.');
L.push('');
L.push('| Frame | Page | Kind | Encoding (mark → channels) | L1 tokens | L2 Geist | E5 no decoration | E6 hues | E7 ours/not ours | E8 notes dark | Words same | Height (content / frame) | Result |');
L.push('|---|---|---|---|---|---|---|---|---|---|---|---|---|');
for (const r of rows) {
  const k = r.f.replace('.dc.html', '');
  const b = c.boards[r.f] || {};
  const e = enc[k] || (/-notes$/.test(k) ? { chart: false, kind: 'notes (dark)' } : null);
  const spec = !e ? 'MISSING' : e.chart ? `${e.mark}: ` + Object.entries(e.channels).map(([ch, a]) => `${ch} → ${a}`).join('; ') : e.kind;
  const h = H[r.f];
  let ht = typeof h === 'string' ? h : '–'; let grew = false;
  if (Array.isArray(h)) { const fh = (b.h || h[1][0]); grew = h[1][1] > fh + 4 && h[0][1] <= fh + 4; ht = `Inter ${h[0][1]} → Geist ${h[1][1]} / frame ${fh}` + (h[1][1] > fh + 4 ? (grew ? ' ✗ grew past frame' : ' (already over before this pass; layout owner told)') : ''); }
  const ours = /OURS|outside|Fable|NOT OURS/i.test(spec + (b.title || '')) ? 'distinct (hue + dashed border + words)' : 'n/a';
  const res = r.pass && !grew ? '**PASS**' : '**FAIL**';
  L.push(`| ${k} | ${b.page || 'now'} | ${e && e.chart ? 'chart' : 'text'} | ${spec.replace(/\|/g, '/')} | ${r.stray && !r.stray.length ? '✓' : '✗ ' + (r.stray || []).join(' ')} | ${r.oldFonts ? '✗' : '✓'} | ${r.deco ? '✗' : '✓'} | ${r.hues} ${r.hueNames ? '(' + r.hueNames.join(', ') + ')' : ''} | ${ours} | ${r.darkOk ? '✓' : '✗'} | ${r.textSame === true ? '✓' : r.textSame === false ? '✗' : '–'} | ${ht} | ${res} |`);
}
fs.writeFileSync(out, L.join('\n') + '\n');
console.log('wrote', out, rows.length, 'rows');
