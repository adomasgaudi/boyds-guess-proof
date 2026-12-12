// Builds project/slides/*.html for "Dubinin's hedgehog bound and the doubled Dimitrov constant".
// Every plotted point is computed here: polynomial roots (Durand–Kerner), m(ρ) (Simpson), Fekete points of a segment
// (Gauss–Lobatto nodes), the two-length bounds, the convexity curve. Numbers on slides come from the source files
// named in each slide's source line; deck/DUBININ-CHECK.md matches them.
// Usage: node build.js [wip]   ("wip" keeps the construction mark on the cover)
// Voiceover tiles and notes are added afterwards by ../voiceover/attach.js; this script keeps any existing <img class="vo"> and <aside>.
const fs = require('fs'), path = require('path');
const wip = process.argv[2] === 'wip';
const dir = path.join(__dirname, 'project', 'slides');
fs.mkdirSync(dir, { recursive: true });

const C = { chalk: '#ece9e2', chalk2: '#a9a59c', axis: '#8c8a84', grid: '#30363d', vin: '#b4d8f0', curve: '#e4a884',
  hl: '#cfc48a', param: '#fc9c90', t: '#7ee07e', f: '#f0a050', main: '#24e4e4', long: '#d8b4f0', short: '#90f090',
  s2: '#b89cf0', plane: '#11171d' };
const F = "STIX Two Text, Times New Roman, serif";
const r1 = v => Math.round(v * 10) / 10;
const fx = (v, d = 3) => v.toFixed(d);

// ---------- maths ----------
// complex helpers
const cm = (a, b) => [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]];
const cd = (a, b) => { const q = b[0] * b[0] + b[1] * b[1]; return [(a[0] * b[0] + a[1] * b[1]) / q, (a[1] * b[0] - a[0] * b[1]) / q]; };
const cabs = a => Math.hypot(a[0], a[1]);
const carg = a => Math.atan2(a[1], a[0]);
// roots of a monic polynomial, coefficients high to low (Durand–Kerner)
function roots(co) {
  const n = co.length - 1; let z = Array.from({ length: n }, (_, k) => { const r = 1.05, t = 2 * Math.PI * k / n + 0.4; return [r * Math.cos(t), r * Math.sin(t)]; });
  const P = x => co.reduce((acc, c) => [acc[0] * x[0] - acc[1] * x[1] + c, acc[0] * x[1] + acc[1] * x[0]], [0, 0]);
  for (let it = 0; it < 2000; it++) {
    let mv = 0;
    z = z.map((zi, i) => { let den = [1, 0]; z.forEach((zj, j) => { if (j !== i) den = cm(den, [zi[0] - zj[0], zi[1] - zj[1]]); });
      const d = cd(P(zi), den); mv = Math.max(mv, cabs(d)); return [zi[0] - d[0], zi[1] - d[1]]; });
    if (mv < 1e-15) break;
  }
  return z;
}
const pw = (z, k) => { let r = [1, 0]; for (let i = 0; i < k; i++) r = cm(r, z); return r; };
// m(ρ) = 2 ∫_0^ρ arcsin(s)/s ds (Simpson, integrand → 1 at 0)
function m(rho) { const N = 2000, h = rho / N; let s = 0;
  for (let i = 0; i <= N; i++) { const x = i * h, g = x === 0 ? 1 : Math.asin(Math.min(1, x)) / x; s += (i === 0 || i === N ? 1 : i % 2 ? 4 : 2) * g; }
  return 2 * s * h / 3; }
// Gauss–Lobatto nodes on [-1,1]: ±1 and the zeros of P'_{N-1} (these are the Fekete points of the segment)
function lobatto(N) { const n = N - 1, xs = [-1, 1];
  const leg = x => { let p0 = 1, p1 = x; for (let k = 2; k <= n; k++) { const p2 = ((2 * k - 1) * x * p1 - (k - 1) * p0) / k; p0 = p1; p1 = p2; } return [p1, p0]; };
  for (let j = 1; j < n; j++) { let x = -Math.cos(Math.PI * j / n);
    for (let it = 0; it < 100; it++) { const [pn, pm] = leg(x); const d1 = n * (pm - x * pn) / (1 - x * x); // P'_n
      const d2 = (2 * x * d1 - n * (n + 1) * pn) / (1 - x * x); const dx = d1 / d2; x -= dx; if (Math.abs(dx) < 1e-15) break; }
    xs.push(x); }
  return xs.sort((a, b) => a - b); }

// ---------- drawing helpers ----------
// a hedgehog: spikes [{a: angle (rad), L: length, col, w, dash, cls}] centred at (cx, cy), S px per unit
function hedge(spikes, cx, cy, S, dot = true) {
  let g = '';
  for (const s of spikes) {
    const x = r1(cx + s.L * S * Math.cos(s.a)), y = r1(cy - s.L * S * Math.sin(s.a));
    g += `<line${s.cls ? ` class="${s.cls}"` : ''} x1="${cx}" y1="${cy}" x2="${x}" y2="${y}" stroke="${s.col || C.curve}" stroke-width="${s.w || 6}" stroke-linecap="round"${s.dash ? ` stroke-dasharray="${s.dash}"` : ''}/>`;
  }
  if (dot) g += `<circle cx="${cx}" cy="${cy}" r="7" fill="${C.chalk}"/>`;
  return g;
}
const txt = (x, y, s, o = {}) => `<text x="${r1(x)}" y="${r1(y)}" font-family="${F}" font-size="${o.size || 28}" fill="${o.col || C.chalk2}"${o.anchor ? ` text-anchor="${o.anchor}"` : ''}${o.italic ? ' font-style="italic"' : ''}${o.cls ? ` class="${o.cls}"` : ''}>${s}</text>`;
// line chart. series: [{f or pts, col, w, dash, label:[x,y,text,anchor], cls}]
function chart({ W, H, x0, x1, y0, y1, xt, yt, xl, yl, series, aria, L = 96, B = 70, extra = '' }) {
  const PW = W - L - 24, PH = H - 24 - B;
  const X = x => r1(L + (x - x0) / (x1 - x0) * PW), Y = y => r1(24 + (1 - (y - y0) / (y1 - y0)) * PH);
  let g = '';
  for (const [v] of yt) g += `<line x1="${X(x0)}" y1="${Y(v)}" x2="${X(x1)}" y2="${Y(v)}" stroke="${C.grid}" stroke-width="1.5"/>`;
  g += `<line x1="${X(x0)}" y1="${Y(y0)}" x2="${X(x1)}" y2="${Y(y0)}" stroke="${C.axis}" stroke-width="2"/><line x1="${X(x0)}" y1="${Y(y0)}" x2="${X(x0)}" y2="${Y(y1)}" stroke="${C.axis}" stroke-width="2"/>`;
  for (const [v, s] of xt) g += txt(X(v), Y(y0) + 36, s, { anchor: 'middle' });
  for (const [v, s] of yt) g += txt(X(x0) - 14, Y(v) + 9, s, { anchor: 'end' });
  if (xl) g += txt(X(x1), Y(y0) + 64, xl, { anchor: 'end', col: C.vin, italic: true });
  if (yl) g += txt(X(x0) + 14, 24 + 26, yl, { col: C.vin, italic: true });
  for (const s of series) {
    const pts = s.pts || Array.from({ length: 301 }, (_, i) => { const x = x0 + (x1 - x0) * i / 300; return [x, s.f(x)]; });
    if (s.dots) g += pts.map(([x, y]) => `<circle${s.cls ? ` class="${s.cls}"` : ''} cx="${X(x)}" cy="${Y(y)}" r="9" fill="${s.col}"/>`).join('');
    else g += `<path${s.cls ? ` class="${s.cls}"` : ''} d="${pts.map(([x, y], i) => (i ? 'L' : 'M') + X(x) + ',' + Y(y)).join(' ')}" fill="none" stroke="${s.col}" stroke-width="${s.w || 5}"${s.dash ? ` stroke-dasharray="${s.dash}"` : ''} stroke-linejoin="round"/>`;
    if (s.label) g += txt(X(s.label[0]), Y(s.label[1]), s.label[2], { col: s.col, anchor: s.label[3], cls: s.cls });
  }
  return `<svg aria-label="${aria}" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" xmlns="http://www.w3.org/2000/svg">${g}${typeof extra === 'function' ? extra(X, Y) : extra}</svg>`;
}
const lab = (s, k = '') => `<span class="lab${k ? ' ' + k : ''}">${s}</span>`;

