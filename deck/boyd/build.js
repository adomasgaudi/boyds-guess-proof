// Builds project/slides/*.html and project/deck.css for the deck "Boyd’s guess: the progress" (2026-12-10).
// Pictures from computed data; parts arrive at cue marks {n} of deck/NARRATION-BOYD.md (times from <clips>/<id>.times.json).
// Usage: node build.js <clipsDir> [wip]. Helpers copied from ../dubinin/build.js.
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

// ================= Boyd deck slides =================
const TAU = 2 * Math.PI;
const Q3 = roots([1, 1, 0, -1]);                 // x³ + x² − 1 (Boyd's extremal)
const PL = roots([1, 0, -1, -1]);                // x³ − x − 1 (plastic)
const th0 = Math.max(...PL.map(cabs)), B = th0 ** 1.5, hQ = Math.max(...Q3.map(cabs));
const inv = z => { const q = z[0] * z[0] + z[1] * z[1]; return [z[0] / q, -z[1] / q]; };
const famRoots = k => { const out = []; Q3.forEach(r => { const R = cabs(r) ** (1 / k), a = carg(r); for (let j = 0; j < k; j++) { const t = (a + TAU * j) / k; out.push([R * Math.cos(t), R * Math.sin(t)]); } }); return out; };
const f4 = v => v.toFixed(4);
const say = (t, x, y, w, a, o = {}) => tag(t, x, y, w, Object.assign({ cls: 'say', anim: a }, o));
const lab = (t, x, y, w, a, kind = '') => `<p class="tg lab${kind ? ' ' + kind : ''}" style="left:${x}px;top:${y}px;width:${w}px;animation:${a};">${t}</p>`;
// dots of a root set in a plane panel centred at (cx, cy), scale S; one layer
function dotsLayer(zs, cx, cy, S, w, h, col, r, label, anim, extra = '') {
  const X = w / 2, Y = h / 2; return svg(zs.map(z => dot(X + z[0] * S, Y - z[1] * S, r, col)).join('') + extra, cx - w / 2, cy - h / 2, w, h, label, anim);
}
// one dot that appears at t0 and moves from z0 to z1 at t1
function moveDot(z0, z1, cx, cy, S, col, r, t0, t1, label, dur = 2600) {
  const x0 = cx + z0[0] * S, y0 = cy - z0[1] * S, dx = (z1[0] - z0[0]) * S, dy = -(z1[1] - z0[1]) * S;
  const k = kf(`from { transform: translate(0px, 0px); } to { transform: translate(${r1(dx)}px, ${r1(dy)}px); }`);
  return svg(dot(r + 2, r + 2, r, col), x0 - r - 2, y0 - r - 2, 2 * r + 4, 2 * r + 4, label, `${fade(t0)}, ${k} ${dur}ms cubic-bezier(.4,0,.2,1) ${t1}s both`);
}
const growX = (t, d = 1400) => `growx ${d}ms cubic-bezier(.2,.8,.2,1) ${t}s both`;
const fadeDim = (t0, t1) => `fade 900ms ease-out ${t0}s both, dim 1200ms ease-out ${t1}s forwards`;

// 1 cover
slide('cover', 'cover', '', '', () => {
  const cx = 1420, cy = 560, S = 230, z = famRoots(4);
  let g = planeLayer(cx, cy, S, 760, 760, { anim: fade(cue(1)), label: 'A plane with the unit circle: the wall' });
  z.forEach((p, i) => { g += svg(dot(14, 14, 11, cabs(p) > 1 ? C.q : C.vin), cx + p[0] * S - 14, cy - p[1] * S - 14, 28, 28, `Solution ${i + 1} of x¹² + x⁸ − 1`, growA(cue(2, i * 0.2))); });
  return `${wip ? '<p class="wip">Being built: a narrated deck on tonight’s work on Boyd’s guess · 10 Dec</p>' : ''}
<p class="step a1">Whole-number equations · a narrated deck</p>
<h1 class="a1">Boyd’s guess</h1>
${say('How far past the wall must the farthest point stand?', 128, 560, 860, fade(cue(3)), { col: C.chalk2 })}
${tag('Tonight’s progress · 10 December 2026', 128, 700, 860, { cls: 'num', anim: fade(cue(3, 2)) })}
${tag('No human mathematician has checked any of this.', 128, 790, 860, { anim: fade(cue(4)), col: C.hl })}
${g}${tag('the wall', cx + 175, cy - 205, 200, { size: 28, anim: fade(cue(2)) })}`;
});

// 2 roots
slide('roots', 'std', 'Equations · their solutions as places', 'Solutions are places in a plane', () => {
  const cx = 620, cy = 640, S = 230, P = z => [cx + z[0] * S, cy - z[1] * S];
  const real = Q3.find(z => Math.abs(z[1]) < 1e-9), pair = Q3.filter(z => Math.abs(z[1]) > 1e-9);
  const [rx, ry] = P(real); const [ax, ay] = P(pair[0]), [bx, by] = P(pair[1]);
  const team = svg(`<polygon points="${[real, ...pair].map(z => `${r1(460 + z[0] * S)},${r1(280 - z[1] * S)}`).join(' ')}" fill="none" stroke="${C.vin}" stroke-width="2" stroke-dasharray="4 8"/>`, cx - 460, cy - 280, 920, 560, 'A dashed triangle joining the three solutions: one team', fade(cue(4)));
  return `${planeLayer(cx, cy, S, 920, 560, { anim: fade(0.3) })}
${tag('number line', cx + 300, cy + 10, 200, { size: 26, anim: fade(0.3) })}
${tag('x³ + x² − 1 = 0', 1180, 360, 620, { cls: 'num', size: 56, anim: fade(cue(1)) })}
${svg(dot(14, 14, 13, C.vin), rx - 14, ry - 14, 28, 28, 'The solution on the number line, 0.7549', growA(cue(2)))}
${tag('0.7549', rx - 40, ry + 20, 160, { cls: 'num', col: C.vin, anim: fade(cue(2, 0.6)) })}
${svg(dot(14, 14, 13, C.vin), ax - 14, ay - 14, 28, 28, 'Solution off the line, upper', growA(cue(3)))}
${svg(dot(14, 14, 13, C.vin), bx - 14, by - 14, 28, 28, 'Solution off the line, lower (mirror image)', growA(cue(3, 0.4)))}
${tag('off the line: a mirror pair', 1180, 520, 600, { cls: 'say', anim: fade(cue(3, 1)) })}
${team}
${tag('<b>conjugates</b>: Latin <i>con</i> + <i>iugum</i>, yoked together', 1180, 680, 620, { cls: 'ety', anim: fade(cue(4)) })}
${src('Roots computed in build.js: 0.754878 and −0.877439 ± 0.744862 i')}`;
});

