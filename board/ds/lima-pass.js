// LiMA Marketing Data look + Marks & Channels logic for board frames. Map: board/DESIGN-SYSTEM-MAP.md
// Usage: node board/ds/lima-pass.js <file.dc.html> ...   or   require('./lima-pass').apply(html, name)
// Idempotent: a frame already marked data-ds="lima-mc-1" is returned unchanged.
// Changes only colours (6-digit hex and #fff), font families and the Google Fonts link. No text, no size.
'use strict';
const fs = require('fs'), path = require('path');
const MARK = 'lima-mc-1';

const LIGHT = {
  fbfaf7: 'ffffff', f4f2ec: 'fafafa', f1efea: 'fafafa', f3f2ee: 'fafafa', e3e0d8: 'e6e6e8', dedcd5: 'e6e6e8',
  '1b1c20': '0b0b0c', '575a63': '4b4b4f', '8c8a84': '8a8a90', '8a877f': '8a8a90', '8a8c93': '8a8a90', '6b6e76': '8a8a90',
  a2a4ac: '8a8a90', ebe9e3: 'e6e6e8', d8d6cf: 'cfcfd3', c4c2bb: 'd9d9dc', efede8: 'eeeeef',
  // ours / live: blue and its ramp
  '0072b2': '2563eb', '56b4e9': '60a5fa', e3eef8: 'dbeafe', a9cde6: '93c5fd', '6aa8d3': '60a5fa', '2f78b5': '2563eb', '0b4a86': '1e3a8a',
  e8f1f8: 'eff6ff', e6f0f9: 'eff6ff', f4f8fb: 'f8fafc', c4d9ec: 'bfdbfe', '8fc3e3': '93c5fd', '0b5394': '1d4ed8', '073763': '1e3a8a', '0b2f55': '172554', '0b6aa6': '1d4ed8',
  // not ours / outside / Fable: orange
  e69f00: 'ea580c', fdf1dc: 'fff7ed', fdf8ee: 'fff7ed', f0d9ad: 'fed7aa', c97a00: 'c2410c', '8a4b00': '9a3412', '8a5a00': '9a3412', '5c3a10': '7c2d12',
  // needs you / blocker: red
  d55e00: 'b91c1c', c45a0c: 'b91c1c', b3261e: '991b1b', a1410d: '991b1b', '8a2a0a': '7f1d1d', fbe6db: 'fee2e2',
  // further categories
  '009e73': '15803d', '6a51a3': '6d28d9', cc79a7: 'db2777', '1d7a46': '15803d', d9dade: 'd9d9dc', e3e4e8: 'e6e6e8',
  // dark-theme leftovers that appear on light frames
  '4a4c54': '8a8a90', '34363d': 'cfcfd3', '3a3c42': '4b4b4f', '3d3f45': '4b4b4f', '141519': '0b0b0c', ecebe6: 'f2f2f2',
};
const DARK = Object.assign({}, LIGHT, {
  '141519': '0f0f10', '1c1d22': '131315', ecebe6: 'f2f2f2', a2a4ac: 'b5b5ba', '34363d': '26262a', '24262c': '232326',
  '4a4c54': '3a3a40', '3a3c42': '3a3a40', '3d3f45': '3a3a40', '8acdf2': '60a5fa', '4aa8e0': '60a5fa',
  f0b23a: 'fb923c', f07a2a: 'f87171', '2fc297': '4ade80', dc9cc0: 'f472b6', '575a63': 'b5b5ba', '1b1c20': 'f2f2f2',
});

const SHADOW2 = '0 1px 2px rgba(0,0,0,.06), 0 4px 10px rgba(0,0,0,.06), 0 12px 28px rgba(0,0,0,.08)';
const FONT_LINK_RE = /https:\/\/fonts\.googleapis\.com\/css2\?family=Inter[^"']*/g;
const FONT_LINK = 'https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap';

function fixStack(s) {
  // swap the family names only; never touch the quote characters around them, which may be
  // JS string delimiters or escaped quotes inside generated scripts (bug fixed 22:00 Vilnius)
  return s.replace(/IBM Plex Mono/g, 'Geist Mono').replace(/\bInter\b/g, 'Geist');
}

function apply(html, name) {
  if (html.includes(`data-ds="${MARK}"`) || html.includes(`<!--ds:${MARK}-->`)) return html;
  const dark = /data-notes-style="dark-1"/.test(html);
  const map = dark ? DARK : LIGHT;
  let out = html.replace(/#([0-9a-fA-F]{6})\b/g, (m, h) => {
    const k = h.toLowerCase();
    return map[k] ? '#' + map[k] : m;
  });
  // #fff on light frames is already LiMA bg; nothing to do.
  out = out.replace(FONT_LINK_RE, FONT_LINK);
  out = out.replace(/family=Inter:wght@[^&"']*/g, "family=Geist:wght@400;500;600;700").replace(/family=IBM\+Plex\+Mono:wght@[^&"']*/g, "family=Geist+Mono:wght@400;500;600");
  // floating panels: LiMA shadow-2 (light) only; no other drop shadows
  out = out.replace(/box-shadow:\s*0 [1-9][^;"]*rgba\([^;"]*/g, "box-shadow: " + SHADOW2);
  out = out.replace(/font-family\s*:\s*[^;"}{]*/g, fixStack);           // CSS (inline and <style>)
  out = out.replace(/font-family="[^"]*"/g, fixStack);                   // SVG attributes
  out = out.replace(/fontFamily\s*[:=]\s*(['"`])[^'"`]*\1/g, fixStack);   // JS strings
  out = out.replace(/(font\s*:[^;"]*?)\b(Inter|IBM Plex Mono)\b/g, (m) => fixStack(m)); // font shorthand
  // mark the root (first data-root or data-notes-style element)
  let marked = false;
  out = out.replace(/<div (data-root|data-notes-style="dark-1")/, (m) => { marked = true; return m.replace('<div ', `<div data-ds="${MARK}" `); });
  if (!marked) out = out.replace(/<x-dc>\s*/, (m) => m + `<!--ds:${MARK}-->`);
  return out;
}

function visibleText(html) {
  return html.replace(/<script[\s\S]*?<\/script>/g, ' ').replace(/<style[\s\S]*?<\/style>/g, ' ').replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').trim();
}

module.exports = { apply, visibleText, MARK, LIGHT, DARK };

if (require.main === module) {
  for (const f of process.argv.slice(2)) {
    const before = fs.readFileSync(f, 'utf8');
    const after = apply(before, path.basename(f));
    if (after !== before) fs.writeFileSync(f, after);
    const same = visibleText(before) === visibleText(after);
    console.log((after === before ? 'unchanged ' : 'restyled  ') + path.basename(f) + (same ? '' : '  (visible text differs: check)'));
  }
}
