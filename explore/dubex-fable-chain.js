// dubex-fable-chain.js -- "chain rule" rank-2 certificate for alternating order a1, b3, a2, b4 (cyclic gaps g1..g4, sum 2, units pi).
//   Virtual directions psi: consecutive virtual gaps V(g_i pi) along three of the four gaps (the chain), omitted gap = 'omit'.
//   P = tanh(x) [cos(psi_j - psi_l)];  R^ = N - P.  Reports min over tau of each kernel r_jl(tau) (should be >= 0).
// usage: node dubex-fable-chain.js g1 g2 g3 [omit=4]      (g4 = 2 - g1 - g2 - g3)
'use strict';
const { symbolN } = require('./dubex-fable-lib.js');
function Vg(g, x) { const lam = 1 - 2 * g; const r = lam === 0 ? 0 : Math.sign(lam) * Math.exp((Math.abs(lam) - 1) * x) * (1 - Math.exp(-2 * Math.abs(lam) * x)) / (1 - Math.exp(-2 * x)); return Math.acos(Math.max(-1, Math.min(1, r))); }
function kernels(g, omit, taus, nx, ximax) {
  nx = nx || 8000; ximax = ximax || 80; const dxi = ximax / nx;
  const order = [0, 2, 1, 3]; // cyclic order of ray indices: a1(0), b3(2), a2(1), b4(3)
  const th = [0, 0, 0, 0]; let acc = 0; for (let i = 0; i < 4; i++) { th[order[i]] = acc * Math.PI; acc += g[i]; }
  const pairs = [[0, 1], [0, 2], [0, 3], [1, 2], [1, 3], [2, 3]]; const sym = pairs.map(() => new Float64Array(nx + 1));
  for (let k = 0; k <= nx; k++) { const xi = Math.max(k * dxi, 1e-7), x = Math.PI * xi / 2; const N = symbolN(th, x), D = Math.tanh(x);
    const ps = [0, 0, 0, 0]; // walk the chain starting after the omitted gap
    let pos = 0; for (let s = 0; s < 4; s++) { const i = (omit + s) % 4; ps[order[i]] = pos; if (s < 3) pos += Vg(g[i], x); }
    pairs.forEach(([j, l], p) => { sym[p][k] = (Math.PI / xi) * (N[j][l] - D * Math.cos(ps[j] - ps[l])); }); }
  return pairs.map((pr, p) => taus.map(t => { let s = 0.5 * (sym[p][0] + sym[p][nx] * Math.cos(ximax * t)); for (let k = 1; k < nx; k++) s += sym[p][k] * Math.cos(k * dxi * t); return s * dxi / Math.PI; }));
}
if (require.main === module) {
  const g = process.argv.slice(2, 5).map(Number); g.push(2 - g[0] - g[1] - g[2]); const taus = []; for (let t = 0.02; t <= 9; t += 0.06) taus.push(t);
  const names = ['12(aa)', '13', '14', '23', '24', '34(bb)'];
  for (let omit = 0; omit < 4; omit++) { if (process.argv[5] !== undefined && +process.argv[5] - 1 !== omit) continue;
    const r = kernels(g, omit, taus); console.log(`gaps ${g.map(v => v.toFixed(3)).join(' ')}  omitted gap #${omit + 1}:  ` + r.map((row, p) => `${names[p]} min ${Math.min(...row).toExponential(1)} max ${Math.max(...row).toExponential(1)}`).join(' | ')); }
}
module.exports = { kernels, Vg };
