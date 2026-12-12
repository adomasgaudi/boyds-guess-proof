// Builds project/slides/*.html for "Revision theory: truth as a rule you repeat".
// Plots (graphs, diagonals, cobwebs, orbits) are computed here, so every point on a slide is exact for its map.
// Usage: node build.js [wip]   ("wip" keeps the construction mark on the cover)
// Voiceover tiles and notes are added afterwards by ../voiceover/attach.js; this script keeps any existing <img class="vo"> and <aside>.
const fs = require('fs'), path = require('path');
const wip = process.argv[2] === 'wip';
const dir = path.join(__dirname, 'project', 'slides');
fs.mkdirSync(dir, { recursive: true });

const C = { chalk: '#ece9e2', chalk2: '#a9a59c', axis: '#8c8a84', grid: '#30363d', vin: '#b4d8f0', curve: '#e4a884',
  hl: '#cfc48a', param: '#fc9c90', t: '#7ee07e', f: '#f0a050', main: '#24e4e4' };
const F = "STIX Two Text, Times New Roman, serif";
const r3 = v => Math.round(v * 10) / 10;

// A square plot of a map [0,1] -> [0,1]. S = side of the plotting area in px.
function plot({ S = 600, maps = [], cob = null, fixed = [], stay = [], xl = 'xₙ', yl = 'xₙ₊₁', aria, ticks = [[0, '0'], [0.5, '½'], [1, '1']] }) {
  const L = 76, T = 20, W = S + L + 24, H = S + T + 64;
  const X = x => r3(L + x * S), Y = y => r3(T + (1 - y) * S);
  let g = '';
  for (const q of [0.25, 0.5, 0.75]) g += `<line x1="${X(q)}" y1="${Y(0)}" x2="${X(q)}" y2="${Y(1)}" stroke="${C.grid}" stroke-width="1.5"/><line x1="${X(0)}" y1="${Y(q)}" x2="${X(1)}" y2="${Y(q)}" stroke="${C.grid}" stroke-width="1.5"/>`;
  g += `<rect x="${X(0)}" y="${Y(1)}" width="${S}" height="${S}" fill="none" stroke="${C.axis}" stroke-width="2"/>`;
  let tx = `<g font-family="${F}" font-size="28" fill="${C.chalk2}">`;
  for (const [v, s] of ticks) tx += `<text x="${X(v)}" y="${Y(0) + 36}" text-anchor="middle">${s}</text><text x="${X(0) - 14}" y="${Y(v) + 9}" text-anchor="end">${s}</text>`;
  tx += `<text x="${X(1)}" y="${Y(0) + 36}" text-anchor="end" dx="-40" font-style="italic" fill="${C.vin}">${xl}</text>`;
  tx += `<text x="${X(0) + 12}" y="${Y(1) + 34}" font-style="italic" fill="${C.vin}">${yl}</text></g>`;
  // diagonal y = x
  let body = `<line x1="${X(0)}" y1="${Y(0)}" x2="${X(1)}" y2="${Y(1)}" stroke="${C.chalk2}" stroke-width="2.5" stroke-dasharray="10 8"/>`;
  // graphs: sampled, broken at jumps
  for (const m of maps) {
    let d = '', prev = null;
    for (let i = 0; i <= 600; i++) { const x = i / 600, y = m.f(x);
      d += (prev === null || Math.abs(y - prev) > 0.3 ? 'M' : 'L') + X(x) + ',' + Y(y) + ' '; prev = y; }
    body += `<path d="${d.trim()}" fill="none" stroke="${m.color || C.curve}" stroke-width="${m.w || 5}" stroke-linejoin="round"/>`;
    if (m.label) body += `<text x="${X(m.label[0])}" y="${Y(m.label[1])}" font-family="${F}" font-size="30" fill="${m.color || C.curve}"${m.label[2] ? ` text-anchor="${m.label[2]}"` : ''}>${m.text}</text>`;
  }
  // cobweb: from (x0,x0): up/down to the graph, across to the diagonal; each step fades in on its own beat
  if (cob) {
    let x = cob.x0, out = `<circle class="d0" cx="${X(x)}" cy="${Y(x)}" r="9" fill="${C.vin}"/>`;
    for (let k = 0; k < cob.n; k++) { const y = cob.f(x);
      out += `<path class="d${Math.min(k + 1, 11)}" d="M${X(x)},${Y(x)} L${X(x)},${Y(y)} L${X(y)},${Y(y)}" fill="none" stroke="${C.vin}" stroke-width="3.5" stroke-linejoin="round"/>`;
      x = y; }
    body += out;
  }
  for (const p of fixed) body += `<circle cx="${X(p.x)}" cy="${Y(p.x)}" r="12" fill="none" stroke="${C.hl}" stroke-width="4"/>` + (p.text ? `<text x="${X(p.x) + (p.dx || 22)}" y="${Y(p.x) + (p.dy || 8)}" font-family="${F}" font-size="28" fill="${C.hl}"${p.anchor ? ` text-anchor="${p.anchor}"` : ''}>${p.text}</text>` : '');
  stay.forEach((x, i) => body += `<circle class="d${i + 1}" cx="${X(x)}" cy="${Y(x)}" r="11" fill="${C.vin}"/>`);
  return `<svg aria-label="${aria}" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" xmlns="http://www.w3.org/2000/svg">${g}${tx}${body}</svg>`;
}
const orbit = (f, x0, n) => { const o = [x0]; for (let i = 0; i < n; i++) o.push(f(o[o.length - 1])); return o; };
const fmt = v => (Math.round(v * 100) / 100).toFixed(2);
const fmt3 = v => (Math.round(v * 1000) / 1000).toFixed(3);

