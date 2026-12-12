try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Patch the live Lean.dc.html in place of a rewrite: its premise (the Lean work) is still current.
const fs = require('fs');
const { C, L, f, a } = require('./lib');
const NOW = process.argv[2] || '18:40';
let s = fs.readFileSync('live/Lean.dc.html', 'utf8');
const rep = (from, to) => { const n = s.split(from).length - 1; if (n !== 1) throw new Error('match ' + n + ': ' + from.slice(0, 80)); s = s.replace(from, to); };
// 1. stamp
s = s.replace(/<!--stamp-->.*?<!--\/stamp-->/s, `<!--stamp--><div style="font-size: 12px; line-height: 17px; color: ${C.muted}; border-bottom: 1px solid ${C.rule}; padding-bottom: 8px"><b style="color: ${C.ink}">Updated ${NOW} Vilnius time, 8 Dec 2026</b> · from ${f('lean/RUNLOG.md')} (17:56, unchanged since), ${f('lean/README.md')}, ${f('lean/STATEMENTS.md')}, ${f('lean/comparator.json')}, ${f('tooling/ADOPTION.md')}, ${f('lean/GodelMonodromy/*.lean')} (unchanged since 16:59), ${f('explore/DIMITROV-CONSTANT-CHECK.md')} §4, ${f('board/STATUS.md')}. Project files are local, so they are named, not linked.</div><!--/stamp-->`);
// 2. headline paragraph + callout on the live lead
rep('Headline: the liar inside the Mandelbrot family, checked in Lean. Statements are shown as written; proofs omitted.</p>',
  `Headline: the liar inside the Mandelbrot family, checked in Lean. It is the project's best finished result, but known in other words (${a(L.grim, 'Grim 1993')}). Statements are shown as written; proofs omitted. No Lean file changed since 16:59.</p>` +
  `<div style="display: grid; grid-template-columns: 20px minmax(0, 1fr); column-gap: 10px; padding: 12px 16px; border: 2px solid ${C.blue}; border-radius: 6px; background: ${C.paleBlue}; margin-top: 6px"><span style="display: block; width: 12px; height: 12px; margin-top: 5px; border-radius: 50%; background: ${C.blue}"></span><span style="font-size: 14px; line-height: 21px"><b>Lean and the live lead (Dimitrov's constant): not used yet, on purpose.</b> Dimitrov's theorem is already ${a(L.mlgraham, 'proved in Lean by others')} (${a(L.leanEval, 'solved on lean-eval')}). That proof never defines capacity; it uses an explicit construction for one spike length. A Lean version of the improvement would need a new two-length construction, and only after Conjecture A is proved on paper.</span></div>`);
// 3. merge the no-sandbox row into the comparator row
rep('lake comparator: PASS 13/13 · a negative control is rejected', 'lake comparator: PASS 13/13 · a negative control is rejected · no-sandbox only: this PC has no WSL');
s = s.replace(/<div style="display: grid; grid-template-columns: 22px minmax\(0, 1fr\); column-gap: 10px; align-items: center; min-height: 30px"><span style="[^"]*"><\/span><span style="font-size: 15px; line-height: 21px">…but only in no-sandbox mode: this PC has no WSL, so no sandboxed run yet<\/span><\/div>/, '');
if (s.includes('…but only in no-sandbox mode')) throw new Error('row not removed');
rep('lean/RUNLOG.md (17:56): lake check PASS in 49 min, only the 3 standard axioms (no-sandbox); the --paranoid run is not recorded yet',
  'lake check: PASS in 49 min, only the 3 standard axioms (no-sandbox) · the --paranoid run has no result in RUNLOG yet');
fs.writeFileSync('out/Lean.dc.html', s);
console.log('ok', s.length);
// 4. tighten to keep the frame at 1928 px
let t = fs.readFileSync('out/Lean.dc.html', 'utf8');
t = t.split('column-gap: 12px; align-items: center; min-height: 36px;').join('column-gap: 12px; align-items: center; min-height: 31px;');
t = t.split('column-gap: 10px; align-items: center; min-height: 30px').join('column-gap: 10px; align-items: center; min-height: 27px');
t = t.replace('display: flex; flex-direction: column; gap: 28px">', 'display: flex; flex-direction: column; gap: 22px">');
fs.writeFileSync('out/Lean.dc.html', t);
console.log('tightened');
