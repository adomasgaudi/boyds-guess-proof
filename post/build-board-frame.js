try { require(require('path').join(__dirname, '../board/ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// post/build-board-frame.js — builds the board frame "PostDraft.dc.html" from the post text and the figure's label layer.
// Run after liar-mandelbrot.js:  node post/build-board-frame.js <blob-url-of-liar-mandelbrot.png>
// Writes post/PostDraft.dc.html (board frame) and post/PostDraft.preview.html (same markup, local PNG, for measuring).
const fs = require('fs'), path = require('path');
const D = __dirname;
const BLOB = process.argv[2] || 'liar-mandelbrot.png';
const facts = JSON.parse(fs.readFileSync(path.join(D,'liar-mandelbrot.facts.json'),'utf8'));
const labels = fs.readFileSync(path.join(D,'liar-mandelbrot.labels.svgfrag'),'utf8');
const SW = 1600, TOP = 300, SH = TOP + facts.height + 110;
const esc = s => s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;');
// The raster is an HTML <img> (the canvas resolves /_blob urls in <img src>, not in SVG <image href>);
// the label layer is a transparent SVG with the same viewBox laid over it.
const pct = v => (100*v).toFixed(4)+'%';
const fig = (href, w, label) => `<div role="img" aria-label="${label}" style="position: relative; width: ${w}; background: #fbfaf7"><img src="${href}" alt="" style="position: absolute; left: 0; top: ${pct(TOP/SH)}; width: 100%; height: ${pct(facts.height/SH)}; display: block"><svg aria-hidden="true" viewBox="0 0 ${SW} ${SH}" style="position: relative; display: block; width: 100%; height: auto" font-family="Inter, Helvetica Neue, Arial, sans-serif">${labels.replace(/\/>/g,'></line>')}</svg></div>`;

const INK='#1b1c20', MUT='#575a63', RULE='#d8d6cf', V='#c45a0c', VB='#d55e00', BLUE='#0072b2';
const P = (html, extra='') => `<p style="margin: 0; font-size: 16px; line-height: 24px; color: ${INK}${extra}">${html}</p>`;
const post = [
  P('<strong>The liar paradox sits at the exact centre of the Mandelbrot set’s period-2 bulb.</strong>', '; font-size: 18px; line-height: 26px'),
  P('This started with a wrong idea. My first prompt to Claude, typos and all: “lets try to prove that godel incompleteness theorem is false by showing that godels coded mathematics is missing the looping, rotational aspect of imaginary numbers”.'),
  P('Claude pushed back: incompleteness is a proven theorem, and the serious version of my hunch asks what a “rotational” notion of truth gives up. I added two demands: check everything in Lean 4, and stay sceptical of proofs, including our own. That became a project run by a team of Claude agents: what happens to self-referential sentences like the liar (“This sentence is false”: if it is true it is false, and if it is false it is true) when truth values live on a circle or in the complex plane instead of being just true/false?'),
  P('Where it led. The Gödel side is a clear no: the Gödel sentence never mentions truth, so changing what truth values are cannot touch it. Most of the circle results turned out to be known work in new words. But following the “imaginary numbers” thread off the circle and into the complex plane turned up one thing worth showing:'),
  P('Give the liar a degree of truth x between 0 and 1, and read “and” as multiplication (product fuzzy logic, so “A and A” has value x², not x). Let σ say “it is not the case that (c and σ is true and σ is true)”, where the constant c has value p. Revising σ’s value step by step gives x ↦ 1 − p·x². Substitute z = −p·x and this becomes z ↦ z² + c with c = −p, the map that defines the Mandelbrot set.'),
  P('So the values p from 0 to 1 are the real segment c from 0 to −1 of the Mandelbrot set, and the story of the liar can be read straight off it:<br>→ For p below ¾ there is one stable, consistent “degree of truth”.<br>→ At p = ¾ (c = −¾, where the main cardioid meets the period-2 bulb) that value loses stability and the sentence starts to flip.<br>→ At p = 1, the classical liar, the flip true → false → true is the cycle {0, −1} of z² − 1: the superattracting centre of the period-2 bulb, the most stable kind of cycle there is. Its unstable “consistent” value is 1/φ ≈ 0.618.<br>→ The truth-teller (“σ is true and σ is true”) is z ↦ z², and its Julia set is exactly the unit circle, the circle of truth values the project started from.'),
  P('What is checked, and how:<br>• Machine-checked in Lean 4 with Mathlib (no sorry; one file, ProductLiar.lean): the change of variables, and, for every p from 0 to 1 and every starting value from 0 to 1, where the revision goes. For p ≤ ¾ it converges to the one consistent value. For ¾ &lt; p ≤ 1 it ends in a 2-cycle, unless it starts exactly on the consistent value. At p = 1 that cycle is 0, 1, 0, 1, …: false, true, false, true; which phase you land in depends only on whether you start below or above 1/φ.<br>• Proved on paper: that the p = 1 cycle is superattracting (its derivative is 0), and that the truth-teller is z ↦ z².<br>• Computed: 200 starting values × 13 values of p, no disagreement with the theorems. Bisection puts the next doubling at p ≈ 1.2496 (theory 1.25), where values have left [0, 1]. For z ↦ z², 20,000 random starting points: 10,022 fall to 0 (“false”), 9,978 escape, none stay off the circle.'),
  P('The honest caveat: this is not new mathematics. Our own prior-art check found that the p = 1 map is, after flipping x to 1 − x, exactly Patrick Grim’s “Emphatic Liar” (1993), golden-ratio point included (he credits Hellerstein). Mar &amp; Grim drew escape-time fractals of paradoxes in 1991, and everything about z² + c is textbook. What we did not find written down is the arrangement: the doubled-liar family as the real slice of the Mandelbrot set, and the circle as the truth-teller’s Julia set. Our search was not exhaustive, and Grim’s 1998 book was not read. And the picture comes from a modelling choice, not from the liar itself: if “A and A” means just “A” (ordinary probability, or min/max fuzzy logic), the doubled liar is the plain liar again, and there is no Mandelbrot set.'),
  P('Why it matters to me: the idea I started with was wrong, and taking it seriously, with a machine checking the steps, still led somewhere worth showing. A paradox stops looking like a dead end and starts looking like dynamics; the classical liar is the most stable oscillation in its family.'),
  P(`Total cost of the project so far: <span style="color: ${V}; font-weight: 600">[COST: to fill in]</span>`),
].join('\n');

// replace {0, −1} braces: the frame format reads double braces only, but keep it safe
const safe = s => s.replace(/\{/g,'&#123;').replace(/\}/g,'&#125;');

const H = n => `<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${MUT}">${n}</span>`;
const row = (mark, title, body) => `<div style="display: grid; grid-template-columns: 22px minmax(0, 1fr); column-gap: 10px; align-items: start"><span style="${mark}; margin-top: 4px"></span><div style="display: flex; flex-direction: column; gap: 2px"><span style="font-size: 15px; line-height: 21px; font-weight: 600">${title}</span><span style="font-size: 14px; line-height: 20px; color: ${MUT}">${body}</span></div></div>`;
const sq = (fill, border) => `width: 14px; height: 14px; box-sizing: border-box; ${fill?`background: ${fill};`:''} ${border?`border: 2px solid ${border};`:''}`;

const side = `
<div style="display: flex; flex-direction: column; gap: 12px">
${H('WHY THIS DISCOVERY')}
<span style="font-size: 15px; line-height: 22px">It is the one a non-specialist can <em>see</em> and a mathematician can check in three lines, and its prior-art status is now known exactly, so the caveat can be precise.</span>
<span style="font-size: 14px; line-height: 20px; color: ${MUT}">Runners-up: branch points with S₃ monodromy (most likely partly new, but no picture); the winding-collapse theorem in math/O4.md (strongest proof, but negative and abstract); the Lehmer link (a relabelling of known work).</span>
</div>
<div style="display: flex; flex-direction: column; gap: 12px">
${H('HOW SURE EACH PART IS')}
${row(sq(INK), 'Machine-checked in Lean', 'lean/GodelMonodromy/ProductLiar.lean, no sorry: conj, two_step, boolean_cycle, even_converge, below_threshold, above_threshold, classical_liar_low/high. Statements: explore/MANDELBROT-LIAR.md, Verdict. Build reported green (exit 0) by the orchestrator; not yet through the frozen-statement and second-kernel checks.')}
${row(sq(null, INK), 'Proved on paper', 'Superattraction at p = 1; truth-teller = z². explore/EXPLORE-1.md §1, MANDELBROT-LIAR.md §1')}
${row(sq(BLUE), 'Computed', '200 seeds × 13 values of p; doubling at 1.2496; 20,000-seed count; the whole figure (post/liar-mandelbrot.js).')}
${row(sq('#c4c2bb'), 'Known mathematics, new words', 'Grim 1993 (Emphatic Liar), Mar &amp; Grim 1991, textbook z² + c. explore/PRIOR-ART-1.md')}
</div>
<div style="padding: 16px 18px; border: 2px solid ${VB}; border-radius: 6px; display: flex; flex-direction: column; gap: 6px">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${V}">WEAKEST CLAIM</span>
<span style="font-size: 15px; line-height: 22px">“What we did not find written down is the arrangement…”</span>
<span style="font-size: 14px; line-height: 20px; color: ${MUT}">Rests on a non-exhaustive search. The likeliest source, Grim, Mar &amp; St Denis, <em>The Philosophical Computer</em> (1998), chapter “The Chaotic and Logistic Liars”, was not read.</span>
</div>
<div style="display: flex; flex-direction: column; gap: 10px">
${H('WHAT WOULD MAKE IT STRONGER')}
<ol style="margin: 0; padding-left: 20px; display: flex; flex-direction: column; gap: 8px; font-size: 14px; line-height: 20px">
<li>Read the 1998 chapter; keep or drop the “not found written down” line.</li>
<li>Run ProductLiar.lean through the project’s verification standard (statement frozen by someone else, second kernel), so “machine-checked” means the full check.</li>
<li>A real expert’s caveat, asked for and quoted with permission, instead of only our own.</li>
<li>Fill in the cost from real records.</li>
<li>Swap the headline when a newer result beats it: the in-range branch point (“truth dies at a branch point”, a = 8/9) is next in line.</li>
</ol>
</div>
<div style="display: flex; flex-direction: column; gap: 6px">
${H('FILES')}
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 13px; line-height: 19px; color: ${MUT}">post/POST-DRAFT-1.md<br>post/ORIGIN.md (how the idea began)<br>post/liar-mandelbrot.js → .png, .svg<br>post/liar-mandelbrot.facts.json</span>
</div>`;

const body = (href) => `<div style="width: 100%; min-height: ${process.argv[3] || 4400}px; box-sizing: border-box; padding: 40px 48px 56px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: ${INK}; display: flex; flex-direction: column; gap: 32px">
<div style="display: flex; flex-direction: column; gap: 6px">
${H('POST DRAFT 1 · post/POST-DRAFT-1.md · 2026-12-08')}
<h1 style="margin: 0; font-size: 28px; line-height: 34px; font-weight: 600">LinkedIn post draft: the liar paradox in the Mandelbrot set</h1>
<div style="display: grid; grid-template-columns: repeat(4, minmax(0, 1fr)); gap: 0; border: 2px solid ${VB}; border-radius: 6px">
<div style="padding: 12px 16px; display: flex; flex-direction: column; gap: 2px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${MUT}">STATUS</span><span style="font-size: 16px; line-height: 22px; font-weight: 600; color: ${V}">Complete draft, version 3</span><span style="font-size: 13px; line-height: 18px; color: ${MUT}">nothing on this page is loading or unfinished</span></div>
<div style="padding: 12px 16px; border-left: 1px solid ${RULE}; display: flex; flex-direction: column; gap: 2px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${MUT}">POSTED?</span><span style="font-size: 16px; line-height: 22px; font-weight: 600">No, not posted anywhere</span><span style="font-size: 13px; line-height: 18px; color: ${MUT}">for your review only</span></div>
<div style="padding: 12px 16px; border-left: 1px solid ${RULE}; display: flex; flex-direction: column; gap: 2px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${MUT}">LAST UPDATED</span><span style="font-size: 16px; line-height: 22px; font-weight: 600">2026-12-08</span><span style="font-size: 13px; line-height: 18px; color: ${MUT}">v3: origin story added (post/ORIGIN.md)</span></div>
<div style="padding: 12px 16px; border-left: 1px solid ${RULE}; display: flex; flex-direction: column; gap: 2px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: ${MUT}">STILL OPEN</span><span style="font-size: 16px; line-height: 22px; font-weight: 600">Cost; 1998 book check</span><span style="font-size: 13px; line-height: 18px; color: ${MUT}">see “What would make it stronger”</span></div>
</div>
</div>
<div style="display: grid; grid-template-columns: 600px minmax(0, 1fr); gap: 40px; align-items: start">
<div style="border: 1px solid ${RULE}; border-radius: 8px; background: #ffffff; display: flex; flex-direction: column">
<div style="display: flex; align-items: center; gap: 12px; padding: 16px 24px">
<span style="width: 44px; height: 44px; border-radius: 22px; background: #c4c2bb"></span>
<div style="display: flex; flex-direction: column"><span style="font-size: 15px; line-height: 20px; font-weight: 600">[Your name]</span><span style="font-size: 13px; line-height: 18px; color: ${MUT}">draft · not posted</span></div>
</div>
<div style="padding: 0 24px 20px; display: flex; flex-direction: column; gap: 14px">
${safe(post)}
</div>
${fig(href, '100%', 'The Mandelbrot set with the doubled-liar segment c from 0 to minus 1 marked, Julia-set insets for z squared minus 1 and z squared, and the orbit diagram of z squared plus c below')}
</div>
<div style="display: flex; flex-direction: column; gap: 32px">
${side}
</div>
</div>
<div style="display: flex; flex-direction: column; gap: 12px">
${H('THE VISUAL AT FULL SIZE · every pixel computed by post/liar-mandelbrot.js')}
${fig(href, '100%', 'Full-size version of the same figure')}
</div>
</div>`;

const dc = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Post draft</title>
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
${body(BLOB)}
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":HEIGHT}}'>
class Component extends DCLogic {
renderVals() {
return {};
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(path.join(D,'PostDraft.dc.html'), dc.replace('HEIGHT', process.argv[3] || '4000'));
fs.writeFileSync(path.join(D,'PostDraft.preview.html'), `<!doctype html><meta charset="utf-8"><title>PostDraft preview</title><body style="margin:0"><div id="root" style="width:1200px">${body('liar-mandelbrot.png')}</div></body>`);
console.log('ok');