// ---------- computed objects ----------
const plastic = roots([1, 0, -1, -1]);                                  // x³ − x − 1
const lehmer = roots([1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]);           // Lehmer's polynomial
const houseP = Math.max(...plastic.map(cabs)), houseL = Math.max(...lehmer.map(cabs));
const onCircle = lehmer.filter(z => Math.abs(cabs(z) - 1) < 1e-9).length;
const mPi = m(1), lg2 = Math.log(2);
const J2 = r => 1 - 1 / (Math.SQRT2 * Math.exp(m(r) / (2 * Math.PI)));
const fek = lobatto(12);

const S = {}; // id -> [classes, inner html]

// 1 cover: a hedgehog with spikes of mixed length, and the regular star it is compared with
{
  const sp = [[0.3, 2.6], [1.1, 1.3], [1.75, 2.1], [2.5, 0.9], [3.3, 2.4], [4.0, 1.1], [4.75, 1.8], [5.55, 1.4]]
    .map(([a, L]) => ({ a, L, col: L > 2 ? C.long : C.short, w: 7 }));
  const ghost = Array.from({ length: 8 }, (_, k) => ({ a: 0.3 + k * Math.PI / 4, L: 2.6, col: C.chalk2, w: 2.5, dash: '8 10' }));
  S.cover = ['cover', `
<p class="step a1">Potential theory and algebraic numbers · a narrated deck</p>
<h1 class="a1" style="width:1100px;">Dubinin’s hedgehog bound</h1>
<p class="lbl a2" style="width:1000px;color:#a9a59c;">Spikes from one point, one number for their size, and the road from Dimitrov’s constant to its double.</p>
<svg class="a3" aria-label="A hedgehog: eight straight spikes of different lengths leaving one point, long ones lavender and short ones green, over a dashed regular star whose spikes all have the longest length" width="640" height="640" viewBox="0 0 640 640" xmlns="http://www.w3.org/2000/svg" style="position:absolute;left:1180px;top:250px;">
${hedge(ghost, 320, 320, 112, false)}${hedge(sp, 320, 320, 112)}</svg>
${wip ? '<p class="wip">Under construction: Deck - Dubinin, 02:23 Vilnius</p>' : ''}`];
}

// 2 hook
S.hook = ['hook', `
<p class="q a1">An algebraic integer’s conjugates can crowd close to the unit circle.</p>
<p class="q a3" style="font-size:64px;color:#a9a59c;">How close to 1 can the largest of them be?</p>
<p class="cap a4" style="text-align:center;width:1300px;">Schinzel and Zassenhaus asked in 1965; Dimitrov answered in 2019, with a theorem about hedgehogs.</p>
<p class="src">explore/DIMITROV-CONSTANT-CHECK.md · Dimitrov, arXiv 1912.12545</p>`];

// 3 who: Dubinin's work, paper theme
S.who = ['std paper', `
<p class="step">The people · who, and where it was written</p>
<h2>V. N. Dubinin: symmetrization and capacity</h2>
<div class="split" style="gap:64px;">
<div class="tl a2" style="width:1080px;">
<p><b>1984</b><span>Dubinin, <i>Mat. Sbornik</i>: dissymmetrization, a rearrangement of sectors that cannot raise capacity.</span></p>
<p><b>1994</b><span>Survey in <i>Russian Math. Surveys</i> 49:1; the hedgehog bound is one consequence.</span></p>
<p><b>2014</b><span><i>Condenser Capacities and Symmetrization in Geometric Function Theory</i>, Birkhäuser (Russian edition 2009, Vladivostok).</span></p>
<p><b>2019</b><span>Vesselin Dimitrov uses the hedgehog bound to prove the Schinzel–Zassenhaus conjecture.</span></p>
<p><b>2023</b><span>Dubinin, <i>On the dissymmetrization theorem</i>, cites Dimitrov.</span></p>
</div>
<div class="col a3" style="width:500px;">
<p class="ety"><b>capacity</b>: Latin <i>capax</i>, able to hold; from electrostatics</p>
<p class="ety"><b>symmetrization</b>: Greek <i>sun</i>, together, + <i>metron</i>, measure</p>
<p class="ety"><b>hedgehog</b>: a star of segments from one point; the name used in the Dimitrov literature</p>
</div>
</div>
<p class="src">explore/TWO-LENGTH-PROOF.md (sources) · explore/DUBININ-SOURCES.md §1, §3 · Math. USSR Sb. 52 (1985) 267–273</p>`];

