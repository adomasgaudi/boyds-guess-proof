// Builds project/slides/*.html for "From Gödel to theorems: the path".
// Adds the growing path bar, the speaker notes (from <clipsDir>/<id>.notes.txt) and the voiceover tile (from assets.json).
// Usage: node build.js [clipsDir] [wip]   ("wip" keeps the construction mark on the cover)
const fs = require('fs'), path = require('path');
const [clips, wip] = process.argv.slice(2);
const here = __dirname;
const assets = fs.existsSync(path.join(here, 'assets.json')) ? JSON.parse(fs.readFileSync(path.join(here, 'assets.json'), 'utf8')) : {};
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');

// Path chips. "jp" before a chip = the step into it was a jump (pivot or search), not a mathematical consequence.
// "+" before Polynomials = it grew alongside z² + c from the same exploration (EXPLORE-1 §1 and §3).
const CHIPS = [
  ['Question', ''], ['Gödel: no', 'ar'], ['Iterate', 'jp'], ['z² + c', 'ar'], ['Polynomials', 'plus'],
  ['Lehmer', 'ar'], ['Search', 'jp'], ['S–Z', 'jp'], ['Hedgehog', 'ar'], ['Theorem J', 'ar'], ['Preprints', 'jp'],
];
function bar(step) { // step = index of the current chip; 99 = all done
  let h = '<p class="path" aria-label="Path so far">';
  CHIPS.forEach(([label, sep], i) => {
    if (sep === 'ar') h += '<span class="ar">→</span>';
    if (sep === 'jp') h += '<span class="jp">⇢</span>';
    if (sep === 'plus') h += '<span class="ar">+</span>';
    const cls = i < step || step === 99 ? 'd' : i === step ? 'now' : 'f';
    h += `<span class="${cls}">${label}</span>`;
  });
  return h + '</p>';
}

const S = {}; // id -> [step, inner html]

S.cover = [-1, `
<div class="col" style="width:1100px;">
<p class="eyebrow">godel-monodromy · how we got here</p>
<h1>From Gödel to theorems</h1>
<p class="lede">The path from one question about truth to theorems about roots of polynomials, step by step, with the reason for each step.</p>
<p class="meta">Narrated · formulas on the slides only · 8–9 December 2026</p>
</div>
<div class="fig" style="position:absolute;left:1340px;top:250px;width:460px;height:560px;"><svg aria-label="A vertical path of eleven dots from Question at the top to Preprints at the bottom; three of the links are orange and dashed, marking jumps" width="460" height="560" viewBox="0 0 460 560" xmlns="http://www.w3.org/2000/svg">
<g stroke-width="4" fill="none">
<line x1="40" y1="20" x2="40" y2="70" stroke="#575a63"/><line x1="40" y1="70" x2="40" y2="120" stroke="#d55e00" stroke-dasharray="8 6"/>
<line x1="40" y1="120" x2="40" y2="300" stroke="#575a63"/><line x1="40" y1="300" x2="40" y2="400" stroke="#d55e00" stroke-dasharray="8 6"/>
<line x1="40" y1="400" x2="40" y2="490" stroke="#575a63"/><line x1="40" y1="490" x2="40" y2="540" stroke="#d55e00" stroke-dasharray="8 6"/></g>
<g fill="#0072b2"><circle cx="40" cy="20" r="11"/><circle cx="40" cy="70" r="11"/><circle cx="40" cy="120" r="11"/><circle cx="40" cy="180" r="11"/><circle cx="40" cy="240" r="11"/><circle cx="40" cy="300" r="11"/><circle cx="40" cy="350" r="11"/><circle cx="40" cy="400" r="11"/><circle cx="40" cy="445" r="11"/><circle cx="40" cy="490" r="11"/><circle cx="40" cy="540" r="11"/></g>
<g font-family="Inter, Arial, sans-serif" font-size="26" fill="#1b1c20"><text x="72" y="29">Gödel and truth</text><text x="72" y="309">Lehmer’s problem</text><text x="72" y="454">Hedgehog capacity</text><text x="72" y="499" font-weight="700">Theorem J</text></g>
</svg></div>
${wip ? '<p class="wip">Under construction: Deck - From Gödel to Theorems, 20:24 Vilnius</p>' : ''}`];

