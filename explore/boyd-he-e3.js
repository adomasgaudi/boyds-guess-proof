// E3: the high-sigma regime (sigma = s/n >= 0.75, few conjugates inside the circle).
// Enumerate monic, coefficients {-1,0,1}, P(0)=+-1, degree n; keep sigma>=0.75 and Res(P,P*)!=0.
// Record t = n log house, r = n - s, |Res|, and the "He margin" t - (log 2)/2. Print smallest t per (n, r).
'use strict';
const L = require('./boyd-he-lib.js');
const maxDeg = +process.argv[2] || 12, minDeg = +process.argv[3] || 4;
const best = {};
for (let n = minDeg; n <= maxDeg; n++) {
  const tot = Math.pow(3, n - 1);
  for (let code = 0; code < tot; code++) for (const c0 of [1, -1]) {
    const p = [1]; let x = code; for (let i = 1; i < n; i++) { p.push((x % 3) - 1); x = Math.floor(x / 3); } p.push(c0);
    if (p[1] < 0) continue; // x -> -x symmetry (flips sign of p[1]); keeps one of each pair when p[1] != 0
    const I = L.info(p); if (I.sigma < 0.75) continue;
    if (I.r.some(v => Math.abs(v - 1) < 1e-7)) continue; // circle roots => Res = 0 (reciprocal factor)
    const res = L.heRes(p); if (res === 0n) continue;
    const key = n + ':' + (n - I.s);
    if (!best[key] || I.t < best[key].t) best[key] = { t: +I.t.toFixed(5), p: p.join(','), res: res.toString(), M: +Math.exp(I.logM).toFixed(4) };
  }
  for (const k of Object.keys(best).filter(k => k.startsWith(n + ':'))) console.log(k, JSON.stringify(best[k]));
}