// 3 circle
slide('circle', 'std', 'Multiplying · a turn and a stretch', 'On the circle, nothing grows', () => {
  const cx = 560, cy = 620, S = 150, w = 840, h = 620;
  let on = '', sp = '';
  const a1 = TAU / 6; for (let k = 1; k <= 6; k++) { const t = a1 * k; on += svg(dot(12, 12, 10, C.vin), cx + S * Math.cos(t) - 12, cy - S * Math.sin(t) - 12, 24, 24, `Step ${k} on the circle`, growA(cue(2, 0.7 * (k - 1)), 700)); }
  const spokes = svg(Array.from({ length: 6 }, (_, k) => line(w / 2, h / 2, w / 2 + S * Math.cos(a1 * k), h / 2 - S * Math.sin(a1 * k), C.vin, 2, '3 6')).join(''), cx - w / 2, cy - h / 2, w, h, 'Six spokes: the points cut the circle into six equal slices', fade(cue(3)));
  const r = 1.06, a = 35 * Math.PI / 180, pts = [];
  for (let k = 1; k <= 11; k++) pts.push([r ** k * Math.cos(a * k), r ** k * Math.sin(a * k)]);
  for (let g = 0; g < 4; g++) { const part = pts.slice(g * 3, g * 3 + 3); sp += svg(part.map(p => dot(w / 2 + p[0] * S, h / 2 - p[1] * S, 9, C.q)).join(''), cx - w / 2, cy - h / 2, w, h, `Steps ${g * 3 + 2} to ${g * 3 + part.length + 1} outside: further out each time`, fade(cue(4, 1.5 * g), 800)); }
  const path = svg(`<polyline points="${pts.map(p => `${r1(w / 2 + p[0] * S)},${r1(h / 2 - p[1] * S)}`).join(' ')}" fill="none" stroke="${C.q}" stroke-width="2" stroke-dasharray="4 6"/>`, cx - w / 2, cy - h / 2, w, h, 'The spiral path of a point outside the circle', fade(cue(4, 6.5), 1500));
  return `${planeLayer(cx, cy, S, w, h, { anim: fade(0.3) })}
${say('Multiply by a point: turn, and stretch by its distance from the centre.', 1080, 330, 700, fade(cue(1)))}
${on}${tag('on the circle: it turns, and comes back', 1080, 500, 700, { col: C.vin, anim: fade(cue(2, 1)) })}
${spokes}${tag('<b>cyclotomic</b>: Greek <i>kyklos</i>, circle, + <i>tomē</i>, cutting', 1080, 610, 700, { cls: 'ety', anim: fade(cue(3)) })}
${sp}${path}${tag('outside: it spirals away', 1080, 760, 700, { col: C.q, anim: fade(cue(4, 1)) })}`;
});

// 4 kronecker
slide('kronecker', 'std', 'Kronecker’s rule', 'Off the circle, some point must stand outside', () => {
  const S = 170, A = [480, 620], Bc = [1200, 620];
  const ring = Array.from({ length: 8 }, (_, k) => [Math.cos(TAU * k / 8 + 0.2), Math.sin(TAU * k / 8 + 0.2)]);
  const far = Q3.find(z => z[1] > 1e-9), R = cabs(far);
  const roof = `<polyline points="0,40 40,6 80,40" fill="none" stroke="${C.hl}" stroke-width="5"/>`;
  return `${tag('Leopold Kronecker, 1857', 128, 290, 800, { cls: 'num', size: 32, anim: fade(cue(1)) })}
${planeLayer(A[0], A[1], S, 520, 520, { anim: fade(cue(2)), label: 'Left plane' })}
${dotsLayer(ring, A[0], A[1], S, 520, 520, C.vin, 11, 'Eight points, all exactly on the circle', growA(cue(2, 0.8)))}
${tag('all on or inside → all exactly on the circle', A[0] - 260, A[1] + 280, 560, { anim: fade(cue(2, 1.5)) })}
${planeLayer(Bc[0], Bc[1], S, 520, 520, { anim: fade(cue(3)), label: 'Right plane' })}
${dotsLayer(Q3.filter(z => cabs(z) < 1), Bc[0], Bc[1], S, 520, 520, C.vin, 11, 'The inside solution of x³ + x² − 1', growA(cue(3, 0.5)))}
${dotsLayer(Q3.filter(z => cabs(z) > 1), Bc[0], Bc[1], S, 520, 520, C.q, 11, 'The two solutions outside the circle', growA(cue(3, 1)))}
${tag('not circle cutting → some point outside', Bc[0] - 260, Bc[1] + 280, 560, { col: C.q, anim: fade(cue(3, 1.5)) })}
${svg(line(260, 260, 260 + far[0] * S, 260 - far[1] * S, C.hl, 5), Bc[0] - 260, Bc[1] - 260, 520, 520, 'A line from the centre to the farthest point: its distance is the house', fade(cue(4)))}
${tag('the house: 1.1510', 1500, 480, 340, { cls: 'num', col: C.hl, anim: fade(cue(4, 0.6)) })}
${svg(roof, 1560, 640, 84, 44, 'A roof-shaped bracket', fade(cue(4, 1.5)))}
${tag('<b>house</b>: the bracket written over it looks like a roof', 1560, 700, 300, { cls: 'ety', size: 30, anim: fade(cue(4, 1.5)) })}`;
});

// staircase helper: values v0..vn as bars; returns svg layers
function stairs(x0, base, unit, bw, gap, vals, col, t0, dt, labelEvery = 1, nameLabel = '') {
  let out = '';
  vals.forEach((v, i) => { const hgt = v * unit, x = x0 + i * (bw + gap);
    const txt = (i % labelEvery === 0 || i === vals.length - 1) ? `<text x="${bw / 2}" y="22" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="${bw > 90 ? 26 : 22}" fill="${C.chalk}">${v.toFixed(i ? 4 : 0)}</text>` : '';
    out += svg(`<rect x="0" y="34" width="${bw}" height="${r1(hgt)}" rx="3" fill="${i ? col : C.axis}"/>${txt}`, x, base - hgt - 34, bw, hgt + 34, `${nameLabel} after tick ${i}: ${v.toFixed(4)}`, rise(t0 + i * dt), 'overflow:visible;'); });
  return out;
}

// 5 growth
slide('growth', 'std', 'Measuring the step', 'One stretch for every solution', () => {
  const base = 900, unit = 270;
  const v3 = [0, 1, 2, 3].map(k => hQ ** k), h12 = hQ ** 0.25, v12 = Array.from({ length: 13 }, (_, k) => h12 ** k);
  const axis = svg(line(0, 2, 1600, 2, C.axis, 2), 160, base, 1600, 4, 'Baseline');
  return `${say('Farthest stretch: 1.1510. Apply it once per solution.', 128, 300, 1300, fade(cue(1)))}
${axis}${stairs(180, base, unit, 120, 30, v3, C.vin, cue(2), 1.1, 1, 'Three solutions')}
${tag('3 solutions · 3 ticks', 180, base + 14, 600, { anim: fade(cue(2, 1)) })}
${stairs(860, base, unit, 44, 14, v12, C.q, cue(3), 0.35, 12, 'Twelve solutions')}
${tag('12 solutions · 12 smaller ticks (stretch 1.0358)', 860, base + 14, 640, { anim: fade(cue(3, 1)) })}
${say('After all the ticks: how much growth, at the least?', 128, 370, 1300, fade(cue(4)), { col: C.hl })}
${src('Stretch = house of x³ + x² − 1 and of x¹² + x⁸ − 1; both end at 1.5247')}`;
});

