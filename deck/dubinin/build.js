// Builds project/slides/*.html and project/deck.css for the remade "Dubinin's hedgehog bound" deck (2026-12-10).
// One idea per slide; every picture is drawn here from computed data (roots by Durand–Kerner, Fekete points as
// Gauss–Lobatto nodes, m(ρ) by Simpson, equal-voltage curves of a strip as confocal ellipses, the two-length and
// convexity curves, Theorem K's asymptote). Parts of each picture arrive when the voice names them: cue marks {n} in
// deck/NARRATION-DUBININ.md, turned into seconds with the sentence times kokoro-lex-wav.mjs wrote (<clips>/<id>.times.json).
// Usage: node build.js <clipsDir> [wip]     ("wip" puts the construction mark on the cover)
// Voice tiles and speaker notes are added afterwards by ../voiceover/attach.js (this script keeps existing ones).
// Old version of the deck: build-v1.js, deck-v1.css. Why it was remade: ../DUBININ-REMAKE.md.
const fs = require('fs'), path = require('path');
const clips = process.argv[2], wip = process.argv[3] === 'wip';
const dir = path.join(__dirname, 'project', 'slides');

// ---------- colours (Maths Video tokens) ----------
const C = { chalk: '#ece9e2', chalk2: '#a9a59c', axis: '#8c8a84', grid: '#30363d', vin: '#b4d8f0', curve: '#e4a884',
  hl: '#cfc48a', t: '#7ee07e', f: '#f0a050', main: '#24e4e4', long: '#d8b4f0', short: '#90f090', plane: '#11171d',
  q: '#f59a3c', ink: '#2a2620', ink2: '#5e574b', pLong: '#7a4fa0', pShort: '#2c7a2f', pQ: '#b35a00' };
const r1 = v => Math.round(v * 10) / 10;
const deg = a => a * 180 / Math.PI;

// ---------- maths ----------
const cm = (a, b) => [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]];
const cd = (a, b) => { const q = b[0] * b[0] + b[1] * b[1]; return [(a[0] * b[0] + a[1] * b[1]) / q, (a[1] * b[0] - a[0] * b[1]) / q]; };
const cabs = a => Math.hypot(a[0], a[1]);
const carg = a => Math.atan2(a[1], a[0]);
function roots(co) { // monic, coefficients high to low (Durand–Kerner)
  const n = co.length - 1; let z = Array.from({ length: n }, (_, k) => { const r = 1.05, t = 2 * Math.PI * k / n + 0.4; return [r * Math.cos(t), r * Math.sin(t)]; });
  const P = x => co.reduce((acc, c) => [acc[0] * x[0] - acc[1] * x[1] + c, acc[0] * x[1] + acc[1] * x[0]], [0, 0]);
  for (let it = 0; it < 2000; it++) { let mv = 0;
    z = z.map((zi, i) => { let den = [1, 0]; z.forEach((zj, j) => { if (j !== i) den = cm(den, [zi[0] - zj[0], zi[1] - zj[1]]); });
      const d = cd(P(zi), den); mv = Math.max(mv, cabs(d)); return [zi[0] - d[0], zi[1] - d[1]]; });
    if (mv < 1e-15) break; }
  return z;
}
const pw = (z, k) => { let r = [1, 0]; for (let i = 0; i < k; i++) r = cm(r, z); return r; };
function m(rho) { const N = 2000, h = rho / N; let s = 0; // m(ρ) = 2 ∫_0^ρ arcsin(s)/s ds
  for (let i = 0; i <= N; i++) { const x = i * h, g = x === 0 ? 1 : Math.asin(Math.min(1, x)) / x; s += (i === 0 || i === N ? 1 : i % 2 ? 4 : 2) * g; }
  return 2 * s * h / 3; }
function lobatto(N) { const n = N - 1, xs = [-1, 1]; // Fekete points of [-1,1] = Gauss–Lobatto nodes
  const leg = x => { let p0 = 1, p1 = x; for (let k = 2; k <= n; k++) { const p2 = ((2 * k - 1) * x * p1 - (k - 1) * p0) / k; p0 = p1; p1 = p2; } return [p1, p0]; };
  for (let j = 1; j < n; j++) { let x = -Math.cos(Math.PI * j / n);
    for (let it = 0; it < 100; it++) { const [pn, pm] = leg(x); const d1 = n * (pm - x * pn) / (1 - x * x);
      const d2 = (2 * x * d1 - n * (n + 1) * pn) / (1 - x * x); const dx = d1 / d2; x -= dx; if (Math.abs(dx) < 1e-15) break; }
    xs.push(x); }
  return xs.sort((a, b) => a - b); }

const plastic = roots([1, 0, -1, -1]);                         // x³ − x − 1
const lehmer = roots([1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]);  // Lehmer's polynomial
const houseP = Math.max(...plastic.map(cabs)), houseL = Math.max(...lehmer.map(cabs));
const onCircle = lehmer.filter(z => Math.abs(cabs(z) - 1) < 1e-9).length;
const fek = lobatto(12), lg2 = Math.log(2);
const J2 = r => 1 - 1 / (Math.SQRT2 * Math.exp(m(r) / (2 * Math.PI)));

// ---------- cue times ----------
let CUR = '';
const cueOff = clips && fs.existsSync(path.join(clips, 'cues.json')) ? JSON.parse(fs.readFileSync(path.join(clips, 'cues.json'), 'utf8')) : {};
const timesOf = {};
function cue(k, plus = 0) { // seconds after the slide appears at which the voice reaches cue k
  const id = CUR, off = (cueOff[id] || [])[k - 1];
  if (off === undefined) throw new Error(`${id}: no cue ${k}`);
  if (!timesOf[id]) { const f = path.join(clips, id + '.times.json'); timesOf[id] = fs.existsSync(f) ? JSON.parse(fs.readFileSync(f, 'utf8')) : null; }
  const T = timesOf[id]; let t;
  if (!T) t = off / 13; // estimate: 13 characters a second
  else { const text = fs.readFileSync(path.join(clips, id + '.tts.txt'), 'utf8'); let pos = 0; const st = [];
    T.sentences.forEach((s, i) => { const j = text.indexOf(s.text.trim().slice(0, 12), pos); st.push(j < 0 ? pos : j); pos = (j < 0 ? pos : j) + 1; });
    let i = 0; while (i + 1 < st.length && st[i + 1] <= off) i++;
    const end = i + 1 < T.sentences.length ? T.sentences[i + 1].start - 0.8 : T.total - 0.5, len = (i + 1 < st.length ? st[i + 1] : text.length) - st[i];
    t = T.sentences[i].start + (end - T.sentences[i].start) * Math.max(0, off - st[i]) / Math.max(1, len); }
  return Math.max(0.2, +(t - 0.15 + plus).toFixed(2));
}
const fade = (t, d = 900) => `fade ${d}ms ease-out ${t}s both`;
const rise = (t, d = 900) => `rise ${d}ms cubic-bezier(.2,.8,.2,1) ${t}s both`;
const growA = (t, d = 1300) => `grow ${d}ms cubic-bezier(.2,.8,.2,1) ${t}s both`;
let K = '', kN = 0; // generated keyframes
function kf(body) { const n = `k${++kN}`; K += `@keyframes ${n} { ${body} }\n`; return n; }

// ---------- drawing helpers (slide coordinates, px) ----------
const svg = (inner, x, y, w, h, label, anim = '', extra = '') =>
  `<svg class="ly" aria-label="${label}" style="left:${r1(x)}px;top:${r1(y)}px;${anim ? `animation:${anim};` : ''}${extra}" width="${r1(w)}" height="${r1(h)}" viewBox="0 0 ${r1(w)} ${r1(h)}" xmlns="http://www.w3.org/2000/svg">${inner}</svg>`;
const tag = (text, x, y, w, o = {}) =>
  `<p class="tg${o.cls ? ' ' + o.cls : ''}" style="left:${r1(x)}px;top:${r1(y)}px;width:${w}px;${o.size ? `font-size:${o.size}px;` : ''}${o.col ? `color:${o.col};` : ''}${o.align ? `text-align:${o.align};` : ''}${o.anim ? `animation:${o.anim};` : ''}">${text}</p>`;
const line = (x1, y1, x2, y2, col, w = 6, dash = '', extra = '') => `<line x1="${r1(x1)}" y1="${r1(y1)}" x2="${r1(x2)}" y2="${r1(y2)}" stroke="${col}" stroke-width="${w}" stroke-linecap="round"${dash ? ` stroke-dasharray="${dash}"` : ''}${extra}/>`;
const dot = (x, y, r, col, extra = '') => `<circle cx="${r1(x)}" cy="${r1(y)}" r="${r}" fill="${col}"${extra}/>`;
const ring = (x, y, r, col, w = 2, dash = '') => `<circle cx="${r1(x)}" cy="${r1(y)}" r="${r1(r)}" fill="none" stroke="${col}" stroke-width="${w}"${dash ? ` stroke-dasharray="${dash}"` : ''}/>`;
// a square layer centred on (cx, cy) holding one spike of length len px at angle a (rad, maths convention)
function spikeLayer(cx, cy, a, len, col, w, label, anim, dash = '') {
  const h = len + w + 4, s = 2 * h;
  return svg(line(h, h, h + len * Math.cos(a), h - len * Math.sin(a), col, w, dash), cx - h, cy - h, s, s, label, anim);
}
// a plane: dark panel with the unit circle and the real axis
function planeLayer(cx, cy, S, w, h, o = {}) {
  let g = `<rect x="0" y="0" width="${w}" height="${h}" rx="4" fill="${C.plane}"/>`;
  const X = w / 2, Y = h / 2;
  g += line(12, Y, w - 12, Y, C.grid, 2) + line(X, 12, X, h - 12, C.grid, 2);
  if (o.circle !== false) g += ring(X, Y, S, C.axis, 2.5, '6 8');
  return svg(g, cx - w / 2, cy - h / 2, w, h, o.label || 'The plane, with the unit circle dashed', o.anim || '');
}
const src = s => `<p class="src">${s}</p>`;

// ---------- slides ----------
const S = {}; // id -> {cls, step, title, body}
function slide(id, cls, step, title, fn) { CUR = id; S[id] = { cls, step, title, body: fn() }; }