const S = {}; // id -> [classes, inner html]
const T = s => `<span class="t">${s}</span>`, Fa = s => `<span class="f">${s}</span>`;

S.cover = ['cover', `
<p class="step a1">Truth, logic and iteration · a narrated deck</p>
<h1 class="a1">Revision theory: truth as a rule you repeat</h1>
<p class="lbl a2" style="width:820px;color:#a9a59c;">Guess the truth values, apply the truth rule, repeat. Herzberger and Gupta, 1982.</p>
<svg class="a3" aria-label="The liar under revision drawn as dots that alternate between a row marked 1 and a row marked 0" width="760" height="260" viewBox="0 0 760 260" xmlns="http://www.w3.org/2000/svg" style="position:absolute;left:1032px;top:680px;">
<g font-family="${F}" font-size="28" fill="${C.chalk2}"><text x="0" y="62">1</text><text x="0" y="162">0</text></g>
<line x1="40" y1="52" x2="740" y2="52" stroke="${C.grid}" stroke-width="2"/><line x1="40" y1="152" x2="740" y2="152" stroke="${C.grid}" stroke-width="2"/>
<polyline points="80,52 170,152 260,52 350,152 440,52 530,152 620,52 710,152" fill="none" stroke="${C.curve}" stroke-width="3"/>
<g fill="${C.curve}"><circle cx="80" cy="52" r="10"/><circle cx="170" cy="152" r="10"/><circle cx="260" cy="52" r="10"/><circle cx="350" cy="152" r="10"/><circle cx="440" cy="52" r="10"/><circle cx="530" cy="152" r="10"/><circle cx="620" cy="52" r="10"/><circle cx="710" cy="152" r="10"/></g>
<text x="80" y="230" font-family="${F}" font-size="28" fill="${C.chalk2}">the liar under revision: 1, 0, 1, 0, …</text>
</svg>
${wip ? '<p class="wip">Under construction: Deck - Revision Theory, 00:17 Vilnius</p>' : ''}`];

S.hook = ['hook', `
<p class="q a1">“This sentence is false.”</p>
<p class="q a3" style="font-size:64px;color:#a9a59c;">True, or false?</p>
<p class="cap a4" style="text-align:center;width:1300px;">The liar, credited to Eubulides of Miletus, of the Megarian school, 4th century BCE</p>
<p class="src">Eubulides: Diogenes Laertius, <i>Lives</i> II.108 · SEP “Liar paradox”</p>`];