// 6 guess
slide('guess', 'std', 'Boyd, 1985', 'Boyd’s guess is one number', () => {
  const wall = svg(`<rect x="0" y="0" width="1100" height="16" fill="${C.hl}" opacity="0.9"/>`, 128, 760, 1100, 16, 'The wall: a horizontal bar at 1.5247', growX(cue(3)), 'transform-origin:left center;');
  return `${tag('1.5247', 128, 300, 900, { cls: 'num', size: 180, col: C.hl, anim: fade(cue(1)) })}
${say('the least total growth, for every equation that does not cut the circle', 128, 540, 1100, fade(cue(2)))}
${wall}${svg(dot(20, 20, 18, C.vin), 600, 748, 40, 40, 'x³ + x² − 1 sits exactly on the wall', growA(cue(3, 1)))}
${tag('x³ + x² − 1: exactly 1.5247, so the guess is sharp', 128, 800, 1300, { cls: 'num', size: 32, anim: fade(cue(3, 1.5)) })}
${tag('the sharpest form of Schinzel and Zassenhaus’s 1965 question', 128, 870, 1300, { anim: fade(cue(4)) })}`;
});

// 7 plastic
slide('plastic', 'std', 'Words · plastic number, Pisot number', 'The number comes from the plastic number', () => {
  const ks = Array.from({ length: 40 }, (_, i) => i + 1), dist = ks.map(k => { const v = th0 ** k; return Math.abs(v - Math.round(v)); });
  const x0 = 1080, base = 860, bw = 12, gp = 6, U = 700;
  let bars = ''; dist.forEach((d, i) => { bars += `<rect x="${i * (bw + gp)}" y="${r1(320 - d * U)}" width="${bw}" height="${r1(d * U)}" fill="${C.vin}"/>`; });
  const chart = svg(bars + line(0, 321, 40 * (bw + gp), 321, C.axis, 2), x0, base - 322, 40 * (bw + gp), 324, 'Bars: distance from each power of 1.3247 to the nearest whole number, shrinking', fade(cue(3, 1.5), 1500));
  return `${tag('1.3247', 128, 300, 600, { cls: 'num', size: 120, anim: fade(cue(1)) })}
${tag('x³ = x + 1', 128, 450, 600, { cls: 'num', col: C.chalk2, anim: fade(cue(1, 1)) })}
${tag('<b>plastic number</b>: Hans van der Laan, 1928. Dutch <i>plastisch</i>: shaped, as in clay', 128, 560, 820, { cls: 'ety', anim: fade(cue(2)) })}
${tag('<b>Pisot number</b>: after Charles Pisot, 1938', x0, 360, 740, { cls: 'ety', anim: fade(cue(3)) })}
${chart}${tag('powers 1 to 40: distance to the nearest whole number shrinks', x0, base + 10, 740, { size: 26, anim: fade(cue(3, 1.5)) })}
${tag('1.3247 × 1.1510 = 1.5247', 128, 760, 900, { cls: 'num', size: 56, col: C.hl, anim: fade(cue(4)) })}
${src('Powers of the plastic number computed in build.js · names: van der Laan 1928 (Padovan’s account), Pisot thesis 1938')}`;
});

// 8 extremal
slide('extremal', 'std', 'Boyd’s equation', 'Read backwards, the plastic equation touches the wall', () => {
  const cx = 620, cy = 640, S = 210;
  let mv = ''; PL.forEach((z, i) => { mv += moveDot(z, inv(z), cx, cy, S, cabs(inv(z)) > 1 ? C.q : C.vin, 13, cue(1), cue(2, 0.8), `Solution ${i + 1}: moves from x³ − x − 1 to its flip through the circle`); });
  return `${planeLayer(cx, cy, S, 920, 560, { anim: fade(0.3) })}${mv}
${tag('x³ − x − 1', 1180, 340, 620, { cls: 'num', col: C.chalk2, anim: fade(cue(1)) })}
${tag('read backwards: x³ + x² − 1', 1180, 420, 640, { cls: 'num', anim: fade(cue(2)) })}
${tag('each point flips through the circle: near ↔ far', 1180, 500, 640, { anim: fade(cue(2, 0.8)) })}
${tag('two outside, same distance 1.1510 · one inside', 1180, 620, 640, { cls: 'say', anim: fade(cue(3)) })}
${tag('1.1510 × 1.1510 × 1.1510 = 1.5247', 1180, 780, 700, { cls: 'num', col: C.hl, anim: fade(cue(4)) })}`;
});

// 9 family
slide('family', 'std', 'Boyd’s family', 'Stretched, the pattern still touches the wall', () => {
  let out = ''; [1, 2, 4, 8].forEach((k, i) => { const cx = 330 + i * 420, cy = 590, S = 130, z = famRoots(k);
    const t = i ? cue(2, (i - 1) * 1.2) : cue(1);
    out += planeLayer(cx, cy, S, 380, 380, { anim: fade(t), label: `Plane ${i + 1}` });
    out += dotsLayer(z.filter(p => cabs(p) > 1), cx, cy, S, 380, 380, C.q, 8, `${3 * k} points: the ${2 * k} outside`, fade(t + 0.4));
    out += dotsLayer(z.filter(p => cabs(p) < 1), cx, cy, S, 380, 380, C.vin, 8, `${3 * k} points: the ${k} inside`, fade(t + 0.4));
    out += tag(`${3 * k} points · growth 1.5247`, cx - 190, cy + 200, 380, { align: 'center', anim: fade(cue(3, i * 0.4)) }); });
  return `${out}${tag('x³ + x² − 1, with x², x⁴, x⁸ in place of x', 128, 300, 1300, { cls: 'num', size: 32, anim: fade(cue(2)) })}
${say('No wall can ever be higher.', 128, 880, 1200, fade(cue(4)), { col: C.hl })}`;
});

// 10 sz
slide('sz', 'std', 'History · 1965', 'Is there any wall at all?', () => {
  const tl = svg(line(4, 20, 1196, 20, C.hl, 6) + dot(8, 20, 10, C.hl) + dot(1192, 20, 10, C.hl), 300, 760, 1200, 40, 'A timeline from 1965 to 2019', growX(cue(4)), 'transform-origin:left center;');
  const hug = [1.3, 1.16, 1.08, 1.04].map(r => ring(300, 200, r * 120, C.q, 2, '5 7')).join('') + ring(300, 200, 120, C.axis, 3);
  return `${tag('Andrzej Schinzel · Hans Zassenhaus · 1965', 128, 300, 1300, { cls: 'num', anim: fade(cue(1)) })}
${svg(hug, 128, 360, 600, 400, 'Rings closing in on the circle: can points hug it ever more tightly?', fade(cue(2)))}
${tag('can the points hug the circle ever more tightly?', 760, 440, 900, { cls: 'say', anim: fade(cue(2, 1)) })}
${say('Their guess: there is a wall.', 760, 580, 900, fade(cue(3)), { col: C.hl })}
${tl}${tag('1965', 260, 810, 160, { cls: 'num', anim: fade(cue(4)) })}${tag('2019: proved by Dimitrov', 1360, 810, 520, { cls: 'num', anim: fade(cue(4, 1.4)) })}`;
});

