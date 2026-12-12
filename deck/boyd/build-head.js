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
