// DUBININ-EXERCISE cross-check: the condenser BEM (dubinin-ex-condenser.js) against the Schwarz-Christoffel chart
// (dubinin-ex-chart.js) in the limit R -> infinity, for NON-symmetric 4-spike configurations.
// As R -> inf with rho_k fixed, r(U(0,R) \ E, 0) -> 1 / cap K, K = hedgehog with spikes of length 1/rho_k (inversion).
// After scaling (s_k = rho_k / R): R * r(D'_E) -> 1 / cap K(1/rho_k), i.e. r(D') * cap K(1/s_k) -> 1 as s -> 0.
// Chart side: given spike directions (gaps -> weights q = 2*gap/pi) and lengths, solve the chart points x by Newton
// so that the arc maxima have the prescribed ratios; capacity = length_1 / sqrt(h_1).
'use strict';
const { hs } = require('./dubinin-ex-chart.js');
const { innerRadius } = require('./dubinin-ex-condenser.js');
const PI = Math.PI;
function capByChart(th, len) { // th: increasing directions, len: lengths
  const N = th.length, q = th.map((t, k) => 2 * (((t - th[(k + N - 1) % N]) % (2 * PI) + 2 * PI) % (2 * PI)) / PI); // q_k = 2*(gap before spike k)/pi ... see note
  // chart convention: arc k = (x_k, x_{k+1}) is spike k; the jump at x_{k+1} is pi*q_{k+1}/2 = gap between spike k and k+1.
  // so the weight at x_k is the gap between spike k-1 and spike k: q_k = 2*(th_k - th_{k-1})/pi.
  let y = [PI / 2, PI, 3 * PI / 2]; // x_2..x_4 (x_1 = 0)
  const resid = yy => { const x = [0, ...yy]; const h = hs(x, q); return [1, 2, 3].map(k => 0.5 * Math.log(h[k] / h[0]) - Math.log(len[k] / len[0])); };
  for (let it = 0; it < 60; it++) {
    const r = resid(y); if (Math.max(...r.map(Math.abs)) < 1e-13) break;
    const J = [0, 1, 2].map(i => { const e = 1e-7, yp = y.slice(); yp[i] += e; const rp = resid(yp); return rp.map((v, k) => (v - r[k]) / e); }); // J[i][k] = d r_k / d y_i
    // solve sum_i J[i][k] dy_i = -r_k
    const A = [0, 1, 2].map(k => [0, 1, 2].map(i => J[i][k])), b = r.map(v => -v);
    const det = M => M[0][0] * (M[1][1] * M[2][2] - M[1][2] * M[2][1]) - M[0][1] * (M[1][0] * M[2][2] - M[1][2] * M[2][0]) + M[0][2] * (M[1][0] * M[2][1] - M[1][1] * M[2][0]);
    const D = det(A); const dy = [0, 1, 2].map(c => det(A.map((row, i) => row.map((v, j) => (j === c ? b[i] : v)))) / D);
    let t = 1; while (t > 1e-4) { const yn = y.map((v, i) => v + t * dy[i]); if (yn[0] > 0 && yn[0] < yn[1] && yn[1] < yn[2] && yn[2] < 2 * PI) { y = yn; break; } t /= 2; }
  }
  const x = [0, ...y], h = hs(x, q); return { cap: len[0] / Math.sqrt(h[0]), res: Math.max(...resid(y).map(Math.abs)) };
}
module.exports = { capByChart };
if (require.main === module) {
  for (const s of [0.02, 0.005]) for (const [ra, rb, th] of [[1, 2, [0, 1.3, 3.0, 4.4]], [1, 1.5, [0, 0.9, 2.0, 3.6]], [1, 3, [0, 1.0, 2.9, 4.9]]]) {
    // spikes 0,2 have rho = s*ra (long, length 1/(s ra)), spikes 1,3 rho = s*rb
    const rhos = [ra, rb, ra, rb].map(v => v * s);
    const rB = innerRadius(th.map((t, k) => ({ th: t, s: rhos[k] })), 160);
    const { cap, res } = capByChart(th, rhos.map(v => 1 / v));
    console.log(`s=${s} rho ratio ${rb / ra} th=${th}: BEM r=${rB.toExponential(10)}  chart 1/cap=${(1 / cap).toExponential(10)}  product-1=${(rB * cap - 1).toExponential(3)} (chart residual ${res.toExponential(1)})`);
  }
}