// 11 smyth
slide('smyth', 'std', 'History · 1971', 'Smyth: a wall for lopsided equations', () => {
  const cx = 520, cy = 640, S = 200, a = 40 * Math.PI / 180, z = [1.35 * Math.cos(a), 1.35 * Math.sin(a)], w = [Math.cos(a) / 1.35, Math.sin(a) / 1.35];
  const pair = `<line x1="${r1(400 + w[0] * S)}" y1="${r1(260 - w[1] * S)}" x2="${r1(400 + z[0] * S)}" y2="${r1(260 - z[1] * S)}" stroke="${C.vin}" stroke-width="2" stroke-dasharray="4 6"/>` + dot(400 + z[0] * S, 260 - z[1] * S, 12, C.vin) + dot(400 + w[0] * S, 260 - w[1] * S, 12, C.vin);
  return `${tag('Chris Smyth, 1971', 128, 300, 700, { cls: 'num', anim: fade(cue(1)) })}
${planeLayer(cx, cy, S, 800, 520, { anim: fade(cue(2)) })}${svg(pair, cx - 400, cy - 260, 800, 520, 'A point outside and its mirror image inside, on the same ray: a reciprocal pair', fade(cue(2, 1)))}
${tag('<b>reciprocal</b>: Latin <i>reciprocus</i>, going back and forth', 1020, 380, 800, { cls: 'ety', anim: fade(cue(2)) })}
${tag('not reciprocal → the outside points, multiplied together, are at least 1.3247', 1020, 520, 800, { cls: 'say', anim: fade(cue(3)) })}
${tag('x³ + x² − 1 caps any wall at 1.5247', 1020, 740, 800, { cls: 'num', col: C.hl, anim: fade(cue(4)) })}`;
});

// m(n)^n data: exact minima (BOYD-LITERATURE §3 for n ≤ 28; BOYD-VERIFY Verdict 3 for 29–36, 39)
const MN = { 1: 2, 2: 2, 3: B, 4: 1.963553, 5: 1.775323, 6: B, 7: 1.861708, 8: 1.791730, 9: B, 10: 1.775323, 11: 1.842422, 12: B, 13: 1.974367, 14: 1.861708, 15: B, 16: 1.791730, 17: 1.925798, 18: B, 19: 1.972890, 20: 1.775323, 21: B, 22: 1.842422, 23: 1.943841, 24: B, 25: 1.775323, 26: 1.974367, 27: B, 28: 1.861708, 29: 1.954825, 30: B, 31: 2, 32: 1.791730, 33: B, 34: 1.925798, 35: 1.775323, 36: B, 37: 2, 39: B };

// 12 boyd
slide('boyd', 'std', 'History · 1985', 'Boyd: a computer search, and a guess', () => {
  const x0 = 160, w = 760, base = 860, top = 400, ymin = 1.4, ymax = 2.05, Y = v => base - (v - ymin) / (ymax - ymin) * (base - top), X = n => x0 + (n - 0.5) / 12 * w;
  let d = ''; for (let n = 1; n <= 12; n++) d += svg(dot(12, 12, 10, Math.abs(MN[n] - B) < 1e-5 ? C.vin : C.chalk), X(n) - 12, Y(MN[n]) - 12, 24, 24, `Size ${n}: smallest growth ${MN[n].toFixed(4)}`, growA(cue(1, 0.5 + n * 0.35), 600));
  const wall = svg(line(0, 3, w, 3, C.hl, 3), x0, Y(B) - 3, w, 6, 'The line at 1.5247', fade(cue(2)));
  const z = famRoots(4);
  return `${tag('David Boyd, 1985 · every equation up to size 12', 128, 300, 900, { cls: 'num', size: 32, anim: fade(cue(1)) })}
${wall}${d}${tag('1.5247 at sizes 3, 6, 9, 12', x0, Y(B) + 16, 600, { col: C.vin, anim: fade(cue(2, 1)) })}
${tag('size →', x0 + w - 120, base + 20, 160, { size: 26, anim: fade(cue(1)) })}
${say('Guess: the wall is 1.5247, and the extreme equations are never reciprocal.', 1060, 330, 740, fade(cue(3)))}
${planeLayer(1600, 720, 120, 300, 300, { anim: fade(cue(4)) })}${dotsLayer(z.filter(p => cabs(p) > 1), 1600, 720, 120, 300, 300, C.q, 8, 'Eight of twelve points outside', fade(cue(4, 0.5)))}${dotsLayer(z.filter(p => cabs(p) < 1), 1600, 720, 120, 300, 300, C.vin, 8, 'Four of twelve inside', fade(cue(4, 0.5)))}
${tag('about 2 of every 3 points outside', 1060, 600, 360, { col: C.q, anim: fade(cue(4, 0.5)) })}
${src('Boyd 1985 via Smyth’s survey §7.2, §8.2 and Stankov 2018 (original not reached)')}`;
});

// 13 ladder
slide('ladder', 'std', 'History · the proved walls', 'The walls proved so far', () => {
  const x0 = 880, x1 = 1720, lo = 1, hi = 1.6, X = v => x0 + (v - lo) / (hi - lo) * (x1 - x0);
  const rows = [['Dimitrov 2019 · every equation', 2 ** 0.25, '1.1892', C.chalk, cue(2)],
    ['Smyth 1971 · not reciprocal', th0, '1.3247', C.chalk2, cue(3)], ['Dubickas 1997 · not reciprocal', Math.exp(0.30965), '≈ 1.363', C.chalk2, cue(3, 1.5)],
    ['He Qijun, Nov 2026 · not reciprocal · unrefereed', Math.SQRT2, '1.4142', C.f, cue(4)], ['shou, Nov 2026 · reciprocal · unrefereed', Math.exp(0.3723), '≈ 1.451', C.f, cue(4, 1.5)],
    ['Pritsker 2021 · mirrored, none on the circle', Math.sqrt(1 + Math.SQRT2), '1.5538', C.vin, cue(5)]];
  let out = ''; rows.forEach(([name, v, txt, col, t], i) => { const y = 330 + i * 92, wd = X(v) - x0;
    out += tag(name, 128, y, 740, { size: 30, anim: fade(t) });
    out += svg(`<rect x="0" y="6" width="${r1(wd)}" height="36" rx="3" fill="${col}"/><text x="${r1(wd + 12)}" y="34" font-family="JetBrains Mono, monospace" font-size="26" fill="${C.chalk}">${txt}</text>`, x0, y, r1(wd + 200), 48, `${name}: ${txt}`, growX(t), 'transform-origin:left center;'); });
  const bx = X(B);
  return `${tag('total growth, at least', x0, 290, 600, { size: 26, anim: fade(cue(1)) })}${out}
${svg(line(3, 0, 3, 600, C.hl, 4, '8 8'), bx - 3, 320, 6, 600, 'Dashed vertical line at Boyd’s number 1.5247', fade(cue(1)))}
${tag('Boyd 1.5247', bx + 14, 870, 260, { cls: 'num', size: 30, col: C.hl, anim: fade(cue(1)) })}
${say('For all equations: far below Boyd’s number.', 128, 900, 900, fade(cue(6)), { col: C.hl, size: 36 })}`;
});

// 14 computers
slide('computers', 'std', 'History · checking by computer', 'Computers walked up the sizes', () => {
  const x0 = 700, unit = 19;
  const rows = [['Boyd 1985', 12, C.chalk2, cue(2)], ['Rhin and Wu 2007', 28, C.chalk2, cue(3)], ['this project, tonight', 40, C.vin, cue(4)]];
  let out = ''; rows.forEach(([name, n, col, t], i) => { const y = 420 + i * 150;
    out += tag(name, 128, y, 540, { cls: 'say', anim: fade(t) });
    out += svg(`<rect x="0" y="4" width="${n * unit}" height="56" rx="3" fill="${col}"/><text x="${n * unit + 16}" y="44" font-family="JetBrains Mono, monospace" font-size="34" fill="${C.chalk}">every size ≤ ${n}</text>`, x0, y, n * unit + 360, 64, `${name}: every size up to ${n}`, growX(t), 'transform-origin:left center;'); });
  return `${tag('size of equation checked, all equations', x0, 340, 900, { size: 28, anim: fade(cue(1)) })}${out}
${src('Rhin–Wu 2007 via Stankov 2018 Table 2 (paper not reached) · ours: explore/BOYD-VERIFY.md')}`;
});