// 1 cover: a hedgehog grows spike by spike; charge appears on it
slide('cover', 'cover', '', '', () => {
  const cx = 1440, cy = 560, Sc = 150;
  const sp = [[0.3, 2.4], [1.05, 1.3], [1.75, 2.1], [2.55, 0.9], [3.3, 2.3], [4.05, 1.1], [4.75, 1.7], [5.55, 1.4]];
  let g = '';
  sp.forEach(([a, L], i) => { g += spikeLayer(cx, cy, a, L * Sc, L > 2 ? C.long : C.short, 8, `Spike ${i + 1} of a hedgehog`, growA(cue(2, i * 0.35))); });
  let q = ''; // charge: points crowding toward the tips (Fekete points of each spike, upper half)
  sp.forEach(([a, L]) => fek.filter(x => x > 0).forEach(x => { const d = L * Sc * (0.08 + 0.92 * x); q += dot(370 + d * Math.cos(a), 370 - d * Math.sin(a), 6, C.q); }));
  const qs = svg(q, cx - 370, cy - 370, 740, 740, 'Orange dots of electric charge on the spikes, crowding toward the tips', fade(cue(3), 1400));
  return `${wip ? '<p class="wip">Being remade: slower, visual, physical. Deck - Dubinin remake, 10 Dec</p>' : ''}
<p class="step a1">Potential theory and whole-number equations · a narrated deck</p>
<h1 class="a1">Dubinin’s hedgehog bound</h1>
${tag('Spikes, electric charge, and a number that will not shrink.', 128, 640, 900, { cls: 'say', col: C.chalk2, anim: fade(cue(3)) })}
${tag('Dubinin · Dimitrov · this project', 128, 760, 900, { cls: 'num', anim: fade(cue(4)) })}
${g}${svg(dot(16, 16, 10, C.chalk), cx - 16, cy - 16, 32, 32, 'The common point of the spikes')}${qs}`;
});

// 2 roots: x³ = x + 1 has one real solution and two in the plane
slide('roots', 'std', 'Equations · their solutions as places', 'Solutions are points in a plane', () => {
  const cx = 620, cy = 630, Sc = 190;
  const P = z => [cx + z[0] * Sc, cy - z[1] * Sc];
  const real = plastic.find(z => Math.abs(z[1]) < 1e-9), cx2 = plastic.filter(z => Math.abs(z[1]) > 1e-9);
  const [rx, ry] = P(real);
  return `${planeLayer(cx, cy, Sc, 920, 560, { anim: fade(0.3) })}
${tag('number line', cx + 300, cy + 10, 200, { size: 26, anim: fade(0.3) })}
${tag('A number whose cube equals itself, plus one', 1180, 380, 600, { cls: 'say', anim: fade(cue(1)) })}
${tag('x × x × x = x + 1', 1180, 540, 600, { cls: 'num', col: C.chalk2, anim: fade(cue(1, 1.5)) })}
${svg(dot(14, 14, 13, C.vin), rx - 14, ry - 14, 28, 28, 'The real solution, 1.3247, on the number line', growA(cue(2)))}
${tag('1.3247', rx - 60, ry - 72, 160, { cls: 'num', col: C.vin, anim: fade(cue(2, 0.6)) })}
${svg(cx2.map(z => dot(P(z)[0] - cx + 460, P(z)[1] - cy + 280, 13, C.vin)).join(''), cx - 460, cy - 280, 920, 560, 'The two other solutions, off the line, at −0.6624 ± 0.5623 i', fade(cue(3), 1200))}
${tag('off the line', P(cx2[0])[0] - 250, P(cx2[0])[1] - 70, 240, { col: C.vin, anim: fade(cue(3, 0.8)) })}
${tag('Wessel 1799 · Argand 1806 · Gauss 1831: numbers drawn as points on a sheet', 1180, 700, 600, { anim: fade(cue(4)) })}
${src('Roots computed in build.js (Durand–Kerner): 1.324718, −0.662359 ± 0.562280 i · history: standard')}`;
});

// 3 conjugate: the three points are one team
slide('conjugate', 'std', 'Words · conjugate', 'Conjugates: yoked together', () => {
  const cx = 620, cy = 630, Sc = 190, P = z => [cx + z[0] * Sc, cy - z[1] * Sc];
  const pts = plastic.map(P);
  const tri = `<polygon points="${pts.map(([x, y]) => `${r1(x - cx + 460)},${r1(y - cy + 280)}`).join(' ')}" fill="${C.vin}" fill-opacity="0.08" stroke="${C.vin}" stroke-width="3" stroke-dasharray="4 8"/>`;
  return `${planeLayer(cx, cy, Sc, 920, 560)}
${svg(pts.map(([x, y]) => dot(x - cx + 460, y - cy + 280, 13, C.vin)).join(''), cx - 460, cy - 280, 920, 560, 'The three solutions of x³ = x + 1')}
${tag('conjugates', pts[0][0] - 80, pts[0][1] + 30, 260, { col: C.vin, anim: fade(cue(1)) })}
${tag('<b>conjugate</b>: Latin <i>con-</i>, together, + <i>iugum</i>, yoke', 1180, 400, 600, { cls: 'ety', anim: fade(cue(2)) })}
${svg(tri, cx - 460, cy - 280, 920, 560, 'A dashed yoke joining the three points', fade(cue(3), 1400))}
${tag('One equation, one team: what one point knows, all share.', 1180, 600, 600, { cls: 'say', anim: fade(cue(3, 1)) })}
${src('Etymology: Latin coniugatus, yoked together (standard dictionaries)')}`;
});

// 4 circle: powers of a point on the circle come back; powers of a point outside spiral away
slide('circle', 'std', 'Motion · multiplying in the plane', 'Multiplying is turning and stretching', () => {
  const Sc = 150, y0 = 670, cA = 560, cB = 1360;
  let out = planeLayer(cA, y0, Sc, 600, 500, { label: 'Left plane: a point on the circle' }) + planeLayer(cB, y0, Sc, 600, 500, { label: 'Right plane: a point outside the circle' });
  out += tag('Each step: turn by the angle, stretch by the distance.', 128, 300 + 30, 1600, { cls: 'say', anim: fade(cue(1)) });
  for (let k = 0; k < 7; k++) { const a = 2 * Math.PI * (k + 1) / 7, x = cA + Sc * Math.cos(a), y = y0 - Sc * Math.sin(a);
    out += svg(dot(12, 12, 11, C.t), x - 12, y - 12, 24, 24, `Step ${k + 1}: on the circle`, growA(cue(2, k * 0.55), 700)); }
  out += tag('comes back after 7 steps', cA - 300, y0 + 256, 600, { col: C.t, align: 'center', anim: fade(cue(2, 4.2)) });
  const rz = 1.12, az = 0.75, kmax = 9; let pth = '';
  for (let i = 0; i <= 180; i++) { const t = kmax * i / 180, r = rz ** t * Sc, x = 300 + r * Math.cos(az * t), y = 250 - r * Math.sin(az * t); pth += (i ? 'L' : 'M') + r1(x) + ',' + r1(y) + ' '; }
  out += svg(`<path d="${pth}" fill="none" stroke="${C.f}" stroke-width="2" stroke-opacity="0.5"/>`, cB - 300, y0 - 250, 600, 500, 'The spiral path of the powers', fade(cue(3, 1), 3000));
  for (let k = 1; k <= kmax; k++) { const r = rz ** k * Sc, x = cB + r * Math.cos(az * k), y = y0 - r * Math.sin(az * k);
    if (Math.abs(x - cB) < 295 && Math.abs(y - y0) < 245) out += svg(dot(12, 12, 11, C.f), x - 12, y - 12, 24, 24, `Step ${k}: outside the circle`, growA(cue(3, (k - 1) * 0.5), 700)); }
  out += tag('spirals away', cB - 300, y0 + 256, 600, { col: C.f, align: 'center', anim: fade(cue(3, 3.5)) });
  return out + src('Left: the 7 seventh roots of unity. Right: powers of 1.12 at angle 0.75 rad. Computed in build.js');
});

// 5 question: Lehmer's roots, the farthest one and its ring
slide('question', 'std', 'The question · Schinzel and Zassenhaus, 1965', 'How close can the farthest one be?', () => {
  const cx = 620, cy = 630, Sc = 200, P = z => [cx + z[0] * Sc, cy - z[1] * Sc];
  const far = lehmer.reduce((a, b) => cabs(a) > cabs(b) ? a : b), [fx, fy] = P(far);
  let out = planeLayer(cx, cy, Sc, 920, 560);
  out += svg(lehmer.map(z => dot(P(z)[0] - cx + 460, P(z)[1] - cy + 280, 11, C.vin)).join(''), cx - 460, cy - 280, 920, 560, 'The ten conjugates of an equation of degree ten (Lehmer’s): eight on the circle, two on the line', fade(cue(1), 1200));
  out += svg(ring(460, 280, houseL * Sc, C.hl, 3, '10 8') + line(460, 280, fx - cx + 460, fy - cy + 280, C.hl, 4), cx - 460, cy - 280, 920, 560, 'A ring through the farthest conjugate, at distance 1.1763', fade(cue(2), 1200));
  out += tag('house 1.1763', fx + 10, fy - 70, 240, { cls: 'num', col: C.hl, anim: fade(cue(2, 0.8)) });
  out += tag('<b>house</b>: named for the roof-shaped bracket written over the number', 1180, 360, 600, { cls: 'ety', anim: fade(cue(2, 2)) });
  out += tag('All on the circle: house = 1. Otherwise bigger.', 1180, 540, 600, { cls: 'say', anim: fade(cue(3)) });
  out += tag('Schinzel and Zassenhaus, 1965: how close to 1 can it be?', 1180, 720, 600, { cls: 'num', col: C.hl, anim: fade(cue(4)) });
  return out + src('Lehmer’s polynomial, roots computed in build.js; 8 of 10 on the circle; house 1.176281');
});

// 6 answer: n × log(house) ≥ (log 2)/4 drawn as rectangles of one area
slide('answer', 'std', 'The answer · Dimitrov, 2019', 'Dimitrov: a fixed budget', () => {
  const x0 = 260, yb = 900, W = 135, H = 2000; // px per conjugate, px per unit of log(house)
  let out = svg(line(0, 520, 1120, 520, C.axis, 3) + line(4, 0, 4, 520, C.axis, 3), x0 - 4, yb - 520, 1124, 524, 'Axes: across, the number of conjugates; up, the logarithm of the house');
  out += tag('number of conjugates →', x0 + 1130, yb - 20, 300, { size: 28 });
  out += tag('log of the house ↑', x0 + 16, yb - 520, 400, { size: 28 });
  [1, 2, 4, 8].forEach((n, i) => { const w = n * W, h = lg2 / 4 / n * H;
    out += svg(`<rect x="2" y="2" width="${r1(w - 4)}" height="${r1(h - 4)}" fill="${C.q}" fill-opacity="${0.22 - i * 0.04}" stroke="${C.q}" stroke-width="3"/>`, x0, yb - h, w, h, `${n} conjugate${n > 1 ? 's' : ''}: the house may sit only ${(lg2 / 4 / n).toFixed(4)} up in log`, fade(i === 0 ? cue(2) : cue(3, (i - 1) * 1.1), 1000));
    out += tag(`${n}`, x0 + w - 40, yb + 8, 60, { size: 28, col: C.q, anim: fade(i === 0 ? cue(2) : cue(3, (i - 1) * 1.1)) }); });
  out += tag('Every rectangle has the same area: 0.1733', 1420, 420, 380, { cls: 'say', anim: fade(cue(2, 1.5)) });
  out += tag('number of conjugates × log of the house ≥ 0.1733', 1420, 640, 380, { cls: 'num', col: C.hl, anim: fade(cue(3, 3)) });
  out += tag('Vesselin Dimitrov, 2019 · proved through a picture of spikes', 128, 300, 1300, { anim: fade(cue(1)) });
  return out + src('0.1733 = ¼ of log 2 = 0.17329 · Dimitrov, arXiv 1912.12545 Thm 1 · explore/DIMITROV-CONSTANT.md §1');
});