S.history = ['std paper', `
<p class="step">The people · who asked, and when</p>
<h2>Truth as a rule you revise: a short history</h2>
<div class="split" style="gap:72px;">
<div class="tl a2" style="width:1060px;">
<p><b>1933</b><span>Alfred Tarski, Warsaw: arithmetic cannot define its own truth.</span></p>
<p><b>1975</b><span>Saul Kripke, <i>Outline of a theory of truth</i>: the liar gets no value, a gap.</span></p>
<p><b>1982</b><span>Anil Gupta, <i>Truth and paradox</i>, and Hans Herzberger, <i>Notes on naive semantics</i>: the same issue of the <i>Journal of Philosophical Logic</i>, written independently.</span></p>
<p><b>1982</b><span>Nuel Belnap, <i>Gupta’s rule of revision theory of truth</i>, the next article.</span></p>
<p><b>1993</b><span>Gupta and Belnap, <i>The Revision Theory of Truth</i>, MIT Press.</span></p>
</div>
<div class="col a3" style="width:520px;">
<p class="ety"><b>revision</b>: Latin <i>revidere</i>, to see again</p>
<p class="ety"><b>paradox</b>: Greek <i>para</i>, against, + <i>doxa</i>, opinion</p>
</div>
</div>
<p class="src">Tarski 1933 (Polish), 1935 (German) · Kripke, J. Phil. 72:690–716 · J. Phil. Logic 11: 1–60, 61–102, 103–116 · lit/LITMAP.md A1–A4, B1</p>`];

S.rule = ['std paper', `
<p class="step">The procedure · before any formula</p>
<h2>One revision step: guess, evaluate, repeat</h2>
<div class="split">
<div class="col a2" style="width:640px;">
<p class="lbl">1&#8195;Guess a truth value for every sentence: a hypothesis <i>h</i>.</p>
<p class="lbl">2&#8195;Evaluate each sentence, reading “is true” by <i>h</i>.</p>
<p class="lbl">3&#8195;The results are the new hypothesis. Repeat.</p>
<p class="ety"><b>hypothesis</b>: Greek <i>hupothesis</i>, a placing under</p>
</div>
<table class="tbl a3" style="width:960px;">
<tr><th class="l">sentence</th><th>if <i>h</i> says true</th><th>if <i>h</i> says false</th></tr>
<tr><td class="l">“Snow is white.”</td><td>${T('true')}</td><td>${T('true')}</td></tr>
<tr><td class="l">liar: “This sentence is false.”</td><td>${Fa('false')}</td><td>${T('true')}</td></tr>
<tr><td class="l">truth-teller: “This sentence is true.”</td><td>${T('true')}</td><td>${Fa('false')}</td></tr>
</table>
</div>
<p class="src">Gupta 1982; Herzberger 1982; Gupta and Belnap 1993, ch. 4 · SEP “The Revision Theory of Truth”</p>`];

const stageRow = (name, seq, verdict, cls) => `<tr class="${cls}"><td class="l">${name}</td>${seq.map(v => `<td>${v ? T('T') : Fa('F')}</td>`).join('')}<td class="l" style="color:#a9a59c;font-size:32px;">${verdict}</td></tr>`;
S.stages = ['std', `
<p class="step">Stage by stage</p>
<h2>Settle, flip forever, or keep the guess</h2>
<table class="tbl" style="width:1664px;">
<tr class="a1"><th class="l">sentence · first guess</th>${[0, 1, 2, 3, 4, 5].map(i => `<th>stage ${i}</th>`).join('')}<th class="l">verdict</th></tr>
${stageRow('“Snow is white.” · F', [0, 1, 1, 1, 1, 1], 'stably true', 'a2')}
${stageRow('liar · T', [1, 0, 1, 0, 1, 0], 'paradoxical: never settles', 'a3')}
${stageRow('truth-teller · T', [1, 1, 1, 1, 1, 1], 'stable, on the guess', 'a4')}
${stageRow('truth-teller · F', [0, 0, 0, 0, 0, 0], 'stable, on the guess', 'a4')}
</table>
<p class="lbl a4" style="width:1500px;">A sentence is <span class="hl">categorical</span> when every revision sequence ends up giving it the same value. Neither the liar nor the truth-teller is.</p>
<p class="src">T = true, F = false · Gupta and Belnap 1993 (stably true; categorical) · math/CORE.md Thm 5.1</p>`];

