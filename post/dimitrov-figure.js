// post/dimitrov-figure.js — the figure for POST-DRAFT-2 (Dimitrov's constant and the two-length hedgehog conjecture).
// Run: node post/dimitrov-figure.js   (≈2–3 min)  → post/dimitrov-figure.svg, post/dimitrov-figure.facts.json,
//      post/dimitrov-figure.inner.svgfrag (the same drawing without the outer <svg>, for the board frame).
// Everything drawn is computed here or by the project's own solvers in explore/:
//   explore/dimitrov-capacity.js  (boundary-element capacity of unions of segments, error ≈ 3e-4)
//   explore/dimitrov-check-sc.js  (exact conformal-map capacity of radial-slit hedgehogs, maximisation over directions)
const fs = require('fs'), path = require('path');
const EX = path.join(__dirname, '..', 'explore');
const { hedgehog, C } = require(path.join(EX, 'dimitrov-capacity.js'));
// dimitrov-check-sc.js runs a counterexample search when loaded; restrict it to the trivial case n=1, b=0.5.
const argvSave = process.argv.slice(); process.argv.push('search-only', 'n=1', 'b=0.5');
const log0 = console.log; console.log = () => {};
const SC = require(path.join(EX, 'dimitrov-check-sc.js'));
console.log = log0; process.argv = argvSave;

const out = { date: '2026-12-08' };
// ---------- A. roots of Lehmer's polynomial (reciprocal, conjugates on the unit circle: the binding case) ----------
const lehmer = [1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]; // x^10 + x^9 - x^7 - x^6 - x^5 - x^4 - x^3 + x + 1 (highest first)
function roots(cf) { // Durand–Kerner
  const n = cf.length - 1, a = cf.map(c => [c / cf[0], 0]);
  const ev = z => { let r = [1, 0]; for (let i = 1; i <= n; i++) r = C.add(C.mul(r, z), a[i]); return r; };
  let z = [...Array(n)].map((_, k) => C.mul([0.9, 0], C.exp(2 * Math.PI * k / n + 0.4)));
  for (let it = 0; it < 2000; it++) z = z.map((zi, i) => { let d = [1, 0]; z.forEach((zj, j) => { if (j !== i) d = C.mul(d, C.sub(zi, zj)); }); return C.sub(zi, C.div(ev(zi), d)); });
  return z;
}
const al = roots(lehmer), n = al.length;
const pw = (z, k) => { let r = [1, 0]; for (let i = 0; i < k; i++) r = C.mul(r, z); return r; };
const house = Math.max(...al.map(C.abs));
const onCircle = al.filter(z => Math.abs(C.abs(z) - 1) < 1e-9).length;
const spikes = []; al.forEach(z => { spikes.push({ v: pw(z, 2), kind: 2 }); spikes.push({ v: pw(z, 4), kind: 4 }); });
// merge spikes on the same ray (union = longest one), then compute the capacity of the hedgehog
const byDir = new Map(); for (const s of spikes) { const key = Math.round(Math.atan2(s.v[1], s.v[0]) * 1e6); const o = byDir.get(key); if (!o || C.abs(s.v) > C.abs(o.v)) byDir.set(key, s); }
const merged = [...byDir.values()];
const dK = hedgehog(merged.map(s => s.v), 40);
const R = house, dub = Math.pow(Math.pow(R, 8 * n) / 4, 1 / (2 * n)), conjA = Math.pow((Math.pow(R, 4 * n) + Math.pow(R, 2 * n)) / 4, 1 / n);
Object.assign(out, { lehmerHouse: house, lehmerOnCircle: onCircle, lehmerSpikes: spikes.length, lehmerDistinctRays: merged.length,
  lehmerCapacity: dK, lehmerDubininBound: dub, lehmerConjABound: conjA, lehmerNLogHouse: n * Math.log(house) });

// ---------- C. maximal capacity over directions vs the conjectured formula ----------
const bs = [0.1, 0.2, 0.3, 0.4, 0.5, 0.6, 0.7, 0.8, 0.9];
const pts = []; let maxRatio = 0, nMax = 0;
for (const nn of [2, 3]) for (const b of bs) for (const order of ['alt', 'clu']) {
  const L = []; for (let i = 0; i < 2 * nn; i++) L.push(order === 'alt' ? (i % 2 ? b : 1) : (i < nn ? 1 : b));
  const r = SC.maxOverDirections(L, 2, 150); nMax++;
  const f = Math.pow((1 + b ** nn) / 4, 1 / nn); maxRatio = Math.max(maxRatio, r.best / f);
  pts.push({ n: nn, b, order, cap: r.best, formula: f });
}
Object.assign(out, { maximisations: nMax, worstRatioToFormula: maxRatio, points: pts });
const cA = 0.5 * Math.log((Math.sqrt(17) - 1) / 2), cD = Math.log(2) / 4;
Object.assign(out, { cDimitrov: cD, cConjA: cA, cConjARecip: 2 * cA });

