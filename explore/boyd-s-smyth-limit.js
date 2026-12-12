// boyd-s-smyth-limit.js — Test of Conjecture S through Salem–Boyd families Q_m = x^m A(x) + B(x).
// If |B| < |A| on |z| = 1 then (Rouché) Q_m has exactly as many roots outside the circle as A, and M(Q_m) -> M(A).
// alpha = 1/root of Q_m then has j = #outside(A) conjugates inside and k = n - j outside, with M(alpha) = M(Q_m).
// Conjecture S asks log M >= (3k/(2n)) log θ0 -> (3/2) log θ0 as m -> ∞. So any A with j = #outside(A) small,
// log M(A) < (3/2) log θ0 = 0.42180 and an admissible B gives counterexamples for large m.
// Part 1: enumerate A (monic, coeffs in [-B1,B1], degree <= D) with 2 or 3 roots outside, none on circle,
//         log M(A) < BOYD, and check B = ±1 and small B.
'use strict';
const L = require('./boyd-s-smyth-lib.js');
const D = +(process.argv[2] || 7), CB = +(process.argv[3] || 1);
const found = [];
for (let d = 2; d <= D; d++) {
  const tot = Math.pow(2 * CB + 1, d);
  for (let code = 0; code < tot; code++) {
    const c = [1]; let x = code; for (let i = 0; i < d; i++) { c.push((x % (2 * CB + 1)) - CB); x = Math.floor(x / (2 * CB + 1)); }
    if (c[d] === 0) continue;
    const s = L.stats(c, 1e-7); if (s.u || s.k < 1 || s.k > 3 || s.logM >= L.BOYD) continue;
    const { mn, mx } = L.circleMinMax(c, 2048);
    found.push({ c, k: s.k, logM: s.logM, mn, mx });
  }
}
found.sort((a, b) => a.logM - b.logM);
console.log('A with 1..3 roots outside, none on circle, log M(A) < 0.42180, coeffs in [-' + CB + ',' + CB + '], deg <= ' + D + ':', found.length);
const seen = new Set();
for (const f of found) { const key = f.c.join(','); if (seen.has(key)) continue; seen.add(key);
  console.log(`outside=${f.k} logM=${f.logM.toFixed(5)} M=${Math.exp(f.logM).toFixed(5)} min|A|=${f.mn.toFixed(4)} max|A|=${f.mx.toFixed(4)}  A=[${f.c}]`); }