S.limits = ['std', `
<p class="step">The hardest step · limit stages</p>
<h2>After all finite stages: what is the guess at ω?</h2>
<table class="tbl a2" style="width:1300px;">
<tr><th class="l">stage</th><th>0</th><th>1</th><th>2</th><th>3</th><th>…</th><th class="hl">ω</th><th>ω + 1</th></tr>
<tr><td class="l">“Snow is white.”</td><td>${Fa('F')}</td><td>${T('T')}</td><td>${T('T')}</td><td>${T('T')}</td><td>…</td><td>${T('T')}</td><td>${T('T')}</td></tr>
<tr><td class="l">liar</td><td>${T('T')}</td><td>${Fa('F')}</td><td>${T('T')}</td><td>${Fa('F')}</td><td>…</td><td><span class="box hl">?</span></td><td>…</td></tr>
</table>
<div class="split a3" style="gap:56px;">
<div class="col" style="width:900px;">
<p class="lbl">Stably true before ω → true at ω. Stably false → false.</p>
<p class="lbl">The rest is a choice: Herzberger makes them false; Gupta and Belnap allow every choice and keep only what holds under all.</p>
</div>
<p class="ety" style="width:620px;"><b>ω</b>: omega, the last letter of the Greek alphabet; Georg Cantor’s symbol for the first infinite ordinal (1883)</p>
</div>
<p class="src">Herzberger 1982 (limit rule); Belnap 1982; Gupta and Belnap 1993 · SEP “The Revision Theory of Truth” · lit/LITMAP.md A2–A3</p>`];

const liar = x => 1 - x;
S['liar-fn'] = ['std', `
<p class="step">The rule as a function</p>
<h2>The liar’s rule is the function x ↦ 1 − x, iterated</h2>
<div class="split" style="gap:56px;">
<div class="panel a2">${plot({ S: 500, maps: [{ f: liar }], cob: { f: liar, x0: 0.85, n: 6 }, fixed: [{ x: 0.5, text: 'fixed point ½', dx: 24, dy: -14 }], aria: 'Cobweb diagram of the liar map x goes to 1 minus x on the unit square: the falling line crosses the dashed diagonal at one half; a cobweb from 0.85 traces the same square loop between 0.85 and 0.15 forever' })}</div>
<div class="col" style="width:880px;">
<p class="eqh a1"><i class="vin">x</i> ↦ 1 − <i class="vin">x</i></p>
<p class="lbl a3">On {0, 1}: the orbit 1, 0, 1, 0, … has no fixed point.</p>
<p class="lbl a3">On [0, 1]: one fixed point, ½. Every other start flips: 0.85, 0.15, 0.85, …</p>
<p class="cap a4">Allowing values between 0 and 1 gives the liar the value ½ (Łukasiewicz). The cost: ½ attracts nothing.</p>
<p class="ety a4"><b>cobweb</b>: up to the graph, across to the diagonal, repeat · <b>orbit</b>: Latin <i>orbita</i>, the track of a wheel</p>
</div>
</div>
<p class="src">math/CORE.md §5 (Prop 5.2: the value ½ in [0, 1]) · Gupta 1982 (period 2)</p>`];

const sq = x => x * x;
S['teller-fn'] = ['std', `
<p class="step">The truth-teller, once and twice</p>
<h2>The truth-teller keeps any guess; written twice, it squares</h2>
<div class="split" style="gap:48px;">
<div class="col a2" style="width:444px;">
<div class="panel">${plot({ S: 340, maps: [{ f: x => x, color: C.curve, w: 6 }], stay: [0.2, 0.55, 0.9], aria: 'The truth-teller map x goes to x: its graph is the diagonal itself, and three starting points stay where they are' })}</div>
<p class="eq" style="font-size:52px;"><i class="vin">x</i> ↦ <i class="vin">x</i></p>
<p class="cap">Every point is fixed: revision keeps the guess.</p>
</div>
<div class="col a3" style="width:444px;">
<div class="panel">${plot({ S: 340, maps: [{ f: sq }], cob: { f: sq, x0: 0.93, n: 7 }, fixed: [{ x: 0, text: '0 attracts', dx: 190, dy: -12 }, { x: 1, text: '1 repels', dx: -130, dy: 30, anchor: 'end' }], aria: 'The doubled truth-teller map x goes to x squared: a cobweb from 0.93 slides down toward 0; 0 is marked attracts and 1 is marked repels' })}</div>
<p class="eq" style="font-size:52px;"><i class="vin">x</i> ↦ <i class="vin">x</i>²</p>
<p class="cap">“true ∧ true”, with ∧ read as the product.</p>
</div>
<div class="col a4" style="width:620px;">
<p class="lbl">Orbit from 0.93: ${orbit(sq, 0.93, 5).map(fmt).join(', ')}, … → 0</p>
<p class="cap">This squaring map is where this project started (z ↦ z² on the circle, next).</p>
</div>
</div>
<p class="src">product conjunction: ŁΠ logic (Esteva–Godo–Montagna) · explore/MANDELBROT-LIAR.md · math/CORE.md Prop 5.3</p>`];

