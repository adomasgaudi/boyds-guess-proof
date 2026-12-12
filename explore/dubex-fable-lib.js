// dubex-fable-lib.js -- shared helpers for the "Dubinin exercise (Fable)" scripts.
// (1) exact exterior map of a hedgehog:  Phi(w) = w * prod (1 - z_j/w)^{p_j},  sum p_j = 2
// (2) Mellin-Fourier symbol N(x) of the quadratic form Q(mu) = 2 I(mu) - I(sigma)
'use strict';

// ---------- (1) exterior map ----------
// x: sorted prevertex angles (length N) in [0,2pi), p: weights (sum 2).
// arc k = (x[k], x[k+1]) ; gap of the hedgehog at prevertex j is pi*p[j].
// returns { len: spike lengths (cap = 1), dir: spike directions }
function hedgehogFromPrevertices(x, p) {
  const N = x.length;
  const logH = (u) => { let s = 0; for (let j = 0; j < N; j++) s += p[j] * Math.log(Math.abs(2 * Math.sin((u - x[j]) / 2))); return s; };
  const dlogH = (u) => { let s = 0; for (let j = 0; j < N; j++) s += p[j] * 0.5 / Math.tan((u - x[j]) / 2); return s; };
  const len = [], tip = [];
  for (let k = 0; k < N; k++) {
    let lo = x[k], hi = (k + 1 < N) ? x[k + 1] : x[0] + 2 * Math.PI;
    // dlogH decreasing on the arc from +inf to -inf: bisection
    let a = lo, b = hi;
    for (let it = 0; it < 200; it++) { const m = 0.5 * (a + b); if (dlogH(m) > 0) a = m; else b = m; }
    const u = 0.5 * (a + b); tip.push(u); len.push(Math.exp(logH(u)));
  }
  // directions: arg Phi on arc k.  arg jumps by +pi*p[j] ... we only need gaps: gap between spike k-1 and spike k is pi*p[k]
  const dir = [0];
  for (let k = 1; k < N; k++) dir.push(dir[k - 1] - Math.PI * p[k]); // orientation irrelevant for capacity
  return { len, dir, tip };
}

// ---------- (2) symbol ----------
// angles th[0..3]; types: rays 0,1 are "a", rays 2,3 are "b".
// c(g) = 2 cosh((2-2g)x)/sinh(2x), g = angle/pi in [0,2]
function cfun(g, x) {
  // stable for large x: 2cosh((2-2g)x)/sinh(2x)
  const e = Math.abs(2 - 2 * g) * x;
  return 2 * (Math.exp(e - 2 * x) + Math.exp(-e - 2 * x)) / (1 - Math.exp(-4 * x));
}
function angDist(a, b) { let d = Math.abs(a - b) % (2 * Math.PI); return d; } // in [0,2pi)
function symbolN(th, x, type) {
  // cancellation-free forms:  D = tanh x
  //   same type: S(g) = c(g) - coth x = tanh x - 2 sinh((2-g)x) sinh(gx) / (sinh x cosh x)
  //   diff type: X(g) = c(g) - 1/sinh x = 4 sinh((3-2g)x/2) sinh((1-2g)x/2) / sinh 2x
  type = type || [0, 0, 1, 1];
  const n = th.length, M = [];
  for (let j = 0; j < n; j++) { M.push([]); for (let l = 0; l < n; l++) {
    const g = angDist(th[j], th[l]) / Math.PI;
    if (type[j] === type[l]) M[j].push(Math.tanh(x) - 2 * Math.sinh((2 - g) * x) * Math.sinh(g * x) / (Math.sinh(x) * Math.cosh(x)));
    else M[j].push(4 * Math.sinh((3 - 2 * g) * x / 2) * Math.sinh((1 - 2 * g) * x / 2) / Math.sinh(2 * x));
  } }
  return M;
}
// symmetric eigenvalues (Jacobi)
function eigSym(A) {
  const n = A.length; const a = A.map(r => r.slice());
  for (let sweep = 0; sweep < 100; sweep++) {
    let off = 0; for (let i = 0; i < n; i++) for (let j = i + 1; j < n; j++) off += a[i][j] * a[i][j];
    if (off < 1e-30) break;
    for (let p = 0; p < n; p++) for (let q = p + 1; q < n; q++) {
      if (Math.abs(a[p][q]) < 1e-300) continue;
      const th = (a[q][q] - a[p][p]) / (2 * a[p][q]);
      const t = Math.sign(th || 1) / (Math.abs(th) + Math.sqrt(th * th + 1));
      const c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (let k = 0; k < n; k++) { const akp = a[k][p], akq = a[k][q]; a[k][p] = c * akp - s * akq; a[k][q] = s * akp + c * akq; }
      for (let k = 0; k < n; k++) { const apk = a[p][k], aqk = a[q][k]; a[p][k] = c * apk - s * aqk; a[q][k] = s * apk + c * aqk; }
    }
  }
  return a.map((r, i) => r[i]).sort((u, v) => u - v);
}
module.exports = { hedgehogFromPrevertices, cfun, symbolN, eigSym, angDist };
