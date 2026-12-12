// Constant from the convexity + disk-anchor bound (explore/PROVABLE-GAIN.md, Theorem 3).
// Reciprocal alpha, degree n = 2k + m, k pairs off the circle, m roots on it.  x = k/(k+m).
// Bound: log d(K) <= -log4/N + 4s (1 - Q(x, nu)),  N = 2(k+m), s = log house, for every nu >= 8 k s,
//   Q(x, nu) = (log4 (1 - x) - 2 log(1 + e^{-nu})) / nu.
// d(K) < 1  <=  n s < (log2/4) (1 + x) / (1 - Q(x, nu))  and  nu >= 8 s k.
const L2 = Math.log(2), L4 = Math.log(4);
const Q = (x, nu) => (L4 * (1 - x) - 2 * Math.log(1 + Math.exp(-nu))) / nu;
// best admissible constant for given x: C(nu) = (L2/4)(1+x)/(1-Q), constraint nu >= 8 C x/(1+x)
function cOf(x) {
  let best = (L2 / 4) * (1 + x); // nu -> infinity: Dubinin
  for (let nu = 0.001; nu < 60; nu *= 1.002) {
    const q = Q(x, nu); if (q >= 1) continue; const Cc = (L2 / 4) * (1 + x) / (1 - q);
    if (nu >= 8 * Cc * x / (1 + x) && Cc > best) best = Cc;
  }
  return best;
}
let worst = Infinity, wx = 0;
for (let x = 0.0005; x <= 1; x += 0.0005) { const c = cOf(x); if (c < worst) { worst = c; wx = x; } }
console.log(`inf over x in (0,1] of the reciprocal constant: ${worst.toFixed(5)} at x = k/(k+m) = ${wx.toFixed(4)}`);
for (const x of [0.01, 0.05, 0.1, 0.2, 0.3, 0.5, 0.6, 0.7, 0.8, 0.9, 1]) console.log(`x=${x}: c >= ${cOf(x).toFixed(4)}   (Dubinin alone: ${((L2 / 4) * (1 + x)).toFixed(4)})`);
// exact over admissible (k, m): m even >= 2, k >= 1  (x is rational k/(k+m)); check a grid
let w2 = Infinity, arg = null;
for (let k = 1; k <= 400; k++) for (let m = 2; m <= 1200; m += 2) { const c = cOf(k / (k + m)); if (c < w2) { w2 = c; arg = [k, m]; } }
console.log(`min over k<=400, m<=1200: ${w2.toFixed(5)} at k=${arg[0]}, m=${arg[1]}`);
console.log(`Smyth (non-reciprocal): log theta0 = ${Math.log(1.324717957244746).toFixed(5)};  Dimitrov: ${(L2 / 4).toFixed(5)}`);
// Interval certificate for c_rec = 0.329: for every x in (0,1], some nu works.
// On [x0,x1] with nu fixed: (1+x)/(1-Q(x,nu)) >= (1+x0)/(1-Q(x1,nu)) since Q decreases in x
// (valid when 1-Q(x1,nu) > 0 and Q(x0,nu) < 1); constraint nu >= 8 C x/(1+x) checked at x1.
{ const C = 0.329, target = C * 4 / L2; let ok = true, cells = 0; const h = 1e-4;
  // x in (0, 1e-4]: Q(x,nu) >= Q(1e-4,nu); use nu = 1e-3 (needs nu >= 8C x/(1+x) <= 2.7e-4)
  for (let x0 = 0; x0 < 1 - 1e-12; x0 += h) { const x1 = Math.min(1, x0 + h); cells++;
    let found = false;
    for (let nu = 1e-3; nu < 60 && !found; nu *= 1.01) { const q1 = Q(x1, nu), q0 = Q(x0, nu);
      if (q0 >= 1 || q1 >= 1) continue;
      if ((1 + x0) / (1 - q1) >= target && nu >= 8 * C * x1 / (1 + x1)) found = true; }
    if (!found) { ok = false; console.log('fails on', x0, x1); break; } }
  console.log(`certificate for c_rec >= ${C}: ${ok ? 'PASSED' : 'FAILED'} on ${cells} intervals of width ${h}`); }
// General alpha (Dimitrov's hedgehog, no Smyth): n spikes <= R^4 (A), n spikes <= R^2 (B), N = 2n, x = 1/2.
// log d <= 2s + f(2s 1_A) <= 2s - log4/(2n) + 2s(1 - Q(1/2,nu)), nu >= 2 s n.  d<1 <= n s < (log2)/(2(2-Q)).
{ let best = 0, bnu = 0; for (let nu = 0.01; nu < 30; nu += 0.0005) { const c = L2 / (2 * (2 - Q(0.5, nu))); if (nu >= 2 * c && c > best) { best = c; bnu = nu; } }
  console.log(`general-alpha hedgehog constant by this route: ${best.toFixed(5)} (nu = ${bnu.toFixed(3)}); Theorem J gives 0.211427`); }