// 4 capacity: disc, segment with Fekete points and the arcsine density
{
  const W = 940, H = 500, cx = 470, y = 330, half = 360;
  let g = `<line x1="${cx - half}" y1="${y}" x2="${cx + half}" y2="${y}" stroke="${C.curve}" stroke-width="7" stroke-linecap="round"/>`;
  // equilibrium density 1/(π√(1−x²)), drawn above the segment, clipped
  let d = ''; for (let i = 1; i < 400; i++) { const x = -1 + 2 * i / 400, v = Math.min(1 / (Math.PI * Math.sqrt(1 - x * x)), 1.6); d += (i > 1 ? 'L' : 'M') + r1(cx + x * half) + ',' + r1(y - 20 - v * 150) + ' '; }
  g += `<path class="d2" d="${d}" fill="none" stroke="${C.main}" stroke-width="4"/>`;
  g += fek.map((x, i) => `<circle class="d${1 + Math.min(i, 0)}" cx="${r1(cx + x * half)}" cy="${y}" r="10" fill="${C.vin}"/>`).join('');
  g += txt(cx - half, y + 56, '−1', { anchor: 'middle' }) + txt(cx + half, y + 56, '1', { anchor: 'middle' });
  g += txt(cx, y + 56, 'segment of length 2: capacity ½ = length ÷ 4', { anchor: 'middle', col: C.chalk });
  g += txt(cx, y - 120, 'charge density 1/(π√(1 − x²))', { col: C.main, cls: 'd2', anchor: 'middle' });
  g += txt(cx - half, 60, '12 Fekete points: as far apart as possible', { col: C.vin });
  S.capacity = ['std', `
<p class="step">The size that matters · logarithmic capacity</p>
<h2>Capacity: how much charge a set holds, seen from far away</h2>
<div class="split" style="gap:48px;">
<div class="col a2" style="width:620px;">
<svg aria-label="A disc of radius r: its capacity equals r" width="520" height="270" viewBox="0 0 520 300" xmlns="http://www.w3.org/2000/svg">
<circle cx="150" cy="150" r="120" fill="#0b4a06" stroke="${C.curve}" stroke-width="5"/><line x1="150" y1="150" x2="270" y2="150" stroke="${C.chalk}" stroke-width="3"/>
${txt(205, 140, 'r', { italic: true, col: C.chalk, anchor: 'middle' })}${txt(300, 160, 'disc: capacity r', { col: C.chalk })}</svg>
<p class="lbl" style="font-size:36px;">A unit charge spreads over the set to minimise energy; capacity measures the set by that energy.</p>
<p class="cap">Fekete’s name: the transfinite diameter. A segment counts a quarter of its length.</p>
</div>
<div class="panel a3"><svg aria-label="The segment from minus 1 to 1 with twelve Fekete points crowded toward its ends, and the arcsine charge density curve that rises at both ends" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" xmlns="http://www.w3.org/2000/svg">${g}</svg></div>
</div>
<p class="src">Capacity = transfinite diameter (Fekete 1923; standard) · segment b/4: explore/DIMITROV-CONSTANT.md §1 · points: Gauss–Lobatto nodes, computed in build.js</p>`];
}

// 5 bound: Dubinin's bound, regular star equality, z ↦ z^N
{
  const N = 6, a = 2.2;
  const sp = [[0.2, 2.2], [1.0, 1.2], [1.9, 1.7], [2.9, 0.8], [3.7, 1.5], [5.0, 1.0]].map(([t, L]) => ({ a: t, L, col: L === a ? C.long : C.short, w: 7 }));
  const reg = Array.from({ length: N }, (_, k) => ({ a: 0.2 + 2 * Math.PI * k / N, L: a, col: C.chalk2, w: 3, dash: '9 9' }));
  const star = Array.from({ length: N }, (_, k) => ({ a: 2 * Math.PI * k / N, L: 1, col: C.long, w: 7 }));
  S.bound = ['std', `
<p class="step">Dubinin’s bound · only the longest spike counts</p>
<h2>N spikes, longest L: capacity ≤ (Lᴺ/4)<sup style="font-size:40px;">1/N</sup></h2>
<div class="split" style="gap:56px;">
<div class="panel a2"><svg aria-label="A six-spike hedgehog with spikes of different lengths; dashed, the regular six-star with every spike as long as the longest one, which contains the bound" width="520" height="520" viewBox="0 0 520 520" xmlns="http://www.w3.org/2000/svg">${hedge(reg, 260, 260, 105, false)}${hedge(sp, 260, 260, 105)}${txt(20, 500, 'any directions, any lengths ≤ L')}</svg></div>
<div class="col" style="width:1060px;">
<p class="eq a1">cap(<i>K</i>)ᴺ ≤ <i class="vlong">L</i>ᴺ / 4</p>
<p class="lbl a3">Equality only for the regular star: N equal spikes at equal angles.</p>
<svg class="a3" aria-label="Why the regular star gives equality: z to the power N folds the regular N-star onto one segment from 0 to L to the N, whose capacity is a quarter of its length" width="1000" height="230" viewBox="0 0 1000 230" xmlns="http://www.w3.org/2000/svg">
${hedge(star, 120, 115, 95)}
<line x1="270" y1="115" x2="430" y2="115" stroke="${C.chalk2}" stroke-width="3"/><path d="M430,115 l-16,-9 v18 z" fill="${C.chalk2}"/>${txt(350, 95, 'z ↦ zᴺ', { anchor: 'middle', col: C.chalk, italic: true })}
<line x1="480" y1="115" x2="900" y2="115" stroke="${C.long}" stroke-width="7" stroke-linecap="round"/>${txt(480, 160, '0')}${txt(900, 160, 'Lᴺ', { anchor: 'middle', col: C.long })}${txt(690, 200, 'one segment: capacity Lᴺ/4', { anchor: 'middle', col: C.chalk })}</svg>
<p class="cap a4">Dubinin: rearranging sectors (dissymmetrization) never raises capacity, so the regular star is the largest. Every shorter spike is charged as if it had length L.</p>
<p class="a4">${lab('cited: Dubinin; Dimitrov 2019 Thm 3')}</p>
</div>
</div>
<p class="src">explore/DIMITROV-CONSTANT.md §1 (Dimitrov Thm 3) · explore/DUBININ-SOURCES.md §1 (book Cor 4.7) · cap(zᴺ-image) = capᴺ: standard</p>`];
}