S.question = [0, `
<div class="col"><p class="eyebrow">Step 1 · the starting question</p><h2>Is incompleteness an artefact of two-valued truth?</h2></div>
<div class="split">
<div class="col" style="width:880px;">
<p class="body">Proposal: put truth values on the <b>unit circle</b>; negation is a <b>rotation</b>; the liar <b>turns</b> instead of contradicting itself.</p>
<p class="math">true = 1 · false = −1 · ¬v = −v</p>
<p class="ety"><b>monodromy</b>: Greek <i>monos</i> (alone) + <i>dromos</i> (running): what a value does on a loop</p>
</div>
<div class="fig" style="width:640px;height:520px;"><svg aria-label="The unit circle with true at 1 on the right and false at minus 1 on the left; a curved arrow along the top shows negation as a half-turn rotation" width="640" height="520" viewBox="0 0 640 520" xmlns="http://www.w3.org/2000/svg">
<defs><marker id="ah" viewBox="0 0 10 10" refX="8" refY="5" markerWidth="7" markerHeight="7" orient="auto"><path d="M0,0 L10,5 L0,10 z" fill="#d55e00"/></marker></defs>
<line x1="60" y1="290" x2="580" y2="290" stroke="#c4c2bb" stroke-width="2"/><line x1="320" y1="50" x2="320" y2="510" stroke="#c4c2bb" stroke-width="2"/>
<circle cx="320" cy="290" r="200" fill="none" stroke="#0072b2" stroke-width="5"/>
<circle cx="520" cy="290" r="16" fill="#0072b2"/><circle cx="120" cy="290" r="16" fill="#fbfaf7" stroke="#0072b2" stroke-width="5"/>
<path d="M505,215 A200,200 0 0 0 135,215" fill="none" stroke="#d55e00" stroke-width="5" marker-end="url(#ah)" transform="translate(0,-40)"/>
<g font-family="Inter, Arial, sans-serif" font-size="30" font-weight="600" fill="#1b1c20"><text x="540" y="340">true</text><text x="30" y="340">false</text></g>
<text x="320" y="40" text-anchor="middle" font-family="Inter, Arial, sans-serif" font-size="28" fill="#a84a00">negation = rotation by π</text>
</svg></div>
</div>
<p class="src">post/ORIGIN.md (user's first prompt, 8 Dec) · PROPOSAL.md §1 (pasted 15:41 Vilnius)</p>`];

S.godel = [1, `
<div class="col"><p class="eyebrow">Step 2 · within an hour</p><h2>The Gödel question was answered: no</h2></div>
<p class="math" style="font-size:40px;">PA ⊢ G ↔ ¬Prov(⌜G⌝)</p>
<p class="body" style="width:1300px;">G speaks about <b>provability</b>, not truth: it contains no truth predicate T. Any truth-value space, circle included, still gives G a plain true or false.</p>
<p class="verdict no" style="width:1300px;">Dead end: no truth-value scheme avoids incompleteness. Circle-valued truth restates revision theory.</p>
<p class="src">FINDINGS F001 · math/CORE.md Thm 6.1 · rethink/RETHINK-1.md (P-track closed, 16:19)</p>`];

S.iterate = [2, `
<div class="col"><p class="eyebrow jump">Step 3 · a turn in the question</p><h2>The liar as a rule you repeat</h2></div>
<div class="split">
<div class="col" style="width:900px;">
<p class="quote">“we're not trying to prove anything”<br><span class="meta">user, 16:32</span></p>
<p class="body">New question: what does the <b>shape</b> of truth add? Revision (Herzberger, Gupta 1982): guess, apply, repeat.</p>
<p class="math">liar: x ↦ 1 − x<br>true ∧ true: z ↦ z² (doubling map)</p>
<p class="ety"><b>iterate</b>: Latin <i>iterum</i>, again</p>
</div>
<div class="fig" style="width:620px;height:160px;"><svg aria-label="The liar under revision: true, false, true, false, true, alternating forever" width="620" height="160" viewBox="0 0 620 160" xmlns="http://www.w3.org/2000/svg"><g font-family="Inter, Arial, sans-serif" font-size="30" font-weight="700" text-anchor="middle">
<rect x="0" y="40" width="110" height="80" fill="#0072b2"/><text x="55" y="92" fill="#fbfaf7">T</text>
<rect x="125" y="40" width="110" height="80" fill="#e3eef8"/><text x="180" y="92" fill="#1b1c20">F</text>
<rect x="250" y="40" width="110" height="80" fill="#0072b2"/><text x="305" y="92" fill="#fbfaf7">T</text>
<rect x="375" y="40" width="110" height="80" fill="#e3eef8"/><text x="430" y="92" fill="#1b1c20">F</text>
<rect x="500" y="40" width="110" height="80" fill="#0072b2"/><text x="555" y="92" fill="#fbfaf7">T</text></g></svg></div>
</div>
<p class="src">archive/TRANSCRIPT.md #105 · STRATEGY.md goal history · FINDINGS F045 · math/CORE.md Prop 5.3</p>`];

