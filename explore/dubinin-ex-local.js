// DUBININ-EXERCISE: local numerics at the equality cases (computed only, not rigorous).
// (L1) regular 4-star (all arcs pi/2, all weights 1): Hessian of S = h1+h2+h3+h4 in the 6 chart coordinates.
// (L2) alternating family x = (-al/2, al/2, pi-al/2, pi+al/2), q = 1: Hessian of S restricted to the tangent space of
//      M = {h1 = h3, h2 = h4}, transversal to the family; and the rank of d(h1-h3, h2-h4).
// (L3) segment corner g -> (pi, 0, pi, 0): m(g) - 4 along rays.
'use strict';
const { hs } = require('./dubinin-ex-chart.js');
const { mOf } = require('./dubinin-ex-mx.js');
const PI = Math.PI;
// coordinates: p = (x2, x3, x4, r1, r2, r3) with x1 fixed, q = q0 + E r where E spans {sum = 0}
const E = [[1, -1, 0, 0], [0, 1, -1, 0], [0, 0, 1, -1]];
const hAt = (x0, q0, p) => hs([x0[0], x0[1] + p[0], x0[2] + p[1], x0[3] + p[2]], q0.map((v, j) => v + p[3] * E[0][j] + p[4] * E[1][j] + p[5] * E[2][j]));
function hess(f, n, e) { const H = [...Array(n)].map(() => Array(n).fill(0)), f0 = f(Array(n).fill(0));
  for (let i = 0; i < n; i++) for (let j = i; j < n; j++) { const p = (a, b) => { const v = Array(n).fill(0); v[i] += a; v[j] += b; return f(v); };
    H[i][j] = H[j][i] = (p(e, e) - p(e, -e) - p(-e, e) + p(-e, -e)) / (4 * e * e); } return { H, f0 }; }
function grad(f, n, e) { return [...Array(n)].map((_, i) => { const a = Array(n).fill(0), b = Array(n).fill(0); a[i] = e; b[i] = -e; return (f(a) - f(b)) / (2 * e); }); }
function symEig(A) { // Jacobi
  const n = A.length, a = A.map(r => r.slice()); for (let sweep = 0; sweep < 100; sweep++) { let off = 0;
    for (let p = 0; p < n; p++) for (let q = p + 1; q < n; q++) { off += a[p][q] ** 2; if (Math.abs(a[p][q]) < 1e-300) continue;
      const th = (a[q][q] - a[p][p]) / (2 * a[p][q]), t = Math.sign(th || 1) / (Math.abs(th) + Math.sqrt(th * th + 1)), c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (let k = 0; k < n; k++) { const akp = a[k][p], akq = a[k][q]; a[k][p] = c * akp - s * akq; a[k][q] = s * akp + c * akq; }
      for (let k = 0; k < n; k++) { const apk = a[p][k], aqk = a[q][k]; a[p][k] = c * apk - s * aqk; a[q][k] = s * apk + c * aqk; } }
    if (off < 1e-28) break; } return a.map((r, i) => r[i]).sort((x, y) => x - y); }
function nullBasis(J, n) { // orthonormal basis of {v : J v = 0} by Gram-Schmidt on complement
  const rows = []; for (const r of J) { let v = r.slice(); for (const b of rows) { const d = v.reduce((s, t, i) => s + t * b[i], 0); v = v.map((t, i) => t - d * b[i]); } const nv = Math.hypot(...v); if (nv > 1e-9) rows.push(v.map(t => t / nv)); }
  const basis = []; for (let k = 0; k < n; k++) { let v = Array(n).fill(0); v[k] = 1; for (const b of rows.concat(basis)) { const d = v.reduce((s, t, i) => s + t * b[i], 0); v = v.map((t, i) => t - d * b[i]); } const nv = Math.hypot(...v); if (nv > 1e-6) basis.push(v.map(t => t / nv)); }
  return basis; }
if (require.main === module) {
  // (L1)
  { const x0 = [0, PI / 2, PI, 3 * PI / 2], q0 = [1, 1, 1, 1]; const S = p => hAt(x0, q0, p).reduce((a, b) => a + b);
    for (const e of [2e-3, 1e-3]) { const { H, f0 } = hess(S, 6, e); console.log(`(L1) regular star, step ${e}: S = ${f0.toFixed(12)}, |grad| = ${Math.hypot(...grad(S, 6, e)).toExponential(2)}, Hessian eigenvalues ${symEig(H).map(v => v.toFixed(5)).join(' ')}`); } }
  // (L2)
  for (const al of [0.2, 0.4, 0.8, 1.2, PI / 2, 2.0, 2.6, 2.9]) {
    const x0 = [-al / 2, al / 2, PI - al / 2, PI + al / 2], q0 = [1, 1, 1, 1];
    const S = p => hAt(x0, q0, p).reduce((a, b) => a + b), D1 = p => { const h = hAt(x0, q0, p); return h[0] - h[2]; }, D2 = p => { const h = hAt(x0, q0, p); return h[1] - h[3]; };
    const e = 1e-3, J = [grad(D1, 6, e), grad(D2, 6, e)];
    // tangent of the family: d/dal of (x2-x1.., q) in p-coordinates: x = (-al/2, al/2, pi-al/2, pi+al/2): shift so x1 fixed: x2-x1 = al, x3-x1 = pi, x4-x1 = pi+al
    const tang = [1, 0, 1, 0, 0, 0].map(v => v / Math.SQRT2);
    const kerJ = nullBasis(J, 6); const basis = nullBasis([...J, tang], 6);
    const { H } = hess(p => S([0, 1, 2, 3, 4, 5].map(i => p[i])), 6, e);
    // p-coordinates use x1 fixed at x0[0]; our hAt varies x2..x4 only: consistent with tangent above
    const Hr = basis.map(b => basis.map(c => b.reduce((s, bi, i) => s + bi * H[i].reduce((t, Hij, j) => t + Hij * c[j], 0), 0)));
    const sv = Math.sqrt(symEig(J.map(r => J.map(s2 => r.reduce((a, v, i) => a + v * s2[i], 0))))[0]);
    console.log(`(L2) al=${al.toFixed(3)} h=(${hAt(x0, q0, Array(6).fill(0)).map(v => v.toFixed(4)).join(',')}): |grad S|=${Math.hypot(...grad(S, 6, e)).toExponential(1)}, smallest singular value of d(h1-h3,h2-h4) = ${sv.toFixed(4)}, dim ker=${kerJ.length}, restricted Hessian eigenvalues ${symEig(Hr).map(v => v.toFixed(5)).join(' ')}`);
  }
  // (L3) corner (pi, 0, pi, 0) for alt: rays
  for (const d of [[-1, 1, -1, 1], [-1, 2, -1, 0], [0, 1, -2, 1], [-2, 1, 0, 1], [1, 1, -3, 1], [-1, 1.5, -1, 0.5]]) {
    const row = []; for (const t of [0.2, 0.1, 0.05, 0.025]) { const g = [PI, 0, PI, 0].map((v, i) => v + t * d[i]); if (Math.min(...g) < 0) { row.push('n/a'); continue; } row.push((mOf(g).m - 4).toExponential(3)); }
    console.log(`(L3) corner ray d=${d}: m-4 at t=0.2,0.1,0.05,0.025: ${row.join(' ')}`);
  }
}
