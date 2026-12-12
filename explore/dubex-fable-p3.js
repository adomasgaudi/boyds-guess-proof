// dubex-fable-p3.js -- test: is the 3x3 symbol P3(x) (variables d_a = v1 - v2, v3, v4) positive semidefinite?
//   P3 = [[ (D-S_a)/2, Z3/2, Z4/2 ], [Z3/2, D, S_b], [Z4/2, S_b, D]]
//   D = tanh x,  S = c(g) - coth x,  X = c(g) - 1/sinh x,  Z_l = X_{1l} - X_{2l},  c(g) = 2cosh((2-2g)x)/sinh 2x
// usage: node dubex-fable-p3.js [straight|any] [nsamples]
'use strict';
const { symbolN, eigSym } = require('./dubex-fable-lib.js');
function P3(th, x) { const N = symbolN(th, x); return [[(N[0][0] - N[0][1]) / 2, (N[0][2] - N[1][2]) / 2, (N[0][3] - N[1][3]) / 2], [(N[0][2] - N[1][2]) / 2, N[2][2], N[2][3]], [(N[0][3] - N[1][3]) / 2, N[2][3], N[3][3]]]; }
function rng(seed) { let s = seed >>> 0; return () => { s = (s * 1664525 + 1013904223) >>> 0; return s / 4294967296; }; }
if (require.main === module) {
  const mode = process.argv[2] || 'straight', ns = +(process.argv[3] || 200000), rnd = rng(5);
  let worst = { e: Infinity };
  for (let c = 0; c < ns; c++) {
    const ga = mode === 'straight' ? Math.PI : Math.PI * rnd() * 2;
    const th = [0, ga, 2 * Math.PI * rnd(), 2 * Math.PI * rnd()];
    const x = Math.exp(Math.log(1e-3) + rnd() * Math.log(4e4));
    const M = P3(th, x); const e = eigSym(M)[0] / Math.tanh(x);
    if (e < worst.e) worst = { e, x, th: th.map(t => t / Math.PI) };
  }
  console.log(mode, 'worst min-eig(P3)/tanh x:', JSON.stringify(worst));
}
module.exports = { P3 };
