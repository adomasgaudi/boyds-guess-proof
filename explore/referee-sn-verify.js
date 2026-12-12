// referee-sn-verify.js — independent numerics for explore/REFEREE-SN.md
// Written from scratch (does not import sn-core.js). Run: node referee-sn-verify.js
'use strict';
const PI = Math.PI, LOG2 = Math.log(2);

// m(rho) = 2 * int_0^rho asin(s)/s ds. Substitute s = sin(th): = 2 * int_0^{asin rho} th*cot(th) dth (smooth).
function gl(f, a, b, N = 400) { // composite Simpson
  if (b <= a) return 0; const h = (b - a) / N; let s = f(a) + f(b);
  for (let i = 1; i < N; i++) s += (i % 2 ? 4 : 2) * f(a + i * h); return s * h / 3;
}
const thcot = t => (t < 1e-8 ? 1 : t * Math.cos(t) / Math.sin(t));
function mExact(rho) { if (rho <= 0) return 0; if (rho >= 1) rho = 1; return 2 * gl(thcot, 0, Math.asin(rho), 2000); }
// tabulated m (cubic-accurate enough: grid 1e-5, linear interp error < 1e-9 except near rho=1 where m' ~ log blowup is mild)
const MT = 100000, MTAB = Float64Array.from({ length: MT + 1 }, (_, i) => mExact(i / MT));
function m(rho) { if (rho <= 0) return 0; if (rho >= 1) return MTAB[MT]; const y = rho * MT, i = Math.floor(y), f = y - i; return MTAB[i] * (1 - f) + MTAB[i + 1] * f; }
const RHS = l => 2 * PI * Math.log(l / (l - 1));
function bisect(f, a, b) { let fa = f(a); for (let i = 0; i < 200; i++) { const c = (a + b) / 2, fc = f(c); if ((fc > 0) === (fa > 0)) { a = c; fa = fc; } else b = c; } return (a + b) / 2; }

console.log('== constants ==');
console.log('table check |m-mExact| at 0.7071,0.999:', Math.abs(m(0.7071)-mExact(0.7071)), Math.abs(m(0.999)-mExact(0.999)));
console.log('m(1) =', mExact(1), ' pi*log2 =', PI * LOG2);
const D = x => RHS(x) - PI * LOG2 - mExact(Math.pow(x, -0.5));
const xs = bisect(D, 2, 3);
console.log('x* =', xs, ' c = log(x*)/4 =', Math.log(xs) / 4, ' D(2)=', D(2));
const Dr = x => RHS(x) - 0.5 * (PI * LOG2 + mExact(Math.pow(x, -0.5)));
const xr = bisect(Dr, 3, 6);
console.log('x_r* =', xr, ' c_r =', Math.log(xr) / 4);
console.log('log theta0 =', Math.log(bisect(t => t ** 3 - t - 1, 1, 2)), ' (log2)/4 =', LOG2 / 4);
// Conjecture A ceiling
console.log('ConjA c =', 0.5 * Math.log((Math.sqrt(17) - 1) / 2));
// monotonicity checks of D, Dr on fine grids
let okD = true, okDr = true;
for (let x = 1.0005; x < xs; x += 0.0005) if (D(x) <= 0) okD = false;
for (let x = 1.0005; x < xr; x += 0.0005) if (Dr(x) <= 0) okDr = false;
console.log('D>0 on (1,x*):', okD, ' Dr>0 on (1,x_r*):', okDr);

// gamma variant: (1/g)[pi log2 + m(x^{-g/2})] < 2pi log(x^g/(x^g-1))
let best = null;
for (let g = 0.9; g <= 1.2; g += 0.002) {
  const f = x => RHS(Math.pow(x, g)) - (PI * LOG2 + m(Math.pow(x, -g / 2))) / g;
  const r = bisect(f, 1.5, 3.5); if (!best || r > best[1]) best = [g, r];
}
console.log('gamma variant best g=', best[0].toFixed(3), ' x=', best[1], ' c=', Math.log(best[1]) / 4);

// J2 table §4: smallest alpha allowed by J with beta = r*alpha, lambda scanned
console.log('== §4 table (J: min alpha at ratio r, lambda scanned) ==');
for (const r of [1, 0.9, 0.707, 0.64, 0.5, 0.25, 0]) {
  // alpha feasible iff for all lambda>alpha: m(a/l)+m(r a/l) >= RHS(l). find min alpha
  const viol = a => { let worst = Infinity; for (let t = 1.0000001; t < 6; t *= 1.002) { const l = a * t; worst = Math.min(worst, m(a / l) + m(r * a / l) - RHS(l)); } return worst; };
  const a = bisect(a => viol(a), 1.5, 5); // viol<0 below threshold
  console.log(`r=${r}: alpha>=${a.toFixed(4)}  alpha+beta>=${(a * (1 + r)).toFixed(4)}  (S_n) wants alpha>=${(4 / (1 + r)).toFixed(4)}`);
}
// §3.5 table: kappa thresholds with lambda scanned
console.log('== §3.5 kappa table ==');
for (const k of [0.5, 0.45, 0.4, 1 / 3, 0.25, 0.2, 1 / 6, 0.125, 0.1, 0.05, 0.02]) {
  const good = x => { for (let t = 1.000001; t < 50; t *= 1.003) { const l = x * t; if (k * (m(x / l) + m(Math.sqrt(x) / l)) + 2 * (1 - 2 * k) * m(1 / l) < RHS(l)) return 1; } return -1; };
  const x = bisect(good, 1.0001, 60);
  console.log(`kappa=${k.toFixed(3)} c=${(Math.log(x) / 4).toFixed(4)}  Dubinin ${(LOG2 / 4 / (1 - k)).toFixed(4)}`);
}

