// boyd-reduction-kappa.js — where Theorem K of KAPPA-BOUND.md (given Theorem J) reaches Boyd's constant.
// Finds kappa* = sup{kappa : c(kappa) >= (3/2) log theta0}, certifying X = exp(4*BOYD) at kappa* (and every smaller
// kappa by the monotonicity proved in KAPPA-BOUND.md §2, valid since X >= 2.5616). Uses kappa-bound.js's certified phiLo.
'use strict';
const K = require('./kappa-bound.js');
let a = 1, b = 2; for (let i = 0; i < 200; i++) { const c = (a + b) / 2; if (c * c * c - c - 1 > 0) b = c; else a = c; }
const TH0 = (a + b) / 2, BOYD = 1.5 * Math.log(TH0), X = Math.exp(4 * BOYD);
let lo = 0.3, hi = 0.4; // certified at lo, not at hi
if (!(K.bestLam(X, lo, false).slack > 0) || K.bestLam(X, hi, false).slack > 0) throw new Error('bracket');
for (let i = 0; i < 50; i++) { const mid = (lo + hi) / 2; if (K.bestLam(X, mid, false).slack > 0) lo = mid; else hi = mid; }
const ks = Math.floor(lo * 1e4) / 1e4, cert = K.bestLam(X, ks, false);
console.log(`theta0=${TH0} BOYD=${BOYD.toFixed(7)} X=exp(4*BOYD)=${X.toFixed(6)}`);
console.log(`kappa* (general) ~ ${lo.toFixed(6)}; certificate at kappa=${ks}: lam=${cert.lam.toFixed(4)} slack=${cert.slack.toExponential(3)}`);
// real off-circle variant
let lo2 = 0.3, hi2 = 0.5; if (K.bestLam(X, 0.5, true).slack > 0) { console.log('real variant certifies kappa=1/2'); }
else { for (let i = 0; i < 50; i++) { const mid = (lo2 + hi2) / 2; if (K.bestLam(X, mid, true).slack > 0) lo2 = mid; else hi2 = mid; }
  const k2 = Math.floor(lo2 * 1e4) / 1e4, c2 = K.bestLam(X, k2, true);
  console.log(`kappa* (all off-circle conjugates real) ~ ${lo2.toFixed(6)}; certificate at ${k2}: lam=${c2.lam.toFixed(4)} slack=${c2.slack.toExponential(3)}`); }