// 6 alternating star: two lengths, z ↦ z^n onto [−bⁿ, aⁿ]
{
  const n = 4, a = 2, b = 1.2;
  const alt = Array.from({ length: 2 * n }, (_, k) => ({ a: Math.PI * k / n, L: k % 2 ? b : a, col: k % 2 ? C.short : C.long, w: 7 }));
  S.alternating = ['std', `
<p class="step">Two lengths · the alternating star</p>
<h2>n long spikes, n short ones, alternating: the answer is exact</h2>
<div class="split" style="gap:56px;">
<div class="panel a2"><svg aria-label="The alternating regular star: four long lavender spikes and four short green spikes, alternating at equal angles" width="520" height="520" viewBox="0 0 520 520" xmlns="http://www.w3.org/2000/svg">${hedge(alt, 260, 260, 115)}${txt(20, 500, 'n = 4: a and b alternate')}</svg></div>
<div class="col" style="width:1060px;">
<svg class="a2" aria-label="z to the power n sends the long spikes onto the positive segment up to a to the n and the short spikes onto the negative segment down to minus b to the n: together one segment" width="1000" height="170" viewBox="0 0 1000 170" xmlns="http://www.w3.org/2000/svg">
${txt(40, 50, 'z ↦ zⁿ', { col: C.chalk, italic: true })}
<line x1="200" y1="100" x2="500" y2="100" stroke="${C.short}" stroke-width="7" stroke-linecap="round"/><line x1="500" y1="100" x2="940" y2="100" stroke="${C.long}" stroke-width="7" stroke-linecap="round"/><circle cx="500" cy="100" r="7" fill="${C.chalk}"/>
${txt(200, 150, '−bⁿ', { anchor: 'middle', col: C.short })}${txt(500, 150, '0', { anchor: 'middle' })}${txt(940, 150, 'aⁿ', { anchor: 'middle', col: C.long })}</svg>
<p class="eq a3">cap(<i>K</i><sub>alt</sub>)ⁿ = (<i class="vlong">a</i>ⁿ + <i class="vshort">b</i>ⁿ) / 4</p>
<p class="lbl a3">Short spikes land on the other side of 0, so their length is not wasted.</p>
<p class="cap a4">Dubinin’s bound for the same eight spikes gives aⁿ/2: as if b were a. The question is whether the alternating star is the worst case for every choice of directions.</p>
<p class="a4">${lab('proved (exact computation)')}</p>
</div>
</div>
<p class="src">explore/DIMITROV-CONSTANT.md §2 · explore/TWO-LENGTH-PROOF.md Thm 2</p>`];
}

// 7 dimitrov: x³ − x − 1, spikes to α² and α⁴, the chain
{
  const sp = [];
  plastic.forEach(z => { const z2 = pw(z, 2), z4 = pw(z, 4);
    sp.push({ a: carg(z4), L: cabs(z4), col: C.long, w: 7 }); sp.push({ a: carg(z2), L: cabs(z2), col: C.short, w: 7 }); });
  const Sx = 120, cx = 140, cy = 300;
  let dots = plastic.map(z => `<circle cx="${r1(cx + z[0] * Sx)}" cy="${r1(cy - z[1] * Sx)}" r="9" fill="${C.vin}"/>`).join('');
  S.dimitrov = ['std', `
<p class="step">Dimitrov 2019 · where (log 2)/4 comes from</p>
<h2>Conjugates make a hedgehog; its capacity must reach 1</h2>
<div class="split" style="gap:48px;">
<div class="panel a2"><svg aria-label="For alpha a root of x cubed minus x minus 1: its three conjugates as blue dots, the dashed unit circle, and six spikes from 0 to the squares and fourth powers of the conjugates; the longest reaches about 3.08" width="560" height="600" viewBox="0 0 560 600" xmlns="http://www.w3.org/2000/svg">
<circle cx="${cx}" cy="${cy}" r="${Sx}" fill="none" stroke="${C.chalk2}" stroke-width="2" stroke-dasharray="6 8"/>
${hedge(sp, cx, cy, Sx)}${dots}
${txt(20, 40, 'α³ = α + 1:  house ' + fx(houseP, 4), { col: C.vin })}${txt(20, 580, 'spikes to αᵢ² (green) and αᵢ⁴ (lavender)')}</svg></div>
<div class="col" style="width:1020px;gap:20px;">
<p class="lbl a1">1&#8195;Spikes from 0 to αᵢ² and αᵢ⁴: a hedgehog <i>K</i> of 2<i>n</i> spikes.</p>
<p class="lbl a2">2&#8195;√(P₂P₄) has integer coefficients (P₄ ≡ P₂ mod 4) and lives off <i>K</i>.</p>
<p class="lbl a3">3&#8195;Pólya–Bertrandias: if cap <i>K</i> &lt; 1 it is rational, and α is a root of unity. So cap <i>K</i> ≥ 1.</p>
<p class="lbl a3">4&#8195;Dubinin, longest spike R⁴ (R = house): 1 ≤ cap(<i>K</i>)²ⁿ ≤ R⁸ⁿ/4.</p>
<p class="eq a4" style="color:#cfc48a;">R ≥ 2<sup style="font-size:36px;">1/(4n)</sup>, &#8195;n·log R ≥ (log 2)/4 = 0.1733</p>
<p class="a4">${lab('cited: Dimitrov 2019')}</p>
</div>
</div>
<p class="src">explore/DIMITROV-CONSTANT.md §1 table · Dimitrov arXiv 1912.12545 Thm 1, Thm 4, Cor 5 · roots computed in build.js</p>`];
}

// 8 waste: half the spikes are at most R², charged R⁴; reciprocal case: circle roots
{
  const sp = [];
  lehmer.forEach(z => { if (cabs(z) < 0.99) return; const z2 = pw(z, 2), z4 = pw(z, 4);
    sp.push({ a: carg(z4), L: cabs(z4), col: cabs(z4) > 1.01 ? C.long : C.chalk2, w: 6 }); sp.push({ a: carg(z2), L: cabs(z2), col: cabs(z2) > 1.01 ? C.short : C.chalk2, w: 6 }); });
  const R4 = houseL ** 4;
  const ghost = sp.map(s => ({ a: s.a, L: R4, col: C.f, w: 2, dash: '6 8' }));
  S.waste = ['std', `
<p class="step">The loss · what the longest-spike bound throws away</p>
<h2>Every spike is charged at the longest length, R⁴</h2>
<div class="split" style="gap:56px;">
<div class="panel a2"><svg aria-label="Lehmer's polynomial, degree ten: eight conjugates lie on the unit circle, so sixteen of the spikes to squares and fourth powers have length exactly 1 (grey); two real spikes are longer; dashed orange, the length R to the fourth that Dubinin's bound charges every spike" width="580" height="580" viewBox="0 0 580 580" xmlns="http://www.w3.org/2000/svg">
${hedge(ghost, 290, 290, 128, false)}${hedge(sp, 290, 290, 128)}${txt(16, 36, 'Lehmer’s polynomial: ' + onCircle + ' of 10 roots on |z| = 1', { col: C.vin })}${txt(16, 568, 'dashed: R⁴ = ' + fx(R4, 3) + ', charged to every spike', { col: C.f })}</svg></div>
<div class="col" style="width:1000px;">
<p class="lbl a1">Half of Dimitrov’s spikes go to αᵢ², so they are at most R², not R⁴.</p>
<p class="lbl a2">For reciprocal α (1/α is also a conjugate), roots on the unit circle give spikes of length exactly 1.</p>
<p class="lbl a3">Dubinin’s bound charges all of them as R⁴. A bound that counts each spike’s own length can only do better.</p>
<p class="cap a4">That gap is where all of this project’s hedgehog work lives.</p>
</div>
</div>
<p class="src">explore/DIMITROV-CONSTANT.md Verdict 1–2, §3 · Lehmer roots computed in build.js</p>`];
}

