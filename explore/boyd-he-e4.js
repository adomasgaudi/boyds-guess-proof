// E4: (a) the He-Jensen sigma-refinement tau(sigma); (b) the obstruction model; (c) mod-2 lemma on data.
'use strict';
const L = require('./boyd-he-lib.js');
const LN2 = Math.LN2, th0 = 1.324717957244746, lt0 = Math.log(th0);
// (a) F(t,sigma) = sigma log(e^{2t}-1) + (1-sigma) log(1 - e^{-2t sigma/(1-sigma)}) >= 0 ; tau = least t
const F = (t, s) => s * Math.log(Math.expm1(2 * t)) + (1 - s) * Math.log(-Math.expm1(-2 * t * s / (1 - s)));
const tau = s => { let a = LN2 / 2, b = 2; for (let i = 0; i < 200; i++) { const c = (a + b) / 2; if (F(c, s) >= 0) b = c; else a = c; } return b; };
console.log('(a) sigma, tau(sigma) [He+Jensen], log(theta0)/sigma [Smyth], best of the two');
for (const s of [0.5, 2 / 3, 0.75, 0.8, 0.8114, 0.85, 0.9, 0.95, 0.99]) { const a = tau(s), b = lt0 / s; console.log(s.toFixed(4), a.toFixed(6), b.toFixed(6), Math.max(a, b).toFixed(6)); }
console.log('threshold sigma where Smyth = (log2)/2:', (2 * lt0 / LN2).toFixed(5));
// Minkowski-q variant: t >= log(1+q^{1/sigma})/(2q), q integer
for (const s of [0.4, 0.5, 0.6, 2 / 3, 0.8]) { let best = 0, bq = 1; for (let q = 1; q <= 20; q++) { const v = Math.log(1 + Math.pow(q, 1 / s)) / (2 * q); if (v > best) { best = v; bq = q; } } console.log(`  q-block, sigma=${s.toFixed(3)}: best ${best.toFixed(5)} at q=${bq}`); }
// (b) model: n-1 points R*w^j (w = e^{2 pi i/(n-1)}, rotated by phi), one point b = R^{-(n-1)} (real). Choose R with |prod_{j,k}(1 - z_j conj z_k)| = 1.
function model(n, R, phi) { const z = []; for (let j = 0; j < n - 1; j++) { const a = 2 * Math.PI * j / (n - 1) + phi; z.push([R * Math.cos(a), R * Math.sin(a)]); } z.push([Math.pow(R, -(n - 1)), 0]); return z; }
function logResC(z) { let s = 0; for (const a of z) for (const b of z) { const re = 1 - (a[0] * b[0] + a[1] * b[1]), im = -(a[1] * b[0] - a[0] * b[1]); s += 0.5 * Math.log(re * re + im * im); } return s; }
console.log('(b) model: n, t = n log R, log|Res_model| (=0 by choice of R), slack of He (I_N) with det>=q^n for q=1..4, M, p1 = sum of points');
for (const n of [10, 20, 50, 100, 200]) { const phi = 0.3;
  let a = 1, b = Math.pow(4, 1 / (n - 1)); for (let i = 0; i < 200; i++) { const c = (a + b) / 2; if (logResC(model(n, c, phi)) < 0) a = c; else b = c; }
  const R = b, z = model(n, R, phi), lr = logResC(z), r = z.map(L.abs);
  const sl = [1, 2, 3, 4].map(q => (L.heRHS(r, q * n) - lr - n * Math.log(q)).toFixed(3));
  const p1 = z.reduce((s, v) => [s[0] + v[0], s[1] + v[1]], [0, 0]);
  console.log(n, (n * Math.log(R)).toFixed(5), lr.toExponential(2), sl.join(' '), 'M=' + Math.pow(R, n - 1).toFixed(4), 'p1=' + p1[0].toFixed(4) + (p1[1] >= 0 ? '+' : '') + p1[1].toFixed(4) + 'i'); }
// (c) mod-2 self-reciprocal: P-bar = P*-bar over F2 => |Res| >= 2^n. Check on all {-1,0,1} polys deg<=10 with Res != 0
let cnt = 0, minT = 9, viol = 0;
for (let n = 2; n <= 10; n++) { const tot = Math.pow(3, n - 1);
  for (let code = 0; code < tot; code++) for (const c0 of [1, -1]) { const p = [1]; let x = code; for (let i = 1; i < n; i++) { p.push((x % 3) - 1); x = Math.floor(x / 3); } p.push(c0);
    const pr = L.rev(p); if (!p.every((v, i) => ((v - pr[i]) % 2 + 2) % 2 === 0)) continue;
    const res = L.heRes(p); if (res === 0n) continue; cnt++;
    const ar = res < 0n ? -res : res; if (ar < (1n << BigInt(n))) viol++;
    const I = L.info(p); if (I.t < minT) minT = I.t; } }
console.log(`(c) mod-2 self-reciprocal polys with Res!=0: ${cnt}; |Res|<2^n violations: ${viol}; min t = ${minT.toFixed(5)} (claim >= log3/2 = ${(Math.log(3) / 2).toFixed(5)})`);
