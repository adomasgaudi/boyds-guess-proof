// kappa-cert-table.js — the published table of KAPPA-BOUND.md: c rounded DOWN to 3 decimals, X = e^{4c},
// one explicit lam per row, slack from kappa-bound.js's upper bounds AND from an independent quadrature of m.
// Run: node kappa-cert-table.js
'use strict';
const { phiLo, bestLam } = require('./kappa-bound.js');
const PI = Math.PI;
function mQ(rho) { if (rho <= 0) return 0; const A = Math.asin(Math.min(1, rho)), K = 4000; let s = 0; const f = t => (t < 1e-14 ? 1 : t / Math.tan(t));
  for (let i = 0; i < K; i++) { const a = A * i / K, b = A * (i + 1) / K; s += (b - a) / 6 * (f(a) + 4 * f((a + b) / 2) + f(b)); } return 2 * s; }
const phiQ = (X, lam, ka, real) => 2 * PI * Math.log(lam / (lam - 1)) - ka * (mQ(X / lam) + (real ? 0 : mQ(Math.sqrt(X) / lam))) - 2 * (1 - 2 * ka) * mQ(1 / lam);
const T = require('./kappa-bound.json');
console.log('| kappa | c (general) | X = e^{4c} | lam | slack (series bound) | slack (quadrature) | c (real off-circle roots) | lam | slack |');
let bad = 0;
for (let i = 0; i < T.table.length; i++) {
  const g = T.table[i], r = T.realTable[i], ka = g.ka;
  const cg = Math.floor(g.c * 1000) / 1000, Xg = Math.exp(4 * cg), Lg = bestLam(Xg, ka, false);
  const cr = Math.floor(r.c * 1000) / 1000, Xr = Math.exp(4 * cr), Lr = bestLam(Xr, ka, true);
  const lg = +Lg.lam.toPrecision(4), lr = +Lr.lam.toPrecision(4); // a round lam, re-checked
  const s1 = phiLo(Xg, Math.max(lg, Xg), ka, false), s2 = phiQ(Xg, Math.max(lg, Xg), ka, false), s3 = phiLo(Xr, Math.max(lr, Xr), ka, true), s4 = phiQ(Xr, Math.max(lr, Xr), ka, true);
  if (!(s1 > 0 && s2 > 0 && s3 > 0 && s4 > 0 && lg >= Xg && lr >= Xr)) bad++;
  const kf = ka >= 0.01 ? (Math.abs(ka - 1 / 3) < 1e-9 ? '1/3' : Math.abs(ka - 1 / 6) < 1e-9 ? '1/6' : String(ka)) : ka.toExponential(0);
  console.log(`| ${kf} | ${cg.toFixed(3)} | ${Xg.toPrecision(6)} | ${lg} | ${s1.toExponential(2)} | ${s2.toExponential(2)} | ${cr.toFixed(3)} | ${lr} | ${s3.toExponential(2)} |`);
}
console.log(bad ? `${bad} ROWS FAIL` : 'all rows certified by both evaluations');