// 15 verify
slide('verify', 'std', 'Tonight · the computer check', 'Every size up to 40: the guess holds', () => {
  const x0 = 250, x1 = 1640, base = 860, top = 330, ymin = 1.4, ymax = 2.06;
  const X = n => x0 + (n - 0.5) / 40 * (x1 - x0), Y = v => base - (v - ymin) / (ymax - ymin) * (base - top);
  let ax = line(0, base - top + 4, x1 - x0, base - top + 4, C.axis, 2);
  [10, 20, 30, 40].forEach(n => { ax += `<text x="${r1(X(n) - x0)}" y="${base - top + 36}" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="24" fill="${C.chalk2}">${n}</text>`; });
  [1.5, 1.75, 2].forEach(v => { ax += `<text x="-14" y="${r1(Y(v) - top + 8)}" text-anchor="end" font-family="JetBrains Mono, monospace" font-size="24" fill="${C.chalk2}">${v.toFixed(2)}</text>`; });
  let old = '', nw = '';
  for (let n = 1; n <= 40; n++) { if (!(n in MN)) continue; const v = MN[n], onLine = Math.abs(v - B) < 1e-5;
    const d = `<circle cx="${r1(X(n) - x0)}" cy="${r1(Y(v) - top + 4)}" r="9" fill="${n > 28 ? C.q : onLine ? C.vin : C.chalk}"/>`;
    if (n <= 28) old += d; else nw += d; }
  const hollow = [38, 40].map(n => `<circle cx="${r1(X(n) - x0)}" cy="${r1(Y(B) - top - 20)}" r="9" fill="none" stroke="${C.q}" stroke-width="3"/>` + line(X(n) - x0, Y(B) - top - 32, X(n) - x0, Y(B) - top - 60, C.q, 3)).join('');
  const L = (inner, label, anim) => svg(inner, x0, top - 4, x1 - x0, base - top + 48, label, anim, 'overflow:visible;');
  return `${L(ax, 'Axes: size 1 to 40 across, smallest total growth up', fade(cue(1)))}
${L(old, 'Dots: smallest total growth for sizes 1 to 28, known before (Rhin and Wu 2007)', fade(cue(1, 1), 1500))}
${L(line(0, Y(B) - top + 4, x1 - x0, Y(B) - top + 4, C.hl, 3), 'The line at Boyd’s number 1.5247', fade(cue(2)))}
${tag('Boyd’s number 1.5247', x0 + 40, Y(B) + 14, 360, { size: 26, col: C.hl, anim: fade(cue(2)) })}
${tag('on the line: Boyd’s family, every third size', x0 + 20, 300, 700, { size: 28, col: C.vin, anim: fade(cue(3)) })}
${L(nw, 'Orange dots: new exact smallest values for sizes 29 to 37 and 39', fade(cue(4), 1500))}
${tag('new tonight: sizes 29–37 and 39', x0 + 820, 300, 560, { size: 28, col: C.q, anim: fade(cue(4)) })}
${L(hollow, 'Hollow marks at sizes 38 and 40: above the wall, exact value not computed', fade(cue(5)))}
${tag('38, 40: above the wall; exact value not computed', 1180, 610, 460, { size: 26, col: C.q, anim: fade(cue(5, 0.5)) })}
${tag('size', x1 - 60, base + 50, 120, { size: 24, anim: fade(cue(1)) })}
${src('explore/BOYD-VERIFY.md §2–4, BOYD-REFEREE.md · sizes 37–39 had a gap, re-run by the referee: nothing new')}`;
});

// 16 search
slide('search', 'std', 'Tonight · how the search works', 'A tree of choices, pruned', () => {
  const W = 900, H = 520, lv = 4, br = 3; const nodes = [[{ x: W / 2, y: 30, cut: false, path: '' }]];
  for (let l = 1; l <= lv; l++) { const row = [], cnt = br ** l; nodes[l - 1].forEach((p, i) => { for (let b = 0; b < br; b++) { const k = i * br + b; row.push({ x: (k + 0.5) * W / cnt, y: 30 + l * 115, par: p, cut: p.cut || (l === 2 && k % 9 !== 4 && k !== 0) || (l === 3 && !p.cut && k % 3 !== 1) }); } }); nodes.push(row); }
  let keep = '', cutG = '', marks = '';
  nodes.slice(1).forEach((row, li) => row.forEach(n => { const e = line(n.par.x, n.par.y, n.x, n.y, n.cut ? C.axis : C.vin, 2) + dot(n.x, n.y, li < 3 ? 7 : 4, n.cut ? C.axis : C.vin);
    if (n.cut) { cutG += e; if (!n.par.cut) marks += line(n.x - 12, n.y - 12, n.x + 12, n.y + 12, C.f, 4) + line(n.x - 12, n.y + 12, n.x + 12, n.y - 12, C.f, 4); } else keep += e; }));
  keep = dot(W / 2, 30, 9, C.vin) + keep;
  return `${svg(keep, 128, 320, W, H, 'Surviving branches of the search tree', fade(cue(1), 1500))}
${svg(cutG, 128, 320, W, H, 'Branches cut by the test, fading', fadeDim(cue(1), cue(2, 2)))}
${svg(marks, 128, 320, W, H, 'Orange crosses where the test cuts a branch', fade(cue(2, 2)))}
${tag('one coefficient per level', 128, 860, 600, { size: 26, anim: fade(cue(1)) })}
${say('Test: could the points still fit in the disc?', 1100, 330, 700, fade(cue(2)))}
${tag('Carathéodory, Toeplitz: averages around a circle', 1100, 470, 700, { anim: fade(cue(2, 2)) })}
${tag('size 40: 206,331,690,475 branches · 10.6 processor-hours', 1100, 600, 700, { cls: 'num', size: 32, anim: fade(cue(3)) })}
${tag('5,970,762 survivors → factored exactly, roots boxed with certified arithmetic → none below the wall', 1100, 740, 700, { size: 30, anim: fade(cue(4)) })}
${src('explore/BOYD-VERIFY.md §1, §3 · pruning in floating point with margins; checked against brute force for small sizes')}`;
});

// 17 thirtyone
slide('thirtyone', 'std', 'Tonight · a surprise', 'A surprise at sizes 31 and 37', () => {
  const cx = 560, cy = 640, S = 250, r = 2 ** (1 / 31);
  let d = ''; for (let g = 0; g < 4; g++) { let inner = ''; for (let k = g * 8; k < Math.min(31, g * 8 + 8); k++) { const t = TAU * k / 31; inner += dot(350 + r * S * Math.cos(t), 300 - r * S * Math.sin(t), 7, C.q); } d += svg(inner, cx - 350, cy - 300, 700, 600, `Points ${g * 8 + 1} to ${Math.min(31, g * 8 + 8)} of x³¹ − 2, just outside the circle`, fade(cue(2, 0.8 + g * 0.7), 700)); }
  return `${planeLayer(cx, cy, S, 700, 600, { anim: fade(cue(1)) })}${d}
${tag('size 31, then size 37 (primes)', 1020, 330, 800, { cls: 'num', anim: fade(cue(1)) })}
${tag('winners: x³¹ − 2 and x³⁷ − 2', 1020, 420, 860, { cls: 'num', size: 56, col: C.q, anim: fade(cue(2)) })}
${tag('growth exactly 2 · drawn: size 31', 1020, 560, 800, { cls: 'say', anim: fade(cue(3)) })}
${tag('Stankov 2018 asked: can this happen at an odd prime size? Yes.', 1020, 680, 800, { anim: fade(cue(4)) })}
${lab('not checked against Rhin and Wu’s paper · 37 not yet refereed', 1020, 800, 760, fade(cue(4, 3)), 'warn')}
${src('explore/BOYD-VERIFY.md status line, Verdict 4 · referee: size 31 run complete')}`;
});