// 9 Conjecture A + Dubinin's exercise
{
  const four = [[0.15, 2.1], [1.2, 2.1], [2.75, 1.0], [4.3, 1.0]].map(([a, L]) => ({ a, L, col: L > 2 ? C.long : C.short, w: 7 }));
  const cross = [[0, 2.1], [Math.PI / 2, 1.0], [Math.PI, 2.1], [3 * Math.PI / 2, 1.0]].map(([a, L]) => ({ a, L, col: L > 2 ? C.long : C.short, w: 7 }));
  S.conja = ['std', `
<p class="step">The open problem · Conjecture A</p>
<h2>Is the alternating star always the worst case?</h2>
<div class="split" style="gap:48px;">
<div class="panel a2"><svg aria-label="Left, four spikes in arbitrary directions, two long and two short; right, the alternating cross with the same lengths. The conjecture says the left one never has larger capacity" width="620" height="360" viewBox="0 0 620 360" xmlns="http://www.w3.org/2000/svg">
${hedge(four, 155, 175, 62)}${hedge(cross, 465, 175, 62)}${txt(400, 345, '≥ ?', { col: C.hl, size: 34 })}${txt(155, 345, 'any directions', { anchor: 'middle' })}${txt(465, 30, 'alternating cross', { anchor: 'middle' })}</svg></div>
<div class="col" style="width:1000px;gap:22px;">
<p class="eq a1" style="font-size:52px;">cap(<i>K</i>)ⁿ ≤ (<i class="vlong">a</i>ⁿ + <i class="vshort">b</i>ⁿ)/4 &#8195;?</p>
<p class="lbl a2">In Dimitrov’s argument (a = R⁴, b = R²) it would give n·log house ≥ 0.2228, up from 0.1733.</p>
<p class="cap a3">Dubinin’s own book asks the four-spike case: Exercise 4.4(7), pp. 120–121, with no answer given. Read on 8 Dec 2026.</p>
<p class="cap a3">Proved here for special shapes: one spike of each length; directions on a regular 2n-gon; opposite spikes with equal harmonic measure. Checked by computer outside a tube around the alternating crosses.</p>
<p class="a4">${lab('open conjecture', 'open')} ${lab('two proof attempts failed')}</p>
</div>
</div>
<p class="src">explore/DIMITROV-CONSTANT.md §2 · explore/DUBININ-SOURCES-2.md Verdict 1 · explore/TWO-LENGTH-PROOF.md · explore/DUBININ-EXERCISE.md Verdict</p>`];
}

// 10 Theorem J with m(ρ)
{
  const ch = chart({ W: 700, H: 520, x0: 0, x1: 1, y0: 0, y1: 2.4, xt: [[0, '0'], [0.5, '½'], [1, '1']], yt: [[0, '0'], [1, '1'], [2, '2']], xl: 'ρ', yl: 'm(ρ)',
    series: [{ f: m, col: C.main, w: 6, cls: 'd1' }],
    extra: (X, Y) => `<circle cx="${X(1)}" cy="${Y(mPi)}" r="10" fill="${C.hl}"/>` + txt(X(1) - 16, Y(mPi) - 22, 'm(1) = π log 2', { col: C.hl, anchor: 'end' }),
    aria: 'Graph of m of rho, twice the integral of arcsine s over s from 0 to rho, for rho from 0 to 1: it rises almost linearly and steepens near 1, ending at pi log 2, about 2.18' });
  S.theoremj = ['std', `
<p class="step">This project · Theorem J</p>
<h2>Theorem J: every spike is charged at its own length</h2>
<div class="split" style="gap:56px;">
<div class="panel a2">${ch}</div>
<div class="col" style="width:900px;">
<p class="eq a1" style="font-size:50px;">2π·log(λ/(λ − 1)) ≤ (1/n)·Σ<sub>k</sub> m(<i class="vin">M<sub>k</sub></i>/λ)</p>
<p class="lbl a2">m(ρ) = ∫₀<sup>ρ</sup> (2/s)·arcsin s ds; <i class="vin">M<sub>k</sub></i> = the peak over arc k = length of spike k (capacity scaled to 1); every λ above the largest peak.</p>
<p class="cap a3">All peaks equal gives back Dubinin’s bound. The proof refines fedja’s Jensen-formula argument (MathOverflow, 2011) with a layer-cake lemma on each arc.</p>
<p class="a4">${lab('ours, new', 'ours')} ${lab('Lean, single kernel')}</p>
<p class="cap a4">Lean: theorem_J, no sorry, standard axioms, comparator PASS. The same session wrote the statement and the proof.</p>
</div>
</div>
<p class="src">RESULTS.md row 1 · explore/SN-ATTEMPT.md §3.1–3.2 · lean/THEOREM-J-LEG.md · m computed in build.js (m(1) = ${fx(mPi, 4)})</p>`];
}

// 11 two-length: Dubinin flat, J2, Conjecture A
{
  const ch = chart({ W: 900, H: 560, x0: 0, x1: 1, y0: 0.2, y1: 0.55, xt: [[0, '0'], [0.5, '½'], [1, '1']], yt: [[0.25, '¼'], [0.5, '½']], xl: 'r = (b/a)ⁿ', yl: 'bound on cap(K)ⁿ / aⁿ',
    series: [
      { f: () => 0.5, col: C.hl, w: 5, label: [0.62, 0.515, 'Dubinin: ½'], cls: 'd1' },
      { f: J2, col: C.main, w: 6, label: [0.08, 0.43, 'two-length, from Theorem J'], cls: 'd2' },
      { f: r => (1 + r) / 4, col: C.chalk2, w: 4, dash: '12 10', label: [0.42, 0.3, 'Conjecture A: (1 + r)/4, open'], cls: 'd3' }],
    aria: 'Chart of the bound on capacity to the n over a to the n, against r equals b over a to the n: Dubinin stays flat at one half; the two-length inequality from Theorem J falls from one half at r equals 1 to about 0.293 at r equals 0; the dashed conjectured sharp line falls from one half to one quarter' });
  S.twolength = ['std', `
<p class="step">Consequence · the two-length Dubinin inequality</p>
<h2>With short spikes, the bound now drops below Dubinin’s</h2>
<div class="split" style="gap:48px;">
<div class="panel a2">${ch}</div>
<div class="col" style="width:700px;">
<p class="eq a1" style="font-size:44px;">cap(<i>K</i>)ⁿ ≤ <i class="vlong">a</i>ⁿ(1 − 1/E),<br>E = √2·e<sup style="font-size:30px;">m(r)/(2π)</sup></p>
<p class="lbl a2">n spikes ≤ a, n spikes ≤ b, any directions. Equal to Dubinin at r = 1, strictly below for r &lt; 1.</p>
<p class="cap a3">Still above the conjectured line: it does not settle Dubinin’s exercise. At r = 0: ${fx(J2(0), 3)} against ¼.</p>
<p class="a4">${lab('ours, new', 'ours')} ${lab('proved on paper, AI-refereed')}</p>
</div>
</div>
<p class="src">RESULTS.md row 4 · explore/SN-ATTEMPT.md §3.3 (Cor J2) · explore/DUBININ-SOURCES-2.md Verdict 1 · curves computed in build.js</p>`];
}