// ---------- drawing ----------
const W = 1600, H = 2120;
const INK = '#1b1c20', MUT = '#575a63', RULE = '#d8d6cf', GRID = '#ebe9e3', BLUE = '#0072b2', VERM = '#d55e00', V2 = '#c45a0c', CTX = '#c4c2bb';
const T = (x, y, s, txt, o = {}) => `<text x="${x.toFixed(1)}" y="${y.toFixed(1)}" font-size="${s}" fill="${o.fill || INK}" font-weight="${o.w || 400}" text-anchor="${o.a || 'start'}"${o.mono ? ' font-family="IBM Plex Mono, Menlo, monospace"' : ''}${o.it ? ' font-style="italic"' : ''}>${txt}</text>`;
const Ln = (x1, y1, x2, y2, c, w = 2, extra = '') => `<line x1="${x1.toFixed(1)}" y1="${y1.toFixed(1)}" x2="${x2.toFixed(1)}" y2="${y2.toFixed(1)}" stroke="${c}" stroke-width="${w}"${extra}></line>`;
const Sq = (x, y, r, fill, stroke = 'none', sw = 0) => `<rect x="${(x - r).toFixed(1)}" y="${(y - r).toFixed(1)}" width="${2 * r}" height="${2 * r}" fill="${fill}" stroke="${stroke}" stroke-width="${sw}"></rect>`;
const S = [];
S.push(`<rect width="${W}" height="${H}" fill="#fbfaf7"></rect>`);
S.push(T(48, 66, 28, 'SCHINZEL–ZASSENHAUS · DIMITROV’S CONSTANT · AN OPEN CONJECTURE', { w: 600, fill: MUT }));
S.push(T(48, 136, 54, 'Every spike is charged at the longest length.', { w: 600 }));
S.push(T(48, 198, 54, 'Half of them are much shorter.', { w: 600 }));
S.push(T(48, 250, 28, 'Dimitrov 2019: house(α) ≥ 2^(1/(4n)) unless α is a root of unity. All panels are computed.', { fill: MUT }));

// panel A
const ax = 400, ay = 670, sc = 150;
S.push(T(48, 330, 30, 'A · The hedgehog of an actual α', { w: 600 }));
S.push(T(48, 366, 24, `Lehmer’s polynomial: n = 10, house ${house.toFixed(5)},`, { fill: MUT }));
S.push(T(48, 398, 24, `${onCircle} of 10 conjugates on |z| = 1 (the binding case)`, { fill: MUT }));
S.push(`<circle cx="${ax}" cy="${ay}" r="${sc}" fill="none" stroke="${RULE}" stroke-width="2" stroke-dasharray="6 6"></circle>`);
for (const s of spikes.filter(s => s.kind === 4)) S.push(Ln(ax, ay, ax + s.v[0] * sc, ay - s.v[1] * sc, BLUE, 4));
for (const s of spikes.filter(s => s.kind === 2)) S.push(Ln(ax, ay, ax + s.v[0] * sc, ay - s.v[1] * sc, VERM, 4));
for (const z of al) S.push(Sq(ax + z[0] * sc, ay - z[1] * sc, 6, INK, '#fbfaf7', 2));
S.push(Sq(ax, ay, 4, INK));
const lx = 60, ly = 880;
S.push(Ln(lx, ly, lx + 40, ly, BLUE, 5)); S.push(T(lx + 52, ly + 8, 24, 'spikes to αᵢ⁴ (length ≤ R⁴)'));
S.push(Ln(lx, ly + 36, lx + 40, ly + 36, VERM, 5)); S.push(T(lx + 52, ly + 44, 24, 'spikes to αᵢ² (length ≤ R²)'));
S.push(Sq(lx + 20, ly + 72, 6, INK)); S.push(T(lx + 52, ly + 80, 24, 'conjugates αᵢ · dashed: |z| = 1'));
S.push(T(60, 1006, 24, `computed d(K) = ${dK.toFixed(3)} (≥ 1, as it must be)`, { fill: INK, w: 600 }));
S.push(T(60, 1040, 24, `bounds: Dubinin ${dub.toFixed(3)} · Conjecture A ${conjA.toFixed(3)}`, { fill: MUT }));

