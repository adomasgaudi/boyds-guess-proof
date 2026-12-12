// dubex-fable-claimE.js -- test of the "energy claim" E:
//   for every positive measure mu on 4 rays (rays 0,1 type a; rays 2,3 type b),
//   Q(mu) = 2 I(mu) - I(sigma) >= 0,  sigma = push-forward by x -> +|x|^2 (a) / -|x|^2 (b).
// Discretisation: piecewise-constant densities in t = log r on cells of width h.
// Then minimise w^T K w over the simplex (projected gradient, random starts).
// usage: node dubex-fable-claimE.js [nconfig] [seed]
'use strict';
const { symbolN, eigSym } = require('./dubex-fable-lib.js');

function kern(type, ang) { // returns function of tau
  if (type === 'ray') return (t) => { const a = Math.abs(t); return -Math.log(Math.tanh(a / 2)); };
  if (type === 'same') { const c = 2 * Math.cos(ang); return (t) => Math.log(Math.abs(2 * Math.sinh(t))) - Math.log(2 * Math.cosh(t) - c); };
  const c = 2 * Math.cos(ang); return (t) => Math.log(2 * Math.cosh(t)) - Math.log(2 * Math.cosh(t) - c);
}
// Gauss-Legendre nodes
function gl(n) { const x = [], w = []; for (let i = 0; i < n; i++) { let z = Math.cos(Math.PI * (i + 0.75) / (n + 0.5)), pp; for (let it = 0; it < 100; it++) { let p1 = 1, p2 = 0; for (let j = 0; j < n; j++) { const p3 = p2; p2 = p1; p1 = ((2 * j + 1) * z * p2 - j * p3) / (j + 1); } pp = n * (z * p1 - p2) / (z * z - 1); const dz = p1 / pp; z -= dz; if (Math.abs(dz) < 1e-15) break; } x.push(z); w.push(2 / ((1 - z * z) * pp * pp)); } return { x, w }; }
const G = gl(40);
// integral of f on [A,B] with endpoint smoothing (handles log singularities at endpoints)
function integ(f, A, B) { let s = 0; for (let i = 0; i < G.x.length; i++) { const y = 0.5 * (G.x[i] + 1); const phi = y * y * y * (10 - 15 * y + 6 * y * y), dphi = 30 * y * y * (1 - y) * (1 - y); const v = f(A + (B - A) * phi); s += G.w[i] * 0.5 * dphi * v; } return s * (B - A); }
// cell average: (1/h) int k(tau) (1-|tau-D|/h)+ dtau
function cellAvg(k, D, h) { return (integ((t) => k(t) * (1 - (D - t) / h), D - h, D) + integ((t) => k(t) * (1 - (t - D) / h), D, D + h)) / h; }

function buildK(th, m, h) { // th: 4 angles, cells i=-m..m
  const n = 2 * m + 1, T = [0, 0, 1, 1], tot = 4 * n;
  const K = new Float64Array(tot * tot);
  for (let j = 0; j < 4; j++) for (let l = j; l < 4; l++) {
    let k; if (j === l) k = kern('ray'); else { let g = Math.abs(th[j] - th[l]) % (2 * Math.PI); k = kern(T[j] === T[l] ? 'same' : 'diff', g); }
    const tab = []; for (let d = 0; d <= 2 * m; d++) tab.push(cellAvg(k, d * h, h));
    for (let i = 0; i < n; i++) for (let i2 = 0; i2 < n; i2++) { const v = tab[Math.abs(i - i2)]; K[(j * n + i) * tot + (l * n + i2)] = v; K[(l * n + i2) * tot + (j * n + i)] = v; }
  }
  return { K, tot, n };
}
function projSimplex(v) { const n = v.length, u = Array.from(v).sort((a, b) => b - a); let css = 0, rho = 0, th = 0; for (let i = 0; i < n; i++) { css += u[i]; const t = (css - 1) / (i + 1); if (u[i] - t > 0) { rho = i; th = t; } } for (let i = 0; i < n; i++) v[i] = Math.max(v[i] - th, 0); return v; }
function quad(K, tot, w, g) { let q = 0; for (let i = 0; i < tot; i++) { let s = 0; const r = i * tot; for (let j = 0; j < tot; j++) s += K[r + j] * w[j]; if (g) g[i] = 2 * s; q += w[i] * s; } return q; }
function minimise(K, tot, rnd, starts) {
  let L = 0; for (let i = 0; i < tot; i++) { let s = 0; for (let j = 0; j < tot; j++) s += Math.abs(K[i * tot + j]); L = Math.max(L, s); }
  let best = Infinity, bw = null; const g = new Float64Array(tot);
  for (let s = 0; s < starts; s++) {
    let w = new Float64Array(tot); const sparse = rnd() < 0.5;
    for (let i = 0; i < tot; i++) w[i] = sparse ? (rnd() < 0.05 ? rnd() : 0) : rnd(); projSimplex(w);
    let q = quad(K, tot, w, g);
    for (let it = 0; it < 4000; it++) { const w2 = new Float64Array(tot); for (let i = 0; i < tot; i++) w2[i] = w[i] - g[i] / (2 * L) * 1.9; projSimplex(w2); const q2 = quad(K, tot, w2, g); if (Math.abs(q - q2) < 1e-13) { w = w2; q = q2; break; } w = w2; q = q2; }
    if (q < best) { best = q; bw = w; }
  }
  return { best, bw };
}
function rng(seed) { let s = seed >>> 0; return () => { s = (s * 1664525 + 1013904223) >>> 0; return s / 4294967296; }; }

if (require.main === module) {
  const nconf = +(process.argv[2] || 20), seed = +(process.argv[3] || 1); const rnd = rng(seed);
  const m = 8, h = 0.45;
  let worst = Infinity;
  for (let c = 0; c < nconf; c++) {
    let th;
    const mode = c % 4;
    if (c === 0) th = [0, Math.PI, Math.PI / 2, 3 * Math.PI / 2];
    else if (mode === 1) { const e = 0.3; th = [0, Math.PI + e * (rnd() - .5), Math.PI / 2 + e * (rnd() - .5), 3 * Math.PI / 2 + e * (rnd() - .5)]; }
    else if (mode === 2) th = [0, Math.PI, 2 * Math.PI * rnd(), 2 * Math.PI * rnd()];
    else th = [0, 2 * Math.PI * rnd(), 2 * Math.PI * rnd(), 2 * Math.PI * rnd()];
    const { K, tot, n } = buildK(th, m, h);
    const r = minimise(K, tot, rnd, 6);
    // minimal eigenvalue of symbol over x
    let minEig = Infinity; for (let x = 0.02; x < 12; x *= 1.15) minEig = Math.min(minEig, eigSym(symbolN(th, x))[0]);
    worst = Math.min(worst, r.best);
    const mass = [0, 0, 0, 0]; for (let j = 0; j < 4; j++) for (let i = 0; i < n; i++) mass[j] += r.bw[j * n + i];
    console.log(`cfg ${c} th/pi=[${th.map(t => (t / Math.PI).toFixed(3)).join(', ')}]  min Q = ${r.best.toExponential(3)}  masses=[${mass.map(v => v.toFixed(3)).join(',')}]  min eig symbol = ${minEig.toExponential(2)}`);
  }
  console.log('worst min Q =', worst);
}
module.exports = { buildK, minimise, rng, kern, cellAvg };