S.plane = [3, `
<div class="col"><p class="eyebrow">Step 4 · off the circle</p><h2>The doubled liar with probabilities is z² + c</h2></div>
<div class="split" style="gap:56px;">
<div class="col" style="width:820px;">
<p class="math">x ↦ 1 − p·x² &nbsp;⇒&nbsp; z ↦ z² + c, c = −p</p>
<p class="body">Each copy is an independent coin. Classical liar (p = 1): centre of the <b>period-2 bulb</b>.</p>
<p class="body">The unit circle is the Julia set of z ↦ z².</p>
<p class="verdict">Checked in Lean. Known: Grim 1993.</p>
</div>
<div class="fig" style="width:773px;height:580px;">
<img src="/_blob/ad3499889a67a6c2bad1545d3e8b996a" alt="The Mandelbrot set, computed by escape time, real part from minus 2.2 to 0.8" style="position:absolute;left:0px;top:0px;width:773px;height:580px;object-fit:contain;">
<svg aria-label="On the Mandelbrot set, the real segment from c = 0 to c = −1 is drawn in orange; c = −1, the classical liar, is the centre of the period-2 bulb" width="773" height="580" viewBox="0 0 800 600" xmlns="http://www.w3.org/2000/svg" style="position:absolute;left:0px;top:0px;">
<line x1="587" y1="300" x2="320" y2="300" stroke="#d55e00" stroke-width="8"/>
<circle cx="587" cy="300" r="10" fill="#fbfaf7" stroke="#d55e00" stroke-width="4"/><circle cx="320" cy="300" r="12" fill="#d55e00"/>
<g font-family="IBM Plex Mono, monospace" font-size="26" font-weight="500">
<rect x="520" y="322" width="190" height="40" fill="#fbfaf7"/><text x="530" y="350" fill="#1b1c20">c = 0</text>
<rect x="20" y="430" width="330" height="70" fill="#fbfaf7"/><text x="30" y="470" fill="#1b1c20">c = −1: the liar</text>
<line x1="320" y1="314" x2="200" y2="428" stroke="#1b1c20" stroke-width="2"/></g></svg>
</div>
</div>
<p class="src">explore/EXPLORE-1.md §1 (16:38) · F169, F170, F173, F136 · explore/MANDELBROT-LIAR.md (16:52) · ProductLiar.lean</p>`];

S.poly = [4, `
<div class="col"><p class="eyebrow">Step 5 · alongside: many sentences</p><h2>Many sentences: a polynomial decides everything</h2></div>
<div class="split">
<div class="col" style="width:900px;">
<p class="math">revision x ↦ Kx + c on n circles<br>P(z) = det(zI − K)</p>
<p class="math">entropy = log M(P),<br>M(P) = ∏ max(1, |root|)</p>
<p class="body"><b>Entropy 0 ⇔ every root is a root of unity</b> (Kronecker 1857).</p>
<p class="ety"><b>cyclotomic</b>: Greek <i>kyklos</i> (circle) + <i>tomos</i> (cutting)</p>
</div>
<div class="fig" style="width:600px;height:560px;"><svg aria-label="The unit circle with eight roots of unity on it, labelled zero entropy, and one root outside the circle, labelled entropy above zero" width="600" height="560" viewBox="0 0 600 560" xmlns="http://www.w3.org/2000/svg">
<circle cx="280" cy="280" r="200" fill="none" stroke="#0072b2" stroke-width="4"/>
<g fill="#0072b2"><circle cx="480" cy="280" r="12"/><circle cx="421" cy="139" r="12"/><circle cx="280" cy="80" r="12"/><circle cx="139" cy="139" r="12"/><circle cx="80" cy="280" r="12"/><circle cx="139" cy="421" r="12"/><circle cx="280" cy="480" r="12"/><circle cx="421" cy="421" r="12"/></g>
<circle cx="555" cy="215" r="13" fill="#d55e00"/>
<g font-family="Inter, Arial, sans-serif" font-size="26"><text x="180" y="290" fill="#0b4a86">roots of unity:</text><text x="200" y="324" fill="#0b4a86">entropy 0</text><text x="430" y="40" fill="#a84a00">a root outside:</text><text x="430" y="72" fill="#a84a00">entropy &gt; 0</text></g>
<line x1="545" y1="200" x2="510" y2="80" stroke="#a84a00" stroke-width="2"/></svg></div>
</div>
<p class="src">explore/EXPLORE-1.md §3 · FINDINGS F179, F205, F207 · explore/LEHMER-PARADOX.md (16:54)</p>`];

