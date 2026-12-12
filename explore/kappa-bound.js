// kappa-bound.js — certificates for the kappa-dependent Schinzel–Zassenhaus bound (explore/KAPPA-BOUND.md).
// Run: node kappa-bound.js
//
// Phi(X, lam, kappa) = 2 pi log(lam/(lam-1)) - kappa [m(X/lam) + m(sqrt(X)/lam)] - 2(1-2kappa) m(1/lam)   (general)
// PhiR(X, lam, kappa) = 2 pi log(lam/(lam-1)) - kappa m(X/lam) - 2(1-2kappa) m(1/lam)                   (real off-circle roots, e.g. Salem)
// A certificate for (kappa, X) is a lam >= X with Phi(X, lam, kappa) > 0, evaluated with an UPPER bound for m
// (power series plus a geometric tail bound) and a LOWER bound for the log, each widened by a relative 1e-12.
// This is careful double-precision arithmetic with explicit truncation bounds, not formal interval arithmetic.
'use strict';
const PI = Math.PI, LN2 = Math.LN2, MONE = PI * LN2; // m(1) = pi log 2
const REL = 1e-12;

// m(rho) = 2 int_0^rho arcsin(s)/s ds = 2 sum_j c_j rho^(2j+1)/(2j+1)^2, c_j = (2j)!/(4^j j!^2).
// Terms t_j decrease with t_{j+1}/t_j < rho^2, so tail after N terms <= t_N / (1 - rho^2).
function mUp(rho) {
  if (!(rho >= 0)) throw new Error('rho<0');
  if (rho === 0) return 0;
  if (rho > 1) throw new Error('rho>1');
  if (rho >= 0.999) return MONE * (1 + REL); // m <= m(1) since m is increasing
  const r2 = rho * rho;
  let c = 1, p = rho, s = 0, j = 0, t;
  for (;;) {
    t = 2 * c * p / ((2 * j + 1) * (2 * j + 1));
    if (t < 1e-18 * (1 - r2)) break;
    s += t;
    c *= (2 * j + 1) / (2 * j + 2); p *= r2; j++;
  }
  const up = (s + t / (1 - r2)) * (1 + REL) + 1e-300;
  return Math.min(up, MONE * (1 + REL));
}
function logRatioLo(lam) { return -Math.log1p(-1 / lam) * (1 - REL); } // log(lam/(lam-1)) from below

function phiLo(X, lam, ka, real) {
  const rhs = 2 * PI * logRatioLo(lam);
  const a = mUp(Math.min(1, X / lam)), b = real ? 0 : mUp(Math.min(1, Math.sqrt(X) / lam)), u = mUp(1 / lam);
  const lhs = (ka * (a + b) + 2 * (1 - 2 * ka) * u) * (1 + REL);
  return rhs - lhs;
}
// best slack over lam >= X: log grid in s = lam/X in [1, 1e5], then golden refinement
function bestLam(X, ka, real) {
  let bs = -Infinity, bl = X;
  for (let i = 0; i <= 2000; i++) { const lam = X * Math.exp(11.5 * i / 2000); const v = phiLo(X, lam, ka, real); if (v > bs) { bs = v; bl = lam; } }
  let lo = Math.max(X, bl / Math.exp(11.5 / 2000)), hi = bl * Math.exp(11.5 / 2000);
  const g = (Math.sqrt(5) - 1) / 2;
  for (let i = 0; i < 80; i++) { const a = hi - g * (hi - lo), b = lo + g * (hi - lo); if (phiLo(X, a, ka, real) > phiLo(X, b, ka, real)) hi = b; else lo = a; }
  const l2 = (lo + hi) / 2, v2 = phiLo(X, l2, ka, real);
  return v2 > bs ? { lam: l2, slack: v2 } : { lam: bl, slack: bs };
}
// largest certified X (bisection on X; the set of certified X is an initial interval because Phi decreases in X)
function Xstar(ka, real) {
  let lo = 1.0001, hi = 2;
  while (bestLam(hi, ka, real).slack > 0) { lo = hi; hi *= 2; if (hi > 1e12) break; }
  for (let i = 0; i < 60; i++) { const mid = (lo + hi) / 2; if (bestLam(mid, ka, real).slack > 0) lo = mid; else hi = mid; }
  // back off slightly so the stored certificate has a visible margin
  const X = lo * (1 - 1e-9), c = bestLam(X, ka, real);
  if (!(c.slack > 0)) throw new Error('no certificate at ' + ka);
  return { X, lam: c.lam, slack: c.slack };
}
module.exports = { mUp, phiLo, bestLam, Xstar };