const tent = x => 1 - Math.abs(2 * x - 1);
const tentO = orbit(tent, 0.137, 8);
S.chaotic = ['std', `
<p class="step">Truth in degrees</p>
<h2>Mar and Grim: a liar whose revision is chaotic</h2>
<div class="split" style="gap:56px;">
<div class="panel a2">${plot({ S: 500, maps: [{ f: tent }], cob: { f: tent, x0: 0.137, n: 10 }, aria: 'Cobweb diagram of the tent map x goes to 1 minus the absolute value of 2x minus 1: the cobweb from 0.137 wanders over the whole square without settling' })}</div>
<div class="col" style="width:880px;">
<p class="eq a1"><i class="vin">x</i> ↦ 1 − |2<i class="vin">x</i> − 1|</p>
<p class="lbl a3">Grim’s “Chaotic Liar”: truth in [0, 1], revision as an iterated map, and the map is the tent map.</p>
<p class="lbl a3">Orbit from 0.137: ${tentO.slice(1, 7).map(fmt3).join(', ')}, … never settles.</p>
<p class="cap a4">“Paradox behaves like chaos” is known: Mar and Grim, <i>Noûs</i> 1991; Grim, <i>IEEE Trans. Fuzzy Systems</i> 1993.</p>
<p class="cap a4">⚠ The tent-map form is from the project’s notes; the paper’s own text was not read.</p>
</div>
</div>
<p class="src">Noûs 25(5):659–693 · IEEE TFS 1(4):237–253 · math/CORE.md Prop 5.3a · lit/LITMAP.md A8–A9</p>`];

const dbl = x => (2 * x) % 1;
const th = 0.1137;
const circ = () => {
  const R = 190, cx = 260, cy = 250, P = a => [r3(cx + R * Math.cos(2 * Math.PI * a)), r3(cy - R * Math.sin(2 * Math.PI * a))];
  const [x1, y1] = P(th), [x2, y2] = P(2 * th);
  return `<svg aria-label="The unit circle with true at the right; a point at angle theta in pale blue and its square at angle two theta in orange" width="560" height="500" viewBox="0 0 560 500" xmlns="http://www.w3.org/2000/svg">
<line x1="40" y1="${cy}" x2="500" y2="${cy}" stroke="${C.grid}" stroke-width="2"/><line x1="${cx}" y1="30" x2="${cx}" y2="470" stroke="${C.grid}" stroke-width="2"/>
<circle cx="${cx}" cy="${cy}" r="${R}" fill="none" stroke="${C.axis}" stroke-width="3"/>
<line x1="${cx}" y1="${cy}" x2="${x1}" y2="${y1}" stroke="${C.vin}" stroke-width="4"/><circle cx="${x1}" cy="${y1}" r="11" fill="${C.vin}"/>
<g class="d2"><line x1="${cx}" y1="${cy}" x2="${x2}" y2="${y2}" stroke="${C.curve}" stroke-width="4"/><circle cx="${x2}" cy="${y2}" r="11" fill="${C.curve}"/>
<text x="${x2 + 16}" y="${y2 - 10}" font-family="${F}" font-size="30" fill="${C.curve}" font-style="italic">z²: 2θ</text></g>
<text x="${x1 + 18}" y="${y1 + 4}" font-family="${F}" font-size="30" fill="${C.vin}" font-style="italic">z: θ</text>
<circle cx="${cx + R}" cy="${cy}" r="9" fill="${C.t}"/><text x="${cx + R + 16}" y="${cy + 38}" font-family="${F}" font-size="28" fill="${C.t}">true</text>
<circle cx="${cx - R}" cy="${cy}" r="9" fill="${C.f}"/><text x="${cx - R - 16}" y="${cy + 38}" font-family="${F}" font-size="28" fill="${C.f}" text-anchor="end">false</text>
</svg>`; };
S.circle = ['std', `
<p class="step">This project · truth on a circle</p>
<h2>On the circle, “true ∧ true” doubles the angle</h2>
<div class="split" style="gap:40px;">
<div class="col a2" style="width:560px;"><div class="panel">${circ()}</div>
<p class="cap">A value is an angle θ in turns; true: θ = 0.</p></div>
<div class="panel a3">${plot({ S: 400, maps: [{ f: dbl }], cob: { f: dbl, x0: th, n: 8 }, xl: 'θₙ', yl: 'θₙ₊₁', aria: 'Cobweb diagram of the doubling map theta goes to 2 theta mod 1: a sawtooth of two rising lines; the cobweb from 0.1137 jumps around the square' })}</div>
<div class="col a4" style="width:480px;">
<p class="eq" style="font-size:52px;"><i class="vin">θ</i> ↦ 2<i class="vin">θ</i> mod 1</p>
<p class="lbl">Fold the circle by the distance to true, <i>d</i>(θ) = 2·dist(θ, 0), and doubling becomes the tent map: <i>d</i>(2θ) = τ(<i>d</i>(θ)).</p>
<p class="cap">Above each point of the Chaotic Liar sits a pair of points of the circle.</p>
<p><span class="lab ours">ours, novelty unchecked · proved on paper</span></p>
</div>
</div>
<p class="src">math/CORE.md Prop 5.3 and 5.3a (remark-level) · Thm 5.1: the circle liar is revision theory plus a free phase (known)</p>`];