// 12 convexity: two opposite spikes, exact log-sum-exp
{
  const f = s => Math.log(Math.exp(s) + 1) - Math.log(4);
  const ch = chart({ W: 820, H: 540, x0: -3, x1: 3, y0: -1.5, y1: 2, xt: [[-3, '−3'], [0, '0'], [3, '3']], yt: [[-1, '−1'], [0, '0'], [1, '1'], [2, '2']], xl: 's = log a', yl: 'log cap',
    series: [{ f, col: C.main, w: 6, cls: 'd1' }, { pts: [[-2.5, f(-2.5)], [2.5, f(2.5)]], col: C.hl, w: 3, dash: '10 8', cls: 'd2' }],
    extra: (X, Y) => `<g class="d2"><circle cx="${X(-2.5)}" cy="${Y(f(-2.5))}" r="8" fill="${C.hl}"/><circle cx="${X(2.5)}" cy="${Y(f(2.5))}" r="8" fill="${C.hl}"/>${txt(X(-2.8), Y(0.5), 'chord above the curve', { col: C.hl })}</g>`,
    aria: 'Two opposite spikes of lengths e to the s and 1 form a segment, so log capacity is log of e to the s plus 1, minus log 4: a convex curve, below its dashed chord between s equals minus 2.5 and 2.5' });
  S.convex = ['std', `
<p class="step">Another lemma · convexity</p>
<h2>Log capacity is convex in the logs of the spike lengths</h2>
<div class="split" style="gap:56px;">
<div class="panel a2">${ch}</div>
<div class="col" style="width:780px;">
<p class="lbl a1">Fix the directions; write each length as eˢ. Then log cap is a convex function of (s₁, …, s<sub>N</sub>), increasing, and moves by t when every sⱼ moves by t.</p>
<p class="cap a2">Simplest case, exact: spikes eˢ and 1 pointing opposite make a segment of length eˢ + 1, so log cap = log(eˢ + 1) − log 4.</p>
<p class="cap a3">Use: between the all-equal star (Dubinin) and a stretched one, the chord bounds every hedgehog in between.</p>
<p class="a4">${lab('ours, new (a specialist may know it)', 'ours')} ${lab('proved on paper, AI-refereed')}</p>
</div>
</div>
<p class="src">RESULTS.md row 5 · explore/PROVABLE-GAIN.md Thm 2.2 · curve computed in build.js</p>`];
}

// 13 reciprocal + Theorem K
{
  const K = [[0.5, 0.379], [0.1, 0.629], [0.01, 1.170], [1e-4, 2.333]];
  const ch = chart({ W: 820, H: 520, x0: 0, x1: 10, y0: 0, y1: 2.6, xt: [[Math.log(2), '½'], [Math.log(10), '0.1'], [Math.log(100), '0.01'], [Math.log(1e4), '10⁻⁴']], yt: [[0, '0'], [1, '1'], [2, '2']], xl: 'κ (log scale)', yl: 'n·log house ≥',
    series: [{ f: x => 0.25 * (x + Math.log(Math.PI - 2)), col: C.chalk2, w: 3, dash: '10 8', label: [0.4, 2.2, 'dashed: ¼·log((π − 2)/κ)', 'start'], cls: 'd1' },
      { pts: K.map(([k, c]) => [Math.log(1 / k), c]), col: C.main, dots: true, cls: 'd2' }],
    extra: (X, Y) => `<line x1="${X(0)}" y1="${Y(0.1733)}" x2="${X(10)}" y2="${Y(0.1733)}" stroke="${C.hl}" stroke-width="3"/>` + txt(X(9.8), Y(0.1733) - 12, 'Dimitrov 0.1733', { col: C.hl, anchor: 'end' }) + K.map(([k, c], i) => txt(X(Math.log(1 / k)) + (i === 3 ? -14 : 16), Y(c) + (i === 3 || i === 0 ? -18 : 34), c.toFixed(3), { col: C.main, anchor: i === 3 ? 'end' : 'start', cls: 'd2' })).join(''),
    aria: 'Theorem K: the certified bound c of kappa at kappa one half, 0.1, 0.01 and 10 to the minus 4 is 0.379, 0.629, 1.170 and 2.333, following the dashed asymptote one quarter log of pi minus 2 over kappa; Dimitrov constant 0.1733 drawn flat' });
  S.reciprocal = ['std', `
<p class="step">This project · reciprocal numbers, from Theorem J</p>
<h2>Reciprocal numbers: 0.3794, and Theorem K</h2>
<div class="split" style="gap:48px;">
<div class="panel a2">${ch}</div>
<div class="col" style="width:760px;">
<p class="lbl a1">Circle roots charged at length 1, inside Theorem J.</p>
<p class="eq a2" style="font-size:48px;">n·log house(α) ≥ 0.3794</p>
<p class="cap a2">for every reciprocal α that is not a root of unity (Dimitrov: 0.1733; shou, Nov 2026, unrefereed: 0.3723).</p>
<p class="lbl a3"><b style="font-weight:400;color:#cfc48a;">Theorem K</b>: if only a share κ of the conjugates leave the circle, the bound grows like ¼·log(1/κ).</p>
<p class="a4">${lab('ours, new', 'ours')} ${lab('proved given J')}</p>
<p class="cap a4">0.3794: AI-refereed. Theorem K: numerical checks, no referee.</p>
</div>
</div>
<p class="src">RESULTS.md rows 2–3 · explore/KAPPA-BOUND.md Verdict, §3 · Salem case (κ = 1/n) gives nothing new: KAPPA-BOUND Verdict 2</p>`];
}