if (require.main === module) {
  const out = { table: [], realTable: [], gridA1: null, salem: [] };
  console.log('Self-test: mUp(1)=', mUp(1), ' pi log2=', MONE, '  mUp(0.5)=', mUp(0.5), '  mUp(0.1)=', mUp(0.1));
  const ks = [0.5, 0.45, 0.4, 1 / 3, 0.25, 0.2, 1 / 6, 0.125, 0.1, 0.05, 0.02, 0.01, 0.005, 0.001, 1e-4];
  console.log('\nkappa      X(kappa)          lam/X     slack       c = log(X)/4   c_real   (pi-2)/kappa   kappa*X');
  for (const ka of ks) {
    const g = Xstar(ka, false), r = Xstar(ka, true);
    const c = Math.log(g.X) / 4, cr = Math.log(r.X) / 4;
    out.table.push({ ka, X: g.X, lam: g.lam, slack: g.slack, c }); out.realTable.push({ ka, X: r.X, lam: r.lam, c: cr });
    console.log(`${ka.toFixed(5)}  ${g.X.toPrecision(10).padStart(14)}  ${(g.lam / g.X).toFixed(4).padStart(9)}  ${g.slack.toExponential(2)}  ${c.toFixed(6)}      ${cr.toFixed(6)}  ${((PI - 2) / ka).toPrecision(6).padStart(10)}  ${(ka * g.X).toFixed(5)}`);
  }
  // Monotonicity in kappa: coefficient of kappa in -Phi is m(X/lam)+m(sqrtX/lam)-4m(1/lam) >= (X+sqrtX-4) m(1/lam) >= 0 for X >= 2.5616.
  // So a certificate at kappa_{i+1} is valid on all of (0, kappa_{i+1}].
  // Corollary (A = 1): X(kappa) >= 1/kappa on [0.01, 0.5]: geometric grid, check X(kappa_{i+1}) >= 1/kappa_i.
  const grid = []; for (let k = 0.5; k > 0.0099; k /= 1.01) grid.push(k); grid.push(0.0099);
  grid.reverse(); // increasing
  let worst = Infinity, worstAt = null, worstR = Infinity;
  for (let i = 0; i + 1 < grid.length; i++) {
    const g = Xstar(grid[i + 1], false), r = Xstar(grid[i + 1], true);
    const ratio = g.X * grid[i]; if (ratio < worst) { worst = ratio; worstAt = grid[i]; }
    worstR = Math.min(worstR, r.X * grid[i]);
    if (g.X < 2.5616 || r.X < 4) throw new Error('monotonicity precondition fails');
  }
  out.gridA1 = { points: grid.length, minRatio_X_next_times_kappa: worst, at: worstAt, minRatioReal: worstR };
  console.log(`\nA=1 grid check on [0.0099, 0.5], ${grid.length} points (ratio 1.01): min over cells of kappa_i * X(kappa_{i+1}) = ${worst.toFixed(5)} at kappa=${worstAt.toFixed(4)}; real variant min = ${worstR.toFixed(5)}  (need >= 1)`);
  // Salem numbers: kappa = 1/n, real variant; compare with Voutier's explicit bound n * (1/4)(loglog n/log n)^3 and with Lehmer's number
  console.log('\nSalem degree n   c_real(1/n)   (1/4)log n   Voutier n(1/4)(llog n/log n)^3   n log(1.17628) [Lehmer number, holds for n<=44 per lists]');
  for (const n of [4, 6, 8, 10, 12, 20, 30, 44, 46, 60, 80, 100, 150, 200, 250, 300, 500, 1000]) {
    const r = Xstar(1 / n, true), c = Math.log(r.X) / 4, v = n * 0.25 * Math.pow(Math.log(Math.log(n)) / Math.log(n), 3);
    out.salem.push({ n, c, quarterLogN: Math.log(n) / 4, voutier: v });
    console.log(`${String(n).padStart(6)}        ${c.toFixed(4)}        ${(Math.log(n) / 4).toFixed(4)}        ${v.toFixed(4)}                     ${(n * Math.log(1.17628)).toFixed(3)}`);
  }
  require('fs').writeFileSync(__dirname + '/kappa-bound.json', JSON.stringify(out, null, 1));
  console.log('\nwrote kappa-bound.json');
}
