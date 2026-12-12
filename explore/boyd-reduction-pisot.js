// boyd-reduction-pisot.js — the j = 1 case (Theorem 2 of BOYD-REDUCTION.md): alpha non-reciprocal unit with exactly one
// conjugate inside the unit disc <=> 1/alpha is conjugate to ±(a Pisot unit gamma), M(alpha) = gamma.
// Theorem 2 needs, for each Pisot number gamma < theta0^{3/2} (the five smallest, Dufresnoy–Pisot, list as on Wikipedia
// "Pisot–Vijayaraghavan number", Small Pisot numbers), log gamma >= (3/2)((n-1)/n) log theta0, n = deg gamma.
// Also prints the direct value n*log house(1/gamma-conjugates) for each, as a cross-check.
'use strict';
const roots = c => { // Aberth, monic, highest first
  const n = c.length - 1; let z = []; for (let i = 0; i < n; i++) { const t = 2 * Math.PI * i / n + 0.4; z.push([2 * Math.cos(t), 2 * Math.sin(t)]); }
  for (let it = 0; it < 2000; it++) { let md = 0; for (let i = 0; i < n; i++) { let pr = 1, pi = 0, dr = 0, di = 0; const [x, y] = z[i];
    for (let k = 1; k <= n; k++) { const a = dr * x - di * y + pr, b = dr * y + di * x + pi; dr = a; di = b; const e = pr * x - pi * y + c[k], f = pr * y + pi * x; pr = e; pi = f; }
    const dd = dr * dr + di * di, Nr = (pr * dr + pi * di) / dd, Ni = (pi * dr - pr * di) / dd; let sr = 0, si = 0;
    for (let j = 0; j < n; j++) if (j !== i) { const ar = x - z[j][0], ai = y - z[j][1], aa = ar * ar + ai * ai; sr += ar / aa; si -= ai / aa; }
    const qr = 1 - (Nr * sr - Ni * si), qi = -(Nr * si + Ni * sr), qq = qr * qr + qi * qi, wr = (Nr * qr + Ni * qi) / qq, wi = (Ni * qr - Nr * qi) / qq;
    z[i] = [x - wr, y - wi]; md = Math.max(md, Math.hypot(wr, wi)); } if (md < 1e-16) break; }
  return z.map(([x, y]) => Math.hypot(x, y)); };
let a = 1, b = 2; for (let i = 0; i < 200; i++) { const c = (a + b) / 2; if (c * c * c - c - 1 > 0) b = c; else a = c; }
const TH0 = (a + b) / 2, LT = Math.log(TH0), BOYD = 1.5 * LT;
const list = [['x^3-x-1', [1, 0, -1, -1]], ['x^4-x^3-1', [1, -1, 0, 0, -1]], ['x^5-x^4-x^3+x^2-1', [1, -1, -1, 1, 0, -1]],
  ['x^3-x^2-1', [1, -1, 0, -1]], ['x^6-x^5-x^4+x^2-1', [1, -1, -1, 0, 1, 0, -1]], ['x^5-x^3-x^2-x-1 (6th, above the cut)', [1, 0, -1, -1, -1, -1]]];
console.log(`theta0^(3/2) = ${Math.exp(BOYD).toFixed(6)}`);
for (const [name, c] of list) { const n = c.length - 1, r = roots(c).sort((p, q) => q - p), g = r[0], out = r.filter(x => x > 1 + 1e-12).length;
  const need = BOYD * (n - 1) / n, have = Math.log(g), vDirect = n * Math.log(1 / r[n - 1]);
  console.log(`${name}: n=${n} gamma=${g.toFixed(8)} roots outside=${out} (Pisot: ${out === 1}) unit=${Math.abs(c[n]) === 1}  need log gamma >= ${need.toFixed(5)}, have ${have.toFixed(5)} -> ${have >= need - 1e-12 ? 'OK' : 'FAIL'};  direct n*log house(alpha) = ${vDirect.toFixed(6)} (bound via M: ${(n / (n - 1) * have).toFixed(6)})`); }
// Slack of He's inequality at the extremal cubic x^3 + x^2 - 1 (n = 3): |Res(P,P*)| = prod_{j,k}|1 - a_j a_k| (an integer >= 1)
// against He's upper bound prod_j |1 - |a_j|^{2n}|. If He's route were sharp at Boyd's extremal, the bound would be ~1.
{ const c = [1, 1, 0, -1], n = 3; // complex roots: solve numerically
  const P = z => [z[0] ** 3 - 3 * z[0] * z[1] ** 2 + z[0] ** 2 - z[1] ** 2 - 1, 3 * z[0] ** 2 * z[1] - z[1] ** 3 + 2 * z[0] * z[1]];
  let r = 0.75; for (let i = 0; i < 200; i++) r -= (r ** 3 + r * r - 1) / (3 * r * r + 2 * r);
  // other roots: z^2 + (1 + r) z + r(1 + r) = 0  (deflation: x^3+x^2-1 = (x - r)(x^2 + (1+r)x + (r^2+r)))
  const B = 1 + r, C = r * r + r, disc = B * B - 4 * C, re = -B / 2, im = Math.sqrt(-disc) / 2;
  const A = [[r, 0], [re, im], [re, -im]]; const mul = (a, b) => [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]];
  let res = 1; for (const a of A) for (const b of A) { const p = mul(a, b); res *= Math.hypot(1 - p[0], -p[1]); }
  let he = 1; for (const a of A) he *= Math.abs(1 - Math.hypot(...a) ** (2 * n));
  console.log(`x^3+x^2-1: |Res(P,P*)| = ${res.toFixed(6)}; He's bound prod|1-|a|^6| = ${he.toFixed(6)}; ratio ${(he / res).toFixed(4)} (He's route has slack at the extremal)`);
  console.log(`  Smyth + house^k >= M at the cubic: k=2, M=theta0 -> (n/k) log M = ${(1.5 * LT).toFixed(6)} = BOYD: both steps are equalities`); }
