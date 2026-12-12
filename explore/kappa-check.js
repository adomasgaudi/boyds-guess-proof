// kappa-check.js — independent checks and break attempts for explore/KAPPA-BOUND.md.
// Shares NO code with kappa-bound.js except reading its JSON output for comparison.
// Run: node kappa-check.js
'use strict';
const fs = require('fs');
const PI = Math.PI;
const T = JSON.parse(fs.readFileSync(__dirname + '/kappa-bound.json', 'utf8'));
let fails = 0; const ok = (c, msg) => { if (!c) { fails++; console.log('  FAIL: ' + msg); } return c; };

// ---------- 1. m by a different method: m(rho) = 2 * int_0^{asin rho} theta cot theta d theta, 64-pt Gauss-Legendre on 32 panels
const GL = (() => { // nodes/weights for n=20 by Newton on Legendre polynomials
  const n = 20, x = [], w = [];
  for (let i = 1; i <= n; i++) { let z = Math.cos(PI * (i - 0.25) / (n + 0.5)), pp;
    for (let it = 0; it < 100; it++) { let p1 = 1, p2 = 0; for (let j = 1; j <= n; j++) { const p3 = p2; p2 = p1; p1 = ((2 * j - 1) * z * p2 - (j - 1) * p3) / j; }
      pp = n * (z * p1 - p2) / (z * z - 1); const z1 = z; z = z1 - p1 / pp; if (Math.abs(z - z1) < 1e-16) break; }
    x.push(z); w.push(2 / ((1 - z * z) * pp * pp)); }
  return { x, w };
})();
function mQ(rho) { if (rho <= 0) return 0; const A = Math.asin(Math.min(1, rho)), P = 32; let s = 0;
  const f = t => (t < 1e-14 ? 1 : t * Math.cos(t) / Math.sin(t));
  for (let k = 0; k < P; k++) { const a = A * k / P, b = A * (k + 1) / P, h = (b - a) / 2, c = (a + b) / 2;
    for (let i = 0; i < GL.x.length; i++) s += GL.w[i] * h * f(c + h * GL.x[i]); }
  return 2 * s; }
console.log('1. m by quadrature');
ok(Math.abs(mQ(1) - PI * Math.LN2) < 1e-13, 'm(1) != pi log 2'); console.log(`   m(1) = ${mQ(1)}  vs pi log 2 = ${PI * Math.LN2}`);
{ const mUp = require('./kappa-bound.js').mUp; let worst = 0; // compare: mUp must be >= true m, and close
  for (let i = 1; i <= 1000; i++) { const r = i / 1000; const d = mUp(r) - mQ(r); if (d < -1e-13) ok(false, `mUp(${r}) below quadrature by ${d}`); worst = Math.max(worst, Math.abs(d)); }
  console.log(`   max |mUp - mQ| on (0,1]: ${worst.toExponential(2)} (mUp is an upper bound; diff includes the cap at rho>=0.999)`);
  // convexity and the two elementary bounds used in the proofs: 2 rho <= m(rho) <= min(rho*pi log2, 2 asin rho)
  let cv = true, eb = true; for (let i = 1; i < 999; i++) { const r = i / 1000; if (mQ(r - 1e-3) + mQ(r + 1e-3) - 2 * mQ(r) < -1e-14) cv = false;
    const v = mQ(r); if (!(2 * r <= v + 1e-15 && v <= r * PI * Math.LN2 + 1e-15 && v <= 2 * Math.asin(r) + 1e-15)) eb = false; }
  ok(cv, 'm not convex'); ok(eb, 'elementary bounds on m fail'); console.log(`   convex: ${cv};  2rho <= m <= min(rho pi log2, 2 asin rho): ${eb}`); }