// 7 condenser (paper): a Leyden jar filling with charge
slide('condenser', 'std paper', 'History · the condenser', 'Capacity began as a jar of charge', () => {
  const x = 300, y = 360; // jar box 420 × 520
  let jar = `<path d="M60 120 L60 500 Q60 516 76 516 L344 516 Q360 516 360 500 L360 120" fill="none" stroke="${C.ink}" stroke-width="5"/>`;
  jar += `<rect x="64" y="300" width="292" height="212" fill="${C.ink2}" fill-opacity="0.25"/>` + line(210, 120, 210, 20, C.ink, 5) + dot(210, 18, 16, C.ink);
  jar += `<rect x="40" y="110" width="340" height="16" rx="4" fill="${C.ink2}"/>`;
  let out = svg(jar, x, y, 420, 530, 'A Leyden jar: a glass jar lined with metal foil, a rod and ball through the lid', fade(0.3));
  const fill = k => { let g = ''; for (let i = 0; i < 12; i++) { const px = 90 + (i % 6) * 48, py = 470 - Math.floor(i / 6) * 40 - k * 80; g += dot(px, py, 9, C.pQ); } return g; };
  [0, 1, 2].forEach(k => { out += svg(fill(k), x, y, 420, 530, `Charge filling the jar, layer ${k + 1}`, fade(k === 0 ? cue(1, 1.5) : cue(3, (k - 1) * 1.5), 1200)); });
  out += tag('Leiden, 1745–46: a jar that stores electric charge', 860, 380, 920, { cls: 'say', anim: fade(cue(1)) });
  out += tag('Volta, 1782: <i>condensatore</i>, the condenser', 860, 540, 920, { cls: 'say', anim: fade(cue(2)) });
  out += tag('<b>capacity</b>: Latin <i>capax</i>, able to hold, from <i>capere</i>, to take', 860, 700, 920, { cls: 'ety', anim: fade(cue(3, 2)) });
  return out + src('History and etymology: standard (Leyden jar, von Kleist 1745 and van Musschenbroek 1746; Volta, Phil. Trans. 1782)');
});

// 8 tips: charges on a strip slide from even spacing to the ends
slide('tips', 'std', 'Physics · charge on a strip', 'On metal, charge runs to the tips', () => {
  const cx = 860, y = 760, half = 560;
  let out = svg(line(10, 14, 2 * half + 10, 14, C.curve, 14), cx - half - 10, y - 14, 2 * half + 20, 28, 'A straight metal strip seen edge-on', fade(0.3));
  fek.forEach((x, i) => { const xe = -1 + 2 * i / 11, X = cx + x * half, dx = (xe - x) * half;
    const k = kf(`from { transform: translateX(${r1(dx)}px); } to { transform: translateX(0px); }`);
    out += svg(dot(15, 15, 14, C.q), X - 15, y - 60, 30, 30, `Charge ${i + 1}`, `${fade(cue(1, i * 0.15), 600)}, ${k} 4500ms cubic-bezier(.4,0,.2,1) ${cue(3)}s both`); });
  let d = ''; for (let i = 1; i < 300; i++) { const x = -1 + 2 * i / 300, v = Math.min(1 / (Math.PI * Math.sqrt(1 - x * x)), 1.8); d += (i > 1 ? 'L' : 'M') + r1(10 + (x + 1) * half) + ',' + r1(250 - v * 120) + ' '; }
  out += svg(`<path d="${d}" fill="none" stroke="${C.main}" stroke-width="4"/>`, cx - half - 10, y - 330, 2 * half + 20, 260, 'How thick the charge lies along the strip: thin in the middle, piling up at the ends', fade(cue(3, 4.5), 1200));
  out += tag('like charges push apart', cx - 200, y + 40, 400, { align: 'center', col: C.q, anim: fade(cue(2)) });
  out += tag('they crowd at the ends', cx - 200, y - 390, 400, { align: 'center', col: C.main, anim: fade(cue(3, 4.5)) });
  const rod = line(60, 300, 60, 40, C.curve, 12) + `<polygon points="48,44 72,44 60,4" fill="${C.curve}"/>` + [[60, 8], [48, 22], [72, 24], [60, 40], [50, 70], [70, 120]].map(([px, py]) => dot(px, py, 7, C.q)).join('');
  out += svg(rod, 1580, 520, 120, 320, 'A pointed lightning rod with charge gathered at its tip', fade(cue(4), 1200));
  out += tag('lightning rod', 1520, 850, 240, { align: 'center', size: 28, anim: fade(cue(4)) });
  return out + src('12 charges: Fekete points of the strip (Gauss–Lobatto nodes), computed in build.js; curve: the balance density, standard');
});

// 9 robin (paper): Robin, Fekete, Szegő; points far apart, every pair joined
slide('robin', 'std paper', 'History · two roads to one number', 'Robin’s charge, Fekete’s points', () => {
  const cx = 1240, y = 760, half = 440;
  let arcs = ''; fek.forEach((a, i) => fek.forEach((b, j) => { if (j > i) { const x1 = 20 + (a + 1) * half, x2 = 20 + (b + 1) * half, r = (x2 - x1) / 2;
    arcs += `<path d="M${r1(x1)},330 A${r1(r)},${r1(r * 0.62)} 0 0 1 ${r1(x2)},330" fill="none" stroke="${C.ink2}" stroke-width="1.6" stroke-opacity="0.55"/>`; } }));
  let out = svg(line(20, 330, 20 + 2 * half, 330, C.ink, 8), cx - half - 20, y - 330, 2 * half + 40, 350, 'A segment', fade(0.3));
  out += svg(arcs, cx - half - 20, y - 330, 2 * half + 40, 350, 'Every pair of the 12 points joined by an arc: Fekete makes the product of all these distances as large as possible', fade(cue(2, 1.5), 1600));
  out += svg(fek.map(x => dot(20 + (x + 1) * half, 330, 11, C.pQ)).join(''), cx - half - 20, y - 330, 2 * half + 40, 350, '12 points spread as far apart as possible', fade(cue(2)));
  out += tag('1886 · Robin: how charge settles on a conductor, in balance', 128, 330, 640, { cls: 'say', anim: fade(cue(1)) });
  out += tag('1923 · Fekete: points as far apart as they can get', 128, 500, 640, { cls: 'say', anim: fade(cue(2)) });
  out += tag('<b>transfinite diameter</b>: a diameter is the two farthest points; Fekete’s goes on to more and more points, without end', 128, 650, 640, { cls: 'ety', anim: fade(cue(3)) });
  out += tag('1924 · Szegő: the two numbers are the same', 128, 830, 640, { cls: 'say', anim: fade(cue(4)) });
  return out + src('Robin, Ann. ENS 1886; Fekete, Math. Z. 17 (1923); Szegő, Math. Z. 21 (1924): standard. Points computed in build.js');
});

// 10 farfield: equal-voltage curves of a strip (confocal ellipses) match a round wire's circles far out
slide('farfield', 'std', 'Physics · what capacity measures', 'From far away: a round wire', () => {
  const Sc = 46, y = 640, cA = 600, cB = 1340, us = [0.3, 0.6, 0.95, 1.25, 1.55];
  let out = svg(line(4, 7, 4 * Sc + 4, 7, C.curve, 12), cA - 2 * Sc - 4, y - 7, 4 * Sc + 8, 14, 'A flat strip of width 4, seen end-on', fade(0.3));
  us.forEach((u, i) => { const a = 2 * Math.cosh(u) * Sc, b = 2 * Math.sinh(u) * Sc;
    out += svg(`<ellipse cx="${r1(a + 4)}" cy="${r1(b + 4)}" rx="${r1(a)}" ry="${r1(b)}" fill="none" stroke="${C.main}" stroke-width="3" stroke-opacity="${1 - i * 0.12}"/>`, cA - a - 4, y - b - 4, 2 * a + 8, 2 * b + 8, `Curve of equal voltage number ${i + 1} around the strip`, fade(i < 2 ? cue(2, i * 0.8) : cue(3, (i - 2) * 0.9), 1000)); });
  out += svg(dot(Sc + 4, Sc + 4, Sc, C.curve), cB - Sc - 4, y - Sc - 4, 2 * Sc + 8, 2 * Sc + 8, 'A round wire of radius 1', fade(cue(4)));
  us.forEach((u, i) => { const r = Math.exp(u) * Sc;
    out += svg(ring(r + 4, r + 4, r, C.main, 3), cB - r - 4, y - r - 4, 2 * r + 8, 2 * r + 8, `Circle of equal voltage number ${i + 1} around the wire`, fade(cue(4, 0.6 + i * 0.35), 900)); });
  out += tag('strip, width 4', cA - 150, y + 238, 300, { align: 'center', anim: fade(0.3) });
  out += tag('round wire, radius 1', cB - 200, y + 238, 400, { align: 'center', anim: fade(cue(4)) });
  out += tag('Far out, the two sets of curves match: capacity = 1 = width ÷ 4', 128, 300, 1660, { cls: 'say', anim: fade(cue(5)) });
  return out + src('Strip from −2 to 2: equal-voltage curves are ellipses with semi-axes 2·cosh u, 2·sinh u; wire: circles of radius e^u. Standard');
});

// 11 hedgehog: spikes grow from one point
slide('hedgehog', 'std', 'The shape · a hedgehog', 'A hedgehog: spikes from one point', () => {
  const cx = 760, cy = 640, Sc = 120;
  const sp = [[0.2, 2.3], [0.95, 1.4], [1.9, 2.0], [2.75, 1.1], [3.6, 1.9], [4.5, 0.8], [5.3, 1.6]];
  let out = svg(dot(14, 14, 12, C.chalk), cx - 14, cy - 14, 28, 28, 'One point', growA(cue(1), 700));
  sp.forEach(([a, L], i) => { out += spikeLayer(cx, cy, a, L * Sc, L > 1.7 ? C.long : C.short, 8, `Spike ${i + 1}, length ${L}`, growA(cue(2, i * 0.6))); });
  out += tag('any directions, any lengths', 1240, 420, 540, { cls: 'say', anim: fade(cue(2, 1)) });
  out += tag('a hedgehog', 1240, 560, 540, { cls: 'say', col: C.long, anim: fade(cue(3)) });
  out += tag('Charge it. Its capacity is the radius of the round wire it looks like from far away.', 1240, 680, 540, { anim: fade(cue(4)) });
  return out + src('Name used in the Dimitrov literature (explore/DIMITROV-CONSTANT.md)');
});

