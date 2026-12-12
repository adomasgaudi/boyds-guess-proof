// dubex-fable-copos.js -- test: is the 4x4 matrix
//    M_s(theta) = [ theta_s(th_j - th_l) ] - Theta*_s
// copositive for every s > 0 and all directions th_0..th_3 (rays 0,1 type a; 2,3 type b)?
// theta_s(g) = sum_m exp(-m^2 s) cos(m g)  (heat kernel on the circle, up to 2pi)
// Theta* = [[(A+B)/2 J, C J],[C J, (A+B)/2 J]],  A=theta(0), B=theta(pi), C=theta(pi/2).
// Exact minimum of v^T M v on the simplex via KKT on every face.
// usage: node dubex-fable-copos.js [nrandom] [seed]
'use strict';
function theta(s, g) {
  g = ((g % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI);
  if (s > 1) { let t = 1; for (let m = 1; m < 40; m++) { const e = Math.exp(-m * m * s); if (e < 1e-18) break; t += 2 * e * Math.cos(m * g); } return t; }
  let t = 0; for (let k = -6; k <= 6; k++) { const d = g - 2 * Math.PI * k; t += Math.exp(-d * d / (4 * s)); } return Math.sqrt(Math.PI / s) * t;
}
function solve(A, b) { const n = b.length; const M = A.map((r, i) => r.concat([b[i]])); for (let c = 0; c < n; c++) { let p = c; for (let r = c + 1; r < n; r++) if (Math.abs(M[r][c]) > Math.abs(M[p][c])) p = r; if (Math.abs(M[p][c]) < 1e-14) return null; [M[c], M[p]] = [M[p], M[c]]; for (let r = 0; r < n; r++) if (r !== c) { const f = M[r][c] / M[c][c]; for (let k = c; k <= n; k++) M[r][k] -= f * M[c][k]; } } return M.map((r, i) => r[n] / r[i]); }
function minSimplex(M) { // min of v^T M v over the simplex, exact up to degenerate faces
  const n = M.length; let best = Infinity, bv = null;
  for (let S = 1; S < (1 << n); S++) { const idx = []; for (let i = 0; i < n; i++) if (S >> i & 1) idx.push(i);
    const A = idx.map(i => idx.map(j => M[i][j])); const y = solve(A, idx.map(() => 1)); if (!y) continue;
    const sum = y.reduce((a, b) => a + b, 0); if (Math.abs(sum) < 1e-300) continue; const v = y.map(t => t / sum); if (v.some(t => t < -1e-12)) continue;
    const val = 1 / sum; if (val < best) { best = val; bv = idx.map((i, k) => [i, v[k]]); } }
  return { best, bv };
}
function Mmat(s, th) {
  const A = theta(s, 0), B = theta(s, Math.PI), C = theta(s, Math.PI / 2), T = [0, 0, 1, 1]; const M = [];
  for (let j = 0; j < 4; j++) { M.push([]); for (let l = 0; l < 4; l++) M[j].push(theta(s, th[j] - th[l]) - (T[j] === T[l] ? (A + B) / 2 : C)); }
  return M;
}
function rng(seed) { let s = seed >>> 0; return () => { s = (s * 1664525 + 1013904223) >>> 0; return s / 4294967296; }; }
if (require.main === module) {
  const nr = +(process.argv[2] || 200000), rnd = rng(+(process.argv[3] || 7));
  let worst = { rel: Infinity };
  for (let c = 0; c < nr; c++) {
    let th; const mode = c % 3;
    if (mode === 0) th = [0, 2 * Math.PI * rnd(), 2 * Math.PI * rnd(), 2 * Math.PI * rnd()];
    else if (mode === 1) { const e = Math.pow(10, -3 * rnd()); th = [0, Math.PI + e * (rnd() - .5), Math.PI / 2 + e * (rnd() - .5), 1.5 * Math.PI + e * (rnd() - .5)]; }
    else { const e = Math.pow(10, -3 * rnd()); th = [0, Math.PI / 2 + e * (rnd() - .5), Math.PI + e * (rnd() - .5), 1.5 * Math.PI + e * (rnd() - .5)]; }
    const s = Math.exp(Math.log(0.003) + rnd() * Math.log(8 / 0.003));
    const M = Mmat(s, th); const r = minSimplex(M); const rel = r.best / (M[0][0]);
    if (rel < worst.rel) worst = { rel, s, th: th.map(t => t / Math.PI), bv: r.bv, abs: r.best };
  }
  console.log('worst (min v^T M v on simplex)/M_00 over', nr, 'samples:'); console.log(JSON.stringify(worst, null, 1));
}
module.exports = { theta, Mmat, minSimplex, rng };
