// E1: where He's bound loses on Boyd's family P_k(x)=x^{3k}+x^{2k}-1, and the N-version |Res|*det(C_N C_N^T) <= prod|1-|a|^{2N}|
'use strict';
const L = require('./boyd-he-lib.js');
const fam = k => { const p = Array(3 * k + 1).fill(0); p[0] = 1; p[k] = 1; p[3 * k] = -1; return p; };
for (const k of [1, 2, 3, 4]) {
  const p = fam(k), I = L.info(p), res = L.heRes(p);
  const lr = L.logBig(res), rhs = L.heRHS(I.r, I.n);
  const outF = I.r.filter(x => x > 1).reduce((a, x) => a + Math.log(Math.pow(x, 2 * I.n) - 1), 0);
  const inF = I.r.filter(x => x < 1).reduce((a, x) => a + Math.log(1 - Math.pow(x, 2 * I.n)), 0);
  console.log(`k=${k} n=${I.n} t=n*log house=${I.t.toFixed(6)} s=${I.s} M=${Math.exp(I.logM).toFixed(6)} |Res|=${res} log|Res|=${lr.toFixed(4)} logRHS=${rhs.toFixed(4)} (outside ${outF.toFixed(4)}, inside ${inF.toFixed(4)}) slack/n=${((rhs - lr) / I.n).toFixed(4)}`);
  for (const q of [1, 2, 3]) { const N = q * I.n; const g = L.gramDet(p, N);
    const lhs = lr + L.logBig(g), r2 = L.heRHS(I.r, N);
    console.log(`   N=${N}: log det(CC^T)=${L.logBig(g).toFixed(4)} (Minkowski floor n log q=${(I.n * Math.log(q)).toFixed(4)}), LHS=${lhs.toFixed(4)} RHS=${r2.toFixed(4)} ok=${lhs <= r2 + 1e-9}`); }
}