// 18 twothirds
slide('twothirds', 'std', 'Tonight · proof 1', 'Few points outside: the guess follows', () => {
  const base = 880, unit = 330, v = [1, hQ, hQ * hQ, B];
  let out = ''; v.forEach((val, i) => { const x = 200 + i * 170, hgt = val * unit, col = i === 0 ? C.axis : i < 3 ? C.q : C.vin;
    out += svg(`<rect x="0" y="34" width="130" height="${r1(hgt)}" rx="3" fill="${col}"/><text x="65" y="24" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="26" fill="${C.chalk}">${val.toFixed(4)}</text>`, x, base - hgt - 34, 130, hgt + 34, `Bar ${i}: ${val.toFixed(4)}`, rise(i === 0 ? cue(2) : i < 3 ? cue(2, 0.8 * i) : cue(3, 1.5))); });
  return `${svg(line(0, 2, 760, 2, C.axis, 2), 160, base, 760, 4, 'Baseline')}${out}
${tag('outside points multiplied: at least 1.3247 (Smyth)', 1060, 340, 760, { cls: 'say', col: C.q, anim: fade(cue(2)) })}
${tag('at most 2 of every 3 points outside → the remaining ticks lift it to 1.5247', 1060, 500, 760, { cls: 'say', col: C.vin, anim: fade(cue(3)) })}
${tag('Boyd’s equation: exactly on this edge', 1060, 680, 760, { cls: 'num', col: C.hl, anim: fade(cue(4)) })}
${lab('proved · a few lines · likely known to specialists', 1060, 790, 700, fade(cue(4, 2)), 'ours')}
${src('explore/BOYD-REDUCTION.md Theorem A · Smyth 1971 cited')}`;
});

// 19 oneinside
slide('oneinside', 'std', 'Tonight · proof 2', 'One point inside: the guess follows', () => {
  const cx = 480, cy = 600, S = 190, P4 = roots([1, 0, 0, 1, -1]); // x⁴ + x − 1
  let mv = ''; P4.forEach((z, i) => { mv += moveDot(z, inv(z), cx, cy, S, cabs(inv(z)) > 1 ? C.q : C.vin, 12, cue(1), cue(2, 0.5), `Point ${i + 1} of x⁴ + x − 1, flipping through the circle`); });
  const x0 = 900, x1 = 1760, lo = 1.3, hi = 1.56, X = v => (v - lo) / (hi - lo) * (x1 - x0);
  const pis = [1.32472, 1.38028, 1.44327, 1.46557, 1.50159];
  const nl = line(0, 40, x1 - x0, 40, C.axis, 2) + pis.map(p => dot(X(p), 40, 10, C.q)).join('') + line(X(B), 10, X(B), 70, C.hl, 4) + dot(X(1.53416), 40, 8, C.axis);
  return `${planeLayer(cx, cy, S, 680, 520, { anim: fade(0.3) })}${mv}
${tag('flipped: exactly one point outside → a Pisot number', x0, 330, 860, { cls: 'say', anim: fade(cue(2)) })}
${svg(nl, x0, 520, x1 - x0, 80, 'Number line from 1.30 to 1.56: the five Pisot numbers below 1.5247, all passing', fade(cue(3)))}
${tag('1.3247 · 1.3803 · 1.4433 · 1.4656 · 1.5016: all pass', x0, 620, 860, { cls: 'num', size: 32, anim: fade(cue(3, 1)) })}
${tag('1.5247', x0 + X(B) - 50, 470, 160, { size: 26, col: C.hl, anim: fade(cue(3)) })}
${lab('proved · rests on the Dufresnoy–Pisot list, read second hand', x0, 760, 860, fade(cue(4)), 'ours')}
${src('explore/BOYD-REDUCTION.md Theorem 2 · example drawn: x⁴ + x − 1, flipped: x⁴ − x³ − 1')}`;
});

// 20 theoremf
slide('theoremf', 'std', 'Tonight · proof 3', 'A few inside, a large size: Theorem F', () => {
  const cx = 480, cy = 600, S = 190, w = 680, h = 520, ins = [[0.8 * Math.cos(1.9), 0.8 * Math.sin(1.9)], [0.8 * Math.cos(1.9), -0.8 * Math.sin(1.9)]];
  const ringN = n => Array.from({ length: n }, (_, k) => { const t = TAU * (k + 0.37 * Math.sin(k * 7.1) * (n < 20 ? 1 : 0.3)) / n, rr = 1 + 0.6 / n * (1 + Math.sin(k * 3.3)); return [rr * Math.cos(t), rr * Math.sin(t)]; });
  const t2 = cue(2), t3 = cue(3);
  const strip = svg(`<rect x="0" y="0" width="300" height="50" fill="${C.vin}"/><rect x="300" y="0" width="300" height="50" fill="none" stroke="${C.hl}" stroke-width="3" stroke-dasharray="8 6"/><rect x="600" y="0" width="260" height="50" fill="${C.vin}" opacity="0.6"/>` + line(600, -10, 600, 60, C.hl, 4, '6 6'), 900, 760, 860, 60, 'Sizes: up to 40 done by computer, a gap, then done by Theorem F beyond an unknown border', fade(cue(5)));
  return `${planeLayer(cx, cy, S, w, h, { anim: fade(0.3) })}
${dotsLayer(ins, cx, cy, S, w, h, C.vin, 12, 'Two points inside, fixed', growA(cue(2)))}
${dotsLayer(ringN(10), cx, cy, S, w, h, C.q, 8, 'Size 12: ten points outside', fadeDim(t2 + 0.5, t3))}
${dotsLayer(ringN(40), cx, cy, S, w, h, C.q, 5, 'Size 42: forty points outside, spread evenly near the circle', fade(t3 + 0.5, 1500))}
${tag('fix the points inside; let the size grow', 900, 330, 860, { cls: 'say', anim: fade(cue(2)) })}
${tag('they spread evenly (Bilu 1997) → growth at least 1.7321 in the limit', 900, 450, 860, { cls: 'say', anim: fade(cue(3)) })}
${tag('this morning, a number: 2 inside → every size from 9,353 on', 900, 610, 860, { cls: 'say', col: C.hl, anim: fade(cue(4)) })}
${strip}${tag('≤ 40: computer', 900, 830, 300, { size: 24, anim: fade(cue(5)) })}${tag('41 to 9,352: gap', 1210, 830, 290, { size: 24, col: C.hl, anim: fade(cue(5)) })}${tag('Theorem F', 1510, 830, 250, { size: 24, anim: fade(cue(5)) })}${tag('2 inside · not to scale', 900, 880, 600, { size: 24, anim: fade(cue(5)) })}`;
});

