// stress-sn-lib.js — independent tools for STRESS-SN.md (numerical attack on SN-ATTEMPT.md).
// Written from scratch; shares no code with sn-*.js. BEM capacity is taken from dimitrov-capacity.js
// (a different method: boundary elements) as the second, independent capacity computation.
'use strict';
const TAU = 2 * Math.PI;

// ---------- m(rho) = 2 * int_0^rho arcsin(s)/s ds = 2 * int_0^{asin rho} th*cot(th) dth (Gauss-Legendre 64)
const GL = (() => { const n = 64, x = [], w = [];
  for (let i = 1; i <= n; i++) { let z = Math.cos(Math.PI * (i - 0.25) / (n + 0.5)), pp;
    for (let it = 0; it < 100; it++) { let p1 = 1, p2 = 0; for (let j = 1; j <= n; j++) { const p3 = p2; p2 = p1; p1 = ((2 * j - 1) * z * p2 - (j - 1) * p3) / j; }
      pp = n * (z * p1 - p2) / (z * z - 1); const z1 = z; z = z1 - p1 / pp; if (Math.abs(z - z1) < 1e-16) break; }
    x.push(z); w.push(2 / ((1 - z * z) * pp * pp)); } return { x, w }; })();
function m(rho) { if (rho <= 0) return 0; if (rho > 1) rho = 1; const T = Math.asin(rho); let s = 0;
  for (let i = 0; i < GL.x.length; i++) { const th = T * (GL.x[i] + 1) / 2; s += GL.w[i] * (th < 1e-8 ? 1 : th / Math.tan(th)); }
  return 2 * s * T / 2; }
// series check of m for small rho: 2*sum c_k rho^(2k+1)/(2k+1), c_k = (2k)!/(4^k k!^2 (2k+1))
function mSeries(rho) { let s = 0, c = 1; for (let k = 0; k < 400; k++) { if (k > 0) c *= (2 * k - 1) / (2 * k) * (2 * k - 1) / (2 * k + 1); s += c * Math.pow(rho, 2 * k + 1) / (2 * k + 1); } return 2 * s; }

// ---------- the chart: Phi(w) = w prod (1 - z_j/w)^{p_j}, sum p = 2, capacity 1.
// log|Phi(e^{iu})| = sum p_j log|2 sin((u - x_j)/2)|. Arc k = (x_k, x_{k+1}); tip = max on the arc.
function logPhi(x, p, u) { let s = 0; for (let j = 0; j < x.length; j++) s += p[j] * Math.log(Math.abs(2 * Math.sin((u - x[j]) / 2))); return s; }
function dLogPhi(x, p, u) { let s = 0, t = 0; for (let j = 0; j < x.length; j++) { const h = (u - x[j]) / 2, sn = Math.sin(h), cs = Math.cos(h); s += p[j] * 0.5 * cs / sn; t -= p[j] * 0.25 / (sn * sn); } return [s, t]; }
// x must be increasing with x[N-1] < x[0] + 2pi. Returns arrays of tip positions u and log lengths.
function chartTips(x, p) { const N = x.length, U = [], V = [];
  for (let k = 0; k < N; k++) { const lo = x[k], hi = k + 1 < N ? x[k + 1] : x[0] + TAU;
    let a = lo, b = hi; // derivative decreasing from +inf to -inf on the arc
    for (let it = 0; it < 80; it++) { const mid = (a + b) / 2; if (mid === a || mid === b) break; if (dLogPhi(x, p, mid)[0] > 0) a = mid; else b = mid; }
    let u = (a + b) / 2; for (let it = 0; it < 2; it++) { const [d1, d2] = dLogPhi(x, p, u); const nu = u - d1 / d2; if (nu > lo && nu < hi && Math.abs(nu - u) < (hi - lo)) u = nu; }
    U.push(u); V.push(logPhi(x, p, u)); }
  return { U, V };
}
// spike directions of the chart hedgehog: direction of arc k = u + sum p_j * arg(1 - e^{i(x_j - u)})  (constant on the arc)
function chartDirs(x, p, U) { return U.map(u => { let a = u; for (let j = 0; j < x.length; j++) { const d = x[j] - u; a += p[j] * Math.atan2(-Math.sin(d), 1 - Math.cos(d)); } return a; }); }

