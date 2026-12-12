// sn-jensen.js — the refined Jensen / layer-cake bound of SN-ATTEMPT.md §3 and the constant it gives.
//   m(rho) = 2 * int_0^rho arcsin(s)/s ds      (m(1) = pi log 2)
//   Theorem J: for any (S_n) configuration (capacity-1 hedgehog, 2n arcs, arc maxima h_k of H = |Phi|^n),
//              (1/n) sum_k m(h_k / lam) >= 2 pi log(lam / (lam - 1))   for every lam > max_k h_k.
// Usage: node sn-jensen.js
'use strict';
const { tips, logH, nm, TAU } = require('./sn-core.js');

// m(rho) by Gauss–Legendre on [0, rho] (integrand smooth, = 1 at s = 0); 1-point endpoint singularity of
// arcsin'(s) at s = 1 handled by substitution s = sin(theta): int arcsin(s)/s ds = int theta cot(theta) dtheta.
function m(rho) { if (rho <= 0) return 0; const T = Math.asin(Math.min(rho, 1)); // int_0^T theta cot theta dtheta
  const K = 400; let s = 0; for (let i = 0; i < K; i++) { const a = T * i / K, b = T * (i + 1) / K; // Simpson
    const f = t => (t < 1e-12 ? 1 : t * Math.cos(t) / Math.sin(t)); s += (b - a) / 6 * (f(a) + 4 * f((a + b) / 2) + f(b)); }
  return 2 * s; }

// 1. checks of m and of the per-arc lemma's ingredients
console.log(`m(1) = ${m(1).toFixed(12)}  vs  pi log 2 = ${(Math.PI * Math.log(2)).toFixed(12)}`);
{ // F(t) = arg(1 - s e^{it}) / s is an antiderivative of (s - cos t)/(1 - 2 s cos t + s^2); range 2 arcsin(s)/s
  let err = 0; for (const s of [0.1, 0.5, 0.9]) for (const t of [0.3, 1.7, 4]) { const h = 1e-6, Fa = x => Math.atan2(-s * Math.sin(x), 1 - s * Math.cos(x)) / s;
    err = Math.max(err, Math.abs((Fa(t + h) - Fa(t - h)) / (2 * h) - (s - Math.cos(t)) / (1 - 2 * s * Math.cos(t) + s * s))); }
  console.log(`antiderivative check: max error ${err.toExponential(1)}`); }
{ // per-arc lemma, sharp case: u(t) = min(rho, cos t) on [-pi/2, pi/2] gives exactly -m(rho)
  for (const rho of [0.3, 0.8, 1]) { const K = 200000; let s = 0; for (let i = 0; i < K; i++) { const t = -Math.PI / 2 + Math.PI * (i + 0.5) / K, u = Math.min(rho, Math.cos(t));
    s += Math.log(Math.hypot(1 - u * Math.cos(t), u * Math.sin(t))) * Math.PI / K; }
    console.log(`lemma sharpness rho=${rho}: integral ${s.toFixed(6)}  vs  -m(rho) = ${(-m(rho)).toFixed(6)}`); } }

// 2. Jensen identity and Theorem J on random configurations
function randConf(n) { const N = 2 * n; let x = Array.from({ length: N }, () => Math.random() * TAU).sort((a, b) => a - b);
  let q = Array.from({ length: N }, () => 0.2 + Math.random()); const S = q.reduce((a, b) => a + b); q = q.map(v => v * N / S); return { x, q }; }
function meanLogLamMinusF(x, q, lam) { // (1/2pi) int log|lam - F(e^{iu})| du, F = prod (1 - e^{i(u - x_j)})^{q_j} (principal branches)
  const K = 400000; let s = 0; for (let i = 0; i < K; i++) { const u = TAU * (i + 0.5) / K; let lr = 0, ar = 0;
    for (let j = 0; j < x.length; j++) { const re = 1 - Math.cos(u - x[j]), im = -Math.sin(u - x[j]); lr += q[j] * 0.5 * Math.log(re * re + im * im); ar += q[j] * Math.atan2(im, re); }
    const Fr = Math.exp(lr) * Math.cos(ar), Fi = Math.exp(lr) * Math.sin(ar); s += 0.5 * Math.log((lam - Fr) ** 2 + Fi * Fi); }
  return s / K; }