// 14 ladder of constants
{
  const rows = [
    ['Dimitrov 2019: Dubinin’s bound', 0.1733, C.hl, 'all α', 'cited'],
    ['Ours: Theorem J, hedgehog only', 0.2114, C.chalk2, 'all α', 'beaten'],
    ['Conjecture A (the open problem)', 0.2228, C.chalk2, 'all α', 'open'],
    ['Smyth: non-reciprocal α', 0.2812, C.f, 'non-recip.', 'cited'],
    ['He Qijun, Nov 2026', 0.3466, C.f, 'non-recip.', 'not ours · Lean (ours)'],
    ['shou, Nov 2026', 0.3723, C.f, 'reciprocal', 'not ours'],
    ['Ours: Theorem J + circle roots', 0.3794, C.main, 'reciprocal', 'ours · AI-refereed'],
    ['Pritsker: no roots on the circle', 0.4407, C.f, 'no circle roots', 'cited']];
  const W = 1664, rh = 62, L = 520, sc = 1700;
  let g = '';
  rows.forEach(([name, v, col, cls, st], i) => { const y = 20 + i * rh;
    g += `<g class="d${i + 1}">` + txt(L - 20, y + 36, name, { anchor: 'end', col: C.chalk, size: 30 }) + `<rect x="${L}" y="${y + 8}" width="${r1(v * sc)}" height="38" fill="${col}" opacity="${col === C.chalk2 ? 0.55 : 0.9}"/>` +
      txt(L + v * sc + 14, y + 37, v.toFixed(4), { col: C.chalk, size: 30 }) + txt(L + v * sc + 130, y + 36, cls + ' · ' + st, { size: 22 }) + '</g>'; });
  const xd = L + lg2 / 2 * sc;
  g = `<line class="d9" x1="${r1(xd)}" y1="10" x2="${r1(xd)}" y2="${20 + rows.length * rh}" stroke="${C.t}" stroke-width="3" stroke-dasharray="8 6"/>` + txt(xd, 20 + rows.length * rh + 30, '(log 2)/2 = 0.3466 = 2 × Dimitrov', { col: C.t, anchor: 'middle', cls: 'd9' }) + g;
  S.ladder = ['std', `
<p class="step">Where every constant stands · n·log house(α) ≥ c</p>
<h2>The ladder of constants</h2>
<svg class="a2" aria-label="Horizontal bars of the constants c in n log house at least c: Dimitrov 0.1733; ours, Theorem J hedgehog-only 0.2114, beaten; Conjecture A 0.2228, open; Smyth non-reciprocal 0.2812; He Qijun 0.3466; shou 0.3723; ours reciprocal 0.3794; Pritsker, reciprocal with no circle roots, 0.4407; a dashed line at log 2 over 2, twice Dimitrov's constant" width="${W}" height="${30 + rows.length * rh + 40}" viewBox="0 0 ${W} ${30 + rows.length * rh + 40}" xmlns="http://www.w3.org/2000/svg">${g}</svg>
<p class="cap a4">Orange: not ours. Blue: ours. Grey: beaten or open. Each class of α has its own constant; the bound for all α is the smallest that applies.</p>
<p class="src">RESULTS.md · explore/SN-ATTEMPT.md §3.4 · explore/DIMITROV-CONSTANT.md Verdict 2 · explore/PREPRINTS-CHECK.md Verdict · explore/KAPPA-BOUND.md</p>`];
}

// 15 doubled: the case split
S.doubled = ['std', `
<p class="step">The doubled Dimitrov constant</p>
<h2>(log 2)/2 for every α: three cases, three bounds</h2>
<table class="tbl tight a2" style="width:1664px;">
<tr><th class="l" style="width:520px;">case of α (not a root of unity)</th><th class="l">bound on n·log house(α)</th><th class="l">whose</th></tr>
<tr><td class="l">not a unit: |norm| ≥ 2</td><td class="l">log 2 = 0.6931</td><td class="l">classical</td></tr>
<tr><td class="l">unit, not reciprocal</td><td class="l"><span class="hl">(log 2)/2 = 0.3466</span></td><td class="l">He Qijun, Nov 2026: a product inequality, no hedgehog</td></tr>
<tr><td class="l">reciprocal</td><td class="l">0.3723 (shou) · 0.3794 (ours)</td><td class="l">shou, Nov 2026 · ours, from Theorem J</td></tr>
</table>
<p class="eq a3" style="color:#7ee07e;font-size:52px;">n·log house(α) ≥ (log 2)/2 = 0.3466 = 2 × (log 2)/4</p>
<div class="split a4" style="gap:40px;">
<p class="cap" style="width:1000px;color:#ece9e2;">He + shou proved it first, in two unrefereed preprints. Ours is a second route: our reciprocal bound in place of shou’s.</p>
<p>${lab('known: not ours first', 'not')}<br>${lab('ours: second route, AI-refereed', 'ours')}</p>
</div>
<p class="src">RESULTS.md row 7 · FINDINGS F371 · explore/PREPRINTS-CHECK.md Verdict, §1–2 · non-units: house(α)ⁿ ≥ |N(α)|</p>`];

// 16 Lean status
{
  const bars = [['Theorem J (ours)', 1, 'theorem_J: no sorry, comparator PASS', C.main],
    ['He Qijun’s inequality and the non-reciprocal bound', 1, '618 lines, no sorry, comparator PASS', C.f],
    ['Assembly: house_ge_doubled', 44 / 76, '44 of 76 ported files build; not proved', C.chalk2]];
  let g = '';
  bars.forEach(([name, frac, note, col], i) => { const y = 10 + i * 150;
    g += `<g class="d${i + 1}">` + txt(0, y + 30, name, { col: C.chalk, size: 36 }) + `<rect x="0" y="${y + 50}" width="1100" height="44" fill="none" stroke="${C.axis}" stroke-width="2"/><rect x="0" y="${y + 50}" width="${r1(1100 * frac)}" height="44" fill="${col}" opacity="0.85"/>` +
      txt(1130, y + 82, note, { size: 28 }) + '</g>'; });
  S.lean = ['std', `
<p class="step">Machine checking · Lean 4</p>
<h2>Two legs checked in Lean; the join stopped part-way</h2>
<svg class="a2" aria-label="Three progress bars: Theorem J in Lean, complete; He Qijun's inequality and the non-reciprocal bound in Lean, 618 lines, complete; the assembly of the doubled constant, 44 of 76 ported files build, not proved" width="1664" height="470" viewBox="0 0 1664 470" xmlns="http://www.w3.org/2000/svg">${g}</svg>
<p class="lbl a3" style="width:1500px;">The statement house_ge_doubled is frozen. Proving it needs the rest of the public Dimitrov proof ported, then Theorem J joined to it.</p>
<p class="cap a4">Single kernel only: no multi-kernel replay has been run. A finished assembly would be the first end-to-end machine check of the doubled constant.</p>
<p class="src">lean/THEOREM-J-LEG.md · lean/HE-LEG.md · lean/ASSEMBLY.md · RESULTS.md row 7 · board/METRICS.md §3</p>`];
}

