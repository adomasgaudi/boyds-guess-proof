// E2: enumerate monic P, coefficients in {-1,0,1}, P(0)=+-1 (mod x->-x and P->+-), Res(P,P*) != 0.
// For each: t = n log house, sigma = s/n, |Res|, He slack. Report the smallest t per sigma-bin, and the
// polynomials with sigma > 2/3 (the regime Smyth does not settle).
'use strict';
const L = require('./boyd-he-lib.js');
const maxDeg = +process.argv[2] || 10;
const bins = {}; const hi = [];
for (let n = 2; n <= maxDeg; n++) {
  const tot = Math.pow(3, n - 1);
  for (let code = 0; code < tot; code++) for (const c0 of [1, -1]) {
    const p = [1]; let x = code; for (let i = 1; i < n; i++) { p.push((x % 3) - 1); x = Math.floor(x / 3); } p.push(c0);
    // skip mirror x -> -x duplicates: keep if first nonzero odd-position coefficient sign rule (cheap: keep all, n small)
    const res = L.heRes(p); if (res === 0n) continue;
    const I = L.info(p); const lr = L.logBig(res);
    const slack = L.heRHS(I.r, n) - lr;
    const b = Math.min(9, Math.floor(I.sigma * 10)); const key = b;
    if (!bins[key] || I.t < bins[key].t) bins[key] = { t: I.t, p: p.join(','), s: I.s, n, res: res.toString(), slack };
    if (I.sigma > 2 / 3 + 1e-9 && I.t < 0.62) hi.push({ t: +I.t.toFixed(5), n, s: I.s, p: p.join(','), res: res.toString(), slackPerN: +(slack / n).toFixed(4) });
  }
}
console.log('min t by sigma bin (sigma in [b/10,(b+1)/10)):');
for (const k of Object.keys(bins).sort()) console.log(k, JSON.stringify(bins[k]));
hi.sort((a, b) => a.t - b.t);
console.log('sigma > 2/3, t < 0.62, smallest 25:'); for (const h of hi.slice(0, 25)) console.log(JSON.stringify(h));
console.log('count sigma>2/3 & t<0.62:', hi.length);