// ---------- geometry -> capacity (method A, exact conformal map) ----------
// dirs: spike directions (any order, distinct mod 2pi), lens: lengths. Returns {cap, resid}.
// Sort by direction; atom weights p_{k+1} = (dir_{k+1} - dir_k)/pi; solve atom positions so that the
// tip log-lengths match log lens up to a common constant, by continuation from the regular star.
function capGeom(dirs, lens, opts = {}) {
  const N = dirs.length; if (N === 1) return { cap: lens[0] / 4, resid: 0 };
  const idx = dirs.map((d, i) => i).sort((i, j) => mod(dirs[i]) - mod(dirs[j]));
  const th = idx.map(i => mod(dirs[i])), L = idx.map(i => Math.log(lens[i]));
  const p = th.map((t, k) => ((k === 0 ? t - th[N - 1] + TAU : t - th[k - 1])) / Math.PI);
  // arc k (x_k, x_{k+1}) must map to spike k: jump at x_{k+1} is between spike k and k+1, weight p[k+1]
  const pAt = x => x; // weights attached to atoms: atom k has weight p[k] (gap between spike k-1 and k)
  const steps = opts.steps || 40; let x = [...Array(N)].map((_, k) => TAU * k / N);
  const p0 = Array(N).fill(2 / N), L0 = Array(N).fill(0);
  let resid = 0;
  for (let s = 1; s <= steps; s++) { const t = s / steps; const pt = p0.map((v, k) => v + t * (p[k] - v)), Lt = L0.map((v, k) => v + t * (L[k] - v));
    const r = newtonAtoms(x, pt, Lt); if (!r) return { cap: NaN, resid: Infinity }; x = r.x; resid = r.resid; }
  const { V } = chartTips(x, p); let lc = 0; for (let k = 0; k < N; k++) lc += L[k] - V[k]; lc /= N;
  let spread = 0; for (let k = 0; k < N; k++) spread = Math.max(spread, Math.abs(L[k] - V[k] - lc));
  return { cap: Math.exp(lc), resid: spread, x, p };
}
function mod(a) { a %= TAU; return a < 0 ? a + TAU : a; }
// Newton: unknowns x_1..x_{N-1} (x_0 = 0); residual r_k = (V_k - V_0) - (L_k - L_0), k = 1..N-1.
// exact Jacobian by the envelope theorem: dV_k/dx_j = -(p_j/2) cot((u_k - x_j)/2).
function newtonAtoms(x0, p, L) { const N = x0.length; let x = x0.slice();
  const res = x => { const { U, V } = chartTips(x, p); return { U, r: V.slice(1).map((v, i) => (v - V[0]) - (L[i + 1] - L[0])) }; };
  const ok = x => { for (let i = 1; i < N; i++) if (!(x[i] > x[i - 1])) return false; return x[N - 1] < TAU; };
  let R = res(x), nr = Math.max(...R.r.map(Math.abs));
  for (let it = 0; it < 80 && nr > 1e-13; it++) {
    const A = []; for (let k = 1; k < N; k++) { const row = []; for (let j = 1; j < N; j++) { const dk = -(p[j] / 2) / Math.tan((R.U[k] - x[j]) / 2), d0 = -(p[j] / 2) / Math.tan((R.U[0] - x[j]) / 2); row.push(dk - d0); } A.push(row); }
    const d = lsolve(A, R.r.map(v => -v)); let lam = 1, moved = false;
    for (; lam > 1e-10; lam /= 2) { const y = x.slice(); for (let j = 1; j < N; j++) y[j] += lam * d[j - 1]; if (!ok(y)) continue; const Ry = res(y), ny = Math.max(...Ry.r.map(Math.abs)); if (ny < nr) { x = y; R = Ry; nr = ny; moved = true; break; } }
    if (!moved) break; }
  return nr < 1e-9 ? { x, resid: nr } : null;
}
function lsolve(A, b) { const n = b.length; A = A.map(r => r.slice()); b = b.slice();
  for (let k = 0; k < n; k++) { let q = k; for (let i = k + 1; i < n; i++) if (Math.abs(A[i][k]) > Math.abs(A[q][k])) q = i; [A[k], A[q]] = [A[q], A[k]]; [b[k], b[q]] = [b[q], b[k]];
    for (let i = k + 1; i < n; i++) { const f = A[i][k] / A[k][k]; for (let j = k; j < n; j++) A[i][j] -= f * A[k][j]; b[i] -= f * b[k]; } }
  const x = Array(n).fill(0); for (let i = n - 1; i >= 0; i--) { let s = b[i]; for (let j = i + 1; j < n; j++) s -= A[i][j] * x[j]; x[i] = s / A[i][i]; } return x; }

