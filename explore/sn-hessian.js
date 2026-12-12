// sn-hessian.js — second variation of capacity at the alternating star K_alt, in the
// angular gaps, with the lengths held fixed (n long of length 1, n short of length b).
// Usage: node sn-hessian.js            (n = 2..6, b in {0.5, 0.9})
'use strict';
const { tips, solveX, altAtoms, TAU } = require('./sn-core.js');

function logCap(n, q, b, x0) {
  // targets in H-scale (H = |Phi|^n): long arcs log 1 = 0, short arcs n log b; arc 0 is short in altAtoms
  const T = q.map((_, k) => (k % 2 === 0 ? n * Math.log(b) : 0));
  const x = solveX(q, T, x0); if (!x) return null;
  const t = tips(x, q); return { lc: (T[0] - t[0].v) / n, x };
}

function sanity() {
  for (const [n, c] of [[2, 0.7], [3, -0.4], [5, 1.2]]) {
    const x = altAtoms(n, c), t = tips(x, Array(2 * n).fill(1));
    const short = Math.max(...t.filter((_, k) => k % 2 === 0).map(r => Math.abs(r.v - Math.log(2 - c))));
    const long = Math.max(...t.filter((_, k) => k % 2 === 1).map(r => Math.abs(r.v - Math.log(2 + c))));
    console.log(`sanity n=${n} c=${c}: tips match log(2-c), log(2+c) to ${Math.max(short, long).toExponential(1)}`);
  }
}

function jacobiEig(A) { const n = A.length; A = A.map(r => r.slice()); for (let sw = 0; sw < 100; sw++) { let off = 0;
  for (let p = 0; p < n; p++) for (let q = p + 1; q < n; q++) off += A[p][q] ** 2; if (off < 1e-22) break;
  for (let p = 0; p < n; p++) for (let q = p + 1; q < n; q++) { if (Math.abs(A[p][q]) < 1e-300) continue;
    const th = (A[q][q] - A[p][p]) / (2 * A[p][q]), t = Math.sign(th || 1) / (Math.abs(th) + Math.sqrt(th * th + 1)), c = 1 / Math.sqrt(t * t + 1), s = t * c;
    for (let k = 0; k < n; k++) { const akp = A[k][p], akq = A[k][q]; A[k][p] = c * akp - s * akq; A[k][q] = s * akp + c * akq; }
    for (let k = 0; k < n; k++) { const apk = A[p][k], aqk = A[q][k]; A[p][k] = c * apk - s * aqk; A[q][k] = s * apk + c * aqk; } } }
  return A.map((r, i) => r[i]).sort((a, b) => a - b); }

function hessian(n, b) {
  const N = 2 * n, c = 2 * (1 - b ** n) / (1 + b ** n); // (2+c)/(2-c) = b^{-n}
  const x0 = altAtoms(n, c), q0 = Array(N).fill(1);
  const base = logCap(n, q0, b, x0), exact = Math.log((1 + b ** n) / 4) / n;
  // coordinates: e_1..e_{N-1}; q = 1 + sum e_i (delta_i - delta_N)  (keeps sum q = 2n)
  const f = e => { const q = q0.slice(); for (let i = 0; i < N - 1; i++) { q[i] += e[i]; q[N - 1] -= e[i]; } const r = logCap(n, q, b, x0); return r ? r.lc : NaN; };
  const h = 2e-3, d = N - 1, z = Array(d).fill(0), f0 = f(z), H = [];
  const g = [];
  for (let i = 0; i < d; i++) { H.push([]); const p = z.slice(), m = z.slice(); p[i] += h; m[i] -= h; g.push((f(p) - f(m)) / (2 * h)); }
  for (let i = 0; i < d; i++) for (let j = i; j < d; j++) {
    const pp = z.slice(), pm = z.slice(), mp = z.slice(), mm = z.slice();
    pp[i] += h; pp[j] += h; pm[i] += h; pm[j] -= h; mp[i] -= h; mp[j] += h; mm[i] -= h; mm[j] -= h;
    H[i][j] = H[j][i] = (f(pp) - f(pm) - f(mp) + f(mm)) / (4 * h * h);
  }
  // Hessian w.r.t. the full q (restricted to sum-zero subspace): project to an orthonormal basis of sum-zero vectors
  // Build matrix M (N x d) mapping e -> dq; metric correction: use eigen of B^T H_q B with B orthonormal.
  // H_e = M^T H_q M with M = [I; -1^T]; we report eigenvalues of H_q on the sum-zero subspace: solve via Gram G = M^T M.
  const G = []; for (let i = 0; i < d; i++) { G.push([]); for (let j = 0; j < d; j++) G[i][j] = (i === j ? 1 : 0) + 1; }
  // eigenvalues of G^{-1/2} H G^{-1/2}: G = I + 11^T has G^{-1/2} = I - a 11^T, with (1 - a d)^2 = 1/(1+d)
  const a = (1 - 1 / Math.sqrt(1 + d)) / d, Gi = []; for (let i = 0; i < d; i++) { Gi.push([]); for (let j = 0; j < d; j++) Gi[i][j] = (i === j ? 1 : 0) - a; }
  const mul = (A, B) => A.map(r => B[0].map((_, j) => r.reduce((s, v, k) => s + v * B[k][j], 0)));
  const ev = jacobiEig(mul(mul(Gi, H), Gi));
  return { base: base.lc, exact, grad: Math.max(...g.map(Math.abs)), ev };
}

sanity();
for (const n of [2, 3, 4, 5, 6]) for (const b of [0.5, 0.9]) {
  const r = hessian(n, b);
  console.log(`n=${n} b=${b}: logcap(K_alt) = ${r.base.toFixed(10)} (closed form ${r.exact.toFixed(10)}), |grad| = ${r.grad.toExponential(1)}, Hessian eigenvalues (in q): ${r.ev.map(v => v.toFixed(5)).join(' ')}`);
}