// panel B: alternating star n = 5 and its image under z ↦ z⁵
const bx = 1110, by = 640, bsc = 200, nB = 5, aB = 1, bB = 0.72;
S.push(T(830, 330, 30, 'B · The extremal shape: an alternating star', { w: 600 }));
S.push(T(830, 366, 24, `5 long spikes (a) between 5 short ones (b = ${bB}a)`, { fill: MUT }));
for (let k = 0; k < nB; k++) { const t = Math.PI / 2 + 2 * Math.PI * k / nB, t2 = t + Math.PI / nB;
  S.push(Ln(bx, by, bx + aB * bsc * Math.cos(t), by - aB * bsc * Math.sin(t), BLUE, 5));
  S.push(Ln(bx, by, bx + bB * bsc * Math.cos(t2), by - bB * bsc * Math.sin(t2), VERM, 5)); }
const segY = 920, segX0 = 880, segS = 540;
S.push(T(bx, 868, 26, 'z ↦ z⁵ folds it onto one segment ↓', { a: 'middle', fill: MUT }));
const z0x = segX0 + segS * bB ** 5, segEnd = segX0 + segS * (aB ** 5 + bB ** 5);
S.push(Ln(segX0, segY, z0x, segY, VERM, 6)); S.push(Ln(z0x, segY, segEnd, segY, BLUE, 6));
S.push(Sq(z0x, segY, 5, INK)); S.push(T(z0x, segY + 34, 22, '0', { a: 'middle', fill: MUT }));
S.push(T(segX0, segY + 34, 22, '−b⁵', { a: 'middle', fill: MUT })); S.push(T(segEnd, segY + 34, 22, 'a⁵', { a: 'middle', fill: MUT }));
S.push(T(830, 1006, 24, 'segment capacity = length/4, so d(star)⁵ = (a⁵ + b⁵)/4', { fill: MUT }));
S.push(T(830, 1040, 24, 'Conjecture A: no arrangement of the lengths beats it', { fill: INK, w: 600 }));

// panel C (left): capacity vs b, alternating maxima on the formula
const px0 = 130, px1 = 760, py0 = 1210, py1 = 1560; const xv = b => px0 + (px1 - px0) * b, yv = c => py1 - (py1 - py0) * (c - 0.45) / (0.82 - 0.45);
S.push(T(48, 1120, 30, 'C · Best capacity found vs the conjectured formula', { w: 600 }));
S.push(T(48, 1156, 24, 'n spikes of length 1 and n of length b, all directions free; exact conformal-map solver, local search', { fill: MUT }));
for (const c of [0.5, 0.6, 0.7, 0.8]) { S.push(Ln(px0, yv(c), px1, yv(c), GRID, 1.5)); S.push(T(px0 - 12, yv(c) + 8, 22, c.toFixed(1), { a: 'end', fill: MUT, mono: true })); }
for (const b of [0, 0.5, 1]) S.push(T(xv(b), py1 + 32, 22, String(b), { a: 'middle', fill: MUT, mono: true }));
S.push(Ln(px0, py1, px1, py1, RULE, 2));
S.push(T((px0 + px1) / 2, py1 + 62, 22, 'b (short / long)', { a: 'middle', fill: MUT }));
for (const nn of [2, 3]) {
  const dubY = yv(Math.pow(4, -1 / (2 * nn)));
  S.push(Ln(px0, dubY, px1, dubY, MUT, 2.5, ' stroke-dasharray="10 8"'));
  let d = ''; for (let i = 0; i <= 100; i++) { const b = i / 100; d += (i ? 'L' : 'M') + xv(b).toFixed(1) + ' ' + yv(Math.pow((1 + b ** nn) / 4, 1 / nn)).toFixed(1); }
  S.push(`<path d="${d}" fill="none" stroke="${nn === 2 ? BLUE : VERM}" stroke-width="4"></path>`);
  for (const p of pts.filter(p => p.n === nn && p.order === 'alt')) S.push(Sq(xv(p.b), yv(p.cap), 8, nn === 2 ? BLUE : VERM, '#fbfaf7', 2));
  S.push(T(px0 + 8, dubY - 10, 20, `Dubinin (longest spike only), n = ${nn}`, { fill: MUT }));
}
S.push(T(xv(0.3), yv(0.468), 22, 'n = 2: ((1 + b²)/4)^(1/2)', { fill: BLUE, w: 600 }));
S.push(T(xv(0.02), yv(0.672), 22, 'n = 3: ((1 + b³)/4)^(1/3)', { fill: V2, w: 600 }));
S.push(T(px0, py1 + 96, 22, 'squares: best found, alternating order: on the curve', { fill: INK }));

