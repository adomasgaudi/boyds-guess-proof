// paper/numerics/thmJ-check.js -- independent numerical checks for the Jensen-formula theorem of the paper
// (Theorem 4.3 and its corollaries), written for the paper; shares no code with explore/.
//   m(rho) = 2 * int_0^rho arcsin(s)/s ds
//   (J)  (1/n) sum_k m(h_k/lambda) >= 2 pi log(lambda/(lambda-1))   for lambda > max_k h_k
// Checks: (1) m(1) = pi log 2; (2) the roots x*, x_r* of D, D_r and the constants; (3) (J) on random configurations,
// including the two-length corollary, by direct evaluation (golden section for arc maxima, Simpson for m).
// Usage: node paper/numerics/thmJ-check.js [trials=3000] [seed=7]
const arg = (k, d) => { const a = process.argv.find(s => s.startsWith(k + '=')); return a ? Number(a.split('=')[1]) : d; };
let seed = arg('seed', 7) >>> 0; const rnd = () => { seed = (seed * 1664525 + 1013904223) >>> 0; return seed / 4294967296; };
// m(rho) by Simpson's rule in the variable s = sin(theta): int_0^rho arcsin(s)/s ds = int_0^{asin rho} theta cot(theta) dtheta (smooth)
function m(rho) { if (rho <= 0) return 0; const A = Math.asin(Math.min(1, rho)), N = 2000, h = A / N; let S = 0;
  const f = t => t === 0 ? 1 : t * Math.cos(t) / Math.sin(t);
  for (let i = 0; i <= N; i++) S += f(i * h) * (i === 0 || i === N ? 1 : i % 2 ? 4 : 2);
  return 2 * S * h / 3; }
console.log(`(1) m(1) = ${m(1).toFixed(12)}, pi log 2 = ${(Math.PI * Math.LN2).toFixed(12)}`);
const D = x => 2 * Math.PI * Math.log(x / (x - 1)) - Math.PI * Math.LN2 - m(1 / Math.sqrt(x));
const Dr = x => 2 * Math.PI * Math.log(x / (x - 1)) - 0.5 * (Math.PI * Math.LN2 + m(1 / Math.sqrt(x)));
const root = (f, a, b) => { for (let i = 0; i < 200; i++) { const c = (a + b) / 2; if (f(a) * f(c) <= 0) b = c; else a = c; } return (a + b) / 2; };
const xs = root(D, 2, 3), xr = root(Dr, 2, 4.6);
console.log(`(2) D(2) = ${D(2).toFixed(6)};  x* = ${xs.toFixed(10)},  (1/4) log x* = ${(Math.log(xs) / 4).toFixed(8)}`);
console.log(`    x_r* = ${xr.toFixed(10)},  (1/4) log x_r* = ${(Math.log(xr) / 4).toFixed(8)};  log theta0 = ${Math.log(1.3247179572447460).toFixed(8)}`);
let minD = Infinity, minDr = Infinity, maxDp = -Infinity, maxDrp = -Infinity;
for (let i = 0; i <= 20000; i++) { const x = 2 + (xs - 2) * i / 20000; if (i < 20000) minD = Math.min(minD, D(x));
  maxDp = Math.max(maxDp, Math.asin(1 / Math.sqrt(x)) - 2 * Math.PI / (x - 1)); }
for (let i = 1; i <= 20000; i++) { const x = 1 + (xr - 1) * i / 20000; if (i < 20000) minDr = Math.min(minDr, Dr(x));
  maxDrp = Math.max(maxDrp, 0.5 * Math.asin(1 / Math.sqrt(x)) - 2 * Math.PI / (x - 1)); }
console.log(`    grid: min D on [2,x*) = ${minD.toExponential(3)} (>0), max x*D'(x) = ${maxDp.toFixed(4)} (<0); min D_r on (1,x_r*) = ${minDr.toExponential(3)}, max x*D_r' = ${maxDrp.toFixed(4)}`);
// (3) random configurations
function logH(x, q, u) { let r = 0; for (let j = 0; j < x.length; j++) r += q[j] * Math.log(Math.abs(2 * Math.sin((u - x[j]) / 2)) + 1e-300); return r; }
function arcMax(x, q, a, b) { const g = (Math.sqrt(5) - 1) / 2; let lo = a, hi = b, c = hi - g * (hi - lo), d = lo + g * (hi - lo), fc = logH(x, q, c), fd = logH(x, q, d);
  for (let it = 0; it < 90 && hi - lo > 1e-15; it++) { if (fc > fd) { hi = d; d = c; fd = fc; c = hi - g * (hi - lo); fc = logH(x, q, c); } else { lo = c; c = d; fc = fd; d = lo + g * (hi - lo); fd = logH(x, q, d); } }
  return Math.exp(Math.max(fc, fd)); }
const T = arg('trials', 3000); let minSlackJ = Infinity, minSlackJ2 = Infinity, worstCase = '';
for (let t = 0; t < T; t++) {
  const n = 1 + Math.floor(rnd() * 6), N = 2 * n;
  const gaps = [...Array(N)].map(() => Math.pow(rnd(), 2) + 1e-3), gs = gaps.reduce((a, b) => a + b);
  const x = [0]; for (let k = 1; k < N; k++) x.push(x[k - 1] + 2 * Math.PI * gaps[k - 1] / gs);
  const w = [...Array(N)].map(() => Math.pow(rnd(), 2) + 1e-3), ws = w.reduce((a, b) => a + b), q = w.map(v => 2 * n * v / ws);
  const h = x.map((a, k) => arcMax(x, q, a, k + 1 < N ? x[k + 1] : x[0] + 2 * Math.PI));
  const M = Math.max(...h);
  for (const lam of [M * (1 + 1e-9), M * 1.01, M * 1.3, M * 3]) {
    const lhs = h.reduce((s, v) => s + m(v / lam), 0) / n, rhs = 2 * Math.PI * Math.log(lam / (lam - 1));
    if (lhs - rhs < minSlackJ) { minSlackJ = lhs - rhs; worstCase = `n=${n} lambda/max=${(lam / M).toFixed(3)}`; } }
  // two-length corollary with the split "n largest arcs long": pi log2 + m(beta/alpha) >= 2 pi log(alpha/(alpha-1))
  const s = h.slice().sort((a, b) => b - a), al = s[0], be = s[n];
  minSlackJ2 = Math.min(minSlackJ2, Math.PI * Math.LN2 + m(be / al) - 2 * Math.PI * Math.log(al / (al - 1)));
}
console.log(`(3) ${T} random configurations, n = 1..6: min slack of (J) = ${minSlackJ.toExponential(3)} (at ${worstCase}); min slack of the two-length corollary = ${minSlackJ2.toExponential(3)}`);
console.log(minSlackJ < -1e-8 || minSlackJ2 < -1e-8 ? 'VIOLATION FOUND' : 'no violation');