// ---------- 2. X(kappa) recomputed in the "for all x < X there is lam > x" form, with quadrature m and a different lam scan
function phi(x, lam, ka, real) { return 2 * PI * Math.log(lam / (lam - 1)) - ka * (mQ(x / lam) + (real ? 0 : mQ(Math.sqrt(x) / lam))) - 2 * (1 - 2 * ka) * mQ(1 / lam); }
function best(x, ka, real) { let b = -Infinity; for (let i = 1; i <= 1500; i++) { const lam = x * (1 + Math.pow(i / 1500, 3) * 2e4); const v = phi(x, lam, ka, real); if (v > b) b = v; } return b; }
function thr(ka, real) { let lo = 1.001, hi = 1.001; while (best(hi, ka, real) > 0) { lo = hi; hi *= 1.5; }
  for (let i = 0; i < 45; i++) { const m = (lo + hi) / 2; if (best(m, ka, real) > 0) lo = m; else hi = m; } return lo; }
console.log('2. X(kappa) recomputed independently (quadrature m, cubic lam grid, no tail bounds)');
for (const row of T.table) { if (row.ka < 1e-3) continue;
  const X = thr(row.ka, false), rel = (X - row.X) / row.X; ok(rel > -1e-5 && rel < 1e-3, `kappa=${row.ka}: ${X} vs ${row.X}`);
  console.log(`   kappa=${row.ka.toFixed(4)}  X_indep=${X.toPrecision(9)}  X_cert=${row.X.toPrecision(9)}  rel diff=${rel.toExponential(1)}  c=${(Math.log(X) / 4).toFixed(4)}`); }
// SN-ATTEMPT §3.5 table values
const sn = { 0.5: 0.3794, 0.45: 0.3914, 0.4: 0.4056, 0.25: 0.4696, 0.2: 0.5043, 0.125: 0.5865, 0.1: 0.6296, 0.05: 0.7780, 0.02: 0.9968 };
for (const row of T.table) if (sn[row.ka] !== undefined) ok(Math.abs(row.c - sn[row.ka]) < 6e-5, `table mismatch at ${row.ka}`);
console.log('   SN-ATTEMPT §3.5 values reproduced to 4 decimals: ' + (fails === 0));

// ---------- 3. Closed form c(kappa) >= (1/4) log(1/kappa) on (0, 1/2]
console.log('3. Corollary: X(kappa) >= 1/kappa');
// (a) hand proof for kappa <= 0.01 uses X = 1/kappa, lam = 10X; check slack numerically at many kappa
{ let minS = Infinity; for (let e = 2; e <= 12; e += 0.25) { const ka = Math.pow(10, -e), X = 1 / ka, lam = 10 * X;
    const s = phi(X, lam, ka, false) * X; minS = Math.min(minS, s); ok(s > 0, `hand certificate fails at kappa=${ka}`); }
  console.log(`   hand certificate (X=1/kappa, lam=10X), kappa in [1e-12, 1e-2]: min of X*Phi = ${minS.toFixed(5)} (hand bound: >= 0.628318-0.620336 = 0.00798)`); }
// (b) cell check on [0.0099, 0.5]: for kappa_i < kappa_{i+1} (ratio 1.005), Phi(1/kappa_i, lam, kappa_{i+1}) > 0 for some lam >= 1/kappa_i.
// Valid on the cell because Phi decreases in kappa when X >= 2.5616 (checked) and the certificate at the right end covers the cell.
{ let k = 0.0099, cells = 0, minSl = Infinity; while (k < 0.5) { const k2 = Math.min(0.5, k * 1.005); const X = Math.max(1 / k, 2.6); // X(kappa)>=4.56 everywhere, so using max(1/kappa,2.6) loses nothing
    const b = best(X, k2, false); ok(b > 0, `cell [${k},${k2}] fails`); ok(X >= 2.5616, 'X small'); minSl = Math.min(minSl, b); cells++; k = k2; }
  console.log(`   ${cells} cells on [0.0099, 0.5]: all certified, min slack ${minSl.toExponential(2)}`); }
