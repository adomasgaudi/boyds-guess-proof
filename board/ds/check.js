// Design-pass checklist (board/DESIGN-SYSTEM-MAP.md §3), automated parts.
// node board/ds/check.js <dir with restyled or live files> <dir with pre-pass live copies> [out.json]
'use strict';
const fs = require('fs'), path = require('path');
const { visibleText, MARK } = require('./lima-pass');
const [dir, refDir, outJson] = process.argv.slice(2);
const frames = require('./frames.json');
const enc = require('./encodings.json');
const ALLOWED = new Set(['ffffff', 'fafafa', 'f3f3f4', '0b0b0c', '4b4b4f', '8a8a90', 'e6e6e8', 'cfcfd3', 'd9d9dc', 'eeeeef',
  '0f0f10', '131315', '1c1c1f', 'f2f2f2', 'b5b5ba', '7f7f86', '26262a', '3a3a40', '232326',
  '2563eb', '60a5fa', 'dbeafe', '93c5fd', '1e3a8a', 'eff6ff', 'f8fafc', 'bfdbfe', '1d4ed8', '172554',
  'ea580c', 'fff7ed', 'fed7aa', 'c2410c', '9a3412', '7c2d12', 'fb923c',
  'b91c1c', '991b1b', '7f1d1d', 'fee2e2', 'f87171', '15803d', '4ade80', '6d28d9', 'db2777', 'f472b6', 'cc0000']);
const HUES = { blue: ['2563eb', '60a5fa', '1d4ed8'], orange: ['ea580c', 'c2410c', 'fb923c'], red: ['b91c1c', 'f87171', '991b1b'], green: ['15803d', '4ade80'], violet: ['6d28d9'], pink: ['db2777', 'f472b6'] };
const rows = [];
for (const f of frames) {
  const p = path.join(dir, f);
  if (!fs.existsSync(p)) { rows.push({ f, missing: true }); continue; }
  const h = fs.readFileSync(p, 'utf8');
  const hex = [...new Set((h.match(/#[0-9a-fA-F]{6}\b/g) || []).map(x => x.slice(1).toLowerCase()))];
  const stray = hex.filter(x => !ALLOWED.has(x));
  const oldFonts = /font-family[^;"]*(Inter\b|IBM Plex)|family=Inter/.test(h);
  const marked = h.includes(`data-ds="${MARK}"`) || h.includes(`<!--ds:${MARK}-->`);
  const stamp = /Updated\s+\d{1,2}:\d{2}/.test(visibleText(h).slice(0, 600)) || /notes|Notes|SOURCE|DECK|PRESENTATIONS|Research paper/i.test(f + visibleText(h).slice(0, 300));
  const hues = Object.keys(HUES).filter(k => HUES[k].some(x => hex.includes(x)));
  const deco = (h.split('box-shadow: 0 1px 2px rgba(0,0,0,.06), 0 4px 10px rgba(0,0,0,.06), 0 12px 28px rgba(0,0,0,.08)').join('').match(/box-shadow:\s*0 [1-9][^;"]*rgba|radial-gradient/g) || []).length;
  const notes = /-notes\.dc\.html$/.test(f);
  const darkOk = notes ? /data-notes-style="dark-1"/.test(h) && /#0f0f10/.test(h) : !/background:\s*#0f0f10/.test(h.slice(0, 3000));
  let textSame = null;
  if (refDir && fs.existsSync(path.join(refDir, f))) textSame = visibleText(fs.readFileSync(path.join(refDir, f), 'utf8')) === visibleText(h);
  const e = enc[f.replace('.dc.html', '')] || (notes ? { chart: false, kind: 'notes' } : null);
  const r = { f, marked, stray, oldFonts, stamp, hues: hues.length, hueNames: hues, deco, darkOk, textSame, enc: e ? (e.chart ? 'spec' : 'no chart') : 'MISSING' };
  r.pass = marked && !stray.length && !oldFonts && hues.length <= 6 && !deco && darkOk && textSame !== false && !!e;
  rows.push(r);
}
for (const r of rows) console.log((r.pass ? 'PASS ' : 'FAIL ') + r.f + (r.pass ? '' : '  ' + JSON.stringify(r)));
console.log(rows.filter(r => r.pass).length + '/' + rows.length + ' pass');
if (outJson) fs.writeFileSync(outJson, JSON.stringify(rows, null, 1));
