// dubex-fable-pocs.js -- does a certificate  N(x) = P(x) + Rhat(x),  P(x) >= 0 (PSD) for all x,
// R = (r_jl(tau) >= 0 pointwise), exist for a given 4-ray configuration?  Alternating projections (exploratory).
// usage: node dubex-fable-pocs.js g1 g2 g3   (angles of a2, b3, b4 in units of pi; a1 at 0) [iters]
'use strict';
const { symbolN } = require('./dubex-fable-lib.js');
function eigvec(A) { // Jacobi with vectors
  const n = A.length; const a = A.map(r => r.slice()); const V = a.map((_, i) => a.map((_, j) => i === j ? 1 : 0));
  for (let sw = 0; sw < 60; sw++) { let off = 0; for (let i = 0; i < n; i++) for (let j = i + 1; j < n; j++) off += a[i][j] * a[i][j]; if (off < 1e-28) break;
    for (let p = 0; p < n; p++) for (let q = p + 1; q < n; q++) { if (Math.abs(a[p][q]) < 1e-300) continue; const th = (a[q][q] - a[p][p]) / (2 * a[p][q]); const t = Math.sign(th || 1) / (Math.abs(th) + Math.sqrt(th * th + 1)); const c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (let k = 0; k < n; k++) { const x = a[k][p], y = a[k][q]; a[k][p] = c * x - s * y; a[k][q] = s * x + c * y; }
      for (let k = 0; k < n; k++) { const x = a[p][k], y = a[q][k]; a[p][k] = c * x - s * y; a[q][k] = s * x + c * y; }
      for (let k = 0; k < n; k++) { const x = V[k][p], y = V[k][q]; V[k][p] = c * x - s * y; V[k][q] = s * x + c * y; } } }
  return { val: a.map((r, i) => r[i]), V };
}
function run(th, iters, n, h, quiet) {
  const m = n - 1, xi = [], pairs = []; for (let j = 0; j < 4; j++) for (let l = j; l < 4; l++) pairs.push([j, l]);
  const cosT = new Float64Array(n * n); for (let i = 0; i < n; i++) for (let k = 0; k < n; k++) cosT[i * n + k] = Math.cos(Math.PI * i * k / m);
  const fwd = (r) => { const o = new Float64Array(n); for (let k = 0; k < n; k++) { let s = 0.5 * (r[0] + r[m] * (k % 2 ? -1 : 1)); for (let i = 1; i < m; i++) s += r[i] * cosT[i * n + k]; o[k] = 2 * h * s; } return o; };
  const inv = (R) => { const o = new Float64Array(n); for (let i = 0; i < n; i++) { let s = 0.5 * (R[0] + R[m] * (i % 2 ? -1 : 1)); for (let k = 1; k < m; k++) s += R[k] * cosT[i * n + k]; o[i] = s / (m * h); } return o; };
  const Kh = []; for (let k = 0; k < n; k++) { const x = Math.max(Math.PI * k / (m * h), 1e-6) * Math.PI / 2; xi.push(x); const N = symbolN(th, x); Kh.push(N.map(r => r.map(v => v * Math.PI * Math.PI / (2 * x)))); }
  let r = pairs.map(() => new Float64Array(n)); let worst = 0;
  for (let it = 0; it <= iters; it++) {
    const rh = r.map(fwd); worst = 0; const newRh = pairs.map(() => new Float64Array(n));
    for (let k = 0; k < n; k++) { const M = [[0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]]; pairs.forEach(([j, l], p) => { M[j][l] = M[l][j] = Kh[k][j][l] - rh[p][k]; });
      const { val, V } = eigvec(M); const mn = Math.min(...val) / Kh[k][0][0]; if (mn < worst) worst = mn;
      pairs.forEach(([j, l], p) => { let s = 0; for (let e = 0; e < 4; e++) if (val[e] > 0) s += val[e] * V[j][e] * V[l][e]; newRh[p][k] = Kh[k][j][l] - s; }); }
    if (it === iters) break;
    r = newRh.map(inv).map(a => a.map(v => Math.max(v, 0)));
    if (!quiet && it % 100 === 0) console.log('iter', it, 'worst relative min-eig after r>=0 projection:', worst.toExponential(3));
  }
  return { worst, r, pairs };
}
if (require.main === module) {
  const g = process.argv.slice(2, 5).map(Number); const iters = +(process.argv[5] || 600);
  const th = [0, g[0] * Math.PI, g[1] * Math.PI, g[2] * Math.PI];
  const res = run(th, iters, 257, 0.08);
  console.log('config a1=0 a2=%s b3=%s b4=%s (units pi): final worst rel min-eig = %s', g[0], g[1], g[2], res.worst.toExponential(3));
  res.pairs.forEach(([j, l], p) => { let s = 0; for (let i = 0; i < res.r[p].length; i++) s += res.r[p][i] * 0.08 * 2; console.log(` integral r_${j + 1}${l + 1} = ${s.toExponential(3)}   r(0..)= ${Array.from(res.r[p].slice(0, 40)).filter((_, i) => i % 8 === 0).map(v => v.toExponential(1)).join(' ')}`); });
}
module.exports = { run };
