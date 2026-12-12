try { require(require('path').join(__dirname, '../board/ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// post/build-board-frame-2.js — builds the board frame "PostDraft2.dc.html" for POST-DRAFT-2.
// The post text is read from post/POST-DRAFT-2.md (section "## The post"), so the page and the file stay in step.
// The figure is inlined as vector SVG from post/dimitrov-figure.inner.svgfrag (no image files to load).
// Run after dimitrov-figure.js:  node post/build-board-frame-2.js "<last-updated text>" <frame height>
// Writes post/PostDraft2.dc.html and post/PostDraft2.preview.html (for measuring the height locally).
const fs = require('fs'), path = require('path');
const D = __dirname;
const UPDATED = process.argv[2] || '2026-12-08';
const HEIGHT = process.argv[3] || '4800';
const md = fs.readFileSync(path.join(D, 'POST-DRAFT-2.md'), 'utf8');
const facts = JSON.parse(fs.readFileSync(path.join(D, 'dimitrov-figure.facts.json'), 'utf8'));
const inner = fs.readFileSync(path.join(D, 'dimitrov-figure.inner.svgfrag'), 'utf8');
const proofFile = path.join(D, '..', 'explore', 'TWO-LENGTH-PROOF.md');
const proofStatus = fs.existsSync(proofFile) ? 'see explore/TWO-LENGTH-PROOF.md' : 'running; no result yet';

const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;').replace(/\{/g, '&#123;').replace(/\}/g, '&#125;');
const sec = md.split('## The post')[1].split('\n---')[0].trim();
const paras = sec.split(/\n\s*\n/).map(p => esc(p.trim()).replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>').replace(/\*(.+?)\*/g, '<em>$1</em>').replace(/\n/g, '<br>'));
const INK = '#1b1c20', MUT = '#575a63', RULE = '#d8d6cf', V = '#c45a0c', VB = '#d55e00', BLUE = '#0072b2';
const P = (html, i) => i === 0
  ? `<p style="margin: 0; font-size: 18px; line-height: 26px; color: ${INK}">${html}</p>`
  : `<p style="margin: 0; font-size: 16px; line-height: 24px; color: ${INK}">${html}</p>`;
const post = paras.map(P).join('\n');
const fig = (label) => `<svg role="img" aria-label="${label}" viewBox="0 0 ${facts.width} ${facts.height}" style="display: block; width: 100%; height: auto" font-family="Inter, Helvetica Neue, Arial, sans-serif">${inner}</svg>`;

const H = n => `<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${MUT}">${n}</span>`;
const sq = (fill, border) => `width: 14px; height: 14px; box-sizing: border-box; flex: none; ${fill ? `background: ${fill};` : ''} ${border ? `border: 2px solid ${border};` : ''}`;
const row = (mark, title, body) => `<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr); column-gap: 10px; align-items: start"><span style="${mark}; margin-top: 4px"></span><div style="display: flex; flex-direction: column; gap: 2px"><span style="font-size: 15px; line-height: 21px; font-weight: 600">${title}</span><span style="font-size: 14px; line-height: 20px; color: ${MUT}">${body}</span></div></div>`;
const cell = (k, v, s, first) => `<div style="padding: 12px 16px; ${first ? '' : `border-left: 1px solid ${RULE};`} display: flex; flex-direction: column; gap: 2px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${MUT}">${k}</span>${v}<span style="font-size: 13px; line-height: 18px; color: ${MUT}">${s}</span></div>`;
const big = (t, c = INK) => `<span style="font-size: 16px; line-height: 22px; font-weight: 600; color: ${c}">${t}</span>`;

const side = `
<div style="display: flex; flex-direction: column; gap: 12px">
${H('WHY THIS LEAD REPLACES DRAFT 1')}
<span style="font-size: 15px; line-height: 22px">Draft 1 (the Mandelbrot liar) is known mathematics in new words. This is a precise conjecture that, if true, improves a recent Annals theorem, and nobody we could read states it.</span>
<span style="font-size: 14px; line-height: 20px; color: ${MUT}">It is also more fragile: unproved, and the two likeliest sources were not read. Written for mathematicians, not a general audience.</span>
</div>
<div style="display: flex; flex-direction: column; gap: 12px">
${H('HOW SURE EACH PART IS')}
${row(sq(INK), 'Proved', 'Where (log 2)/4 comes from; equality for the alternating star; Conjecture A ⇒ c = 0.2228 with no other gap (checked against the paper). DIMITROV-CONSTANT-CHECK.md (1), (3)')}
${row(sq(BLUE), 'Computed', 'Exact search finished for n = 1–3, all orders: worst ratio 1 + 6.7·10⁻¹³ (n = 4–6 still running). This figure: 36 more maximisations for n = 2, 3, worst ratio 1.000000.')}
${row(sq(null, INK), 'Proved by one agent, not yet checked', 'n = 1; any regular 2n-gon of directions; profile-path families; the obstruction (Thm 5): Dubinin’s method cannot reach configurations near the extremal star. explore/TWO-LENGTH-PROOF.md')}
${row(sq(null, VB), 'Conjecture, unproved', 'Conjecture A in general, equivalently the circle inequality (S_n), and so any improvement of the constant. Proof attempt’s verdict: stuck.')}
${row(sq('#c4c2bb'), 'Not checked', 'Whether Dubinin 2014 §4.4 or the 2018 chapter already contains it (login-walled; his 1984 paper, 1994 survey and the 1999 paper were read). Nothing is in Lean.')}
</div>
<div style="padding: 16px 18px; border: 2px solid ${VB}; border-radius: 6px; display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${V}">WEAKEST CLAIM</span>
<span style="font-size: 15px; line-height: 22px">“Nobody we could read states it.”</span>
<span style="font-size: 14px; line-height: 20px; color: ${MUT}">The two likeliest sources are unread, and Akhmedzyanova–Dubinin 1999 was read with damaged text. The conjecture itself could fail at larger n; the exact search has finished only up to n = 3.</span>
</div>
<div style="display: flex; flex-direction: column; gap: 10px">
${H('WHAT WOULD MAKE IT STRONGER')}
<ol style="margin: 0; padding-left: 20px; display: flex; flex-direction: column; gap: 8px; font-size: 14px; line-height: 20px">
<li>Someone with library access reads Dubinin 2014 §4.4 and the 2018 chapter, or asks Dubinin or Solynin.</li>
<li>A proof or counterexample of (S_n), and an independent check of the partial proofs.</li>
<li>The exact search for n = 4 to 6 finishing, and the check file’s worst-ratio number and table filled in.</li>
<li>Refresh the cost and the weekly-window share just before posting.</li>
</ol>
</div>
<div style="display: flex; flex-direction: column; gap: 6px">
${H('FILES')}
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; line-height: 19px; color: ${MUT}">post/POST-DRAFT-2.md<br>post/dimitrov-figure.js → .svg<br>post/dimitrov-figure.facts.json<br>explore/DIMITROV-CONSTANT.md, -CHECK.md<br>explore/PRIOR-ART-2.md<br>explore/TWO-LENGTH-PROOF.md</span>
</div>`;

const body = `<div style="width: 100%; min-height: ${HEIGHT}px; box-sizing: border-box; padding: 40px 48px 56px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: ${INK}; display: flex; flex-direction: column; gap: 32px">
<div style="display: flex; flex-direction: column; gap: 6px">
${H('POST DRAFT 2 · post/POST-DRAFT-2.md · for mathematicians')}
<h1 style="margin: 0; font-size: 28px; line-height: 34px; font-weight: 600">LinkedIn post draft 2: a conjecture that would raise Dimitrov’s constant</h1>
<div style="display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); border: 2px solid ${VB}; border-radius: 6px">
${cell('STATUS', big('Complete draft, version 3', V), 'v3: proof attempt’s verdict and (S_n) added', true)}
${cell('POSTED?', big('No, not posted anywhere'), 'for your review; draft 1 stays beside it')}
${cell('LAST UPDATED', big(UPDATED), 'Vilnius time')}
${cell('THE MATH', big('Conjecture, unproved'), 'proof attempt stuck; special cases proved, unchecked')}
</div>
</div>
<div style="display: grid; grid-template-columns: 600px minmax(0, 1fr); gap: 40px; align-items: start">
<div style="border: 1px solid ${RULE}; border-radius: 8px; background: #ffffff; display: flex; flex-direction: column; overflow: hidden">
<div style="display: flex; align-items: center; gap: 12px; padding: 16px 24px">
<span style="width: 44px; height: 44px; border-radius: 22px; background: #c4c2bb"></span>
<div style="display: flex; flex-direction: column"><span style="font-size: 15px; line-height: 20px; font-weight: 600">[Your name]</span><span style="font-size: 13px; line-height: 18px; color: ${MUT}">draft 2 · not posted</span></div>
</div>
<div style="padding: 0 24px 20px; display: flex; flex-direction: column; gap: 14px">
${post}
</div>
${fig('Four computed panels: the hedgehog of Lehmer’s number, the alternating star and its image segment, best capacity found against the conjectured formula, and the known and conditional constants')}
</div>
<div style="display: flex; flex-direction: column; gap: 32px">
${side}
</div>
</div>
<div style="display: flex; flex-direction: column; gap: 12px">
${H('THE VISUAL AT FULL SIZE · computed by post/dimitrov-figure.js with the solvers in explore/')}
${fig('Full-size version of the same figure')}
</div>
</div>`;

const dc = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Post draft 2</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
${body}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${HEIGHT}}}'>
class Component extends DCLogic {
renderVals() {
return {};
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(D, 'PostDraft2.dc.html'), dc);
fs.writeFileSync(path.join(D, 'PostDraft2.preview.html'), `<!doctype html><meta charset="utf-8"><title>PostDraft2 preview</title><body style="margin:0"><div id="root" style="width:1200px">${body}</div></body>`);
console.log('ok', paras.length, 'paragraphs; proof:', proofStatus);