// ===== Lemma L: random unimodal v on long intervals =====
console.log('== Lemma L stress ==');
let worstL = Infinity;
for (let trial = 0; trial < 3000; trial++) {
  const rho = Math.random() < 0.3 ? 0.999 : Math.random();
  const len = 0.2 + Math.random() * 40, a0 = (Math.random() - 0.5) * 20, peak = a0 + Math.random() * len;
  const p1 = 0.2 + 5 * Math.random(), p2 = 0.2 + 5 * Math.random(), w1 = 0.05 + 3 * Math.random(), w2 = 0.05 + 3 * Math.random();
  const v = t => rho * (t < peak ? Math.exp(-Math.pow((peak - t) / w1, p1)) : Math.exp(-Math.pow((t - peak) / w2, p2)));
  const N = 20000, h = len / N; let s = 0;
  for (let i = 0; i < N; i++) { const t = a0 + (i + 0.5) * h, vv = v(t); s += 0.5 * Math.log(1 - 2 * vv * Math.cos(t) + vv * vv) * h; }
  worstL = Math.min(worstL, s + m(rho));
}
console.log('min over trials of [int log|1-v e^it| + m(rho)] =', worstL, '(must be >= ~0)');
// extremal case
{ const rho = 0.8, N = 200000, a = -PI / 2, b = PI / 2, h = (b - a) / N; let s = 0;
  for (let i = 0; i < N; i++) { const t = a + (i + .5) * h, vv = Math.min(rho, Math.cos(t)); s += 0.5 * Math.log(1 - 2 * vv * Math.cos(t) + vv * vv) * h; }
  console.log('extremal v=min(rho,cos): integral =', s, ' -m(rho)=', -m(rho)); }

// ===== chart: H(u) = prod |e^{iu} - e^{i x_j}|^{q_j}, sum q = 2n =====
function arcMaxima(xj, qj) { // xj sorted in [0,2pi)
  const N = xj.length, out = [];
  const logH = u => { let s = 0; for (let j = 0; j < N; j++) s += qj[j] * Math.log(Math.abs(2 * Math.sin((u - xj[j]) / 2)) + 1e-300); return s; };
  for (let k = 0; k < N; k++) {
    let a = xj[k], b = k + 1 < N ? xj[k + 1] : xj[0] + 2 * PI;
    let lo = a, hi = b; // ternary search on concave logH
    for (let it = 0; it < 200; it++) { const c1 = lo + (hi - lo) / 3, c2 = hi - (hi - lo) / 3; if (logH(c1) < logH(c2)) lo = c1; else hi = c2; }
    out.push(Math.exp(logH((lo + hi) / 2)));
  }
  return { h: out, logH };
}
function randConfig(N, n) {
  const xj = Array.from({ length: N }, () => 2 * PI * Math.random()).sort((a, b) => a - b);
  let w = Array.from({ length: N }, () => Math.pow(Math.random(), 3) + 1e-3); const S = w.reduce((a, b) => a + b);
  return { xj, qj: w.map(v => 2 * n * v / S) };
}
console.log('== Theorem J stress (random charts, lambda just above max h and scanned) ==');
let worstJ = Infinity, worstJ0 = 0, cnt = 0;
for (let trial = 0; trial < 4000; trial++) {
  const n = [0.5, 1, 1.7, 2, 3, 4, 6, 10][trial % 8], N = 1 + Math.floor(Math.random() * 14);
  const { xj, qj } = randConfig(N, n); const { h, logH } = arcMaxima(xj, qj); const M = Math.max(...h);
  for (const t of [1 + 1e-9, 1.01, 1.1, 1.5, 3]) {
    const l = M * t; const lhs = h.reduce((s, hk) => s + m(hk / l), 0) / n; const sl = lhs - RHS(l);
    if (sl < worstJ) worstJ = sl; cnt++;
  }
  if (trial % 200 === 0) { // check (J0) by quadrature for the principal-branch F (= mean of log|lambda - F|)
    const l = M * 1.2, K = 20000; let s = 0;
    for (let i = 0; i < K; i++) { const u = 2 * PI * (i + .5) / K; let re = 0, im = 0, lg = 0, ar = 0;
      for (let j = 0; j < N; j++) { const th = ((u - xj[j]) % (2 * PI) + 2 * PI) % (2 * PI); lg += qj[j] * Math.log(Math.abs(2 * Math.sin(th / 2)) + 1e-300); ar += qj[j] * (th / 2 - PI / 2); }
      const Fm = Math.exp(lg); re = l - Fm * Math.cos(ar); im = -Fm * Math.sin(ar); s += 0.5 * Math.log(re * re + im * im) / K; }
    worstJ0 = Math.max(worstJ0, Math.abs(s - Math.log(l - 1)));
  }
}
console.log(`J slack min over ${cnt} (config,lambda) pairs =`, worstJ, ' ; max |J0 error| =', worstJ0);