// 21 he
slide('he', 'std', 'Tonight · why one method stops', 'Why He Qijun’s method stops lower', () => {
  const base = 820, unit = 300;
  const bar = (x, v, col, txt, t, label) => svg(`<rect x="0" y="40" width="200" height="${r1(v * unit)}" rx="3" fill="${col}"/><text x="100" y="28" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="30" fill="${C.chalk}">${txt}</text>`, x, base - v * unit - 40, 200, v * unit + 40, label, rise(t));
  return `${tag('He Qijun, Nov 2026: compare the equation with its own reflection', 128, 300, 1600, { cls: 'say', anim: fade(cue(1)) })}
${svg(line(0, 2, 640, 2, C.axis, 2), 160, base, 640, 4, 'Baseline')}
${bar(220, 1, C.vin, '1', cue(2), 'The true value at Boyd’s equation: 1')}${bar(520, 1.4302, C.f, '1.4302', cue(2, 1.5), 'The method’s estimate: 1.4302')}
${tag('truth', 220, base + 14, 200, { align: 'center', anim: fade(cue(2)) })}${tag('estimate: 43% loose', 470, base + 14, 300, { align: 'center', anim: fade(cue(2, 1.5)) })}
${tag('built points pass every test the method uses, yet reach only 1.4142', 960, 460, 820, { cls: 'say', anim: fade(cue(3)) })}
${say('A new ingredient is needed.', 960, 680, 820, fade(cue(4)), { col: C.hl })}
${src('explore/BOYD-HE-PUSH.md §2, §4 · AI referee: correct, estimate is 1.43016 · He Qijun’s preprint is unrefereed')}`;
});

// 22 smythre
slide('smythre', 'std', 'Tonight · Smyth’s method rebuilt', 'Smyth’s method, rebuilt, and its blind spot', () => {
  const box = (vals, hi, col) => vals.map((v, i) => `<rect x="${i * 78}" y="0" width="70" height="70" rx="4" fill="${i < hi ? C.plane : 'none'}" stroke="${i < hi ? col : C.grid}" stroke-width="3"/><text x="${i * 78 + 35}" y="47" text-anchor="middle" font-family="JetBrains Mono, monospace" font-size="30" fill="${i < hi ? C.chalk : C.axis}">${v}</text>`).join('');
  const rowA = ['1', '0', '−1', '1', '0', '…', '…', '…'], rowB = ['1', '0', '−1', '1', '0', '…', '…', '…'];
  return `${tag('Smyth’s proof, rebuilt from its outline (his paper not reached)', 128, 300, 1600, { cls: 'say', anim: fade(cue(1)) })}
${svg(box(rowA, 5, C.vin), 128, 420, 8 * 78, 74, 'A row of coefficient boxes; the first five are read', fade(cue(2)))}
${tag('the first few coefficients of one series', 800, 430, 600, { anim: fade(cue(2)) })}
${lab('class 1: growth at least 1.6180', 128, 540, 560, fade(cue(3)), 'ours')}${lab('class 2: growth at least 1.7484', 760, 540, 560, fade(cue(3, 1)), 'ours')}
${tag('Boyd’s equation, size 3', 128, 660, 600, { size: 28, anim: fade(cue(4)) })}${svg(box(rowA, 5, C.vin), 128, 710, 8 * 78, 74, 'Coefficients of Boyd’s equation series', fade(cue(4)))}
${tag('an equation of size 30: same start, more points outside', 900, 660, 900, { size: 28, col: C.f, anim: fade(cue(4, 2)) })}${svg(box(rowB, 5, C.f), 900, 710, 8 * 78, 74, 'Coefficients of a size-30 equation: the same first five', fade(cue(4, 2)))}
${src('explore/BOYD-S-SMYTH.md §2–3, §5 · coefficients shown are illustrative · exact check; AI referee found no error')}`;
});

// 23 map
slide('map', 'std', 'The map · not reciprocal', 'The map of what is left', () => {
  const x0 = 260, x1 = 1500, yb = 880, yt = 330, nM = 90, jM = 30, X = n => (n / nM) * (x1 - x0), Y = j => (yb - yt) - (j / jM) * (yb - yt), W = x1 - x0, H = yb - yt;
  const L = (inner, label, anim) => svg(inner, x0, yt, W, H + 4, label, anim);
  const axes = line(0, H, W, H, C.axis, 2) + line(0, 0, 0, H, C.axis, 2);
  const comp = `<rect x="0" y="0" width="${r1(X(40))}" height="${H}" fill="${C.vin}" opacity="0.35"/>`;
  const one = `<rect x="0" y="${r1(Y(1.3))}" width="${W}" height="${r1(H - Y(1.3))}" fill="${C.vin}" opacity="0.55"/>`;
  const tri = `<polygon points="0,${H} ${W},${r1(Y(nM / 3))} 0,${r1(Y(nM / 3))}" fill="${C.vin}" opacity="0.35"/>` + line(0, H, W, Y(nM / 3), C.vin, 3);
  const nB = j => 50 + 0.9 * j * j, curve = [];
  for (let j = 1.3; nB(j) <= nM; j += 0.1) curve.push([X(nB(j)), Y(j)]);
  const jEdge = Math.sqrt((nM - 50) / 0.9); curve.push([W, Y(jEdge)]);
  const cpath = curve.map(p => `${r1(p[0])},${r1(p[1])}`).join(' ');
  const fReg = `<polygon points="${cpath} ${W},${r1(Y(2))}" fill="${C.chalk2}" opacity="0.3"/><polyline points="${cpath}" fill="none" stroke="${C.hl}" stroke-width="3" stroke-dasharray="10 8"/>`;
  const wP = [[X(40), Y(1.3)], ...curve, [W, Y(nM / 3)], [X(40), Y(40 / 3)]];
  const wedgeS = `<polygon points="${wP.map(p => `${r1(p[0])},${r1(p[1])}`).join(' ')}" fill="${C.hl}" opacity="0.85"/>`;
  return `${L(axes, 'Axes: size across, points inside up', fade(0.3))}
${tag('size →', x1 - 80, yb + 12, 140, { size: 26, anim: fade(0.3) })}${tag('points inside ↑', 128, 290, 260, { size: 26, anim: fade(0.3) })}
${L(comp, 'Region: sizes up to 40, done by computer', fade(cue(2)))}${tag('done by computer', x0 + 20, yt + 300, 340, { size: 26, col: C.chalk, anim: fade(cue(2)) })}
${L(one, 'Strip: at most one point inside, done', fade(cue(3)))}${tag('one inside: done', x1 + 20, yb - 40, 360, { size: 26, col: C.chalk, anim: fade(cue(3)) })}
${L(tri, 'Region above the diagonal: a third or more inside, done by the short proof', fade(cue(4)))}${tag('a third or more inside: done', x0 + 300, yt + 20, 420, { size: 26, col: C.chalk, anim: fade(cue(4)) })}
${L(fReg, 'Right of a dashed unknown border: done by Theorem F', fade(cue(5)))}${tag('grey: Theorem F beyond a dashed border; 2 inside: from size 9,353 (not to scale)', x1 + 20, yb - 200, 360, { size: 26, col: C.chalk, anim: fade(cue(5)) })}
${L(wedgeS, 'Yellow wedge: what is left', fade(cue(6), 1500))}${tag('left', x0 + X(60), yb - 200, 120, { cls: 'num', col: '#222222', anim: fade(cue(6, 0.5)) })}
${src('explore/BOYD-REDUCTION.md §6, BOYD-S-J2.md §5 · BOYD-F-EFFECTIVE.md · a sketch, not to scale')}`;
});