S.lehmer = [5, `
<div class="col"><p class="eyebrow">Step 6 · the least chaotic paradox</p><h2>How small can the entropy be? Lehmer’s problem</h2></div>
<table class="tbl" style="width:1300px;">
<tr><th>sentences</th><th>smallest M(P) &gt; 1</th><th>entropy</th></tr>
<tr><td>2</td><td>1.618 (golden ratio)</td><td>0.481</td></tr>
<tr><td>3–7</td><td>1.3247 (plastic number)</td><td>0.2812</td></tr>
<tr><td>10</td><td><b>1.17628 (Lehmer’s number)</b></td><td>0.1624</td></tr>
</table>
<p class="body" style="width:1300px;">Lehmer (1933): is there c &gt; 0 with M(P) ≥ 1 + c whenever M(P) &gt; 1? Still open.</p>
<p class="verdict no" style="width:1300px;">Verdict: known toral dynamics, relabelled as paradoxes (rated 2/10).</p>
<p class="src">F180, F182 (coefficients −1, 0, 1) · F140, F218 · explore/LEHMER-PARADOX.md</p>`];

S.search = [6, `
<div class="col"><p class="eyebrow jump">Step 7 · a jump: a search, not a deduction</p><h2>A scout searched for a reachable target</h2></div>
<div class="trio">
<div class="card grey"><p class="tag">why a search</p><p class="ph">Self-reference leads: true, but known (2–3/10).</p></div>
<div class="card verm"><p class="tag">the user's aim</p><p class="ph">“something worthy of mathematicians' attention … Levent Alpöge”</p></div>
<div class="card blue"><p class="tag">the pick and its reason</p><p class="ph">Dimitrov’s theorem: “the nearest well-known theorem to Lehmer’s problem”</p></div>
</div>
<p class="verdict jump" style="width:1300px;">Real link: closeness to Lehmer. The choice came from searching.</p>
<p class="src">explore/TARGETS-1.md (16:47) · AGENT-ONBOARDING.md aim · TRANSCRIPT #100 (16:27) · F204, F218</p>`];

S.sz = [7, `
<div class="col"><p class="eyebrow">Step 8 · Lehmer’s neighbour</p><h2>Schinzel–Zassenhaus: how far outside the circle?</h2></div>
<div class="split">
<div class="col" style="width:960px;">
<p class="math">house(α) = max |conjugate of α|</p>
<p class="body">Kronecker: house(α) ≤ 1 ⇒ α is a root of unity.</p>
<p class="body">Schinzel, Zassenhaus (1965): house(α) ≥ 1 + c/n. <b>Dimitrov (2019):</b></p>
<p class="math" style="font-size:36px;">n·log house(α) ≥ (log 2)/4 ≈ 0.1733</p>
<p class="body">First target (a Lean proof) dead: solved 12 times. <b>Raising the constant</b> survived.</p>
</div>
<div class="fig" style="width:560px;height:520px;"><svg aria-label="The unit circle with several conjugates of alpha near it; the largest one lies just outside, and its distance from the circle is the house" width="560" height="520" viewBox="0 0 560 520" xmlns="http://www.w3.org/2000/svg">
<circle cx="260" cy="260" r="190" fill="none" stroke="#0072b2" stroke-width="4"/>
<g fill="#0072b2"><circle cx="410" cy="143" r="10"/><circle cx="160" cy="98" r="10"/><circle cx="75" cy="300" r="10"/><circle cx="230" cy="447" r="10"/><circle cx="380" cy="400" r="10"/></g>
<circle cx="490" cy="230" r="13" fill="#d55e00"/><line x1="260" y1="260" x2="490" y2="230" stroke="#a84a00" stroke-width="3" stroke-dasharray="8 6"/>
<g font-family="Inter, Arial, sans-serif" font-size="26"><text x="452" y="335" fill="#a84a00">house(α)</text><text x="180" y="340" fill="#0b4a86">unit circle</text></g></svg></div>
</div>
<p class="src">explore/TARGETS-1.md · F225 · explore/TARGETS-2.md target 2 (17:01) · F230</p>`];