// 17 honest
S.honest = ['std', `
<p class="step">Honest labels · board/METRICS.md levels</p>
<h2>What is Dubinin’s, what is ours, how far it is checked</h2>
<table class="tbl a2 tight hon" style="width:1664px;">
<tr><th class="l" style="width:720px;">claim</th><th class="l" style="width:440px;">whose</th><th class="l">proof level</th></tr>
<tr><td class="l">Hedgehog bound: capacity from the longest spike</td><td class="l">Dubinin (cited)</td><td class="l">published</td></tr>
<tr><td class="l">(log 2)/4 for every α</td><td class="l">Dimitrov 2019 (cited)</td><td class="l">published</td></tr>
<tr><td class="l">Conjecture A, two lengths, 0.2228; Dubinin’s Exercise 4.4(7)</td><td class="l">question in Dubinin’s book</td><td class="l">conjecture: open, special cases proved</td></tr>
<tr><td class="l">Theorem J, multi-length hedgehog inequality</td><td class="l"><span class="vin">ours, new</span></td><td class="l">Lean, single kernel</td></tr>
<tr><td class="l">Two-length Dubinin inequality</td><td class="l"><span class="vin">ours, new</span></td><td class="l">proved on paper, AI-refereed</td></tr>
<tr><td class="l">Log capacity convex in log lengths</td><td class="l"><span class="vin">ours, may be known</span></td><td class="l">proved on paper, AI-refereed</td></tr>
<tr><td class="l">Reciprocal bound 0.3794</td><td class="l"><span class="vin">ours, new</span></td><td class="l">proved given J, AI-refereed</td></tr>
<tr><td class="l">Theorem K, growth ¼·log(1/κ)</td><td class="l"><span class="vin">ours, new</span></td><td class="l">proved given J; numerical checks; no referee</td></tr>
<tr><td class="l">He Qijun’s product inequality, 0.3466 non-reciprocal</td><td class="l">He (not ours)</td><td class="l">Lean, single kernel (our check)</td></tr>
<tr><td class="l">Doubled constant (log 2)/2 for every α</td><td class="l">He + shou first; ours a second route</td><td class="l">proved on paper; Lean assembly unfinished</td></tr>
</table>
<p class="src">No human mathematician has checked any of this. · RESULTS.md · board/METRICS.md · ours: blue</p>`];

// 18 recap
S.recap = ['std', `
<p class="step">Recap</p>
<h2>One inequality about stars, and what hangs from it</h2>
<div class="col" style="gap:18px;">
<p class="cap a1">Dubinin: a hedgehog’s capacity is at most what its longest spike allows.</p>
<p class="cap a1">Dimitrov: conjugates make a hedgehog of capacity at least 1, so the house is at least 2<sup>1/(4n)</sup>.</p>
<p class="cap a2">Ours: Theorem J counts every spike’s own length (Lean); from it, two lengths, convexity, 0.3794 and Theorem K.</p>
<p class="cap a2">The doubled constant (log 2)/2: proved first by He and shou; ours is a second route, half checked in Lean.</p>
</div>
<p class="q a4" style="font-size:52px;text-align:left;width:1500px;color:#cfc48a;">Open: is the alternating star always the worst case? Dubinin asked; nobody has answered.</p>
<p class="src">RESULTS.md · explore/DUBININ-EXERCISE.md · No human mathematician has checked any of this.</p>`];

const order = ['cover', 'hook', 'who', 'capacity', 'bound', 'alternating', 'dimitrov', 'waste', 'conja', 'theoremj', 'twolength', 'convex', 'reciprocal', 'ladder', 'doubled', 'lean', 'honest', 'recap'];
for (const id of order) {
  const [cls, inner] = S[id];
  const f = path.join(dir, id + '.html');
  let keep = '';
  if (fs.existsSync(f)) { const old = fs.readFileSync(f, 'utf8'); const mm = old.match(/(<img class="vo"[^>]*>\n?)?(<aside>[\s\S]*<\/aside>\n?)?\s*<\/section>\s*$/); if (mm) keep = (mm[1] || '') + (mm[2] || ''); }
  const bg = /paper/.test(cls) ? '#efe7d6' : /hook/.test(cls) ? '#11171d' : '#222222';
  fs.writeFileSync(f, `<section id="${id}" class="${cls}" style="background:${bg};" data-transition="fade">${inner}\n${keep}</section>\n`);
  const kb = Buffer.byteLength(fs.readFileSync(f)) / 1024; if (kb > 50) console.warn(id, 'large', kb.toFixed(1), 'KB');
}
const dj = path.join(__dirname, 'project', 'deck.json');
const d = JSON.parse(fs.readFileSync(dj, 'utf8'));
d.order = order;
d.sections = {
  s1: { description: 'Who Dubinin is, and what capacity measures.', start: 'cover' },
  s2: { description: 'Dubinin’s hedgehog bound and how Dimitrov turned it into (log 2)/4.', start: 'bound' },
  s3: { description: 'The open two-length question and Theorem J, with its corollaries.', start: 'conja' },
  s4: { description: 'From Theorem J to the doubled Dimitrov constant, and how far Lean has checked it.', start: 'reciprocal' },
  s5: { description: 'Honest labels and recap.', start: 'honest' },
};
fs.writeFileSync(dj, JSON.stringify(d));
console.log('built', order.length, 'slides');
console.log('plastic house', houseP.toFixed(6), 'n log =', (3 * Math.log(houseP)).toFixed(4), '| Lehmer house', houseL.toFixed(6), 'on circle', onCircle);
console.log('m(1)', mPi.toFixed(6), 'pi log2', (Math.PI * lg2).toFixed(6), '| J2(0)', J2(0).toFixed(4), '1-1/sqrt2', (1 - Math.SQRT1_2).toFixed(4), '| J2(1)', J2(1).toFixed(6));
console.log('fekete', fek.map(x => x.toFixed(3)).join(' '));
console.log('K asymptote check', [0.5, 0.1, 0.01, 1e-4].map(k => (0.25 * Math.log((Math.PI - 2) / k)).toFixed(3)).join(' '));
console.log('conjA c', (0.5 * Math.log((Math.sqrt(17) - 1) / 2)).toFixed(5), 'dimitrov', (lg2 / 4).toFixed(5), 'doubled', (lg2 / 2).toFixed(5));