let worstJ = Infinity;
for (let trial = 0; trial < 6; trial++) { const n = 1 + (trial % 4), { x, q } = randConf(n), h = tips(x, q).map(r => Math.exp(r.v)), M = Math.max(...h);
  const lam = M * (1 + 0.3 * Math.random()); const jen = meanLogLamMinusF(x, q, lam);
  const lhs = h.reduce((s, v) => s + m(v / lam), 0) / n, rhs = TAU * Math.log(lam / (lam - 1));
  worstJ = Math.min(worstJ, lhs - rhs);
  console.log(`n=${n}: Jensen mean ${jen.toFixed(6)} vs log(lam-1) ${Math.log(lam - 1).toFixed(6)};  Theorem J: ${lhs.toFixed(5)} >= ${rhs.toFixed(5)}`); }

// 3. the constant for Dimitrov: largest x = R^{4n} such that no lam > x violates m(x/lam) + m(sqrt(x)/lam) >= 2 pi log(lam/(lam-1))
function violated(x) { // is there lam > x with m(x/lam) + m(sqrt x / lam) < 2 pi log(lam/(lam-1)) ?
  let best = Infinity; for (let i = 0; i <= 4000; i++) { const lam = x * (1 + 1e-9 + 3 * i / 4000); const g = m(x / lam) + m(Math.sqrt(x) / lam) - TAU * Math.log(lam / (lam - 1)); best = Math.min(best, g); }
  return best < 0; }
let lo = 2, hi = 3; for (let it = 0; it < 50; it++) { const mid = (lo + hi) / 2; if (violated(mid)) lo = mid; else hi = mid; }
const xstar = lo;
console.log(`\nDimitrov threshold: x* = R^{4n} = ${xstar.toFixed(8)}  ->  c = (1/4) log x* = ${(Math.log(xstar) / 4).toFixed(6)}`);
console.log(`  Dubinin: x = 2, c = ${(Math.log(2) / 4).toFixed(6)};  Conjecture A: x = ${(((Math.sqrt(17) - 1) / 2) ** 2).toFixed(6)}, c = ${(Math.log((Math.sqrt(17) - 1) / 2) / 2).toFixed(6)}`);
// where is the optimal lam?
{ let bl = 0, bg = Infinity; for (let i = 0; i <= 40000; i++) { const lam = xstar * (1 + 1e-9 + 3 * i / 40000); const g = m(xstar / lam) + m(Math.sqrt(xstar) / lam) - TAU * Math.log(lam / (lam - 1)); if (g < bg) { bg = g; bl = lam; } }
  console.log(`  optimal lam at threshold: lam/x = ${(bl / xstar).toFixed(6)} (lam -> x+ means the boundary choice)`); }

// 4. the two-length region it proves, compared with Conjecture A (alpha + beta >= 4) at capacity 1
console.log('\nproved lower bound on alpha = max_A H given beta/alpha = r (capacity 1), vs Conjecture A alpha >= 4/(1+r):');
for (const r of [1, 0.9, 0.7071, 0.64, 0.5, 0.25, 0]) {
  let lo = 1, hi = 4; for (let it = 0; it < 60; it++) { const a = (lo + hi) / 2; let ok = true; // ok = no violation (a allowed)
    for (let i = 0; i <= 3000; i++) { const lam = a * (1 + 1e-9 + 4 * i / 3000); if (m(a / lam) + m(r * a / lam) < TAU * Math.log(lam / (lam - 1))) { ok = false; break; } }
    if (ok) hi = a; else lo = a; }
  console.log(`  r=${r}: alpha >= ${hi.toFixed(6)} (alpha+beta >= ${(hi * (1 + r)).toFixed(6)});  Conjecture A: alpha >= ${(4 / (1 + r)).toFixed(6)};  Dubinin/KL: alpha >= 2`); }
