// DUBININ-EXERCISE: computer-assisted verification of the chart inequality (S_2) on a region of chart space.
//
// Setting (see DUBININ-EXERCISE.md §2-§4). A capacity-1 hedgehog with 4 spikes has chart points
// x_1 < x_2 < x_3 < x_4 (arc lengths g_k = x_{k+1} - x_k, sum 2 pi) and weights q_j >= 0, sum q_j = 4;
// H(u) = prod_j |2 sin((u - x_j)/2)|^{q_j}, h_k = max of H on arc k = squared length of spike k.
// Split {A | B} of the arcs; claim G = max_A h + max_B h >= 4 for EVERY q.
//
// Certificate (Lemma C of the write-up): points u_i in arc i, masses w, v in [0,1], M, N > 0. For every q,
//   max_A H >= w H(u_a1) + (1-w) H(u_a2) >= exp(sum_j q_j a_j),  a_j = w L_{a1 j} + (1-w) L_{a2 j},
//   e^s >= M(1 - log M) + M s, and sum_j q_j c_j >= 4 min_j c_j for q >= 0, sum q = 4, so
//   G >= M(1 - log M) + N(1 - log N) + 4 min_j (M a_j + N b_j) =: D,   L_{ij} = log|2 sin((u_i - x_j)/2)|.
// D is increasing in every L_{ij}; so a lower bound of each L_{ij} over a box of g's gives a lower bound of D
// valid for all g in the box and all q at once. Box certified if that lower bound is >= 4 + 1e-9.
//
// Floating point: Math.sin/log have error <= 1 ulp in V8 (fdlibm); every L lower bound is lowered by 1e-12
// and the final test has margin 1e-9, far above accumulated rounding (< 1e-13). Not interval arithmetic.
//
// node dubinin-ex-cap.js alt|clu [minWidth] [g1-slice i0-i1 of a 16-grid]
'use strict';
const { hs, arcMax, nelder } = require('./dubinin-ex-chart.js');
const PI = Math.PI, TAU = 2 * PI;
const split = process.argv[2] || 'alt';
const minW = +(process.argv[3] || 0.004);
const A = split === 'alt' ? [0, 2] : [0, 1], B = split === 'alt' ? [1, 3] : [2, 3];
const Gof = h => Math.max(h[A[0]], h[A[1]]) + Math.max(h[B[0]], h[B[1]]);
const qOf = p => { const v = [0, ...p], m = Math.max(...v), e = v.map(t => Math.exp(t - m)), z = e.reduce((a, b) => a + b); return e.map(t => 4 * t / z); };
const F = M => (M > 0 ? M * (1 - Math.log(M)) : 0);
function xOf(g) { return [0, g[0], g[0] + g[1], g[0] + g[1] + g[2]]; }
// D for a certificate and a matrix L (rows: points 0..3 in arcs 0..3)
function Dval(c, L) {
  const { w, v, M, N } = c; let mn = Infinity;
  for (let j = 0; j < 4; j++) {
    const a = w * L[A[0]][j] + (1 - w) * L[A[1]][j], b = v * L[B[0]][j] + (1 - v) * L[B[1]][j];
    const t = (M > 0 ? M * a : 0) + (N > 0 ? N * b : 0); if (t < mn) mn = t;
  }
  return F(M) + F(N) + 4 * mn;
}
// build a certificate at a point g (heuristic; validity is checked separately)
function certificate(g) {
  const x = xOf(g);
  const f = p => Gof(hs(x, qOf(p), 12));
  let r = nelder(f, [0, 0, 0], 300, 0.5); r = nelder(f, r.p, 200, 0.05);
  const q = qOf(r.p), h = hs(x, q);
  const u = [0, 1, 2, 3].map(k => arcMax(x, q, x[k], k < 3 ? x[k + 1] : TAU).u);
  const L = u.map(ui => x.map(xj => Math.log(Math.abs(2 * Math.sin((ui - xj) / 2)))));
  let best = null, bd = -Infinity;
  const tryC = c => { const d = Dval(c, L); if (d > bd) { bd = d; best = c; } };
  const clip = t => Math.min(1, Math.max(0, t));
  const MA = Math.max(h[A[0]], h[A[1]]), NB = Math.max(h[B[0]], h[B[1]]);
  for (let i = 0; i <= 20; i++) for (let k = 0; k <= 20; k++) tryC({ w: i / 20, v: k / 20, M: MA, N: NB });
  // local polish of (w, v, M, N)
  const enc = c => [c.w, c.v, Math.log(c.M), Math.log(c.N)], dec = p => ({ w: clip(p[0]), v: clip(p[1]), M: Math.exp(p[2]), N: Math.exp(p[3]) });
  const rr = nelder(p => -Dval(dec(p), L), enc(best), 1500, 0.05); tryC(dec(rr.p));
  // variants with mass dropped on one side (lets tiny arcs carry no mass); polish M or N alone
  for (const side of ['A', 'B']) for (const wv of [0, 1, null]) {
    const base = { ...best }; if (side === 'A') { base.N = 0; if (wv !== null) base.w = wv; } else { base.M = 0; if (wv !== null) base.v = wv; }
    const key = side === 'A' ? 'M' : 'N';
    const r1 = nelder(p => -Dval({ ...base, [key]: Math.exp(p[0]), ...(wv === null ? (side === 'A' ? { w: clip(p[1]) } : { v: clip(p[1]) }) : {}) }, L), [Math.log(16), side === 'A' ? base.w : base.v], 400, 0.3);
    tryC({ ...base, [key]: Math.exp(r1.p[0]), ...(wv === null ? (side === 'A' ? { w: clip(r1.p[1]) } : { v: clip(r1.p[1]) }) : {}) });
  }
  // variants with one point per side (w, v in {0,1}) polished in M, N
  for (const w of [0, 1]) for (const v of [0, 1]) { const r2 = nelder(p => -Dval({ w, v, M: Math.exp(p[0]), N: Math.exp(p[1]) }, L), [Math.log(best.M || 1), Math.log(best.N || 1)], 400, 0.2); tryC({ w, v, M: Math.exp(r2.p[0]), N: Math.exp(r2.p[1]) }); }
  const lam = u.map((ui, k) => (ui - x[k]) / g[k]);
  return { u, lam, ...best, m: r.f, D: bd };
}
// rigorous-style lower bound of D over the box [lo, hi] of (g1, g2, g3)
function boxLower(c0, lo, hi) {
  const vars = [c0, { ...c0, N: 0 }, { ...c0, M: 0 }, { ...c0, w: Math.round(c0.w) }, { ...c0, v: Math.round(c0.v) }, { ...c0, w: Math.round(c0.w), v: Math.round(c0.v) }, { ...c0, N: 0, w: Math.round(c0.w) }, { ...c0, M: 0, v: Math.round(c0.v) }];
  let best = -Infinity; for (const c of vars) { const d = boxLower1(c, lo, hi); if (d > best) best = d; } return best;
}
function boxLower1(c, lo, hi) {
  // g4 = 2pi - g1 - g2 - g3; intervals for all four (g4 clipped at 0 below: we only need g in the simplex)
  const glo = [lo[0], lo[1], lo[2], Math.max(0, TAU - hi[0] - hi[1] - hi[2])], ghi = [hi[0], hi[1], hi[2], TAU - lo[0] - lo[1] - lo[2]];
  if (ghi[3] < 0) return Infinity; // box outside the simplex: nothing to prove
  const mass = [0, 0, 0, 0]; mass[A[0]] = c.M * c.w; mass[A[1]] = c.M * (1 - c.w); mass[B[0]] = c.N * c.v; mass[B[1]] = c.N * (1 - c.v);
  const L = [[], [], [], []];
  for (let i = 0; i < 4; i++) {
    if (!(mass[i] > 0)) { L[i] = [0, 0, 0, 0]; continue; }
    const lam = c.lam[i]; if (!(lam > 0 && lam < 1)) return -Infinity;
    for (let j = 0; j < 4; j++) {
      // u_i - x_j = sum_{k<i} g_k - sum_{k<j} g_k + lam g_i  (exact linear form in g1..g4; u_i lies in arc i automatically)
      const co = [0, 0, 0, 0]; for (let k = 0; k < i; k++) co[k] += 1; for (let k = 0; k < j; k++) co[k] -= 1; co[i] += lam;
      let d1 = 0, d2 = 0; for (let k = 0; k < 4; k++) { if (co[k] >= 0) { d1 += co[k] * glo[k]; d2 += co[k] * ghi[k]; } else { d1 += co[k] * ghi[k]; d2 += co[k] * glo[k]; } }
      // the true d lies in (0, 2pi) mod 2pi for j != i... use: d in [d1, d2]; reduce to the period containing it
      const k0 = Math.floor(d1 / TAU); if (Math.floor(d2 / TAU) !== k0 || d1 - k0 * TAU <= 0) return -Infinity;
      const sm = Math.min(Math.abs(Math.sin(d1 / 2)), Math.abs(Math.sin(d2 / 2)));
      L[i][j] = Math.log(2 * sm) - 1e-12;
    }
  }
  return Dval(c, L);
}
module.exports = { certificate, boxLower, Dval };
if (require.main === module) {
  const t0 = Date.now();
  // the extremal curve (alt): g = (al, pi-al, al, pi-al) up to the dihedral symmetry; corners: two arcs -> 0
  const curvePts = []; for (let i = 1; i < 400; i++) { const a = PI * i / 400; curvePts.push([a, PI - a, a, PI - a], [PI - a, a, PI - a, a]); }
  const distCurve = g4 => Math.min(...curvePts.map(p => Math.hypot(...p.map((v, i) => v - g4[i]))));
  const eqPts = split === 'alt' ? curvePts.concat([[PI, 0, PI, 0], [0, PI, 0, PI]]) : [[PI / 2, PI / 2, PI / 2, PI / 2], [PI, PI, 0, 0], [0, 0, PI, PI], [0, PI, PI, 0], [PI, 0, 0, PI]];
  const distEq = g4 => Math.min(...eqPts.map(p => Math.hypot(...p.map((v, i) => v - g4[i]))));
  const sliceArg = process.argv[4]; // e.g. "8-11": process only initial grid columns with g1-index in this range (grid 16^3)
  const [s0, s1] = sliceArg ? sliceArg.split('-').map(Number) : [0, 15];
  const G0 = 16, w0 = TAU / G0; let stack = [];
  for (let i = s0; i <= s1; i++) for (let j = 0; j < G0; j++) for (let k = 0; k < G0; k++) stack.push({ lo: [i * w0, j * w0, k * w0], hi: [(i + 1) * w0, (j + 1) * w0, (k + 1) * w0], c: null });
  let certified = 0, volume = 0, fails = [], nCert = 0;
  while (stack.length) {
    const b = stack.pop();
    if (b.lo[0] + b.lo[1] + b.lo[2] >= TAU) continue; // outside simplex
    { const g4lo = TAU - b.hi[0] - b.hi[1] - b.hi[2]; // fundamental domain of the symmetry group: g1 = max (and g2 >= g4 for alt)
      if (b.hi[0] < b.lo[1] || b.hi[0] < b.lo[2] || b.hi[0] < g4lo) continue;
      if (split === 'alt' && b.hi[1] < g4lo) continue; }
    const mid = b.lo.map((v, i) => (v + b.hi[i]) / 2);
    let ok = false, c = b.c;
    const g4c = TAU - mid[0] - mid[1] - mid[2];
    if (c && boxLower(c, b.lo, b.hi) >= 4 + 1e-9) ok = true;
    if (!ok) { let gc = [mid[0], mid[1], mid[2], g4c]; if (g4c <= 1e-3) { const lo4 = Math.max(1e-3, TAU - b.hi[0] - b.hi[1] - b.hi[2]); const sc = (TAU - lo4) / (mid[0] + mid[1] + mid[2]); gc = [mid[0] * sc, mid[1] * sc, mid[2] * sc, lo4]; } gc = gc.map(v => Math.max(v, 1e-4)); const sg = gc.reduce((a, b) => a + b); gc = gc.map(v => v * TAU / sg); c = certificate(gc); nCert++; if (boxLower(c, b.lo, b.hi) >= 4 + 1e-9) ok = true; }
    if (ok) { certified++; volume += (b.hi[0] - b.lo[0]) ** 3; continue; }
    const w = b.hi[0] - b.lo[0];
    if (w / 2 < minW) { fails.push({ lo: b.lo, hi: b.hi, g: [...mid, g4c] }); continue; }
    for (let s = 0; s < 8; s++) { const lo = [], hi = []; for (let i = 0; i < 3; i++) { const h = (s >> i) & 1; lo.push(h ? mid[i] : b.lo[i]); hi.push(h ? b.hi[i] : mid[i]); } stack.push({ lo, hi, c }); }
  }
  // which failed boxes are outside the tube / corners?
  let far = 0, maxD = 0, maxMinG = 0; const report = [];
  for (const f of fails) {
    const g = f.g; const dc = distEq(g); const corner = 0;
    const r = dc; if (r > maxD) { maxD = r; }
    report.push({ g, dc, corner });
  }
  report.sort((a, b) => b.dc - a.dc);
  console.log(`split=${split} minWidth=${minW}: certified boxes ${certified}, certificates built ${nCert}, uncertified boxes ${fails.length}, time ${((Date.now() - t0) / 1000).toFixed(0)} s`);
  console.log(`largest distance from an uncertified box centre to the equality set: ${maxD.toFixed(4)}`);
  const hist = [0.1, 0.2, 0.3, 0.5, 1, 2, 5].map(t => `<=${t}: ${report.filter(r => r.dc <= t).length}`); console.log('  uncertified boxes by distance: ' + hist.join(', '));
  for (const r of report.slice(0, 8)) console.log(`  uncertified centre g/pi = ${r.g.map(v => (v / PI).toFixed(4)).join(' ')}  distEq=${r.dc.toFixed(4)}`);
  require('fs').writeFileSync(`dubinin-ex-cap-${split}-${s0}-${s1}.json`, JSON.stringify({ split, minW, certified, uncertified: fails.length, maxD, fails: fails.map(f => [f.lo, f.hi]) }));
}
