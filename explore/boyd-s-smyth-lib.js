// boyd-s-smyth-lib.js — shared numerics for BOYD-S-SMYTH.md (roots, measure, counts). Self-contained.
'use strict';
const TH0 = (() => { let a = 1, b = 2; for (let i = 0; i < 200; i++) { const c = (a + b) / 2; if (c * c * c - c - 1 > 0) b = c; else a = c; } return (a + b) / 2; })();
const LT = Math.log(TH0), BOYD = 1.5 * LT;
// Aberth–Ehrlich; c = coefficients highest degree first, monic.
function roots(c) {
  const n = c.length - 1; const z = [];
  let rad = 0; for (let i = 1; i <= n; i++) rad = Math.max(rad, Math.pow(Math.abs(c[i]), 1 / i)); rad = Math.max(rad, 1) * 1.1;
  for (let i = 0; i < n; i++) { const t = 2 * Math.PI * i / n + 0.4; z.push([rad * Math.cos(t), rad * Math.sin(t)]); }
  for (let it = 0; it < 2000; it++) {
    let maxd = 0;
    for (let i = 0; i < n; i++) {
      let pr = 1, pi = 0, dr = 0, di = 0; const [x, y] = z[i];
      for (let k = 1; k <= n; k++) { const ndr = dr * x - di * y + pr, ndi = dr * y + di * x + pi; dr = ndr; di = ndi; const npr = pr * x - pi * y + c[k], npi = pr * y + pi * x; pr = npr; pi = npi; }
      const dd = dr * dr + di * di; if (dd === 0) continue; const Nr = (pr * dr + pi * di) / dd, Ni = (pi * dr - pr * di) / dd;
      let sr = 0, si = 0; for (let j = 0; j < n; j++) if (j !== i) { const ar = x - z[j][0], ai = y - z[j][1], aa = ar * ar + ai * ai; sr += ar / aa; si -= ai / aa; }
      const qr = 1 - (Nr * sr - Ni * si), qi = -(Nr * si + Ni * sr), qq = qr * qr + qi * qi;
      const wr = (Nr * qr + Ni * qi) / qq, wi = (Ni * qr - Nr * qi) / qq;
      z[i] = [x - wr, y - wi]; maxd = Math.max(maxd, Math.hypot(wr, wi));
    }
    if (maxd < 1e-14) break;
  }
  return z;
}
function stats(c, eps = 1e-9) {
  const z = roots(c); let k = 0, j = 0, u = 0, lm = 0, lh = -1e9;
  for (const [x, y] of z) { const r = Math.hypot(x, y); lh = Math.max(lh, Math.log(r));
    if (r > 1 + eps) { k++; lm += Math.log(r); } else if (r < 1 - eps) j++; else u++; }
  return { n: c.length - 1, k, j, u, logM: lm + Math.log(Math.abs(c[0])), t: (c.length - 1) * lh, z };
}
// |A(e^{it})| min and max on a grid; A highest-first
function circleMinMax(c, N = 4096) { let mn = 1e9, mx = 0;
  for (let s = 0; s < N; s++) { const t = 2 * Math.PI * s / N; let re = 0, im = 0; const cr = Math.cos(t), ci = Math.sin(t);
    for (const a of c) { const nr = re * cr - im * ci + a, ni = re * ci + im * cr; re = nr; im = ni; }
    const m = Math.hypot(re, im); mn = Math.min(mn, m); mx = Math.max(mx, m); }
  return { mn, mx }; }
const isRecip = c => { const n = c.length - 1; let p = true, m = true; for (let i = 0; i <= n; i++) { if (c[i] !== c[n - i]) p = false; if (c[i] !== -c[n - i]) m = false; } return p || m; };
module.exports = { TH0, LT, BOYD, roots, stats, circleMinMax, isRecip };
