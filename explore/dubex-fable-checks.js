// dubex-fable-checks.js -- independent numerical checks for DUBININ-EXERCISE-FABLE.md
//  (A) the statement itself: capacity-1 four-spike hedgehogs from the exact exterior map; M(1)+M(3) >= 4 ?
//  (B) Lemma 2: Mellin-Fourier symbol of the kernels vs direct quadrature
//  (C) Lemma 5: second-order degeneracy  sigma/2 = kappa^2/(4D)
'use strict';
const { hedgehogFromPrevertices, symbolN } = require('./dubex-fable-lib.js');
function rng(seed) { let s = seed >>> 0; return () => { s = (s * 1664525 + 1013904223) >>> 0; return s / 4294967296; }; }
const rnd = rng(2026);
// (A)
{ let worst = Infinity, wcfg = null; const NS = 400000;
  for (let c = 0; c < NS; c++) { let x, p;
    if (c % 2 === 0) { x = [0, 0, 0, 0].map(() => 2 * Math.PI * rnd()).sort((a, b) => a - b); p = [0, 0, 0, 0].map(() => 0.02 + rnd()); }
    else { const e = Math.pow(10, -2.5 * rnd()); x = [0, 1, 2, 3].map(k => k * Math.PI / 2 + e * (rnd() - .5)); p = [0, 0, 0, 0].map(() => 0.5 + e * (rnd() - .5)); }
    const sp = p.reduce((a, b) => a + b, 0); p = p.map(v => 2 * v / sp);
    const h = hedgehogFromPrevertices(x, p); const M = h.len.map(l => l * l).sort((a, b) => b - a); const v = M[0] + M[2] - 4;
    if (v < worst) { worst = v; wcfg = { x, p, len: h.len }; } }
  console.log('(A) min over', NS, 'capacity-1 hedgehogs of M(1)+M(3)-4 =', worst.toExponential(3), ' (conjecture: >= 0, = 0 only at the alternating cross)');
  // sanity: alternating cross with a^2+b^2=4 must give exactly 0: prevertices for cap-1 alt cross, b/a = t
  const h = hedgehogFromPrevertices([0, Math.PI / 2 - 0.3, Math.PI, 3 * Math.PI / 2 + 0.3], [.5, .5, .5, .5]); console.log('    sanity (mirror-symmetric prevertices, right-angle gaps): lengths^2 =', h.len.map(l => (l * l).toFixed(6)).join(' '), ' sum of 1st+3rd largest =', (() => { const M = h.len.map(l => l * l).sort((a, b) => b - a); return (M[0] + M[2]).toFixed(9); })()); }
// (B)
{ const kern = { ray: (t) => -Math.log(Math.tanh(Math.abs(t) / 2)), same: (g) => (t) => Math.log(Math.abs(2 * Math.sinh(t))) - Math.log(2 * Math.cosh(t) - 2 * Math.cos(g * Math.PI)), diff: (g) => (t) => Math.log(2 * Math.cosh(t)) - Math.log(2 * Math.cosh(t) - 2 * Math.cos(g * Math.PI)) };
  // FT_k(xi) = 2 int_0^inf k(t) cos(xi t) dt, substitution t = s^3 to tame the log singularity at 0
  const ft = (k, xi) => { const n = 200000, S = Math.cbrt(40); let s = 0; for (let i = 0; i < n; i++) { const u = (i + 0.5) * S / n, t = u * u * u; s += k(t) * Math.cos(xi * t) * 3 * u * u; } return 2 * s * S / n; };
  let maxerr = 0; for (const xi of [0.3, 1.1, 2.7]) { const x = Math.PI * xi / 2;
    for (const g of [0.3, 0.62, 1.0]) { const th = [0, g * Math.PI, 0, g * Math.PI]; const N = symbolN(th, x);
      const e1 = Math.abs(ft(kern.ray, xi) - (Math.PI / xi) * N[0][0]), e2 = Math.abs(ft(kern.same(g), xi) - (Math.PI / xi) * N[0][1]), e3 = Math.abs(ft(kern.diff(g), xi) - (Math.PI / xi) * N[0][3]); maxerr = Math.max(maxerr, e1, e2, e3); } }
  console.log('(B) max |direct Fourier transform - (pi/xi) N(pi xi/2)| over 27 (kernel, angle, frequency) samples =', maxerr.toExponential(2)); }
// (C)
{ let m = 0; for (const x of [0.1, 0.7, 2, 5]) { const sigma = 4 * x * x / Math.sinh(2 * x), kappa = 2 * x / Math.cosh(x), D = Math.tanh(x); m = Math.max(m, Math.abs(sigma / 2 - kappa * kappa / (4 * D))); // also check sigma, kappa against finite differences of the symbol
    const e = 1e-4; const N0 = symbolN([0, Math.PI * (1 - e), Math.PI / 2, Math.PI * (0.5 + e)], x); const sig_fd = (N0[0][0] + N0[0][1]) / (e * e), kap_fd = -(N0[0][3] - 0) / e; m = Math.max(m, Math.abs(sig_fd - sigma) / sigma, Math.abs(kap_fd - kappa) / kappa); }
  console.log('(C) max deviation in sigma/2 = kappa^2/(4D) and finite-difference checks of sigma, kappa:', m.toExponential(2)); }