// 12 who (paper): Dubinin's timeline; an even star whose wedges are turned out of balance
slide('who', 'std paper', 'The people · V. N. Dubinin', 'Dubinin: turning wedges', () => {
  const cx = 1400, cy = 590, L = 210, n = 6, turn = [0, 26, -18, 34, -8, 14];
  let out = svg(Array.from({ length: n }, (_, k) => { const a = 2 * Math.PI * (k + 0.5) / n; return line(L + 30, L + 30, L + 30 + (L + 20) * Math.cos(a), L + 30 - (L + 20) * Math.sin(a), C.ink2, 2, '6 8'); }).join(''), cx - L - 30, cy - L - 30, 2 * L + 60, 2 * L + 60, 'Dashed cuts into six wedges around the centre', fade(cue(2)));
  for (let k = 0; k < n; k++) { const a = 2 * Math.PI * k / n, t = kf(`from { transform: rotate(0deg); } to { transform: rotate(${turn[k]}deg); }`);
    out += spikeLayer(cx, cy, a, L, C.pLong, 9, `Spike ${k + 1}, turned by ${turn[k]} degrees`, `${fade(0.4)}, ${t} 3000ms cubic-bezier(.4,0,.2,1) ${cue(3)}s both`); }
  out += svg(dot(12, 12, 10, C.ink), cx - 12, cy - 12, 24, 24, 'Centre');
  out += tag('turned out of balance: capacity never rises', cx - 380, cy + 250, 760, { align: 'center', col: C.ink, anim: fade(cue(3, 2.5)) });
  out += `<div class="ly" style="left:128px;top:330px;width:820px;display:flex;flex-direction:column;gap:22px;animation:${fade(cue(4))};">
<p style="margin:0;font:400 36px/1.3 'STIX Two Text',serif;color:#2a2620;"><span style="color:#5e574b;">1984</span> · paper: dissymmetrization</p>
<p style="margin:0;font:400 36px/1.3 'STIX Two Text',serif;color:#2a2620;"><span style="color:#5e574b;">1994</span> · survey; the hedgehog bound is one consequence</p>
<p style="margin:0;font:400 36px/1.3 'STIX Two Text',serif;color:#2a2620;"><span style="color:#5e574b;">2009</span> · book, Vladivostok (English 2014)</p>
<p style="margin:0;font:400 36px/1.3 'STIX Two Text',serif;color:#2a2620;"><span style="color:#5e574b;">2019</span> · Dimitrov uses the bound</p>
<p style="margin:0;font:400 36px/1.3 'STIX Two Text',serif;color:#2a2620;"><span style="color:#5e574b;">2023</span> · Dubinin cites Dimitrov</p></div>`;
  return out + src('Mat. Sb. 1984 (Math. USSR Sb. 52 (1985) 267–273); Russian Math. Surveys 49:1 (1994); Birkhäuser 2014 · explore/DUBININ-SOURCES.md');
});

// 13 bound: every spike stretched to the longest, then spread evenly
slide('bound', 'std', 'Dubinin’s bound · cited', 'Only the longest spike matters', () => {
  const cx = 640, cy = 640, Sc = 250;
  const sp = [[0.35, 1.0], [0.9, 0.55], [1.6, 0.8], [2.2, 0.45], [3.1, 0.9], [3.9, 0.6], [4.6, 0.7], [5.5, 0.5]];
  let out = '';
  sp.forEach(([a, L], i) => { out += spikeLayer(cx, cy, a, L * Sc, L === 1 ? C.long : C.short, 9, `Spike ${i + 1}, length ${L}`, fade(cue(1))); });
  const t2 = cue(2), t3 = cue(3), D = t3 + 3 - t2;
  sp.forEach(([a, L], i) => { const tgt = 0.35 + 2 * Math.PI * i / 8, p1 = (1.4 / D * 100).toFixed(1), p2 = ((t3 - t2) / D * 100).toFixed(1);
    const R0 = r1(deg(tgt - a)), k = kf(`0% { opacity: 0; transform: rotate(${R0}deg) scale(${L}); } ${p1}% { opacity: 1; transform: rotate(${R0}deg) scale(1); } ${p2}% { transform: rotate(${R0}deg) scale(1); } 100% { opacity: 1; transform: rotate(0deg) scale(1); }`);
    const h = Sc + 8, s2 = 2 * h; // ghost drawn at its final (even) angle, turned back by the animation
    out += svg(line(h, h, h + Sc * Math.cos(tgt), h - Sc * Math.sin(tgt), C.chalk2, 3, '10 10'), cx - h, cy - h, s2, s2, `Ghost of spike ${i + 1}: stretched to the longest length, then spread evenly`, `${k} ${(D * 1000).toFixed(0)}ms ease-in-out ${t2}s both`); });
  out += svg(dot(12, 12, 10, C.chalk), cx - 12, cy - 12, 24, 24, 'Centre');
  out += tag('longest spike', cx + 240, cy - 150, 300, { col: C.long, anim: fade(cue(1, 1)) });
  out += tag('The even star holds at least as much charge.', 1180, 400, 600, { cls: 'say', anim: fade(cue(4)) });
  out += tag('8 spikes, longest 1: capacity at most 0.841', 1180, 600, 600, { cls: 'num', col: C.hl, anim: fade(cue(4, 2)) });
  out += tag('Shorter spikes are charged as if long.', 1180, 740, 600, { cls: 'say', col: C.chalk2, anim: fade(cue(5)) });
  out += tag('cited: Dubinin; Dimitrov 2019, Thm 3', 1180, 860, 620, { cls: 'lab', anim: fade(cue(5, 1)) });
  return out + src('0.841 = ¼ to the power 1/8 = 0.8409 · explore/DIMITROV-CONSTANT.md §1 · explore/DUBININ-SOURCES.md §1 (book Cor 4.7)');
});

// 14 fold: the even star winds onto one rod
slide('fold', 'std', 'Why the even star is exact', 'Why the even star is exact', () => {
  const cx = 600, cy = 640, Sc = 250, t3 = cue(3);
  let out = '';
  for (let k = 0; k < 8; k++) { const a = 2 * Math.PI * k / 8, rot = deg(a) > 180 ? 360 - deg(a) : -deg(a);
    const kk = kf(`from { transform: rotate(${r1(rot)}deg); } to { transform: rotate(0deg); }`);
    // drawn on the line (final look); the animation starts it at its own angle and turns it down
    out += spikeLayer(cx, cy, 0, Sc, C.long, 9, `Spike ${k + 1}: starts at ${k * 45} degrees, lands on the line`, `${fade(cue(1))}, ${kk} 3200ms cubic-bezier(.4,0,.2,1) ${t3}s both`); }
  out += svg(dot(12, 12, 10, C.chalk), cx - 12, cy - 12, 24, 24, 'Centre');
  out += tag('8th power: every angle × 8', 1150, 380, 640, { cls: 'say', anim: fade(cue(2)) });
  out += tag('one rod, length 1: capacity ¼', cx - 20, cy + 40, 520, { cls: 'num', col: C.long, anim: fade(cue(4)) });
  out += tag('Undo the power: the star’s capacity is the number that, multiplied by itself 8 times, gives ¼.', 1150, 560, 640, { anim: fade(cue(4, 2)) });
  out += tag('0.841', 1150, 760, 640, { cls: 'num', size: 64, col: C.hl, anim: fade(cue(4, 3.5)) });
  return out + src('Raising every point to the 8th power raises the capacity to the 8th power: standard · explore/DIMITROV-CONSTANT.md §1');
});

// 15 alternating: long spikes land right, short spikes left; the rod they make
slide('alternating', 'std', 'Two lengths · the alternating star', 'Long and short, taking turns', () => {
  const cx = 560, cy = 600, Sc = 240, b = 0.8, t2 = cue(2), t3 = cue(3);
  let out = '';
  for (let k = 0; k < 8; k++) { const a = 2 * Math.PI * k / 8, isL = k % 2 === 0, L = isL ? 1 : b, tgt = isL ? 0 : Math.PI;
    let rot = deg(tgt - a); while (rot > 180) rot -= 360; while (rot < -180) rot += 360;
    const kk = kf(`from { transform: rotate(${r1(rot)}deg); } to { transform: rotate(0deg); }`);
    out += spikeLayer(cx, cy, tgt, L * Sc, isL ? C.long : C.short, 9, `${isL ? 'Long' : 'Short'} spike ${k + 1}, lands on the ${isL ? 'right' : 'left'}`, `${fade(cue(1))}, ${kk} 3000ms cubic-bezier(.4,0,.2,1) ${isL ? t2 : t3}s both`); }
  out += svg(dot(12, 12, 10, C.chalk), cx - 12, cy - 12, 24, 24, 'Centre');
  const ry = 880, R = 300, a4 = 1, b4 = b ** 4;
  out += svg(line(R - b4 * R + 10, 12, R + 10, 12, C.short, 12) + line(R + 10, 12, R + a4 * R + 10, 12, C.long, 12) + dot(R + 10, 12, 8, C.chalk), cx - R - 10, ry - 12, 2 * R + 20, 24, 'After the 4th power: one rod from −0.41 to 1', fade(cue(4)));
  out += tag('0.41', cx - b4 * R - 90, ry - 22, 80, { size: 28, col: C.short, align: 'right', anim: fade(cue(4)) });
  out += tag('1', cx + R + 16, ry - 22, 60, { size: 28, col: C.long, anim: fade(cue(4)) });
  out += tag('4 long (length 1), 4 short (0.8)', 1150, 340, 640, { cls: 'num', anim: fade(cue(1)) });
  out += tag('After the 4th power: a rod of length 1 + 0.41. Capacity: 0.35 (to the 4th power).', 1150, 470, 640, { cls: 'say', anim: fade(cue(4, 1)) });
  out += tag('Dubinin’s bound counts the short side as 1: 0.5.', 1150, 680, 640, { cls: 'say', col: C.chalk2, anim: fade(cue(5)) });
  out += tag('proved (exact computation)', 1150, 840, 640, { cls: 'lab', anim: fade(cue(5, 1)) });
  return out + src('(1 + 0.8⁴)/4 = 0.3524 vs 2/4 · explore/DIMITROV-CONSTANT.md §2 · explore/TWO-LENGTH-PROOF.md Thm 2');
});

// 16 dimitrov: roots of x³ = x + 1, their squares and fourth powers, spikes to each
slide('dimitrov', 'std', 'Dimitrov 2019 · step one', 'The conjugates make a hedgehog', () => {
  const cx = 480, cy = 620, Sc = 135, W = 1160, H = 560, ox = cx - 300; // plane panel offset so the long spike fits
  const P = z => [cx + z[0] * Sc, cy - z[1] * Sc];
  let out = svg(`<rect x="0" y="0" width="${W}" height="${H}" rx="4" fill="${C.plane}"/>` + line(12, H / 2, W - 12, H / 2, C.grid, 2) + line(cx - ox, 12, cx - ox, H - 12, C.grid, 2) + ring(cx - ox, H / 2, Sc, C.axis, 2.5, '6 8'), ox, cy - H / 2, W, H, 'The plane with the unit circle');
  out += svg(plastic.map(z => dot(P(z)[0] - ox, P(z)[1] - cy + H / 2, 11, C.vin)).join(''), ox, cy - H / 2, W, H, 'The three conjugates of x³ = x + 1', fade(cue(1)));
  [2, 4].forEach((p, j) => plastic.forEach((z, i) => { const w = pw(z, p);
    out += spikeLayer(cx, cy, carg(w), cabs(w) * Sc, p === 2 ? C.short : C.long, 7, `Spike to the ${p === 2 ? 'square' : 'fourth power'} of conjugate ${i + 1}, length ${cabs(w).toFixed(3)}`, growA(cue(j + 2, i * 0.5))); }));
  out += tag('squares', 1400, 360, 380, { cls: 'say', col: C.short, anim: fade(cue(2)) });
  out += tag('fourth powers', 1400, 450, 380, { cls: 'say', col: C.long, anim: fade(cue(3)) });
  out += tag('longest spike: the house to the 4th power, 1.3247⁴ = 3.080', 1400, 600, 380, { cls: 'num', col: C.hl, anim: fade(cue(4)) });
  return out + src('Dimitrov, arXiv 1912.12545 · explore/DIMITROV-CONSTANT.md §1 table, step 1 · roots computed in build.js');
});