const f1 = x => 1 - x * x;
S.mandel = ['std', `
<p class="step">This project · the liar written twice</p>
<h2>The doubled liar is z ↦ z² + c: the Mandelbrot family</h2>
<div class="split" style="gap:56px;">
<div class="panel a2">${plot({ S: 500, maps: [{ f: f1 }], cob: { f: f1, x0: 0.4, n: 11 }, fixed: [{ x: (Math.sqrt(5) - 1) / 2, text: '1/φ', dx: 24, dy: 30 }], aria: 'Cobweb diagram of x goes to 1 minus x squared, the doubled liar at full strength: the cobweb from 0.4 spirals outward to the corner loop between 0 and 1, the classical liar' })}</div>
<div class="col" style="width:920px;">
<p class="eq a1"><i class="vin">x</i> ↦ 1 − <i class="vpar">p</i><i class="vin">x</i>²&#8195;<span class="cap">(¬, ⊗ as product)</span></p>
<p class="lbl a3"><i>z</i> = −<i class="vpar">p</i><i class="vin">x</i> turns it into <i>z</i> ↦ <i>z</i>² + <i>c</i>, <i>c</i> = −<i class="vpar">p</i>.</p>
<svg class="a3" aria-label="A number line for c from minus 1 to 0: up to p of three quarters the orbit settles on one value; beyond it, a two-cycle; at c equals minus 1, the classical liar" width="900" height="120" viewBox="0 0 900 120" xmlns="http://www.w3.org/2000/svg">
<line x1="40" y1="50" x2="860" y2="50" stroke="${C.axis}" stroke-width="3"/>
<line x1="40" y1="36" x2="40" y2="64" stroke="${C.axis}" stroke-width="3"/><line x1="245" y1="36" x2="245" y2="64" stroke="${C.hl}" stroke-width="4"/><line x1="860" y1="36" x2="860" y2="64" stroke="${C.axis}" stroke-width="3"/>
<g font-family="${F}" font-size="28" text-anchor="middle"><text x="40" y="100" fill="${C.param}">c = −1</text><text x="245" y="100" fill="${C.hl}">−¾</text><text x="860" y="100" fill="${C.param}">0</text>
<text x="142" y="28" fill="${C.chalk2}">2-cycle</text><text x="552" y="28" fill="${C.chalk2}">one stable value</text></g></svg>
<p class="lbl a3">At <i class="vpar">p</i> = 1 the 2-cycle is 0, 1, 0, …: the classical liar, the centre of the period-2 bulb.</p>
<p class="cap a4">The square comes from a choice: ⊗ drops contraction, so writing the sentence twice changes its value. Under min, or under probability, there is no Mandelbrot set.</p>
<p class="a4"><span class="lab">known (Grim 1993, in other words) · Lean</span></p>
</div>
</div>
<p class="src">RESULTS.md row 8 · explore/MANDELBROT-LIAR.md Thm A · lean/GodelMonodromy/ProductLiar.lean</p>`];

