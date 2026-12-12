try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const fs = require('fs');
const { C, L, f, a } = require('./lib');
const NOW = process.argv[2] || '18:40';
let s = fs.readFileSync('live/ValueSpaces.dc.html', 'utf8');
const rep = (from, to) => { const n = s.split(from).length - 1; if (n !== 1) throw new Error('match ' + n + ': ' + from.slice(0, 80)); s = s.replace(from, to); };
s = s.replace(/<!--stamp-->.*?<!--\/stamp-->/s, `<!--stamp--><div style="font-size: 12px; line-height: 17px; color: ${C.muted}; border-bottom: 1px solid ${C.rule}; padding-bottom: 8px"><b style="color: ${C.ink}">Updated ${NOW} Vilnius time, 8 Dec 2026</b> (content unchanged since 16:38) · from ${f('math/CORE.md')} §5.1, ${f('review/REVIEW-1-lit-core.md')} F2, ${f('math/O4.md')} verdict. Project files are local, so they are named, not linked.</div><!--/stamp-->`);
rep('<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63">Truth-value spaces side by side · CORE §5.1 · Review F2: the static results need only ℤ/4</p>',
  `<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63"><b style="color: ${C.ink}">Settled reference</b> from the first phase: the Gödel question closed at 16:23, so this is no longer an active question. Static results need only ℤ/4 (Review F2). Explained in ▶ ${a(L.resultsDeck, 'Truth on a Circle: the results')}.</p>`);
fs.writeFileSync('out/ValueSpaces.dc.html', s);
console.log('ok');
