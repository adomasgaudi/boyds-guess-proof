// DUBININ-EXERCISE: chart-side numerics for the four-spike problem (n = 2).
// Written independently of dimitrov-check-sc.js / sn-*.js (fresh code, same classical map).
//
// Chart: points x_1..x_4 on the circle, weights q_j > 0, sum q_j = 4 (q = 2p, p the exterior
// Schwarz-Christoffel exponents). H(u) = prod |2 sin((u - x_j)/2)|^{q_j}. A capacity-1 hedgehog
// with 4 spikes has squared spike lengths h_k = max of H over arc k = (x_k, x_{k+1}).
// Sorted form of Dubinin's Exercise 4.4(7) (R = infinity): h_(1) + h_(3) >= 4.
//
// node dubinin-ex-chart.js [restarts]
'use strict';
const TAU = 2 * Math.PI;
function logH(x, q, u) { let s = 0; for (let j = 0; j < x.length; j++) s += q[j] * Math.log(Math.abs(2 * Math.sin((u - x[j]) / 2)) + 1e-300); return s; }
// max of log H on arc (a, b): dense sample + golden section
function arcMax(x, q, a, b, S = 48, IT = 50) {
  let bx = a, bv = -Infinity;
  for (let i = 1; i < S; i++) { const u = a + (b - a) * i / S, v = logH(x, q, u); if (v > bv) { bv = v; bx = u; } }
  let lo = Math.max(a, bx - (b - a) / S), hi = Math.min(b, bx + (b - a) / S);
  const g = (Math.sqrt(5) - 1) / 2; let x1 = hi - g * (hi - lo), x2 = lo + g * (hi - lo), f1 = logH(x, q, x1), f2 = logH(x, q, x2);
  for (let it = 0; it < IT; it++) { if (f1 < f2) { lo = x1; x1 = x2; f1 = f2; x2 = lo + g * (hi - lo); f2 = logH(x, q, x2); } else { hi = x2; x2 = x1; f2 = f1; x1 = hi - g * (hi - lo); f1 = logH(x, q, x1); } }
  return { v: Math.max(f1, f2, bv), u: f1 > f2 ? x1 : x2 };
}
function hs(x, q, S = 48) { const N = x.length, out = []; for (let k = 0; k < N; k++) { const a = x[k], b = k + 1 < N ? x[k + 1] : x[0] + TAU; out.push(Math.exp(arcMax(x, q, a, b, S).v)); } return out; }
function decode(p) { // 3 gap logits (+ fixed 0), 3 weight logits (+ fixed 0)
  const sm = (v, tot) => { const m = Math.max(...v), e = v.map(t => Math.exp(t - m)), z = e.reduce((s, t) => s + t); return e.map(t => tot * t / z); };
  const gaps = sm([0, p[0], p[1], p[2]], TAU), q = sm([0, p[3], p[4], p[5]], 4);
  const x = [0]; for (let k = 1; k < 4; k++) x.push(x[k - 1] + gaps[k - 1]); return { x, q };
}
function sortedObj(h) { const s = [...h].sort((a, b) => b - a); return s[0] + s[2]; }
function splitObj(h, split) { // split: 'alt' {0,2}|{1,3}; 'clu' {0,1}|{2,3}
  return split === 'alt' ? Math.max(h[0], h[2]) + Math.max(h[1], h[3]) : Math.max(h[0], h[1]) + Math.max(h[2], h[3]);
}
function nelder(f, p0, iters = 3000, step = 0.7) {
  const n = p0.length; let S = [p0.slice()]; for (let i = 0; i < n; i++) { const p = p0.slice(); p[i] += step; S.push(p); }
  let F = S.map(f);
  for (let it = 0; it < iters; it++) {
    const idx = F.map((v, i) => i).sort((a, b) => F[a] - F[b]); S = idx.map(i => S[i]); F = idx.map(i => F[i]);
    const c = Array(n).fill(0); for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) c[j] += S[i][j] / n;
    const xr = c.map((v, j) => v + (v - S[n][j])), fr = f(xr);
    if (fr < F[0]) { const xe = c.map((v, j) => v + 2 * (v - S[n][j])), fe = f(xe); if (fe < fr) { S[n] = xe; F[n] = fe; } else { S[n] = xr; F[n] = fr; } }
    else if (fr < F[n - 1]) { S[n] = xr; F[n] = fr; }
    else { const xc = c.map((v, j) => v + 0.5 * (S[n][j] - v)), fc = f(xc); if (fc < F[n]) { S[n] = xc; F[n] = fc; } else { for (let i = 1; i <= n; i++) { S[i] = S[i].map((v, j) => S[0][j] + 0.5 * (v - S[0][j])); F[i] = f(S[i]); } } }
    if (Math.abs(F[n] - F[0]) < 1e-14) break;
  }
  return { p: S[0], f: F[0] };
}
module.exports = { logH, arcMax, hs, decode, sortedObj, splitObj, nelder, TAU };
if (require.main === module) {
  const R = +(process.argv[2] || 60); let seed = 12345; const rnd = () => (seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648;
  console.log('sanity: q=1 at x = k*pi/2 (regular 4-star) h =', hs([0, 1, 2, 3].map(k => k * Math.PI / 2), [1, 1, 1, 1]).map(v => v.toFixed(12)).join(' '), '(exact 2)');
  for (const mode of ['sorted', 'alt', 'clu']) {
    let best = Infinity, bp = null;
    for (let r = 0; r < R; r++) {
      const p0 = [...Array(6)].map(() => 3 * (rnd() - 0.5));
      const f = p => { const { x, q } = decode(p); const h = hs(x, q); return mode === 'sorted' ? sortedObj(h) : splitObj(h, mode); };
      let res = nelder(f, p0); res = nelder(f, res.p, 3000, 0.1);
      if (res.f < best) { best = res.f; bp = res.p; }
    }
    const { x, q } = decode(bp), h = hs(x, q);
    console.log(`${mode}: min over ${R} restarts = ${best.toFixed(10)}  x=${x.map(v => v.toFixed(4))} q=${q.map(v => v.toFixed(4))} h=${h.map(v => v.toFixed(4))}`);
  }
}
