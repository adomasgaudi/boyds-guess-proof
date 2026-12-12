// m(g) = min over weights q of G = max(h1,h3)+max(h2,h4) (alternating split), for fixed arc lengths g.
// G is convex in q for fixed chart points (log h_k is a max of linear functions of q).
'use strict';
const { hs, nelder } = require('./dubinin-ex-chart.js');
const PI = Math.PI;
function xOf(g) { const x = [0]; for (let k = 1; k < 4; k++) x.push(x[k - 1] + g[k - 1]); return x; }
function qOf(p) { const v = [0, ...p], m = Math.max(...v), e = v.map(t => Math.exp(t - m)), z = e.reduce((a, b) => a + b); return e.map(t => 4 * t / z); }
function mOf(g, split = 'alt') {
  const x = xOf(g); const f = p => { const h = hs(x, qOf(p)); return split === 'alt' ? Math.max(h[0], h[2]) + Math.max(h[1], h[3]) : Math.max(h[0], h[1]) + Math.max(h[2], h[3]); };
  let r = nelder(f, [0, 0, 0], 800, 0.5); r = nelder(f, r.p, 800, 0.05); return { m: r.f, q: qOf(r.p), h: hs(x, qOf(r.p)) };
}
module.exports = { mOf, xOf, qOf };
if (require.main === module) {
  const split = process.argv[2] || 'alt';
  // symmetric curve
  for (const a of [0.3, 1, PI / 2, 2.5]) { const r = mOf([a, PI - a, a, PI - a], split); console.log(`sym alpha=${a.toFixed(3)} m=${r.m.toFixed(8)} q=${r.q.map(v => v.toFixed(3))}`); }
  // perturbations off the curve
  let seed = 5; const rnd = () => (seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648;
  let worst = Infinity;
  for (let t = 0; t < 300; t++) {
    const e = [rnd(), rnd(), rnd(), rnd()].map(v => -Math.log(v + 1e-12)); const s = e.reduce((a, b) => a + b); const g = e.map(v => 2 * PI * v / s);
    const r = mOf(g, split); if (r.m < worst) { worst = r.m; console.log(`g=${g.map(v => (v / PI).toFixed(3))}pi m=${r.m.toFixed(6)} q=${r.q.map(v => v.toFixed(3))} h=${r.h.map(v => v.toFixed(3))}`); }
  }
  // distance scaling near the curve
  for (const eps of [0.2, 0.1, 0.05, 0.025]) { const a = 1.2; const d = [1, -2, 0.5, 0.5]; const g = [a, PI - a, a, PI - a].map((v, i) => v + eps * d[i]); console.log(`eps=${eps} m-4=${(mOf(g, split).m - 4).toExponential(3)}`); }
}