// ---------- method B: boundary elements (dimitrov-capacity.js), with refinement for an error estimate
const bemLib = require('./dimitrov-capacity.js');
function capBEM(dirs, lens, M = 60) { return bemLib.hedgehog(dirs.map((d, i) => [lens[i] * Math.cos(d), lens[i] * Math.sin(d)]), M); }

// ---------- the claimed bounds ----------
const E = r => Math.SQRT2 * Math.exp(m(r) / TAU);              // Corollary J2
const J2bound = (a, b, n) => Math.pow(a, n) * (1 - 1 / E(Math.pow(b / a, n))); // bound on d(K)^n
// slack of (J) at level lam for arc maxima h (in the H = |Phi|^n normalisation): LHS - RHS
const Jslack = (h, n, lam) => h.reduce((s, v) => s + m(v / lam), 0) / n - TAU * Math.log(lam / (lam - 1));
function JminSlack(h, n) { // min over lam > max h of the slack, by scanning log(lam/max h) then golden refine
  const M = Math.max(...h); let best = Infinity, bt = 0;
  for (let i = 0; i <= 400; i++) { const t = 1e-12 + Math.pow(i / 400, 2) * 6; const v = Jslack(h, n, M * Math.exp(t)); if (v < best) { best = v; bt = t; } }
  let lo = Math.max(1e-12, bt - 0.05), hi = bt + 0.05; const g = (Math.sqrt(5) - 1) / 2;
  for (let it = 0; it < 80; it++) { const a = hi - g * (hi - lo), b = lo + g * (hi - lo); if (Jslack(h, n, M * Math.exp(a)) < Jslack(h, n, M * Math.exp(b))) hi = b; else lo = a; }
  const v = Jslack(h, n, M * Math.exp((lo + hi) / 2)); if (v < best) { best = v; bt = (lo + hi) / 2; }
  return { slack: best, lamOverMax: Math.exp(bt) };
}
// Scale-free form of (J): with rho_k = (L_k/Lmax)^n and t = lambda/max h > 1, (J) for all lambda is equivalent to
//   cap^n <= Lmax^n * inf_{t>1} t * (1 - exp(-S(t)/2pi)),  S(t) = (1/n) sum_k m(rho_k / t).
// Returns log of that bound on cap^n (lengths L in any scale).
function JcapLogBound(Ls, n) { const M = Math.max(...Ls), rho = Ls.map(l => Math.pow(l / M, n));
  const g = t => { const S = rho.reduce((s, r) => s + m(r / t), 0) / n; return Math.log(t) + Math.log(-Math.expm1(-S / TAU)); };
  let best = Infinity, bs = 0; for (let i = 0; i <= 600; i++) { const s = -30 + i * 0.07; const v = g(1 + Math.exp(s)); if (v < best) { best = v; bs = s; } }
  let lo = bs - 0.07, hi = bs + 0.07; const gr = (Math.sqrt(5) - 1) / 2;
  for (let it = 0; it < 80; it++) { const a = hi - gr * (hi - lo), b = lo + gr * (hi - lo); if (g(1 + Math.exp(a)) < g(1 + Math.exp(b))) hi = b; else lo = a; }
  best = Math.min(best, g(1 + Math.exp((lo + hi) / 2)));
  const tInf = Math.log(rho.reduce((s, r) => s + r, 0) / (n * Math.PI)); // t -> infinity limit (m(r) ~ 2r)
  return Math.min(best, tInf) + n * Math.log(M); }
// Theorem D and R thresholds
function root(f, a, b) { let fa = f(a); for (let i = 0; i < 200; i++) { const c = (a + b) / 2, fc = f(c); if ((fc > 0) === (fa > 0)) { a = c; fa = fc; } else b = c; } return (a + b) / 2; }
const Dfun = x => TAU * Math.log(x / (x - 1)) - Math.PI * Math.LN2 - m(Math.pow(x, -0.5));
const Drfun = x => TAU * Math.log(x / (x - 1)) - 0.5 * (Math.PI * Math.LN2 + m(Math.pow(x, -0.5)));