// 17 whole: a capacity gauge with the forbidden zone below 1
slide('whole', 'std', 'Dimitrov 2019 · steps two and three', 'Whole numbers need room', () => {
  const x0 = 260, y = 700, U = 520; // px per unit of capacity, gauge 0..2.5
  let g = line(0, 40, 2.5 * U, 40, C.axis, 4); [0, 0.5, 1, 1.5, 2, 2.5].forEach(v => { g += line(v * U, 28, v * U, 52, C.axis, 3); });
  let out = svg(g, x0, y - 40, 2.5 * U + 4, 80, 'A scale of capacity from 0 to 2.5', fade(0.3));
  [0, 1, 2].forEach(v => { out += tag(`${v}`, x0 + v * U - 30, y + 26, 60, { align: 'center', size: 30 }); });
  out += tag('capacity →', x0 + 2.5 * U + 20, y + 20, 220, { size: 28 });
  out += svg(`<rect x="0" y="0" width="${U}" height="120" fill="${C.f}" fill-opacity="0.18" stroke="${C.f}" stroke-width="3" stroke-dasharray="8 8"/>`, x0, y - 160, U, 120, 'Below 1: forbidden, unless everything repeats', fade(cue(2), 1200));
  out += tag('below 1: only if everything repeats (roots of unity)', x0 + 20, y - 150, U - 40, { col: C.f, size: 30, anim: fade(cue(3)) });
  out += svg(`<polygon points="20,0 40,40 0,40" fill="${C.main}"/>` + line(20, 40, 20, 120, C.main, 6), x0 + U - 20, y - 160 - 10, 40, 130, 'Arrow: our hedgehog sits at capacity 1 or more', fade(cue(4)));
  out += tag('our number’s hedgehog: at least 1', x0 + U + 40, y - 160, 900, { cls: 'say', col: C.main, anim: fade(cue(4, 0.5)) });
  out += tag('An endless sum built from the powers; a rule about remainders on division by 4 keeps every coefficient a whole number.', 128, 320, 1600, { cls: 'say', size: 38, anim: fade(cue(1)) });
  out += tag('Pólya; Bertrandias: whole-number coefficients cannot live on a shape of capacity below 1.', 128, 460, 1600, { size: 34, col: C.chalk, anim: fade(cue(2)) });
  return out + src('explore/DIMITROV-CONSTANT.md §1 table, steps 2–3 (√(P₂P₄), P₄ ≡ P₂ mod 4; Pólya–Bertrandias rationality) · cited: Dimitrov 2019');
});

// 18 squeeze: the even-star wall slides down as the house shrinks, until it meets the wall at 1
slide('squeeze', 'std', 'Dimitrov 2019 · step four', 'The squeeze', () => {
  const x0 = 220, y = 700, U = 560, n = 3, c = R => R ** 4 * 4 ** (-1 / (2 * n)), R0 = 1.3, Rmin = 2 ** (1 / (4 * n));
  let g = line(0, 40, 2.5 * U, 40, C.axis, 4); [0, 0.5, 1, 1.5, 2, 2.5].forEach(v => { g += line(v * U, 28, v * U, 52, C.axis, 3); });
  let out = svg(g, x0, y - 40, 2.5 * U + 4, 80, 'Capacity scale from 0 to 2.5', fade(0.3));
  [0, 1, 2].forEach(v => { out += tag(`${v}`, x0 + v * U - 30, y + 26, 60, { align: 'center', size: 30 }); });
  out += svg(`<rect x="0" y="0" width="${U}" height="200" fill="${C.main}" fill-opacity="0.14"/>` + line(U - 4, 0, U - 4, 200, C.main, 8), x0, y - 240, U, 200, 'From below: capacity at least 1', fade(cue(1)));
  out += tag('at least 1', x0 + U - 300, y - 300, 280, { cls: 'num', col: C.main, align: 'right', anim: fade(cue(1)) });
  const xEnd = x0 + c(Rmin) * U, xStart = x0 + c(R0) * U, steps = 24; let fr = '';
  for (let i = 0; i <= steps; i++) { const R = R0 - (R0 - Rmin) * i / steps; fr += `${(i / steps * 100).toFixed(1)}% { transform: translateX(${r1(x0 + c(R) * U - xEnd)}px); } `; }
  const k = kf(fr);
  out += svg(`<rect x="8" y="0" width="${1.5 * U}" height="200" fill="${C.long}" fill-opacity="0.12"/>` + line(4, 0, 4, 200, C.long, 8), xEnd - 4, y - 240, 1.5 * U + 8, 200, 'From above: at most the even star of the house to the 4th power; it slides left as the house shrinks', `${fade(cue(2))}, ${k} 5000ms linear ${cue(3)}s both`);
  out += tag('at most: even star of the house⁴ (it slides left as the house shrinks)', x0 + U + 40, y - 300, 900, { cls: 'num', size: 34, col: C.long, anim: fade(cue(2)) });
  out += tag('house shrinking toward 1 … stops: the walls meet', x0, y + 90, 1200, { cls: 'say', anim: fade(cue(3, 0.5)) });
  out += tag('3 conjugates: house at least 1.0595', x0, y + 170, 1200, { cls: 'num', col: C.hl, anim: fade(cue(3, 5)) });
  out += tag('Dimitrov’s constant: number of conjugates × log of the house ≥ 0.1733', 128, 300, 1660, { cls: 'say', col: C.hl, anim: fade(cue(4)) });
  out += tag('cited: Dimitrov 2019', 1400, 880, 380, { cls: 'lab', anim: fade(cue(4, 1)) });
  return out + src('6 spikes: 1 ≤ cap ≤ (house⁴)·4^(−1/6), so house ≥ 2^(1/12) = 1.0595; in general 2^(1/(4n)) · explore/DIMITROV-CONSTANT.md §1');
});

// 19 waste: Lehmer's hedgehog, real lengths and the dashed charge at the longest length
slide('waste', 'std', 'The loss', 'What the bound throws away', () => {
  const cx = 640, cy = 640, Sc = 150, R4 = houseL ** 4;
  const spikes = []; [2, 4].forEach(p => lehmer.forEach(z => { const w = pw(z, p); spikes.push([carg(w), cabs(w), p]); }));
  let real = '', ghost = ''; const h = R4 * Sc + 10;
  spikes.forEach(([a, L, p]) => { real += line(h, h, h + L * Sc * Math.cos(a), h - L * Sc * Math.sin(a), Math.abs(L - 1) < 1e-6 ? C.chalk : (p === 2 ? C.short : C.long), 5);
    ghost += line(h, h, h + R4 * Sc * Math.cos(a), h - R4 * Sc * Math.sin(a), C.f, 2.5, '8 8'); });
  let out = planeLayer(cx, cy, Sc, 640, 600, { anim: fade(0.2) });
  out += svg(lehmer.map(z => dot(320 + z[0] * Sc, 300 - z[1] * Sc, 9, C.vin)).join(''), cx - 320, cy - 300, 640, 600, 'Lehmer’s ten conjugates: eight on the circle', fade(cue(1)));
  out += svg(real, cx - h, cy - h, 2 * h, 2 * h, 'Dimitrov’s 20 spikes for Lehmer’s equation: 16 of length exactly 1', fade(cue(2), 1200));
  out += svg(ghost, cx - h, cy - h, 2 * h, 2 * h, 'Dashed: every spike charged at the longest length, 1.914', fade(cue(3), 1500));
  out += tag('length 1 (circle conjugates)', 1060, 380, 700, { cls: 'say', anim: fade(cue(2)) });
  out += tag('charged at 1.914, the longest', 1060, 500, 700, { cls: 'say', col: C.f, anim: fade(cue(3)) });
  out += tag('16 of 20 spikes have length 1', 1060, 640, 700, { cls: 'num', anim: fade(cue(3, 2)) });
  out += tag('That gap is where our work lives.', 1060, 780, 700, { cls: 'say', col: C.main, anim: fade(cue(4)) });
  return out + src('Lehmer 1933: house 1.176281, house⁴ = 1.9145; roots computed in build.js · explore/DIMITROV-CONSTANT.md Verdict 1, §3');
});

// 20 conja: Conjecture A, the open question
slide('conja', 'std', 'The open problem · Conjecture A', 'Open: is the alternating star the worst?', () => {
  const Sc = 170, yA = 560, cA = 420, cB = 1060;
  const any = [[0.4, 1], [1.4, 0.6], [2.6, 1], [4.1, 0.6]], alt = [[0, 1], [Math.PI / 2, 0.6], [Math.PI, 1], [3 * Math.PI / 2, 0.6]];
  let out = '';
  any.forEach(([a, L], i) => { out += spikeLayer(cA, yA, a, L * Sc, L === 1 ? C.long : C.short, 9, `Any hedgehog, spike ${i + 1}`, fade(cue(1))); });
  alt.forEach(([a, L], i) => { out += spikeLayer(cB, yA, a, L * Sc, L === 1 ? C.long : C.short, 9, `Alternating cross, spike ${i + 1}`, fade(cue(1, 1.5))); });
  out += tag('≤ ?', 690, yA - 50, 120, { cls: 'num', size: 72, col: C.hl, align: 'center', anim: fade(cue(1, 2.5)) });
  out += tag('any directions', cA - 200, yA + 200, 400, { align: 'center', anim: fade(cue(1)) });
  out += tag('alternating', cB - 200, yA + 200, 400, { align: 'center', anim: fade(cue(1, 1.5)) });
  out += tag('Would give 0.2228 (Dimitrov: 0.1733)', 1360, 360, 420, { cls: 'num', col: C.hl, anim: fade(cue(2)) });
  out += tag('Dubinin’s book, Exercise 4.4(7), pp. 120–121: no answer given', 1360, 520, 420, { anim: fade(cue(3)) });
  out += tag('open conjecture', 128, 840, 300, { cls: 'lab open', anim: fade(cue(4, 2)) });
  out += tag('two proof attempts failed', 450, 840, 490, { cls: 'lab', anim: fade(cue(4, 1)) });
  out += tag('special shapes proved', 960, 840, 400, { cls: 'lab ours', anim: fade(cue(4)) });
  return out + src('RESULTS.md “Open” · explore/DUBININ-SOURCES-2.md Verdict 1 · explore/DUBININ-EXERCISE.md · explore/TWO-LENGTH-PROOF.md');
});