// (c) the kappa-coefficient sign (monotonicity) directly: d/dkappa of LHS at many (X, lam) with X>=2.57
{ let bad = 0; for (let i = 0; i < 20000; i++) { const X = 2.57 + Math.random() * 1e4, lam = X * (1 + Math.random() * 100);
    const c = mQ(X / lam) + mQ(Math.sqrt(X) / lam) - 4 * mQ(1 / lam); if (c < -1e-15) bad++; }
  ok(bad === 0, 'kappa-coefficient negative'); console.log(`   kappa-coefficient m(X/lam)+m(sqrtX/lam)-4m(1/lam) >= 0 on 20000 random (X>=2.57, lam>=X): ${bad === 0}`); }
// (d) the method's ceiling: kappa X <= pi - 2 + 4 kappa + pi/(X-1)
{ let okc = true; for (const r of T.table) { const lim = PI - 2 + 4 * r.ka + PI / (r.X - 1); if (r.ka * r.X > lim) okc = false;
    console.log(`   kappa=${r.ka}: kappa*X=${(r.ka * r.X).toFixed(5)}  ceiling=${lim.toFixed(5)}`); } ok(okc, 'ceiling violated'); }

// ---------- 4. Direct attack on the hedgehog inequality (no Lemma L): capacity-1 charts with the reciprocal spike pattern
// Atoms x_j on the circle, weights q_j>0 with sum 2n, H(u)=prod |2 sin((u-x_j)/2)|^{q_j}; arc maxima h. Pattern (n,k):
// general: N=2n-2k arcs; need h_(2k+1) <= 1 and x = max(h_(1), h_(k+1)^2).  real: N=2n-3k arcs; need h_(k+1)<=1, x = h_(1).
// Theorem K says x >= X(k/n) (general) / X_real(k/n). Minimise x by Nelder-Mead with a penalty, many restarts.
function arcMax(xs, qs, a, b) { // log H concave on (a,b): ternary search
  const lh = u => { let s = 0; for (let j = 0; j < xs.length; j++) s += qs[j] * Math.log(Math.abs(2 * Math.sin((u - xs[j]) / 2)) + 1e-300); return s; };
  let lo = a, hi = b; for (let i = 0; i < 60; i++) { const m1 = lo + (hi - lo) / 3, m2 = hi - (hi - lo) / 3; if (lh(m1) < lh(m2)) lo = m1; else hi = m2; }
  return Math.exp(lh((lo + hi) / 2)); }
function objective(p, n, k, real) { const N = p.length / 2; const raw = p.slice(0, N).map(v => v);
  const order = raw.map((v, i) => i).sort((i, j) => (((raw[i] % (2 * PI)) + 2 * PI) % (2 * PI)) - (((raw[j] % (2 * PI)) + 2 * PI) % (2 * PI)));
  const xs = order.map(i => ((raw[i] % (2 * PI)) + 2 * PI) % (2 * PI)); let qs = order.map(i => Math.exp(p[N + i])); const sq = qs.reduce((a, b) => a + b, 0); qs = qs.map(q => q * 2 * n / sq);
  const h = []; for (let j = 0; j < N; j++) { const a = xs[j], b = j + 1 < N ? xs[j + 1] : xs[0] + 2 * PI; if (b - a < 1e-9) { h.push(0); continue; } h.push(arcMax(xs, qs, a + 1e-12, b - 1e-12)); }
  h.sort((a, b) => b - a);
  if (real) { const pen = h.length > k ? Math.max(0, h[k] - 1) : 0; return h[0] + 1e3 * pen; }
  const pen = h.length > 2 * k ? Math.max(0, h[2 * k] - 1) : 0; return Math.max(h[0], h.length > k ? h[k] * h[k] : 0) + 1e3 * pen; }