// ---------- polynomial roots (Aberth–Ehrlich), complex as [re, im]
function roots(c) { // c: coefficients, highest degree first, c[0] != 0
  const n = c.length - 1; const a = c.map(v => v / c[0]);
  let R = 0; for (let i = 1; i <= n; i++) R = Math.max(R, Math.pow(Math.abs(a[i]), 1 / i)); R = 2 * R + 1e-3;
  const z = []; for (let k = 0; k < n; k++) { const t = TAU * k / n + 0.4; z.push([R * 0.5 * Math.cos(t), R * 0.5 * Math.sin(t)]); }
  for (let it = 0; it < 500; it++) { let maxStep = 0;
    for (let k = 0; k < n; k++) { // p and p'
      let pr = 1, pi = 0, dr = 0, di = 0; const [zr, zi] = z[k];
      for (let i = 1; i <= n; i++) { const ndr = dr * zr - di * zi + pr, ndi = dr * zi + di * zr + pi; dr = ndr; di = ndi; const npr = pr * zr - pi * zi + a[i], npi = pr * zi + pi * zr; pr = npr; pi = npi; }
      // ratio N = p/p'
      const dd = dr * dr + di * di; if (dd === 0) continue; const Nr = (pr * dr + pi * di) / dd, Ni = (pi * dr - pr * di) / dd;
      let sr = 0, si = 0; for (let j = 0; j < n; j++) if (j !== k) { const ur = zr - z[j][0], ui = zi - z[j][1], uu = ur * ur + ui * ui; sr += ur / uu; si += -ui / uu; }
      // w = N / (1 - N*S)
      const tr = 1 - (Nr * sr - Ni * si), ti = -(Nr * si + Ni * sr), tt = tr * tr + ti * ti; const wr = (Nr * tr + Ni * ti) / tt, wi = (Ni * tr - Nr * ti) / tt;
      z[k] = [zr - wr, zi - wi]; maxStep = Math.max(maxStep, Math.hypot(wr, wi)); }
    if (maxStep < 1e-15) break; }
  return z;
}
// Newton polish of one root (double)
function polish(c, z0) { let [zr, zi] = z0; for (let it = 0; it < 6; it++) { let pr = c[0], pi = 0, dr = 0, di = 0;
  for (let i = 1; i < c.length; i++) { const ndr = dr * zr - di * zi + pr, ndi = dr * zi + di * zr + pi; dr = ndr; di = ndi; const npr = pr * zr - pi * zi + c[i], npi = pr * zi + pi * zr; pr = npr; pi = npi; }
  const dd = dr * dr + di * di; if (dd === 0) break; zr -= (pr * dr + pi * di) / dd; zi -= (pi * dr - pr * di) / dd; } return [zr, zi]; }

module.exports = { TAU, m, mSeries, logPhi, chartTips, chartDirs, capGeom, capBEM, E, J2bound, Jslack, JminSlack, JcapLogBound, root, Dfun, Drfun, roots, polish, lsolve, mod };

if (require.main === module) {
  console.log('m(1) =', m(1), ' pi log 2 =', Math.PI * Math.LN2, ' diff', (m(1) - Math.PI * Math.LN2).toExponential(2));
  for (const r of [0.1, 0.5, 0.8]) console.log(`m(${r}) GL ${m(r)}  series ${mSeries(r)}  diff ${(m(r) - mSeries(r)).toExponential(2)}`);
  const xs = root(Dfun, 2.0001, 3), xr = root(Drfun, 2.0001, 6);
  console.log('x* =', xs, ' c =', Math.log(xs) / 4, '   x_r* =', xr, ' c_r =', Math.log(xr) / 4, '  log plastic =', Math.log(1.324717957244746));
  // capacity solver self-tests
  console.log('segment [0,1]:', capGeom([0], [1]).cap, '(0.25)');
  for (const N of [2, 3, 5, 9]) { const d = [...Array(N)].map((_, k) => TAU * k / N); console.log(`regular ${N}-star A:`, capGeom(d, Array(N).fill(1)).cap.toFixed(13), ' exact', Math.pow(4, -1 / N).toFixed(13), ' BEM', capBEM(d, Array(N).fill(1)).toFixed(8)); }
  for (const [n, b] of [[2, 0.5], [3, 0.3], [4, 0.9]]) { const d = [], L = []; for (let k = 0; k < n; k++) { d.push(TAU * k / n); L.push(1); d.push(TAU * k / n + Math.PI / n); L.push(b); }
    console.log(`alternating n=${n} b=${b}: A ${capGeom(d, L).cap.toFixed(13)} exact ${Math.pow((1 + b ** n) / 4, 1 / n).toFixed(13)} BEM ${capBEM(d, L).toFixed(8)}`); }
  console.log('antipodal [−0.3,1]: A', capGeom([0, Math.PI], [1, 0.3]).cap.toFixed(13), ' exact', (1.3 / 4).toFixed(13));
  const z = roots([1, 0, -1, -1]); console.log('roots x^3-x-1:', z.map(v => Math.hypot(...v).toFixed(12)).join(' '));
}
