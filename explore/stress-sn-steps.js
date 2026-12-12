// stress-sn-steps.js — test each step of the proof of Theorem J separately, on random charts, by direct
// quadrature of the complex function F(w) = prod (1 - w conj(z_j))^{q_j} (principal powers, computed directly,
// not via the affine-argument formula). Part of STRESS-SN.md.
//  (S1) arg F on each arc is affine with slope n = sum q / 2        (max deviation reported)
//  (S2) (J0): (1/2pi) int log|lambda - F| du = log(lambda - 1)      (error reported)
//  (S3) per-arc Lemma L: int_arc log|1 - (F/lambda)| du >= -m(h_k/lambda)/n   (min margin reported)
'use strict';
const L = require('./stress-sn-lib.js'); const { TAU } = L;
let seed = 777; const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648; };
// Gauss-Legendre nodes for panels
const G = (() => { const n = 20, x = [], w = []; for (let i = 1; i <= n; i++) { let z = Math.cos(Math.PI * (i - 0.25) / (n + 0.5)), pp; for (let it = 0; it < 100; it++) { let p1 = 1, p2 = 0; for (let j = 1; j <= n; j++) { const p3 = p2; p2 = p1; p1 = ((2 * j - 1) * z * p2 - (j - 1) * p3) / j; } pp = n * (z * p1 - p2) / (z * z - 1); const z1 = z; z = z1 - p1 / pp; if (Math.abs(z - z1) < 1e-16) break; } x.push(z); w.push(2 / ((1 - z * z) * pp * pp)); } return { x, w }; })();
function Fc(x, q, u) { // product of principal powers of 1 - e^{i(u - x_j)}
  let lr = 0, ar = 0; for (let j = 0; j < x.length; j++) { const d = u - x[j]; const re = 1 - Math.cos(d), im = -Math.sin(d); lr += q[j] * 0.5 * Math.log(re * re + im * im); ar += q[j] * Math.atan2(im, re); }
  return [Math.exp(lr) * Math.cos(ar), Math.exp(lr) * Math.sin(ar), ar]; }
// integral over (a,b) with panels graded toward both ends (integrands have |u-x|^q log-type endpoint behaviour)
function integ(f, a, b, P = 60) { let s = 0; for (let k = 0; k < P; k++) { const t0 = (1 - Math.cos(Math.PI * k / P)) / 2, t1 = (1 - Math.cos(Math.PI * (k + 1) / P)) / 2; const lo = a + (b - a) * t0, hi = a + (b - a) * t1;
  for (let i = 0; i < G.x.length; i++) s += G.w[i] * (hi - lo) / 2 * f(lo + (hi - lo) * (G.x[i] + 1) / 2); } return s; }
const PAN = +process.argv[2] || 60;
let worstAff = 0, worstJ0 = 0, worstL = Infinity, worstLinfo = '';
for (let trial = 0; trial < 400; trial++) {
  const N = 1 + Math.floor(rnd() * 9); const n = [0.3, 0.5, 1, 1.7, 2, 3, 5][trial % 7];
  const gw = [...Array(N)].map(() => Math.pow(rnd(), 3) + 1e-3), pw = [...Array(N)].map(() => Math.pow(rnd(), 2) + 1e-3);
  const sg = gw.reduce((a, b) => a + b), sp = pw.reduce((a, b) => a + b);
  const x = [0]; for (let k = 1; k < N; k++) x.push(x[k - 1] + TAU * gw[k - 1] / sg); const p = pw.map(v => 2 * v / sp), q = p.map(v => n * v);
  const tips = N === 1 ? { V: [Math.log(4)], U: [Math.PI] } : L.chartTips(x, p); const h = tips.V.map(v => Math.exp(n * v)); const M = Math.max(...h);
  // (S1) affinity of arg F on each arc
  for (let k = 0; k < N; k++) { const a = x[k], b = k + 1 < N ? x[k + 1] : x[0] + TAU; const us = [0.1, 0.3, 0.5, 0.7, 0.9].map(t => a + t * (b - a));
    const args = us.map(u => Fc(x, q, u)[2]); for (let i = 1; i < us.length; i++) { const sl = (args[i] - args[0]) / (us[i] - us[0]); worstAff = Math.max(worstAff, Math.abs(sl - n)); } }
  for (const lf of [1.0001, 1.01, 1.3, 3, 20]) { const lam = M * lf;
    let tot = 0;
    for (let k = 0; k < N; k++) { const a = x[k], b = k + 1 < N ? x[k + 1] : x[0] + TAU;
      const fI = u => { const [fr, fi] = Fc(x, q, u); return Math.log(Math.hypot(lam - fr, -fi)); }; const ut = N === 1 ? x[0] + Math.PI : tips.U[k]; const I = integ(fI, a, ut, PAN) + integ(fI, ut, b, PAN); // split at the tip (near-singular when lam ~ max)
      tot += I; const per = I - (b - a) * Math.log(lam); const bound = -L.m(h[k] / lam) / n; const marg = per - bound;
      if (marg < worstL) { worstL = marg; worstLinfo = `N=${N} n=${n} lam/max=${lf} arc ${k} h/lam=${(h[k] / lam).toFixed(4)}`; } }
    worstJ0 = Math.max(worstJ0, Math.abs(tot / TAU - Math.log(lam - 1))); }
}
console.log(`(S1) max |slope of arg F - n| on arcs: ${worstAff.toExponential(2)}`);
console.log(`(S2) max |(1/2pi) int log|lam - F| - log(lam - 1)|: ${worstJ0.toExponential(2)}`);
console.log(`(S3) per-arc Lemma L, min margin: ${worstL.toExponential(3)}  at ${worstLinfo}`);