function nelder(f, x0, it) { const d = x0.length; let P = [x0]; for (let i = 0; i < d; i++) { const y = x0.slice(); y[i] += 0.3; P.push(y); } let F = P.map(f);
  for (let t = 0; t < it; t++) { const idx = F.map((v, i) => i).sort((a, b) => F[a] - F[b]); P = idx.map(i => P[i]); F = idx.map(i => F[i]);
    const c = new Array(d).fill(0); for (let i = 0; i < d; i++) for (let j = 0; j < d; j++) c[j] += P[i][j] / d;
    const xr = c.map((v, j) => v + (v - P[d][j])), fr = f(xr);
    if (fr < F[0]) { const xe = c.map((v, j) => v + 2 * (v - P[d][j])), fe = f(xe); if (fe < fr) { P[d] = xe; F[d] = fe; } else { P[d] = xr; F[d] = fr; } }
    else if (fr < F[d - 1]) { P[d] = xr; F[d] = fr; }
    else { const xc = c.map((v, j) => v + 0.5 * (P[d][j] - v)), fc = f(xc); if (fc < F[d]) { P[d] = xc; F[d] = fc; } else { for (let i = 1; i <= d; i++) { P[i] = P[i].map((v, j) => P[0][j] + 0.5 * (v - P[0][j])); F[i] = f(P[i]); } } } }
  let b = 0; for (let i = 1; i <= d; i++) if (F[i] < F[b]) b = i; return { x: P[b], f: F[b] }; }
console.log('4. Direct attack on charts (no Lemma L): min x found vs certified X(k/n)');
const { Xstar } = require('./kappa-bound.js');
for (const [n, k] of [[2, 1], [3, 1], [4, 1], [5, 1], [5, 2], [6, 1], [6, 2], [8, 1], [8, 3], [10, 1]]) for (const real of [false, true]) {
  const N = real ? 2 * n - 3 * k : 2 * n - 2 * k; if (N < 1) continue;
  let bestF = Infinity; for (let r = 0; r < 25; r++) { const x0 = []; for (let i = 0; i < N; i++) x0.push(Math.random() * 2 * PI); for (let i = 0; i < N; i++) x0.push(Math.random() - 0.5);
    let res = nelder(p => objective(p, n, k, real), x0, 1500); res = nelder(p => objective(p, n, k, real), res.x, 1500); if (res.f < bestF) bestF = res.f; }
  const X = Xstar(k / n, real).X; ok(bestF >= X * (1 - 1e-9), `direct attack beats theorem at n=${n},k=${k},real=${real}`);
  console.log(`   n=${n} k=${k} ${real ? 'real   ' : 'general'} arcs=${N}: min x found ${bestF.toFixed(4)}  >=  X=${X.toFixed(4)}   (ratio ${(bestF / X).toFixed(3)})`); }

// ---------- 5. Real algebraic integers: random reciprocal polynomials, irreducible mod some prime, not cyclotomic
function polyMulMod(a, b, f, p) { const r = new Array(a.length + b.length - 1).fill(0); for (let i = 0; i < a.length; i++) if (a[i]) for (let j = 0; j < b.length; j++) r[i + j] = (r[i + j] + a[i] * b[j]) % p; return polyMod(r, f, p); }
function polyMod(r, f, p) { r = r.slice(); const n = f.length - 1; for (let i = r.length - 1; i >= n; i--) { const c = r[i] % p; if (c) for (let j = 0; j <= n; j++) r[i - n + j] = ((r[i - n + j] - c * f[j]) % p + p) % p; } r.length = Math.min(r.length, n); while (r.length < n) r.push(0); return r; }
function polyPowMod(base, e, f, p) { let res = [1]; let b = base; while (e > 0) { if (e & 1) res = polyMulMod(res, b, f, p); b = polyMulMod(b, b, f, p); e = Math.floor(e / 2); } return polyMod(res, f, p); }
function trim(a) { a = a.slice(); while (a.length && a[a.length - 1] === 0) a.pop(); return a; }
function inv(a, p) { let r = 1, b = a % p, e = p - 2; while (e) { if (e & 1) r = r * b % p; b = b * b % p; e >>= 1; } return r; }
function gcdMod(a, b, p) { a = trim(a); b = trim(b); while (b.length) { const r = a.slice(); const ib = inv(b[b.length - 1], p);
    for (let i = r.length - b.length; i >= 0; i--) { const c = r[i + b.length - 1] * ib % p; if (c) for (let j = 0; j < b.length; j++) r[i + j] = ((r[i + j] - c * b[j]) % p + p) % p; }
    a = b; b = trim(r.slice(0, b.length - 1)); } return a; }
