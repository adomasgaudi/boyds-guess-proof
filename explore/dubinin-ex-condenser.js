// DUBININ-EXERCISE: the condenser (finite R) version of Exercise 4.4(7), by a boundary-element method.
// Independent of every earlier solver in explore/ (different formulation: multiply connected domain).
//
// After scaling R = 1: D = unit disc minus slits {r e^{i th_k} : s_k <= r <= 1}, s_k = rho_k / R in (0,1).
// Inner radius r(D, 0) = exp(h(0)) where h is harmonic in D with h = log|z| on dD.
// Reflect in the unit circle: h extends (oddly) to a bounded harmonic function on
// Omega = C-hat minus the four segments [s_k, 1/s_k] e^{i th_k}, with h = log|z| on them.
// h = C + sum_k int log|z - zeta_k(t)| sigma_k(t) dt, sigma_k = sum_j c_kj T_j(t)/sqrt(1-t^2), total charge 0.
// Exercise asks: r(D_E, 0) >= r(D_E*, 0) for every configuration E (E* = alternating cross).
// node dubinin-ex-condenser.js [selftest|search]
'use strict';
const PI = Math.PI;
function cheb(j, t) { return Math.cos(j * Math.acos(Math.max(-1, Math.min(1, t)))); }
function solve(A, b) { // Gaussian elimination with partial pivoting
  const n = b.length, M = A.map((r, i) => [...r, b[i]]);
  for (let c = 0; c < n; c++) {
    let p = c; for (let r = c + 1; r < n; r++) if (Math.abs(M[r][c]) > Math.abs(M[p][c])) p = r;
    [M[c], M[p]] = [M[p], M[c]];
    for (let r = c + 1; r < n; r++) { const f = M[r][c] / M[c][c]; if (f) for (let k = c; k <= n; k++) M[r][k] -= f * M[c][k]; }
  }
  const x = Array(n).fill(0); for (let r = n - 1; r >= 0; r--) { let s = M[r][n]; for (let k = r + 1; k < n; k++) s -= M[r][k] * x[k]; x[r] = s / M[r][r]; } return x;
}
// slits: [{th, s}], J = Chebyshev degree, Mq = quadrature nodes for off-slit integrals
function innerRadius(slits, J = 80) {
  const K = slits.length, nb = J + 1;
  const geo = slits.map(({ th, s }) => ({ c: Math.cos(th), si: Math.sin(th), m: (s + 1 / s) / 2, d: (1 / s - s) / 2 }));
  const pt = (k, t) => { const g = geo[k], r = g.m + g.d * t; return [r * g.c, r * g.si]; };
  // exact influence: log(tau - t) = log(w/2) - sum_j (2/j) w^{-j} T_j(t), w = tau + sqrt(tau-1)sqrt(tau+1)
  const csqrt = (a, b) => { const r = Math.hypot(a, b), re = Math.sqrt((r + a) / 2), im = Math.sign(b || 1) * Math.sqrt(Math.max(0, (r - a) / 2)); return [re, im]; };
  const wOf = (l, z) => { const g = geo[l]; const a = (z[0] * g.c + z[1] * g.si - g.m) / g.d, b = (-z[0] * g.si + z[1] * g.c) / g.d;
    const s1 = csqrt(a - 1, b), s2 = csqrt(a + 1, b); return [a + s1[0] * s2[0] - s1[1] * s2[1], b + s1[0] * s2[1] + s1[1] * s2[0]]; };
  const inflAll = (l, z) => { const w = wOf(l, z), r2 = w[0] * w[0] + w[1] * w[1], iw = [w[0] / r2, -w[1] / r2], out = [PI * (Math.log(geo[l].d) + 0.5 * Math.log(r2) - Math.log(2))];
    let p = [1, 0]; for (let j = 1; j < nb; j++) { p = [p[0] * iw[0] - p[1] * iw[1], p[0] * iw[1] + p[1] * iw[0]]; out.push(-PI * p[0] / j); } return out; };
  const infl = (l, j, z) => inflAll(l, z)[j];
  const n = K * nb + 1, A = [], b = [];
  const xc = [...Array(nb)].map((_, i) => Math.cos((2 * i + 1) * PI / (2 * nb)));
  for (let k = 0; k < K; k++) for (let i = 0; i < nb; i++) {
    const row = Array(n).fill(0), x = xc[i], z = pt(k, x);
    for (let l = 0; l < K; l++) { const IA = l === k ? null : inflAll(l, z); for (let j = 0; j < nb; j++) {
      if (l === k) row[l * nb + j] = j === 0 ? PI * (Math.log(geo[k].d) - Math.log(2)) : -PI * cheb(j, x) / j;
      else row[l * nb + j] = IA[j];
    } }
    row[n - 1] = 1; A.push(row); b.push(Math.log(Math.hypot(z[0], z[1])));
  }
  const last = Array(n).fill(0); for (let l = 0; l < K; l++) last[l * nb] = PI; A.push(last); b.push(0);
  const c = solve(A, b);
  let h0 = c[n - 1]; for (let l = 0; l < K; l++) { const IA = inflAll(l, [0, 0]); for (let j = 0; j < nb; j++) h0 += c[l * nb + j] * IA[j]; }
  return Math.exp(h0);
}
// configuration: s_a for spikes 0,2 ; s_b for spikes 1,3 ; angles th (th_0 = 0)
function cfg(sa, sb, th) { return [{ th: th[0], s: sa }, { th: th[1], s: sb }, { th: th[2], s: sa }, { th: th[3], s: sb }].filter(z => z.s < 1); }
const altCfg = (sa, sb) => cfg(sa, sb, [0, PI / 2, PI, 3 * PI / 2]);
module.exports = { innerRadius, cfg, altCfg };