// 21 theoremj: each spike earns a score from its own length
slide('theoremj', 'std', 'This project · Theorem J', 'Theorem J: each spike at its own length', () => {
  const cx = 400, cy = 620, Sc = 200, lens = [1.0, 0.55, 0.85, 0.35, 0.7, 0.45], lam = 1.08;
  let out = '';
  lens.forEach((L, i) => { const a = 0.3 + 2 * Math.PI * i / 6; out += spikeLayer(cx, cy, a, L * Sc, [C.long, C.short, C.vin, C.f, C.t, C.hl][i], 8, `Spike ${i + 1}, length ${L}`, fade(cue(2))); });
  out += tag('capacity scaled to 1', cx - 200, cy + 240, 400, { align: 'center', anim: fade(cue(2)) });
  // the curve: score m(ρ), ρ from 0 to 1
  const gx = 760, gy = 360, GW = 520, GH = 440, M = Math.PI * lg2;
  let d = ''; for (let i = 0; i <= 100; i++) { const r = i / 100; d += (i ? 'L' : 'M') + r1(20 + r * (GW - 40)) + ',' + r1(GH - 20 - m(r) / M * (GH - 60)) + ' '; }
  out += svg(line(20, GH - 20, GW - 20, GH - 20, C.axis, 3) + line(20, GH - 20, 20, 20, C.axis, 3) + `<path d="${d}" fill="none" stroke="${C.main}" stroke-width="5"/>`, gx, gy, GW, GH, 'The score curve: how much a spike counts, by its length; it rises from 0 to π·log 2 = 2.1776', fade(cue(3)));
  out += tag('length →', gx + GW - 220, gy + GH, 200, { size: 26, align: 'right', anim: fade(cue(3)) });
  out += tag('score', gx + 30, gy, 200, { size: 26, col: C.main, anim: fade(cue(3)) });
  // bars: scores of the six spikes, and the bar they must clear (schematic)
  const bx = 1380, by = 800, bw = 50;
  const sc = lens.map(L => m(L / lam));
  sc.forEach((v, i) => { const h = v / M * 380;
    out += svg(`<rect x="0" y="0" width="${bw}" height="${r1(h)}" fill="${[C.long, C.short, C.vin, C.f, C.t, C.hl][i]}"/>`, bx + i * (bw + 14), by - h, bw, h, `Score of spike ${i + 1}`, rise(cue(3, 1.5 + i * 0.5))); });
  out += svg(line(0, 4, 6 * (bw + 14), 4, C.chalk, 4, '10 8'), bx - 10, by - 0.42 * 380 - 4, 6 * (bw + 14) + 10, 8, 'The bar the average score must clear', fade(cue(4)));
  out += tag('the average must clear the bar', bx - 10, by + 14, 420, { size: 28, anim: fade(cue(4)) });
  out += tag('All equal → Dubinin’s bound exactly.', 760, 850, 600, { cls: 'say', size: 36, anim: fade(cue(5)) });
  out += tag('ours, new', 128, 300, 190, { cls: 'lab ours', anim: fade(cue(1)) });
  out += tag('Lean, single kernel', 338, 300, 360, { cls: 'lab', anim: fade(cue(1)) });
  return out + src('Curve computed (m(1) = π log 2 = 2.1776); spikes and bar are an illustration, not a real hedgehog · RESULTS.md row 1 · explore/SN-ATTEMPT.md §3.1');
});

// 22 jstatus: where the proof came from, how it is checked
slide('jstatus', 'std', 'This project · Theorem J’s proof', 'Where Theorem J came from', () => {
  const box = (x, w, t, col, anim) => `<div class="ly" style="left:${x}px;top:400px;width:${w}px;box-sizing:border-box;padding:24px 28px;border:3px ${col === C.vin ? 'dashed' : 'solid'} ${col};border-radius:6px;background:${C.plane};animation:${anim};"><p style="margin:0;font:400 36px/1.3 'STIX Two Text',serif;color:${C.chalk};">${t}</p></div>`;
  let out = box(128, 460, 'fedja, MathOverflow, 2011: an argument with Jensen’s formula', C.chalk2, fade(cue(1)));
  out += box(700, 500, 'ours: slice each arc into layers, like a cake', C.vin, fade(cue(2)));
  out += box(1312, 480, 'Lean: theorem_J, no sorry, comparator PASS', C.t, fade(cue(3)));
  out += svg(line(0, 20, 90, 20, C.axis, 4) + `<polygon points="90,8 112,20 90,32" fill="${C.axis}"/>`, 592, 470, 112, 40, 'Arrow', fade(cue(2)));
  out += svg(line(0, 20, 90, 20, C.axis, 4) + `<polygon points="90,8 112,20 90,32" fill="${C.axis}"/>`, 1204, 470, 112, 40, 'Arrow', fade(cue(3)));
  let cake = ''; for (let i = 0; i < 5; i++) cake += `<path d="M${40 + i * 18},${200 - i * 34} A${200 - i * 18},${120 - i * 20} 0 0 1 ${400 - i * 18},${200 - i * 34}" fill="none" stroke="${C.vin}" stroke-width="4" stroke-opacity="${1 - i * 0.15}"/>`;
  out += svg(cake, 750, 620, 440, 220, 'An arc sliced into five layers', fade(cue(2, 1.5)));
  out += tag('The same session wrote the statement and the proof. No human expert has read it.', 128, 860, 1560, { cls: 'lab warn', anim: fade(cue(4)) });
  return out + src('explore/SN-ATTEMPT.md header, §3.1–3.2 · lean/THEOREM-J-LEG.md · RESULTS.md row 1 · board/METRICS.md level 5');
});

// 23 twolength: Dubinin flat, ours falling, conjecture dashed
slide('twolength', 'std', 'Consequence · the two-length inequality', 'Two lengths: below Dubinin’s line', () => {
  const gx = 200, gy = 340, W = 1000, H = 540, X = r => gx + 40 + r * (W - 80), Y = v => gy + H - 40 - (v - 0.2) / 0.32 * (H - 80);
  const path = f => { let d = ''; for (let i = 0; i <= 120; i++) { const r = i / 120; d += (i ? 'L' : 'M') + r1(X(r) - gx) + ',' + r1(Y(f(r)) - gy) + ' '; } return d; };
  let out = svg(`<rect width="${W}" height="${H}" rx="4" fill="${C.plane}"/>` + line(40, H - 40, W - 40, H - 40, C.axis, 3) + line(40, H - 40, 40, 30, C.axis, 3) + [0.25, 0.5].map(v => line(40, Y(v) - gy, W - 40, Y(v) - gy, C.grid, 2)).join(''), gx, gy, W, H, 'Chart frame', fade(0.2));
  out += svg(`<path d="${path(() => 0.5)}" fill="none" stroke="${C.hl}" stroke-width="6"/>`, gx, gy, W, H, 'Dubinin: flat at one half', fade(cue(2), 1200));
  out += svg(`<path d="${path(J2)}" fill="none" stroke="${C.main}" stroke-width="6"/>`, gx, gy, W, H, 'Ours: falls from one half to 0.2929', fade(cue(3), 1500));
  out += svg(`<path d="${path(r => (1 + r) / 4)}" fill="none" stroke="${C.chalk2}" stroke-width="4" stroke-dasharray="12 10"/>`, gx, gy, W, H, 'Conjecture A, dashed: from one quarter to one half', fade(cue(4), 1200));
  out += tag('← short spikes shorter', gx + 40, gy + H + 6, 500, { size: 28, anim: fade(cue(1)) });
  out += tag('equal', X(1) - 60, gy + H + 6, 120, { size: 28, align: 'center', anim: fade(cue(1)) });
  out += tag('½', gx - 60, Y(0.5) - 22, 50, { size: 30, align: 'right' }); out += tag('¼', gx - 60, Y(0.25) - 22, 50, { size: 30, align: 'right' });
  out += tag('Dubinin: ½', 1250, Y(0.5) - 30, 500, { cls: 'num', col: C.hl, anim: fade(cue(2)) });
  out += tag('ours: down to 0.2929', 1250, Y(0.36) - 30, 500, { cls: 'num', col: C.main, anim: fade(cue(3)) });
  out += tag('Conjecture A: 0.25 (open)', 1250, Y(0.25) - 30, 520, { cls: 'num', col: C.chalk2, anim: fade(cue(4)) });
  out += tag('ours, new', 1250, 760, 190, { cls: 'lab ours', anim: fade(cue(4, 3)) });
  out += tag('proved on paper, AI-refereed', 1250, 830, 560, { cls: 'lab', anim: fade(cue(4, 3)) });
  out += tag('up: capacity bound, as a share of the long rod', gx, gy - 46, 900, { size: 26 });
  return out + src('Across: (short ÷ long) to the power n. Curve computed: 1 − 1/(√2·e^(m(r)/2π)) · RESULTS.md row 4 · explore/SN-ATTEMPT.md §3.3');
});

// 24 convex: one spike grows exponentially; the dot rides the log-capacity curve
slide('convex', 'std', 'Consequence · convexity', 'Grow one spike: the curve bends up', () => {
  const hx = 640, hy = 470, Sc = 52, s0 = -2, s1 = 2, t2 = cue(2), D = 9000;
  let out = svg(line(4, 8, 4 + Sc, 8, C.short, 10), hx - 4, hy - 8, Sc + 8, 16, 'The fixed spike, length 1, pointing right', fade(cue(1)));
  const Lmax = Math.exp(s1) * Sc; let fr = '';
  for (let i = 0; i <= 20; i++) { const s = s0 + (s1 - s0) * i / 20; fr += `${i * 5}% { transform: scaleX(${(Math.exp(s) / Math.exp(s1)).toFixed(4)}); } `; }
  const kg = kf(fr);
  out += svg(line(Lmax + 4, 8, 4, 8, C.long, 10), hx - Lmax - 4, hy - 8, 2 * Lmax + 8, 16, 'The growing spike, pointing left', `${fade(cue(1))}, ${kg} ${D}ms linear ${t2}s both`);
  out += svg(dot(10, 10, 9, C.chalk), hx - 10, hy - 10, 20, 20, 'Centre');
  out += tag('grows by the same factor every moment', 128, hy + 40, 900, { cls: 'say', size: 36, anim: fade(cue(2)) });
  const gx = 1000, gy = 560, GW = 780, GH = 360, f = s => Math.log(Math.exp(s) + 1) - Math.log(4);
  const X = s => 30 + (s - s0) / (s1 - s0) * (GW - 60), Y = v => GH - 30 - (v + 1.4) / 2.3 * (GH - 60);
  let d = ''; for (let i = 0; i <= 100; i++) { const s = s0 + (s1 - s0) * i / 100; d += (i ? 'L' : 'M') + r1(X(s)) + ',' + r1(Y(f(s))) + ' '; }
  out += svg(`<rect width="${GW}" height="${GH}" rx="4" fill="${C.plane}"/>` + line(30, GH - 30, GW - 30, GH - 30, C.axis, 3) + line(30, GH - 30, 30, 20, C.axis, 3) + `<path d="${d}" fill="none" stroke="${C.main}" stroke-width="5"/>`, gx, gy, GW, GH, 'Log of capacity of the rod against time: it bends upward', fade(cue(2)));
  out += svg(line(X(s0), Y(f(s0)), X(s1), Y(f(s1)), C.hl, 4, '12 10'), gx, gy, GW, GH, 'A straight chord between the two ends lies above the curve', fade(cue(4, 1.5)));
  let fd = ''; for (let i = 0; i <= 20; i++) { const s = s0 + (s1 - s0) * i / 20; fd += `${i * 5}% { transform: translate(${r1(X(s) - X(s1))}px, ${r1(Y(f(s)) - Y(f(s1)))}px); } `; }
  const kd = kf(fd);
  out += svg(dot(14, 14, 13, C.hl), gx + X(s1) - 14, gy + Y(f(s1)) - 14, 28, 28, 'A dot riding the curve as the spike grows', `${fade(cue(2))}, ${kd} ${D}ms linear ${t2}s both`);
  out += tag('time →', gx + GW - 200, gy + GH + 4, 180, { size: 26, align: 'right', anim: fade(cue(2)) });
  out += tag('log of capacity', gx + 40, gy - 44, 400, { size: 26, col: C.main, anim: fade(cue(2)) });
  out += tag('it bends upward', gx + GW - 330, gy + GH - 140, 300, { size: 30, col: C.main, anim: fade(cue(3)) });
  out += tag('chord above the curve', gx + 300, gy + 30, 400, { size: 28, col: C.hl, anim: fade(cue(4, 1.5)) });
  out += tag('ours, new (a specialist may know it)', 128, 760, 660, { cls: 'lab ours', anim: fade(cue(4, 5)) });
  out += tag('proved on paper, AI-refereed', 128, 840, 560, { cls: 'lab', anim: fade(cue(4, 5)) });
  return out + src('Two opposite spikes eˢ and 1 make a rod of length eˢ + 1: log cap = log(eˢ + 1) − log 4, exact · RESULTS.md row 5 · explore/PROVABLE-GAIN.md Thm 2.2');
});

