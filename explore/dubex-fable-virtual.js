// dubex-fable-virtual.js -- test of the rank-2 "virtual direction" certificate.
//   P(x) = tanh(x) * [cos(psi_j(x) - psi_l(x))],  R^ = N - P,  need r_jl(tau) >= 0.
// Virtual directions ("bisector rule"), V(theta) = arccos( sinh((1-2theta/pi)x)/sinh x ):
//   a's at +-V(half-angle of a-pair) about axis 0; b-bisector at V(twist); b's at +-V(half-angle of b-pair) about it.
// usage: node dubex-fable-virtual.js ga gb twist   (units of pi: full angle of a-pair, of b-pair, angle between bisectors)
'use strict';
const { symbolN } = require('./dubex-fable-lib.js');
function V(theta, x) { const lam = 1 - 2 * theta / Math.PI; // sinh(lam x)/sinh x, stable
  const r = lam === 0 ? 0 : Math.sign(lam) * Math.exp((Math.abs(lam) - 1) * x) * (1 - Math.exp(-2 * Math.abs(lam) * x)) / (1 - Math.exp(-2 * x));
  return Math.acos(Math.max(-1, Math.min(1, r))); }
function config(ga, gb, tw) { // real directions
  return [-ga * Math.PI / 2, ga * Math.PI / 2, tw * Math.PI - gb * Math.PI / 2, tw * Math.PI + gb * Math.PI / 2]; }
function virt(ga, gb, tw, x, rule) { const ha = V(ga * Math.PI / 2, x), hb = V(gb * Math.PI / 2, x), t = rule ? rule(ga, gb, tw, x) : V(tw * Math.PI, x); return [-ha, ha, t - hb, t + hb]; }
function rKernels(ga, gb, tw, rule, taus) {
  const th = config(ga, gb, tw);
  // xi-grid (trapezoid in xi); symbols decay exponentially
  const nx = 6000, ximax = 60, dxi = ximax / nx; const pairs = [[0, 1], [0, 2], [0, 3], [1, 2], [1, 3], [2, 3]];
  const sym = pairs.map(() => new Float64Array(nx + 1));
  for (let k = 0; k <= nx; k++) { const xi = Math.max(k * dxi, 1e-7), x = Math.PI * xi / 2; const N = symbolN(th, x), ps = virt(ga, gb, tw, x, rule), D = Math.tanh(x);
    pairs.forEach(([j, l], p) => { sym[p][k] = (Math.PI / xi) * (N[j][l] - D * Math.cos(ps[j] - ps[l])); }); }
  return pairs.map((pr, p) => taus.map(t => { let s = 0.5 * (sym[p][0] + sym[p][nx] * Math.cos(ximax * t)); for (let k = 1; k < nx; k++) s += sym[p][k] * Math.cos(k * dxi * t); return s * dxi / Math.PI; }));
}
if (require.main === module) {
  const [ga, gb, tw] = process.argv.slice(2, 5).map(Number); const taus = []; for (let t = 0; t <= 8.001; t += 0.1) taus.push(t);
  const r = rKernels(ga, gb, tw, null, taus); const names = ['12', '13', '14', '23', '24', '34'];
  r.forEach((row, p) => { const mn = Math.min(...row), mx = Math.max(...row); console.log(`r_${names[p]}: min ${mn.toExponential(3)} max ${mx.toExponential(3)}  samples ${row.filter((_, i) => i % 10 === 0).map(v => v.toExponential(2)).join(' ')}`); });
}
module.exports = { V, config, virt, rKernels };