if (require.main === module) {
  const mode = process.argv[2] || 'selftest';
  if (mode === 'selftest') {
    for (const s of [0.1, 0.3, 0.6, 0.9]) {
      const r1 = innerRadius([{ th: 0.3, s }]), e1 = 4 * s / (1 + s) ** 2;
      const r2 = innerRadius([{ th: 0, s }, { th: PI, s }]), e2 = 2 * s / (1 + s * s);
      const r4 = innerRadius([0, 1, 2, 3].map(k => ({ th: k * PI / 2, s }))), e4 = Math.sqrt(2 * s * s / (1 + s ** 4)); // z^4: 4s^4/(1+s^4)^2, 4th root
      console.log(`s=${s}: one slit ${r1.toFixed(12)} vs ${e1.toFixed(12)}; two opposite ${r2.toFixed(12)} vs ${e2.toFixed(12)}; regular 4 ${r4.toFixed(12)} vs ${Math.pow(4 * s ** 4 / (1 + s ** 4) ** 2, 1 / 4).toFixed(12)}`);
    }
    // alternating closed form: z^2 maps D_alt onto disc minus [sa^2,1] and [-1,-sb^2]
    for (const [sa, sb] of [[0.2, 0.5], [0.4, 0.9]]) console.log(`alt sa=${sa} sb=${sb}: ${innerRadius(altCfg(sa, sb)).toFixed(12)}`);
  }
  if (mode === 'search') {
    const { nelder } = require('./dubinin-ex-chart.js');
    let seed = 777; const rnd = () => (seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648;
    const pairs = [[0.05, 0.1], [0.05, 0.5], [0.1, 0.9], [0.2, 0.4], [0.3, 0.6], [0.5, 0.7], [0.5, 0.95], [0.7, 0.8], [0.8, 0.99], [0.02, 0.03], [0.3, 0.31], [0.6, 0.99]];
    for (const [sa, sb] of pairs) {
      const ralt = innerRadius(altCfg(sa, sb), 100);
      let best = Infinity, bt = null;
      for (let r = 0; r < 6; r++) {
        const f = p => innerRadius(cfg(sa, sb, [0, p[0], p[1], p[2]]), 40);
        const p0 = [rnd() * 2 * PI, rnd() * 2 * PI, rnd() * 2 * PI];
        let res = nelder(f, p0, 400, 0.8); res = nelder(f, res.p, 300, 0.1);
        if (res.f < best) { best = res.f; bt = res.p; }
      }
      const fine = innerRadius(cfg(sa, sb, [0, ...bt]), 100);
      const deg = bt.map(v => ((v % (2 * PI)) + 2 * PI) % (2 * PI) * 180 / PI);
      console.log(`sa=${sa} sb=${sb}: alt r=${ralt.toFixed(10)}  min found r=${fine.toFixed(10)}  ratio-1=${(fine / ralt - 1).toExponential(2)}  angles=${deg.map(v => v.toFixed(2))}`);
    }
  }
}