S.honest = ['std', `
<p class="step">Honest labels · from RESULTS.md and math/CORE.md</p>
<h2>What is known, and what this project adds</h2>
<table class="tbl a2 tight" style="width:1664px;">
<tr><th class="l">claim</th><th class="l">novelty</th><th class="l">checking</th></tr>
<tr><td class="l">The liar flips under revision; the truth-teller keeps the guess</td><td class="l">known (Gupta 1982; Herzberger 1982)</td><td class="l">literature</td></tr>
<tr><td class="l">The circle-valued liar is revision plus a free starting phase</td><td class="l">known: a restatement</td><td class="l">proved on paper (CORE Thm 5.1)</td></tr>
<tr><td class="l">Degrees of truth make revision chaotic (the Chaotic Liar)</td><td class="l">known (Mar and Grim 1991; Grim 1993)</td><td class="l">literature ⚠ text unread</td></tr>
<tr><td class="l">Doubling on the circle is a 2:1 lift of the tent map</td><td class="l"><span class="lab ours">ours, novelty unchecked</span></td><td class="l">proved on paper (CORE 5.3a)</td></tr>
<tr><td class="l">Mandelbrot liar: the doubled liar is z² + c</td><td class="l">known (Grim 1993, in other words)</td><td class="l">Lean (ProductLiar.lean)</td></tr>
<tr><td class="l">No truth-value scheme escapes incompleteness</td><td class="l">known (Kleene/Post restatement)</td><td class="l">proved on paper (CORE Thm 6.1)</td></tr>
</table>
<p class="src">No human mathematician has checked any of this. · RESULTS.md rows 8–9 · math/CORE.md §5–6 · ours: blue dashed outline</p>`];

S.recap = ['std', `
<p class="step">Recap</p>
<h2>The liar gets no value. It gets an orbit.</h2>
<div class="col" style="gap:18px;">
<p class="cap a1">Guess, evaluate, repeat: Herzberger and Gupta, 1982.</p>
<p class="cap a1">Grounded sentences settle; the liar flips; the truth-teller keeps the guess.</p>
<p class="cap a2">At limit stages a rule decides what the unstable sentences get.</p>
<p class="lbl a2">As functions: <i class="vin">x</i> ↦ 1 − <i class="vin">x</i> &#8195; <i class="vin">x</i> ↦ <i class="vin">x</i> &#8195; <i class="vin">x</i> ↦ 1 − |2<i class="vin">x</i> − 1| &#8195; θ ↦ 2θ</p>
<p class="eq a3">Written twice: <i class="vin">z</i> ↦ <i class="vin">z</i>² + <i class="vpar">c</i>, the liar at the centre of a bulb.</p>
</div>
<p class="q a4" style="font-size:52px;text-align:left;width:1500px;color:#cfc48a;">Open: what does the shape of a truth value add beyond these known maps?</p>
<p class="src">Gupta and Belnap 1993 · Grim 1993 · RESULTS.md · math/CORE.md</p>`];

const order = ['cover', 'hook', 'history', 'rule', 'stages', 'limits', 'liar-fn', 'teller-fn', 'chaotic', 'circle', 'mandel', 'honest', 'recap'];
for (const id of order) {
  const [cls, inner] = S[id];
  const f = path.join(dir, id + '.html');
  let keep = '';
  if (fs.existsSync(f)) { const old = fs.readFileSync(f, 'utf8'); const m = old.match(/(<img class="vo"[^>]*>\n?)?(<aside>[\s\S]*<\/aside>\n?)?\s*<\/section>\s*$/); if (m) keep = (m[1] || '') + (m[2] || ''); }
  const bg = /paper/.test(cls) ? '#efe7d6' : /hook/.test(cls) ? '#11171d' : '#222222';
  fs.writeFileSync(f, `<section id="${id}" class="${cls}" style="background:${bg};" data-transition="fade">${inner}\n${keep}</section>\n`);
  const kb = Buffer.byteLength(fs.readFileSync(f)) / 1024; if (kb > 50) console.warn(id, 'large', kb.toFixed(1), 'KB');
}
const dj = path.join(__dirname, 'project', 'deck.json');
const d = JSON.parse(fs.readFileSync(dj, 'utf8'));
d.order = order;
d.sections = {
  s1: { description: 'The liar, and who first treated truth as a rule you repeat.', start: 'cover' },
  s2: { description: 'The revision rule, stage by stage, and what happens at limit stages.', start: 'rule' },
  s3: { description: 'Each revision rule as a function you iterate, drawn as cobweb diagrams.', start: 'liar-fn' },
  s4: { description: 'Where this project stands, with its honest labels.', start: 'circle' },
};
fs.writeFileSync(dj, JSON.stringify(d));
console.log('built', order.length, 'slides; tent orbit', tentO.map(fmt3).join(' '));