function irredModP(cf, p) { // cf: monic coefficients low->high, Rabin test
  const n = cf.length - 1, f = cf.map(c => ((c % p) + p) % p); const x = [0, 1];
  const xpk = j => { let t = x; for (let i = 0; i < j; i++) t = polyPowMod(t, p, f, p); return t; };
  const sub = (a) => { const r = a.slice(); while (r.length < 2) r.push(0); r[1] = (r[1] - 1 + p) % p; return r; };
  if (trim(sub(xpk(n))).length) return false;
  for (let q = 2; q <= n; q++) { if (n % q) continue; let pr = true; for (let d = 2; d * d <= q; d++) if (q % d === 0) pr = false; if (!pr) continue;
    const g = gcdMod(sub(xpk(n / q)), f, p); if (g.length > 1) return false; }
  return true; }
function roots(cf) { // Aberth, cf low->high monic
  const n = cf.length - 1; let z = []; for (let i = 0; i < n; i++) { const a = 2 * PI * i / n + 0.4; z.push([1.3 * Math.cos(a), 1.3 * Math.sin(a)]); }
  const ev = (w) => { let pr = 1, pi = 0, dr = 0, di = 0; for (let i = n; i >= 0; i--) { const nr = dr * w[0] - di * w[1] + pr, ni = dr * w[1] + di * w[0] + pi; dr = nr; di = ni; if (i === n) { pr = cf[n]; pi = 0; dr = 0; di = 0; continue; } const r2 = pr * w[0] - pi * w[1] + cf[i], i2 = pr * w[1] + pi * w[0]; pr = r2; pi = i2; } return [pr, pi, dr, di]; };
  for (let it = 0; it < 500; it++) { let mv = 0; for (let k = 0; k < n; k++) { const [pr, pi, dr, di] = ev(z[k]); const den = dr * dr + di * di; if (den === 0) continue;
      const qr = (pr * dr + pi * di) / den, qi = (pi * dr - pr * di) / den; let sr = 0, si = 0;
      for (let j = 0; j < n; j++) if (j !== k) { const ar = z[k][0] - z[j][0], ai = z[k][1] - z[j][1], d2 = ar * ar + ai * ai; sr += ar / d2; si += -ai / d2; }
      const tr = 1 - (qr * sr - qi * si), ti = -(qr * si + qi * sr), t2 = tr * tr + ti * ti; const wr = (qr * tr + qi * ti) / t2, wi = (qi * tr - qr * ti) / t2;
      z[k] = [z[k][0] - wr, z[k][1] - wi]; mv = Math.max(mv, Math.hypot(wr, wi)); } if (mv < 1e-15) break; }
  return z; }