S.hedgehog = [8, `
<div class="col"><p class="eyebrow">Step 9 · reading Dimitrov’s proof</p><h2>The constant comes from a hedgehog’s capacity</h2></div>
<div class="split">
<div class="col" style="width:900px;">
<p class="body">Spikes from 0 to the conjugates of α² and α⁴. Capacity &lt; 1 ⇒ α is a root of unity.</p>
<p class="math">Dubinin: d(K) ≤ (max|aᵢ|ᴺ / 4)^(1/N)</p>
<p class="body">Every spike is counted at the <b>longest</b> length.</p>
<p class="verdict no">A sharp two-length bound was conjectured. The direct proof attempt failed.</p>
</div>
<div class="fig" style="width:600px;height:560px;"><svg aria-label="A hedgehog: eight straight spikes of different lengths from a centre; a dashed circle at the length of the longest spike shows that the bound treats every spike as that long" width="600" height="560" viewBox="0 0 600 560" xmlns="http://www.w3.org/2000/svg">
<circle cx="290" cy="280" r="230" fill="none" stroke="#d55e00" stroke-width="3" stroke-dasharray="10 8"/>
<g stroke="#0b4a86" stroke-width="6" stroke-linecap="round"><line x1="290" y1="280" x2="520" y2="280"/><line x1="290" y1="280" x2="375" y2="195"/><line x1="290" y1="280" x2="290" y2="140"/><line x1="290" y1="280" x2="180" y2="170"/><line x1="290" y1="280" x2="150" y2="280"/><line x1="290" y1="280" x2="215" y2="355"/><line x1="290" y1="280" x2="290" y2="420"/><line x1="290" y1="280" x2="400" y2="390"/></g>
<g font-family="Inter, Arial, sans-serif" font-size="26" fill="#a84a00"><text x="330" y="40">counted at this length</text></g></svg></div>
</div>
<p class="src">explore/DIMITROV-CONSTANT.md §1–2 (17:35) · F243, F244, F245 · explore/TWO-LENGTH-PROOF.md (18:15) · F264</p>`];

S.theoremj = [9, `
<div class="col"><p class="eyebrow">Step 10 · another tool: Jensen’s formula</p><h2>Theorem J: every spike at its own length</h2></div>
<p class="body" style="width:1400px;">Refines fedja’s Jensen-formula proof of the equal-length bound, one arc at a time. For λ above every arc maximum Mₖ:</p>
<p class="math" style="font-size:40px;">2π·log(λ/(λ−1)) ≤ (1/n)·Σₖ m(Mₖ/λ)</p>
<p class="math">m(ρ) = ∫₀^ρ (2/s)·arcsin s ds</p>
<p class="verdict" style="width:1400px;">Weaker than the conjecture, valid for all directions. Written 18:43; proved in Lean 22:06.</p>
<p class="src">explore/SN-ATTEMPT.md §3 · F269 · lean/THEOREM-J-LEG.md · RESULTS.md row 1</p>`];

S.preprints = [10, `
<div class="col"><p class="eyebrow jump">Step 11 · a literature search, 19:10</p><h2>Two November preprints had already doubled the constant</h2></div>
<div class="trio">
<div class="card grey"><p class="tag">beaten</p><p class="ph">Our all-α constants 0.2114 and 0.2812</p><p class="body">He Qijun + shou: (log 2)/2 = 0.3466</p></div>
<div class="card blue"><p class="tag">still ours</p><p class="ph">Theorem J; reciprocal bound 0.3794</p><p class="body">shou: 0.3723, by another method</p></div>
<div class="card verm"><p class="tag">another route</p><p class="ph">He’s non-reciprocal bound + our reciprocal bound</p><p class="body">= doubled constant</p></div>
</div>
<p class="src">explore/PRIOR-ART-3.md · explore/PREPRINTS-CHECK.md (~19:40) · explore/KAPPA-BOUND.md (~20:00) · RESULTS.md rows 2, 6, 7</p>`];