// ===== direct test of Theorem R / D chain: minimise x over capacity-1 charts =====
// Theorem R case: N = 2n-2k arcs; top k arcs <= x, next k <= sqrt(x), remaining 2(n-2k) <= 1.
// objective: x = max(h(1), h(k+1)^2) with penalty on h(2k+1) > 1. J predicts min x >= threshold_J(kappa).
function nelder(f, x0, iters = 3000, step = 0.3) {
  const d = x0.length; let P = [x0.slice()]; for (let i = 0; i < d; i++) { const y = x0.slice(); y[i] += step; P.push(y); }
  let F = P.map(f);
  for (let it = 0; it < iters; it++) {
    const idx = F.map((v, i) => i).sort((a, b) => F[a] - F[b]); P = idx.map(i => P[i]); F = idx.map(i => F[i]);
    const c = Array(d).fill(0); for (let i = 0; i < d; i++) for (let j = 0; j < d; j++) c[j] += P[i][j] / d;
    const xr = c.map((v, j) => v + (v - P[d][j])), fr = f(xr);
    if (fr < F[0]) { const xe = c.map((v, j) => v + 2 * (v - P[d][j])), fe = f(xe); if (fe < fr) { P[d] = xe; F[d] = fe; } else { P[d] = xr; F[d] = fr; } }
    else if (fr < F[d - 1]) { P[d] = xr; F[d] = fr; }
    else { const xc = c.map((v, j) => v + 0.5 * (P[d][j] - v)), fc = f(xc);
      if (fc < F[d]) { P[d] = xc; F[d] = fc; } else { for (let i = 1; i <= d; i++) { P[i] = P[i].map((v, j) => P[0][j] + 0.5 * (v - P[0][j])); F[i] = f(P[i]); } } }
  }
  return [P[0], F[0]];
}
function decode(p, N, n) { // p: N angles (cumulative via exp) and N weights
  const gaps = p.slice(0, N).map(Math.exp), G = gaps.reduce((a, b) => a + b); let acc = 0; const xj = gaps.map(g => (acc += 2 * PI * g / G));
  const w = p.slice(N).map(Math.exp), S = w.reduce((a, b) => a + b); return { xj: xj.map(v => v - xj[0]), qj: w.map(v => 2 * n * v / S) };
}
function xthreshJ(kappa) { const good = x => { for (let t = 1.000001; t < 50; t *= 1.003) { const l = x * t; if (kappa * (m(x / l) + m(Math.sqrt(x) / l)) + 2 * (1 - 2 * kappa) * m(1 / l) < RHS(l)) return 1; } return -1; }; return bisect(good, 1.0001, 60); }
console.log('== direct minimisation of x over capacity-1 charts (reciprocal shape) ==');
for (const [n, k] of [[2, 1], [3, 1], [4, 1], [4, 2], [5, 1], [6, 1], [6, 2], [6, 3]]) {
  const N = 2 * n - 2 * k; let bestx = Infinity;
  const obj = p => { const { xj, qj } = decode(p, N, n); const h = arcMaxima(xj, qj).h.sort((a, b) => b - a);
    const x = Math.max(h[0], h[k] * h[k]); const pen = N > 2 * k ? Math.max(0, h[2 * k] - 1) : 0; return x + 50 * pen; };
  for (let rs = 0; rs < 12; rs++) { const p0 = Array.from({ length: 2 * N }, () => Math.random() - 0.5); const [p, f] = nelder(obj, p0, 2500); if (f < bestx) bestx = f; }
  const thr = xthreshJ(k / n);
  console.log(`n=${n} k=${k}: min x found=${bestx.toFixed(5)}  J threshold=${thr.toFixed(5)}  ok=${bestx >= thr - 1e-6}`);
}
// Theorem D shape: n long, n short (N = 2n), x = max(h(1), h(n+1)^2)
for (const n of [1, 2, 3]) {
  const N = 2 * n; let bestx = Infinity;
  const obj = p => { const { xj, qj } = decode(p, N, n); const h = arcMaxima(xj, qj).h.sort((a, b) => b - a); return Math.max(h[0], h[n] * h[n]); };
  for (let rs = 0; rs < 12; rs++) { const p0 = Array.from({ length: 2 * N }, () => Math.random() - 0.5); const [, f] = nelder(obj, p0, 2500); if (f < bestx) bestx = f; }
  console.log(`D-shape n=${n}: min x found=${bestx.toFixed(5)}  x*=${xs.toFixed(5)}  ConjA ${(((Math.sqrt(17) - 1) / 2) ** 2).toFixed(5)}`);
}