// panel C (right): other orders stay below
const qx0 = 930, qx1 = 1550; const xq = b => qx0 + (qx1 - qx0) * b, yq = r => py1 - (py1 - py0) * (r - 0.990) / (1.0015 - 0.990);
for (const r of [0.99, 0.995, 1.0]) { S.push(Ln(qx0, yq(r), qx1, yq(r), r === 1 ? INK : GRID, r === 1 ? 2.5 : 1.5)); S.push(T(qx0 - 12, yq(r) + 8, 22, r.toFixed(3), { a: 'end', fill: MUT, mono: true })); }
S.push(T(qx1, yq(1) - 12, 20, 'the formula', { a: 'end', fill: INK, w: 600 }));
for (const b of [0, 0.5, 1]) S.push(T(xq(b), py1 + 32, 22, String(b), { a: 'middle', fill: MUT, mono: true }));
S.push(Ln(qx0, py1, qx1, py1, RULE, 2));
S.push(T((qx0 + qx1) / 2, py1 + 62, 22, 'b (short / long)', { a: 'middle', fill: MUT }));
for (const nn of [2, 3]) { let d = ''; pts.filter(p => p.n === nn && p.order === 'clu').forEach((p, i) => { d += (i ? 'L' : 'M') + xq(p.b).toFixed(1) + ' ' + yq(p.cap / p.formula).toFixed(1); });
  S.push(`<path d="${d}" fill="none" stroke="${nn === 2 ? BLUE : VERM}" stroke-width="2"></path>`);
  for (const p of pts.filter(p => p.n === nn && p.order === 'clu')) S.push(Sq(xq(p.b), yq(p.cap / p.formula), 7, '#fbfaf7', nn === 2 ? BLUE : VERM, 3)); }
S.push(T(830, 1200, 22, 'best found ÷ formula, clustered order aa…bb…', { fill: MUT }));
S.push(T(qx0, py1 + 96, 22, 'clustered orders stay strictly below (n = 2 blue, n = 3 orange)', { fill: INK }));

// panel D: constants
const dx0 = 140, dx1 = 1540, dy = 1860, cv = c => dx0 + (dx1 - dx0) * (c - 0.15) / (0.47 - 0.15);
S.push(T(48, 1740, 30, 'D · The constant c in house(α) ≥ e^(c/n)', { w: 600 }));
S.push(T(48, 1776, 24, 'filled: proved · hollow: would follow from Conjecture A · grey: only for a subclass of α', { fill: MUT }));
S.push(Ln(dx0, dy, dx1, dy, RULE, 3));
for (const c of [0.2, 0.3, 0.4]) { S.push(Ln(cv(c), dy - 8, cv(c), dy + 8, RULE, 2)); S.push(T(cv(c), dy + 36, 20, c.toFixed(1), { a: 'middle', fill: MUT, mono: true })); }
const marks = [
  [cD, 'fill', INK, '0.1733 Dimitrov 2019, all α', -1],
  [cA, 'hollow', VERM, '0.2228 if Conj. A, all α', 1],
  [Math.log(1.324717957), 'fill', CTX, '0.2812 Smyth, non-recip.', -1],
  [0.3096, 'fill', CTX, '0.3096 Dubickas, non-recip.', 1],
  [Math.log(1 + Math.SQRT2) / 2, 'fill', CTX, '0.4407 Pritsker, recip. no circle roots', -1],
  [2 * cA, 'hollow', CTX, '0.4457 if Conj. A, same class', 1],
];
for (const [c, kind, col, lab, side] of marks) {
  S.push(kind === 'fill' ? Sq(cv(c), dy, 10, col, '#fbfaf7', 2) : Sq(cv(c), dy, 9, '#fbfaf7', col, 4));
  const ty = side < 0 ? dy - 26 : dy + 74;
  S.push(T(cv(c), ty, 22, lab, { a: c > 0.42 ? 'end' : c < 0.19 ? 'start' : 'middle', fill: col === CTX ? MUT : (col === VERM ? V2 : INK), w: col === CTX ? 400 : 600 }));
}
S.push(T(48, 2010, 22, 'The binding case is reciprocal α with conjugates on |z| = 1 (like Lehmer’s): there only (log 2)/4 is known.', { fill: MUT }));
S.push(T(48, H - 34, 22, '2026-12-08', { mono: true, fill: MUT }));
S.push(T(W - 48, H - 34, 22, `${nMax} maximisations · ${merged.length}-spike capacity solve · worst max/formula ${maxRatio.toFixed(6)}`, { a: 'end', mono: true, fill: MUT }));

const inner = S.join('\n');
fs.writeFileSync(path.join(__dirname, 'dimitrov-figure.inner.svgfrag'), inner);
fs.writeFileSync(path.join(__dirname, 'dimitrov-figure.svg'), `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" font-family="Inter, Helvetica Neue, Arial, sans-serif">\n${inner}\n</svg>\n`);
out.width = W; out.height = H;
fs.writeFileSync(path.join(__dirname, 'dimitrov-figure.facts.json'), JSON.stringify(out, null, 1));
console.log(JSON.stringify({ house, onCircle, dK, dub, conjA, nMax, maxRatio, cA, cD }));