S.path = [99, `
<div class="col"><p class="eyebrow">The whole path · 8 December, Vilnius</p><h2>The whole path, step by step</h2></div>
<div class="tl">
<p><b>15:41</b> Is incompleteness an artefact of two-valued truth?</p>
<p><b>16:19</b> Gödel: no. G has no truth predicate.</p>
<p><b>16:32</b> <span style="color:#a84a00;">⇢ turn:</span> iterate the liar.</p>
<p><b>16:38</b> z² + c; polynomials, Kronecker, Lehmer.</p>
<p><b>16:47</b> <span style="color:#a84a00;">⇢ search:</span> Lehmer’s neighbour, Schinzel–Zassenhaus.</p>
<p><b>17:35</b> The constant comes from hedgehog capacity.</p>
<p><b>18:43</b> Theorem J. <b>19:10</b> <span style="color:#a84a00;">⇢ preprints.</span> <b>22:06</b> J in Lean.</p>
</div>
<p class="src">Times: file headers or last save · → mathematical step · <span style="color:#a84a00;">⇢ jump (pivot or search)</span></p>`];

S.status = [99, `
<div class="col"><p class="eyebrow">Status · RESULTS.md labels</p><h2>Where each result stands</h2></div>
<table class="tbl">
<tr><th>result</th><th>novelty</th><th>checking</th></tr>
<tr><td>Theorem J</td><td>ours, new</td><td>Lean</td></tr>
<tr><td>Reciprocal bound 0.3794, Theorem K</td><td>ours, new</td><td>given J; AI-refereed (K: not refereed)</td></tr>
<tr><td>Doubled constant (log 2)/2</td><td>known (He + shou); our route</td><td>Lean assembly stopped</td></tr>
<tr><td>Mandelbrot liar</td><td>known (Grim 1993)</td><td>Lean</td></tr>
<tr><td>Gödel question</td><td>known (answered no)</td><td>paper</td></tr>
</table>
<p class="verdict no" style="width:1300px;">No human mathematician has checked any of this.</p>
<p class="src">RESULTS.md rows 1–3, 7–9 · lean/ASSEMBLY.md (stopped 01:30, 9 Dec)</p>`];

const order = Object.keys(S);
fs.mkdirSync(path.join(here, 'project/slides'), { recursive: true });
for (const id of order) {
  const [step, inner] = S[id];
  const cls = id === 'cover' ? 'cover' : 'std';
  const a = assets[id];
  const tile = a ? `\n<img class="vo" src="/_blob/${a.png}" data-video="/_blob/${a.mp4}" data-video-sound="on" data-video-loop="off" alt="Voiceover for this slide: a voice reading the narration in the speaker notes; it starts when the slide is presented">` : '';
  const notesFile = clips && path.join(clips, id + '.notes.txt');
  const notes = notesFile && fs.existsSync(notesFile) ? `\n<aside>${esc(fs.readFileSync(notesFile, 'utf8').trim())}</aside>` : '';
  const html = `<section id="${id}" class="${cls}">\n${step >= 0 ? bar(step) + '\n' : ''}${inner.trim()}${tile}${notes}\n</section>\n`;
  fs.writeFileSync(path.join(here, 'project/slides', id + '.html'), html);
}
const deck = JSON.parse(fs.readFileSync(path.join(here, 'project/deck.json'), 'utf8'));
deck.order = order;
deck.sections = {
  s1: { description: 'The starting question, and the no on the Gödel side.', start: 'cover' },
  s2: { description: 'The liar as a rule you repeat leads to polynomials, Kronecker and Lehmer.', start: 'iterate' },
  s3: { description: 'A search lands on Schinzel–Zassenhaus; capacity leads to Theorem J.', start: 'search' },
  s4: { description: 'The whole path and the honest status.', start: 'path' },
};
fs.writeFileSync(path.join(here, 'project/deck.json'), JSON.stringify(deck, null, 1));
console.log(order.join(' '));
