// sn-core.js — shared code for SN-ATTEMPT.md (the circle inequality (S_n)).
// H(u) = prod_j |e^{iu} - e^{i x_j}|^{q_j}.  log H is strictly concave on every arc
// between consecutive atoms (each term log|2 sin((u-x_j)/2)| is concave there), so each
// arc has exactly one maximum ("tip"); we find it by Newton on the derivative.
'use strict';
const TAU = 2 * Math.PI;

function logH(x, q, u) { let s = 0; for (let j = 0; j < x.length; j++) s += q[j] * Math.log(Math.abs(2 * Math.sin((u - x[j]) / 2))); return s; }
// d/du log|2 sin((u-x)/2)| = (1/2) cot((u-x)/2);  second derivative = -(1/4) csc^2
function dlogH(x, q, u) { let s = 0, t = 0; for (let j = 0; j < x.length; j++) { const h = (u - x[j]) / 2, sn = Math.sin(h), cs = Math.cos(h); s += q[j] * 0.5 * cs / sn; t -= q[j] * 0.25 / (sn * sn); } return [s, t]; }

// x sorted increasing in [0, 2pi); arc k = (x_k, x_{k+1}) (last arc wraps). Returns {u, v} per arc.
function tips(x, q) {
  const N = x.length, out = [];
  for (let k = 0; k < N; k++) {
    let lo = x[k], hi = k + 1 < N ? x[k + 1] : x[0] + TAU;
    // bisection on the (decreasing) derivative, then Newton polish
    let a = lo, b = hi;
    for (let it = 0; it < 60; it++) { const m = (a + b) / 2; if (dlogH(x, q, m)[0] > 0) a = m; else b = m; }
    let u = (a + b) / 2;
    for (let it = 0; it < 3; it++) { const [d1, d2] = dlogH(x, q, u); const nu = u - d1 / d2; if (nu > lo && nu < hi) u = nu; }
    out.push({ u, v: logH(x, q, u) });
  }
  return out;
}

function lsolve(A, b) { const n = b.length; A = A.map(r => r.slice()); b = b.slice();
  for (let k = 0; k < n; k++) { let p = k; for (let i = k + 1; i < n; i++) if (Math.abs(A[i][k]) > Math.abs(A[p][k])) p = i;
    [A[k], A[p]] = [A[p], A[k]]; [b[k], b[p]] = [b[p], b[k]];
    for (let i = k + 1; i < n; i++) { const f = A[i][k] / A[k][k]; for (let j = k; j < n; j++) A[i][j] -= f * A[k][j]; b[i] -= f * b[k]; } }
  const x = Array(n).fill(0); for (let i = n - 1; i >= 0; i--) { let s = b[i]; for (let j = i + 1; j < n; j++) s -= A[i][j] * x[j]; x[i] = s / A[i][i]; } return x; }

// Given weights q (sum = 2n for (S_n) normalisation, but any positive works) and target log tip
// values T_k (up to a common constant), find atoms x (x_0 = 0) with logtip_k - logtip_0 = T_k - T_0.
// Newton with numerical Jacobian. Returns x or null.
function solveX(q, T, x0) {
  const N = q.length; let x = x0.slice();
  const F = xx => { if (!sorted(xx)) return null; const t = tips(xx, q); return t.slice(1).map((r, i) => (r.v - t[0].v) - (T[i + 1] - T[0])); };
  for (let it = 0; it < 60; it++) {
    const f = F(x); if (!f) return null; const err = Math.max(...f.map(Math.abs)); if (err < 1e-13) return x;
    const J = [], h = 1e-7;
    for (let i = 0; i < N - 1; i++) for (let j = 1; j < N; j++) { }
    for (let j = 1; j < N; j++) { const y = x.slice(); y[j] += h; const fy = F(y); if (!fy) return null; for (let i = 0; i < N - 1; i++) { if (!J[i]) J[i] = []; J[i][j - 1] = (fy[i] - f[i]) / h; } }
    const d = lsolve(J, f.map(v => -v)); let lam = 1;
    for (let tries = 0; tries < 30; tries++) { const y = x.slice(); for (let j = 1; j < N; j++) y[j] += lam * d[j - 1]; const fy = F(y); if (fy && Math.max(...fy.map(Math.abs)) < err) { x = y; break; } lam /= 2; if (tries === 29) return null; }
  }
  return x;
}
function sorted(x) { for (let i = 1; i < x.length; i++) if (!(x[i] > x[i - 1])) return false; return x[x.length - 1] < x[0] + TAU; }

// Alternating configuration: P(w) = w^{2n} + c w^n + 1, roots on the circle when |c| < 2.
// Roots: w^n = (-c ± i sqrt(4-c^2))/2 = e^{± i phi}, phi = arccos(-c/2).
function altAtoms(n, c) { const phi = Math.acos(-c / 2), xs = [];
  for (let k = 0; k < n; k++) { xs.push((phi + TAU * k) / n); xs.push((TAU - phi + TAU * k) / n); }
  xs.sort((a, b) => a - b); return xs; }

// Nelder–Mead minimiser
function nm(f, x0, iters, step) { const n = x0.length; let P = [x0.slice()]; for (let i = 0; i < n; i++) { const y = x0.slice(); y[i] += step; P.push(y); }
  let V = P.map(f);
  for (let it = 0; it < iters; it++) { const idx = V.map((v, i) => i).sort((a, b) => V[a] - V[b]); P = idx.map(i => P[i]); V = idx.map(i => V[i]);
    const c = Array(n).fill(0); for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) c[j] += P[i][j] / n;
    const r = c.map((v, j) => v + (v - P[n][j])), fr = f(r);
    if (fr < V[0]) { const e = c.map((v, j) => v + 2 * (v - P[n][j])), fe = f(e); if (fe < fr) { P[n] = e; V[n] = fe; } else { P[n] = r; V[n] = fr; } }
    else if (fr < V[n - 1]) { P[n] = r; V[n] = fr; }
    else { const k = c.map((v, j) => v + 0.5 * (P[n][j] - v)), fk = f(k); if (fk < V[n]) { P[n] = k; V[n] = fk; } else { for (let i = 1; i <= n; i++) { P[i] = P[i].map((v, j) => P[0][j] + 0.5 * (v - P[0][j])); V[i] = f(P[i]); } } } }
  let b = 0; for (let i = 1; i <= n; i++) if (V[i] < V[b]) b = i; return { x: P[b], v: V[b] }; }

module.exports = { TAU, logH, dlogH, tips, solveX, altAtoms, nm, lsolve, sorted };