// 25 reciprocal: Lehmer's mirrored pair across the circle
slide('reciprocal', 'std', 'Words · reciprocal', 'Reciprocal: mirrored pairs', () => {
  const cx = 620, cy = 630, Sc = 220, P = z => [cx + z[0] * Sc, cy - z[1] * Sc];
  const outR = lehmer.find(z => cabs(z) > 1.01), inR = lehmer.find(z => cabs(z) < 0.99), circ = lehmer.filter(z => Math.abs(cabs(z) - 1) < 1e-6);
  let out = planeLayer(cx, cy, Sc, 920, 560, { anim: fade(0.2) });
  const [ox, oy] = P(outR), [ix, iy] = P(inR);
  out += svg(dot(14, 14, 13, C.f), ox - 14, oy - 14, 28, 28, 'Outside the circle: 1.1763', growA(cue(2)));
  const k = kf(`from { transform: translateX(${r1(ox - ix)}px); } to { transform: translateX(0px); }`);
  out += svg(dot(14, 14, 13, C.f), ix - 14, iy - 14, 28, 28, 'Its mirror image inside: 0.8501 = 1 ÷ 1.1763', `${fade(cue(2, 1))}, ${k} 2500ms cubic-bezier(.4,0,.2,1) ${cue(2, 1)}s both`);
  out += tag('1.1763', ox - 50, oy + 20, 140, { size: 28, col: C.f, anim: fade(cue(2)) });
  out += tag('0.8501', ix - 110, iy + 20, 140, { size: 28, col: C.f, anim: fade(cue(2, 3.5)) });
  out += svg(circ.map(z => dot(P(z)[0] - cx + 460, P(z)[1] - cy + 280, 11, C.t)).join(''), cx - 460, cy - 280, 920, 560, 'Eight conjugates on the circle, each its own mirror image', fade(cue(4), 1200));
  out += tag('Lehmer’s equation reads the same forwards and backwards', 1180, 360, 600, { cls: 'say', anim: fade(cue(1)) });
  out += tag('<b>reciprocal</b>: Latin <i>reciprocus</i>, going back and forth', 1180, 560, 600, { cls: 'ety', anim: fade(cue(3)) });
  out += tag('on the circle: its own mirror', 1180, 720, 600, { cls: 'say', col: C.t, anim: fade(cue(4)) });
  return out + src('Lehmer’s roots computed in build.js; 1.176281 × 0.850137 = 1 · etymology: standard dictionaries');
});

// 26 recipbound: ghosts fade, bars compare 0.1733, 0.3723, 0.3794
slide('recipbound', 'std', 'This project · reciprocal numbers', 'Circle roots at their true length', () => {
  const cx = 420, cy = 620, Sc = 130, R4 = houseL ** 4, h = R4 * Sc + 10;
  const spikes = []; [2, 4].forEach(p => lehmer.forEach(z => { const w = pw(z, p); spikes.push([carg(w), cabs(w), p]); }));
  let real = '', ghost = '';
  spikes.forEach(([a, L, p]) => { real += line(h, h, h + L * Sc * Math.cos(a), h - L * Sc * Math.sin(a), Math.abs(L - 1) < 1e-6 ? C.chalk : (p === 2 ? C.short : C.long), 5);
    ghost += line(h, h, h + R4 * Sc * Math.cos(a), h - R4 * Sc * Math.sin(a), C.f, 2.5, '8 8'); });
  let out = svg(ghost, cx - h, cy - h, 2 * h, 2 * h, 'Dashed: Dubinin’s charge at the longest length; it fades away', `dim 1800ms ease-in ${cue(1, 1)}s both`, 'opacity:0.16;');
  out += svg(real, cx - h, cy - h, 2 * h, 2 * h, 'Lehmer’s 20 spikes at their true length', fade(0.3));
  out += tag('circle spikes count at length 1', cx - 260, cy + 270, 520, { align: 'center', anim: fade(cue(1, 1)) });
  const bx = 900, U = 2000, rows = [['Dimitrov', 0.1733, C.hl, cue(2)], ['shou, Nov 2026', 0.3723, C.f, cue(3)], ['ours', 0.3794, C.main, cue(3, 2.5)]];
  rows.forEach(([nm, v, col, t], i) => { const y = 380 + i * 130;
    out += svg(`<rect width="${r1(v * U)}" height="56" rx="3" fill="${col}"/>`, bx, y, v * U, 56, `${nm}: ${v}`, rise(t));
    out += tag(`${nm} · ${v}`, bx, y + 60, 700, { cls: 'num', size: 34, col, anim: fade(t) }); });
  out += tag('ours, new', 900, 820, 190, { cls: 'lab ours', anim: fade(cue(4)) });
  out += tag('proved given J', 1110, 820, 280, { cls: 'lab', anim: fade(cue(4)) });
  out += tag('AI-refereed', 1410, 820, 220, { cls: 'lab', anim: fade(cue(4)) });
  out += tag('shou: not ours, unrefereed', 1390, 740, 400, { size: 26, col: C.f, anim: fade(cue(3)) });
  return out + src('number of conjugates × log of the house ≥ 0.3794 for reciprocal numbers, not roots of unity · RESULTS.md row 2 · explore/PREPRINTS-CHECK.md §1');
});

// 27 theoremk: bound rising as the share off the circle shrinks
slide('theoremk', 'std', 'This project · Theorem K', 'Theorem K: fewer off the circle, more', () => {
  const gx = 200, gy = 330, W = 1000, H = 540, X = t => 60 + t / 4.4 * (W - 100), Y = v => H - 50 - v / 2.6 * (H - 90);
  const Kd = [[0.5, 0.379], [0.1, 0.629], [0.01, 1.170], [1e-4, 2.333]];
  let d = ''; for (let i = 0; i <= 100; i++) { const t = Math.log10(2) + (4.3 - Math.log10(2)) * i / 100; d += (i ? 'L' : 'M') + r1(X(t)) + ',' + r1(Y(0.25 * Math.log((Math.PI - 2) / 10 ** -t))) + ' '; }
  let out = svg(`<rect width="${W}" height="${H}" rx="4" fill="${C.plane}"/>` + line(60, H - 50, W - 40, H - 50, C.axis, 3) + line(60, H - 50, 60, 20, C.axis, 3) + line(60, Y(0.1733), W - 40, Y(0.1733), C.hl, 3), gx, gy, W, H, 'Chart: across, the share of conjugates off the circle, smaller to the right; up, the bound; Dimitrov 0.1733 drawn flat', fade(0.2));
  out += tag('Dimitrov 0.1733', gx + X(2.6), gy + Y(0.1733) - 40, 260, { size: 26, col: C.hl });
  Kd.forEach(([k, c], i) => { const x = X(Math.log10(1 / k)), y = Y(c);
    out += svg(`<rect x="0" y="0" width="56" height="${r1(Y(0) - y)}" fill="${C.main}" fill-opacity="0.85"/>`, gx + x - 28, gy + y, 56, Y(0) - y, `Share ${k}: bound ${c}`, rise(cue(2, i * 1.2)));
    out += tag(c.toFixed(3), gx + x - 80, gy + y - 52, 160, { cls: 'num', size: 32, col: C.main, align: 'center', anim: fade(cue(2, i * 1.2 + 0.4)) });
    out += tag(['½', '1 in 10', '1 in 100', '1 in 10,000'][i], gx + x - 100, gy + H - 46, 200, { size: 26, align: 'center', anim: fade(cue(1)) }); });
  out += svg(`<path d="${d}" fill="none" stroke="${C.chalk2}" stroke-width="3" stroke-dasharray="10 9"/>`, gx, gy, W, H, 'Dashed: the same step for each shrink by the same factor (a quarter of the log)', fade(cue(3), 1400));
  out += tag('share off the circle →', gx + W - 420, gy + H + 6, 400, { size: 26, align: 'right' });
  out += tag('same step for each tenfold shrink', 1260, 420, 520, { cls: 'say', anim: fade(cue(3)) });
  out += tag('ours, new', 1260, 640, 190, { cls: 'lab ours', anim: fade(cue(4)) });
  out += tag('proved given J', 1260, 710, 280, { cls: 'lab', anim: fade(cue(4)) });
  out += tag('numerical checks, no referee', 1260, 780, 520, { cls: 'lab warn', anim: fade(cue(4, 1)) });
  return out + src('Dashed curve: ¼·log((π−2) ÷ share), computed in build.js · explore/KAPPA-BOUND.md Verdict 1 · RESULTS.md row 3');
});