// 24 recip
slide('recip', 'std', 'The map · reciprocal', 'The mirrored side', () => {
  const cx = 480, cy = 620, S = 180, w = 680, h = 540;
  const outs = [[1.35, 0.5], [1.25, 2.1], [1.2, -1.2]], onC = [1.2, -2.6];
  let g = ''; outs.forEach(([r, a]) => { const z = [r * Math.cos(a), r * Math.sin(a)], m = [Math.cos(a) / r, Math.sin(a) / r];
    [z, [z[0], -z[1]]].forEach((p, s) => { const q = s ? [m[0], -m[1]] : m; g += line(w / 2 + q[0] * S, h / 2 - q[1] * S, w / 2 + p[0] * S, h / 2 - p[1] * S, C.vin, 2, '4 6') + dot(w / 2 + p[0] * S, h / 2 - p[1] * S, 10, C.q) + dot(w / 2 + q[0] * S, h / 2 - q[1] * S, 10, C.vin); }); });
  const circ = onC.flatMap(a => [[Math.cos(a), Math.sin(a)], [Math.cos(a), -Math.sin(a)]]);
  return `${planeLayer(cx, cy, S, w, h, { anim: fade(0.3) })}${svg(g, cx - w / 2, cy - h / 2, w, h, 'Mirrored pairs: each outside point with its image inside on the same ray', fade(cue(1)))}
${dotsLayer(circ, cx, cy, S, w, h, C.hl, 10, 'Four points exactly on the circle', fade(cue(3)))}
${tag('none on the circle → Pritsker 2021: growth at least 1.5538, above 1.5247', 900, 330, 880, { cls: 'say', anim: fade(cue(2)) })}
${tag('left: large, some points on the circle, outside points multiplied below 1.2348', 900, 520, 880, { cls: 'say', col: C.hl, anim: fade(cue(3)) })}
${tag('every size ≤ 40: done by tonight’s search', 900, 720, 880, { cls: 'num', size: 32, anim: fade(cue(4)) })}
${src('explore/BOYD-REDUCTION.md §4 · Pritsker, arXiv 2101.06710, Theorem 1')}`;
});

// 25 honest
slide('honest', 'std', 'Honest labels', 'How sure we are', () => {
  const rows = [['Guess holds, every size ≤ 40', 'numerical evidence · 37–39 re-run by referee', '', cue(2)],
    ['New smallest values, 29–37 and 39; sizes 31, 37', 'numerical evidence · sources partly second hand', 'warn', cue(2, 2)],
    ['Few outside (Theorem A)', 'proved on paper · AI referee: no error', 'ours', cue(3)],
    ['One inside (Theorem 2)', 'AI referee: no error · cited Pisot list', 'ours', cue(3, 0.8)],
    ['Theorem F, and its size 9,353', 'AI referee: no error · size not yet refereed', 'ours', cue(3, 1.6)],
    ['Smyth classes', 'exact check · AI referee: no error', 'ours', cue(3, 2.4)],
    ['He Qijun, shou walls', 'not ours · preprints, unrefereed', 'warn', cue(3, 3.2)]];
  let out = ''; rows.forEach(([a, b, k, t], i) => { const y = 300 + i * 78; out += tag(a, 128, y, 760, { size: 32, col: C.chalk, anim: fade(t) }) + lab(b, 900, y, 860, fade(t), k); });
  return `${out}${tag('No human mathematician has checked any of this.', 128, 860, 1100, { cls: 'say', col: C.hl, size: 40, anim: fade(cue(4)) })}
${tag('Boyd’s guess: open', 1200, 860, 600, { cls: 'num', size: 40, anim: fade(cue(5)) })}`;
});

// 26 next
slide('next', 'std', 'Next', 'What would finish it', () => {
  const cx = 1440, cy = 600, S = 150, z = famRoots(8);
  return `${tag('1 · close the gap: bring Theorem F’s border (9,353 for 2 inside) down, or the computer’s reach (40) up', 128, 330, 900, { cls: 'say', anim: fade(cue(2)) })}
${tag('2 · a new idea for equations whose inside points grow with their size', 128, 520, 900, { cls: 'say', anim: fade(cue(3)) })}
${planeLayer(cx, cy, S, 440, 440, { anim: fade(cue(4)) })}${dotsLayer(z.filter(p => cabs(p) > 1), cx, cy, S, 440, 440, C.q, 6, 'Boyd’s family at size 24: sixteen outside', fade(cue(4, 0.5)))}${dotsLayer(z.filter(p => cabs(p) < 1), cx, cy, S, 440, 440, C.vin, 6, 'Eight inside: a third of the points', fade(cue(4, 0.5)))}
${tag('Boyd’s family: a third of its points inside. The corner where it is decided.', 128, 720, 900, { cls: 'say', col: C.hl, anim: fade(cue(4)) })}
${src('explore/BOYD-S-J2.md §5 · explore/BOYD-REDUCTION.md §6')}`;
});

// ---------- write ----------
const order = Object.keys(S);
fs.mkdirSync(dir, { recursive: true });
for (const id of order) {
  const { cls, step, title, body } = S[id];
  const f = path.join(dir, id + '.html');
  let keep = '';
  if (fs.existsSync(f)) { const old = fs.readFileSync(f, 'utf8'); const mm = old.match(/(<img class="vo"[^>]*>\n?)?(<aside>[\s\S]*<\/aside>\n?)?\s*<\/section>\s*$/); if (mm) keep = (mm[1] || '') + (mm[2] || ''); }
  const head = step ? `<p class="step a1">${step}</p>\n<h2 class="a1">${title}</h2>\n` : '';
  const html = `<section id="${id}" class="${cls}" style="background:#222222;" data-transition="fade">\n${head}${body}\n${keep}</section>\n`;
  const pinned = (html.match(/class="(ly|tg|row|src|vo|wip)\b/g) || []).length;
  if (pinned > 24) console.warn(id, 'pinned children', pinned, '> 24');
  fs.writeFileSync(f, html);
  (html.match(/<svg[\s\S]*?<\/svg>/g) || []).forEach(s => { if (s.length > 52000) console.warn(id, 'svg over 52 KB'); });
}
fs.writeFileSync(path.join(__dirname, 'project', 'deck.css'), fs.readFileSync(path.join(__dirname, 'deck-base.css'), 'utf8') + '\n/* generated by build.js: per-slide motion */\n' + K);
const dj = path.join(__dirname, 'project', 'deck.json');
const d = JSON.parse(fs.readFileSync(dj, 'utf8'));
d.order = order; d.cover = 'cover'; d.title = 'Boyd’s guess: the progress';
d.sections = {
  s1: { description: 'The question: solutions as points, the circle as a wall, and Boyd’s number.', start: 'cover' },
  s2: { description: 'How people understood it: Schinzel and Zassenhaus, Smyth, Boyd, the proved walls.', start: 'sz' },
  s3: { description: 'Tonight: the computer check to size 40 and the size-31 surprise.', start: 'verify' },
  s4: { description: 'Tonight: three proofs of special cases, and two methods that stop short.', start: 'twothirds' },
  s5: { description: 'The map of what is left, honest labels, and what would finish it.', start: 'map' },
};
fs.writeFileSync(dj, JSON.stringify(d));
console.log('built', order.length, 'slides; keyframes', kN, '| theta0', th0.toFixed(6), 'B', B.toFixed(6), 'house Q3', hQ.toFixed(6), 'Q3 roots', JSON.stringify(Q3.map(z => z.map(v => +v.toFixed(6)))));