// conservative c(kappa): certified c at the smallest table kappa >= actual kappa (c is decreasing), plus the closed form
const tab = T.table.slice().sort((a, b) => a.ka - b.ka);
const cCons = ka => { for (const r of tab) if (r.ka >= ka - 1e-15) return r.c; return 0; };
console.log('5. Actual reciprocal algebraic integers (random palindromic, irreducible mod a prime <= 97, non-cyclotomic)');
const primes = [3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97];
const cases = [[1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1], [1, -1, -1, -1, 1]]; // Lehmer's polynomial, smallest degree-4 Salem
let tested = 0, minRatio = Infinity, minInfo = '', minRatioCF = Infinity;
const t0 = Date.now(); let seed = 12345; const rnd = () => (seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648;
while (Date.now() - t0 < 120000) { const d = 2 * (2 + Math.floor(rnd() * 9)); const h = d / 2; const cf = new Array(d + 1).fill(0); cf[0] = cf[d] = 1;
  for (let i = 1; i <= h; i++) { const v = Math.floor(rnd() * 5) - 2; cf[i] = cf[d - i] = rnd() < 0.5 ? 0 : v; } cases.push(cf); if (cases.length > 4000) break; }
for (const cf of cases) { const d = cf.length - 1; let irr = false; for (const p of primes) if (irredModP(cf, p)) { irr = true; break; } if (!irr) continue;
  const z = roots(cf); const mods = z.map(w => Math.hypot(w[0], w[1])); const house = Math.max(...mods); if (house < 1 + 1e-6) continue; // cyclotomic
  const off = mods.filter(r => Math.abs(r - 1) > 1e-7).length; if (off % 2) { ok(false, 'odd off-circle count ' + cf); continue; }
  const k = off / 2, ka = k / d, val = d * Math.log(house), c = cCons(ka);
  const realOff = z.every((w, i) => Math.abs(mods[i] - 1) <= 1e-7 || Math.abs(w[1]) < 1e-7);
  ok(val >= c, `VIOLATION ${cf} kappa=${ka} val=${val} c=${c}`); ok(val >= 0.25 * Math.log(d / k), `closed form violated ${cf}`);
  tested++; if (val / c < minRatio) { minRatio = val / c; minInfo = `deg ${d}, k=${k}, real=${realOff}, n log house=${val.toFixed(4)}, c=${c.toFixed(4)}, coeffs=[${cf.join(',')}]`; }
  minRatioCF = Math.min(minRatioCF, val / (0.25 * Math.log(d / k))); }
console.log(`   ${tested} irreducible non-cyclotomic reciprocal polynomials (degree 4..20, coefficients in [-2,2]) tested`);
console.log(`   min (n log house)/c(kappa) = ${minRatio.toFixed(3)} at ${minInfo}`);
console.log(`   min (n log house)/((1/4)log(n/k)) = ${minRatioCF.toFixed(3)}`);

// ---------- 6. Regions where the bound beats the explicit known ones (Voutier 1996: log M > (1/4)(llog n/log n)^3, n>=2; > 2/(log 3n)^3;
// 0.56 in place of 1/4 for 22<=n<=190). For reciprocal alpha with k outer conjugates: n log house >= log M / kappa.
console.log('6. Where Theorem K beats Voutier-based n log house >= log M / kappa (and the uniform 0.372, 0.378)');
const vout = n => Math.max(0.25 * Math.pow(Math.log(Math.log(n)) / Math.log(n), 3), 2 / Math.pow(Math.log(3 * n), 3), (n >= 22 && n <= 190) ? 0.56 * Math.pow(Math.log(Math.log(n)) / Math.log(n), 3) : 0);
for (const n of [22, 50, 100, 190, 1000, 1e4, 1e6, 1e9]) { // smallest kappa at which c(kappa) >= vout(n)/kappa, scanning kappa = k/n downward
  let kmin = null; for (let ka = 0.5; ka > 1e-9; ka /= 1.02) { const c = Math.log(Xlow(ka)) / 4; if (c < vout(n) / ka) break; kmin = ka; }
  console.log(`   n=${n}: Voutier log M >= ${vout(n).toExponential(3)}; Theorem K is larger for kappa >= ${kmin === null ? 'none' : kmin.toExponential(2)} (k >= ${kmin === null ? '-' : Math.ceil(kmin * n)})`); }
function Xlow(ka) { return ka <= 0.01 ? 1 / ka : Math.max(1 / ka, 4.5); } // proved lower bound (Corollary), conservative
// Salem: crossover with Voutier (real variant, kappa = 1/n)
{ let last = null; for (let n = 22; n <= 400; n += 2) { const c = Math.log(Xstar(1 / n, true).X) / 4, v = n * vout(n); if (c > v) last = n; }
  console.log(`   Salem numbers: Theorem K (real variant) beats Voutier's explicit bounds for even 22 <= n <= ${last} (and is beaten above)`); }

console.log(fails === 0 ? '\nALL CHECKS PASSED' : `\n${fails} FAILURES`);