// 28 ladder: the bars, a few at a time
slide('ladder', 'std', 'Where every constant stands', 'Where every constant stands', () => {
  const rows = [
    ['Dimitrov 2019 (Dubinin’s bound)', 0.1733, C.hl, 'cited', 2],
    ['Ours: Theorem J alone', 0.2114, C.axis, 'beaten', 3],
    ['Conjecture A', 0.2228, C.axis, 'open', 3],
    ['Smyth: not reciprocal', 0.2812, C.f, 'cited', 4],
    ['He Qijun, Nov 2026', 0.3466, C.f, 'not ours', 4],
    ['shou, Nov 2026: reciprocal', 0.3723, C.f, 'not ours', 5],
    ['Ours: reciprocal', 0.3794, C.main, 'ours · AI-refereed', 5],
    ['Pritsker: none on the circle', 0.4407, C.f, 'cited', 5]];
  const U = 1900, x0 = 128;
  let out = '';
  rows.forEach(([nm, v, col, lb, c], i) => { const y = 300 + i * 74;
    out += `<div class="row" style="left:${x0}px;top:${y}px;width:1664px;animation:${rise(cue(c, (i % 3) * 0.6))};"><p class="k" style="width:520px;font-size:32px;">${nm}</p><div class="bar" style="width:${r1(v * U)}px;background:${col};"></div><p style="font-size:32px;color:${col};">${v.toFixed(4)}</p><p style="font-size:24px;color:#8c8a84;">${lb}</p></div>`; });
  const xd = x0 + 520 + 24 + lg2 / 2 * U;
  out += svg(line(4, 4, 4, 600, C.t, 4, '10 8'), xd - 4, 290, 8, 604, 'Dashed line at 0.3466, twice Dimitrov’s constant', fade(cue(6)));
  out += tag('twice Dimitrov: 0.3466', xd - 200, 896, 400, { size: 28, col: C.t, align: 'center', anim: fade(cue(6)) });
  return out + src('number of conjugates × log of the house ≥ each value · explore/SN-ATTEMPT.md §3.4 · explore/PREPRINTS-CHECK.md · RESULTS.md');
});

// 29 doubled: three kinds of numbers, each clears 0.3466
slide('doubled', 'std', 'The doubled Dimitrov constant', 'Twice Dimitrov’s constant', () => {
  const base = 860, U = 560, cols = [
    ['multiply to something other than ±1', [['classical', 0.6931, C.f]], cue(2)],
    ['multiply to ±1, not reciprocal', [['He Qijun', 0.3466, C.f]], cue(3)],
    ['reciprocal', [['shou', 0.3723, C.f], ['ours', 0.3794, C.main]], cue(4)]];
  let out = '';
  cols.forEach(([nm, bars, t], i) => { const x = 200 + i * 520;
    bars.forEach(([who, v, col], j) => { const h = v * U, bx = x + j * 140;
      out += svg(`<rect width="110" height="${r1(h)}" fill="${col}"/>`, bx, base - h, 110, h, `${nm}: ${who} ${v}`, rise(t + j * 1.5));
      out += tag(`${who}<br>${v}`, bx - 20, base - h - 90, 160, { size: 28, col, align: 'center', anim: fade(t + j * 1.5) }); });
    out += tag(nm, x - 20, base + 10, 440, { size: 28, anim: fade(t) }); });
  out += svg(line(0, 4, 1560, 4, C.t, 5, '14 10'), 160, base - lg2 / 2 * U - 4, 1560, 8, 'The line at 0.3466: every kind clears it', fade(cue(5)));
  out += tag('0.3466 = twice Dimitrov', 860, base - lg2 / 2 * U + 14, 340, { size: 28, col: C.t, anim: fade(cue(5)) });
  out += tag('known: not ours first (He + shou, unrefereed, Nov 2026)', 128, 300, 1000, { cls: 'lab warn', anim: fade(cue(5, 2)) });
  out += tag('ours: a second route, AI-refereed', 1160, 300, 600, { cls: 'lab ours', anim: fade(cue(5, 4)) });
  return out + src('Classical: house(α)ⁿ ≥ |N(α)| ≥ 2 · He Cor 4.3 · RESULTS.md row 7 · FINDINGS F371 · explore/PREPRINTS-CHECK.md Verdict 2, 4');
});

// 30 lean: three progress rows
slide('lean', 'std', 'Machine checking · Lean 4', 'How far a machine has checked it', () => {
  const rows = [['Theorem J (ours)', 1, C.main, 'no sorry, comparator PASS', cue(2)], ['He Qijun’s inequality (formalised by us)', 1, C.f, '618 lines, no sorry, PASS', cue(3)], ['The join: the doubled constant', 44 / 76, C.axis, '44 of 76 files build; not proved', cue(4)]];
  let out = tag('Lean checks every step of a proof by machine.', 128, 300, 1600, { cls: 'say', anim: fade(cue(1)) });
  rows.forEach(([nm, frac, col, st, t], i) => { const y = 420 + i * 150;
    out += `<div class="row" style="left:128px;top:${y}px;width:1664px;flex-direction:column;align-items:flex-start;gap:10px;animation:${rise(t)};"><p>${nm}</p><div style="display:flex;align-items:center;gap:24px;"><div style="width:900px;height:40px;border:2px solid #8c8a84;border-radius:3px;box-sizing:border-box;"><div style="width:${r1(frac * 896)}px;height:36px;background:${col};"></div></div><p style="font-size:28px;color:#a9a59c;">${st}</p></div></div>`; });
  out += tag('single kernel only: no second checker has replayed these', 128, 860, 1100, { cls: 'lab warn', anim: fade(cue(5)) });
  return out + src('lean/THEOREM-J-LEG.md · lean/HE-LEG.md · lean/ASSEMBLY.md (house_ge_doubled frozen, not proved) · board/METRICS.md §3');
});

// 31 honest: other people's work
const rowsSlide = (rows, finalLine) => { let out = '';
  rows.forEach(([a, b, cls, c], i) => { out += `<div class="row" style="left:128px;top:${320 + i * 106}px;width:1664px;animation:${rise(c)};"><p style="width:860px;font-size:38px;">${a}</p><p class="tg lab ${cls}" style="position:static;font-size:28px;">${b}</p></div>`; });
  return out + (finalLine || ''); };
slide('honest', 'std', 'Honest labels · board/METRICS.md', 'Other people’s work', () => rowsSlide([
  ['Dubinin’s hedgehog bound', 'cited · published', '', cue(2)],
  ['Dimitrov’s constant 0.1733', 'cited · published', '', cue(2, 1)],
  ['Conjecture A (Dubinin’s exercise)', 'open conjecture', 'open', cue(3)],
  ['He Qijun’s inequality', 'his · we checked it in Lean', '', cue(4)],
  ['The doubled constant 0.3466', 'He + shou first', 'warn', cue(4, 3)]]) + src('board/METRICS.md §2–3 · RESULTS.md · deck/DUBININ-CHECK.md §1'));
slide('ours', 'std', 'Honest labels · board/METRICS.md', 'Our work, and how far it is checked', () => rowsSlide([
  ['Theorem J', 'Lean, single kernel', 'ours', cue(2)],
  ['Two-length inequality · convexity', 'proved on paper, AI-refereed', 'ours', cue(3)],
  ['Reciprocal bound 0.3794', 'given J · AI-refereed', 'ours', cue(3, 3)],
  ['Theorem K', 'given J · numerical checks, no referee', 'ours', cue(4)],
  ['Second route to 0.3466', 'AI-refereed · Lean join unfinished', 'ours', cue(4, 2)]],
  tag('No human mathematician has checked any of this.', 128, 860, 1400, { cls: 'say', col: C.hl, anim: fade(cue(5)) })) + src('board/METRICS.md §2–3 · RESULTS.md rows 1–7 · convexity: a specialist may know it'));

// 33 recap
slide('recap', 'std', 'Recap', 'One question is left', () => {
  const cx = 1520, cy = 620, Sc = 190;
  let out = '';
  for (let k = 0; k < 8; k++) { const L = k % 2 ? 0.6 : 1; out += spikeLayer(cx, cy, 2 * Math.PI * k / 8, L * Sc, L === 1 ? C.long : C.short, 9, `Alternating star, spike ${k + 1}`, growA(cue(4, k * 0.25))); }
  out += tag('Dubinin: a hedgehog is bounded by its longest spike.', 128, 320, 1100, { cls: 'say', anim: fade(cue(1)) });
  out += tag('Dimitrov: conjugates make a hedgehog; his constant 0.1733.', 128, 420, 1100, { cls: 'say', anim: fade(cue(2)) });
  out += tag('Ours: each spike counted at its own length.', 128, 520, 1100, { cls: 'say', col: C.vin, anim: fade(cue(3)) });
  out += tag('Is the alternating star always the worst case?', 128, 660, 1000, { cls: 'say', size: 56, col: C.hl, anim: fade(cue(4)) });
  return out + src('RESULTS.md · explore/DUBININ-EXERCISE.md · No human mathematician has checked any of this.');
});

// ---------- write ----------
const order = Object.keys(S);
fs.mkdirSync(dir, { recursive: true });
for (const id of order) {
  const { cls, step, title, body } = S[id];
  const f = path.join(dir, id + '.html');
  let keep = '';
  if (fs.existsSync(f)) { const old = fs.readFileSync(f, 'utf8'); const mm = old.match(/(<img class="vo"[^>]*>\n?)?(<aside>[\s\S]*<\/aside>\n?)?\s*<\/section>\s*$/); if (mm) keep = (mm[1] || '') + (mm[2] || ''); }
  const bg = /paper/.test(cls) ? '#efe7d6' : '#222222';
  const head = step ? `<p class="step a1">${step}</p>\n<h2 class="a1">${title}</h2>\n` : '';
  const html = `<section id="${id}" class="${cls}" style="background:${bg};" data-transition="fade">\n${head}${body}\n${keep}</section>\n`;
  const pinned = (html.match(/class="(ly|tg|row|src|vo|wip)\b/g) || []).length;
  if (pinned > 24) console.warn(id, 'pinned children', pinned, '> 24');
  fs.writeFileSync(f, html);
  const svgs = html.match(/<svg[\s\S]*?<\/svg>/g) || []; svgs.forEach(s => { if (s.length > 52000) console.warn(id, 'svg over 52 KB'); });
}
// slides no longer in the deck
const gone = fs.readdirSync(dir).filter(f => f.endsWith('.html') && !order.includes(f.replace(/\.html$/, '')));
gone.forEach(f => fs.unlinkSync(path.join(dir, f)));
fs.writeFileSync(path.join(__dirname, 'removed.txt'), gone.map(f => 'project/slides/' + f).join('\n'));
fs.writeFileSync(path.join(__dirname, 'project', 'deck.css'), fs.readFileSync(path.join(__dirname, 'deck-base.css'), 'utf8') + '\n/* generated by build.js: per-slide motion */\n' + K);
const dj = path.join(__dirname, 'project', 'deck.json');
const d = JSON.parse(fs.readFileSync(dj, 'utf8'));
d.order = order; d.cover = 'cover';
d.title = 'Dubinin’s hedgehog bound and the doubled Dimitrov constant';
d.sections = {
  s1: { description: 'Equations, their solutions as points, and the question of how close to the circle they can sit.', start: 'cover' },
  s2: { description: 'Capacity: from the condenser to the round wire seen from far away.', start: 'condenser' },
  s3: { description: 'Hedgehogs and Dubinin’s bound; how Dimitrov used it.', start: 'hedgehog' },
  s4: { description: 'The open question and Theorem J, with its consequences.', start: 'conja' },
  s5: { description: 'The doubled constant, machine checking, and honest labels.', start: 'ladder' },
};
fs.writeFileSync(dj, JSON.stringify(d));
console.log('built', order.length, 'slides; removed', gone.length, '; keyframes', kN);
console.log('plastic house', houseP.toFixed(6), '| Lehmer house', houseL.toFixed(6), 'house^4', (houseL ** 4).toFixed(4), 'on circle', onCircle, '| J2(0)', J2(0).toFixed(4), '| m(1)', m(1).toFixed(4));
