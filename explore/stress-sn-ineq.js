// stress-sn-ineq.js — try to break Theorem J, Corollary J2 and the hedgehog steps of Theorems D and R
// (explore/SN-ATTEMPT.md) numerically. Part of STRESS-SN.md.
// node stress-sn-ineq.js [random|opt|thm|cross|all]
'use strict';
const L = require('./stress-sn-lib.js');
const { TAU } = L;
const mode = process.argv[2] || 'all';
let seed = 20261208; const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648; };
const gauss = () => Math.sqrt(-2 * Math.log(rnd() + 1e-300)) * Math.cos(TAU * rnd());

// chart from 2N reals: atom gaps and weights via softmax with temperature
function decode(v, N) { const sm = (a, tot) => { const mx = Math.max(...a), e = a.map(t => Math.exp(t - mx)), z = e.reduce((s, t) => s + t); return e.map(t => tot * t / z); };
  const g = sm(v.slice(0, N), TAU), p = sm(v.slice(N), 2); const x = [0]; for (let k = 1; k < N; k++) x.push(x[k - 1] + g[k - 1]); return { x, p }; }
function lens(x, p) { if (x.length === 1) return [4]; return L.chartTips(x, p).V.map(Math.exp); }
function valid(x, p) { for (let k = 1; k < x.length; k++) if (!(x[k] - x[k - 1] > 1e-12)) return false; return TAU - x[x.length - 1] > 1e-12 && p.every(t => t > 1e-14); }

// --- the quantities tested. All are "should be >= 0".
// J2 at integer n with N <= 2n: log(J2bound(a,b,n)) - n log(cap) with cap = 1.
function j2margin(Ls, n) { const s = Ls.slice().sort((a, b) => b - a); if (s.length > 2 * n) return null; const a = s[0], b = s.length > n ? s[n] : 0; return Math.log(L.J2bound(a, b, n)); }
// J at real n: min over lambda of slack with h = L^n
function jmargin(Ls, n) { return L.JcapLogBound(Ls, n); } // log(J bound on cap^n) - log(1)
// Conjecture A (not claimed; reported for calibration): (a^n + b^n)/4 >= cap^n
function conjA(Ls, n) { const s = Ls.slice().sort((a, b) => b - a); if (s.length > 2 * n) return null; const a = s[0], b = s.length > n ? s[n] : 0; return Math.log((a ** n + b ** n) / 4); }

const report = { j2: { v: Infinity }, j: { v: Infinity }, A: { v: Infinity } };
function rec(key, v, info) { if (v !== null && v < report[key].v) report[key] = { v, info }; }

if (mode === 'random' || mode === 'all') {
  console.log('=== random charts (capacity exactly 1): N = 1..20 spikes, clustered and spread weights');
  const nsReal = [0.05, 0.1, 0.25, 0.5, 0.75, 1, 1.5, 2, 2.5, 3, 4, 5, 7, 10, 15, 20];
  let count = 0;
  for (let trial = 0; trial < 6000; trial++) {
    const N = 1 + (trial % 20); const temp = [0.3, 1, 3, 8][trial % 4];
    const v = [...Array(2 * N)].map(() => gauss() * temp);
    if (trial % 7 === 3) for (let k = 0; k < N; k += 2) v[k] -= 12; // near-coinciding directions: tiny arcs
    const { x, p } = decode(v, N); if (!valid(x, p)) continue; const Ls = lens(x, p); count++;
    for (let n = Math.ceil(N / 2); n <= Math.max(N, 2); n++) { rec('j2', j2margin(Ls, n), { N, n, x, p, Ls }); rec('A', conjA(Ls, n), { N, n, Ls }); }
    for (const n of nsReal) rec('j', jmargin(Ls, n), { N, n, x, p, Ls });
  }
  console.log(`${count} random charts.`);
  console.log(`  J2 (n >= N/2): min log-margin ${report.j2.v.toExponential(4)} at N=${report.j2.info.N}, n=${report.j2.info.n}`);
  console.log(`  J  (real n from 0.05 to 20): min slack ${report.j.v.toExponential(4)} at N=${report.j.info.N}, n=${report.j.info.n}`);
  console.log(`  [calibration] Conjecture A: min log-margin ${report.A.v.toExponential(4)} at N=${report.A.info.N}, n=${report.A.info.n}`);
}

// ---- Nelder–Mead (minimise)
function nm(f, x0, iters, step) { const n = x0.length; let P = [x0.slice()]; for (let i = 0; i < n; i++) { const y = x0.slice(); y[i] += step * (1 + 0.3 * gauss()); P.push(y); }
  let V = P.map(f);
  for (let it = 0; it < iters; it++) { const idx = V.map((_, i) => i).sort((a, b) => V[a] - V[b]); P = idx.map(i => P[i]); V = idx.map(i => V[i]);
    const c = Array(n).fill(0); for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) c[j] += P[i][j] / n;
    const r = c.map((t, j) => t + (t - P[n][j])), fr = f(r);
    if (fr < V[0]) { const e = c.map((t, j) => t + 2 * (t - P[n][j])), fe = f(e); if (fe < fr) { P[n] = e; V[n] = fe; } else { P[n] = r; V[n] = fr; } }
    else if (fr < V[n - 1]) { P[n] = r; V[n] = fr; }
    else { const k = c.map((t, j) => t + 0.5 * (P[n][j] - t)), fk = f(k); if (fk < V[n]) { P[n] = k; V[n] = fk; } else { for (let i = 1; i <= n; i++) { P[i] = P[i].map((t, j) => P[0][j] + 0.5 * (t - P[0][j])); V[i] = f(P[i]); } } } }
  let b = 0; for (let i = 1; i <= n; i++) if (V[i] < V[b]) b = i; return { x: P[b], v: V[b] }; }
function minimise(f, dim, restarts, iters) { let best = { v: Infinity };
  for (let r = 0; r < restarts; r++) { let x0 = [...Array(dim)].map(() => gauss() * (r % 3 === 0 ? 0.2 : r % 3 === 1 ? 1 : 3)); let o = { x: x0, v: f(x0) };
    for (let round = 0; round < 5; round++) o = nm(f, o.x, iters, round === 0 ? 0.7 : round < 3 ? 0.15 : 0.03);
    if (o.v < best.v) best = o; } return best; }

if (mode === 'opt' || mode === 'all') {
  console.log('\n=== optimisation: minimise each margin over the chart (all directions, weights, orders)');
  const rows = [];
  const cases = [];
  for (let n = 1; n <= 6; n++) for (const N of [...new Set([n + 1, 2 * n - 1, 2 * n].filter(t => t >= 1 && t <= 2 * n))]) cases.push({ n, N });
  for (const { n, N } of cases) {
    const f = v => { const { x, p } = decode(v, N); if (!valid(x, p)) return 1e9; const g = j2margin(lens(x, p), n); return g === null ? 1e9 : g; };
    const o = minimise(f, 2 * N, n <= 3 ? 10 : 5, 150 * N);
    const { x, p } = decode(o.x, N); const Ls = lens(x, p); const s = Ls.slice().sort((a, b) => b - a);
    rows.push(`J2  n=${n} N=${N}: min log-margin ${o.v.toExponential(4)}   lengths (cap 1) ${s.map(t => t.toFixed(5)).join(' ')}`);
    rec('j2', o.v, { N, n, x, p, Ls }); console.log(rows[rows.length - 1]);
  }
  for (const n of [0.3, 0.5, 1, 2, 3, 4.5]) for (const N of [1, 2, 3, 5, 8]) {
    const f = v => { const { x, p } = decode(v, N); if (!valid(x, p)) return 1e9; return jmargin(lens(x, p), n); };
    const o = minimise(f, 2 * N, 4, 80 * N); const { x, p } = decode(o.x, N); const Ls = lens(x, p);
    console.log(`J   n=${n} N=${N}: min slack ${o.v.toExponential(4)}   lengths ${Ls.map(t => t.toFixed(4)).join(' ')}`);
    rec('j', o.v, { N, n, x, p, Ls }); }
  console.log(`OPT SUMMARY  J2 min ${report.j2.v.toExponential(4)} (n=${report.j2.info.n}, N=${report.j2.info.N});  J min ${report.j.v.toExponential(4)} (n=${report.j.info.n}, N=${report.j.info.N})`);
  require('fs').writeFileSync('stress-sn-worst.json', JSON.stringify(report, null, 1));
}

// ---- the hedgehog steps of Theorems D and R at their thresholds: maximise capacity over directions & order
// bounds B (spike-length caps); chart objective: capacity achievable = min_k B_(k) / L_(k) after sorting both.
function maxCap(B, restarts, iters) { const N = B.length, Bs = B.slice().sort((a, b) => b - a);
  const f = v => { const { x, p } = decode(v, N); if (!valid(x, p)) return 1e9; const s = lens(x, p).sort((a, b) => b - a); let c = Infinity; for (let k = 0; k < N; k++) c = Math.min(c, Bs[k] / s[k]); return -Math.log(c); };
  const o = minimise(f, 2 * N, restarts, iters); return { cap: Math.exp(-o.v), v: o.x }; }
if (mode === 'thm' || mode === 'all') {
  const xs = L.root(L.Dfun, 2.0001, 3), xr = L.root(L.Drfun, 2.0001, 6);
  console.log('\n=== Theorem D step: n spikes <= R^4, n spikes <= R^2 with R^{4n} = x* ; claim: every such hedgehog has cap < 1 (cap^n reported)');
  for (let n = 1; n <= 5; n++) { const R4 = Math.pow(xs, 1 / n), B = [...Array(n)].map(() => R4).concat([...Array(n)].map(() => Math.sqrt(R4)));
    const o = maxCap(B, n <= 3 ? 8 : 4, 200 * n); console.log(`n=${n}: max cap^n = ${Math.pow(o.cap, n).toFixed(9)}   (Conjecture A value (x*+sqrt x*)/4 = ${((xs + Math.sqrt(xs)) / 4).toFixed(9)}; J2 bound ${L.J2bound(R4, Math.sqrt(R4), n).toFixed(9)})`); }
  console.log('\n=== Theorem R step: k spikes <= R^4, k <= R^2, 2(n-2k) spikes <= 1, R^{4n} = x_r*; claim: cap < 1');
  for (const [n, k] of [[2, 1], [3, 1], [4, 1], [4, 2], [5, 1], [5, 2], [6, 1], [6, 2], [6, 3], [8, 1]]) {
    const R4 = Math.pow(xr, 1 / n); const B = [...Array(k)].map(() => R4).concat([...Array(k)].map(() => Math.sqrt(R4)), [...Array(2 * (n - 2 * k))].map(() => 1));
    const o = maxCap(B, B.length <= 6 ? 6 : 3, 120 * B.length); console.log(`n=${n} k=${k} (${B.length} spikes): max cap^n = ${Math.pow(o.cap, n).toFixed(9)}`); }
  // the same with R pushed up to find where cap^n reaches 1 (the true threshold of the hedgehog step for that (n,k))
}

if (mode === 'cross' || mode === 'all') {
  console.log('\n=== cross-check of worst configurations: chart lengths -> geometry -> capacity by (A) conformal-map inverse and (B) boundary elements');
  const w = JSON.parse(require('fs').readFileSync('stress-sn-worst.json', 'utf8'));
  for (const key of ['j2', 'j']) { const { x, p, Ls } = w[key].info; const { U } = L.chartTips(x, p); const dirs = L.chartDirs(x, p, U);
    const A = L.capGeom(dirs, Ls); const B1 = L.capBEM(dirs, Ls, 40), B2 = L.capBEM(dirs, Ls, 80), B3 = L.capBEM(dirs, Ls, 160);
    console.log(`${key}: chart cap 1; inverse map ${A.cap.toFixed(13)} (resid ${A.resid.toExponential(1)}); BEM M=40,80,160: ${B1.toFixed(7)} ${B2.toFixed(7)} ${B3.toFixed(7)}; Richardson ${(B3 + (B3 - B2) ** 2 / ((B2 - B1) - (B3 - B2))).toFixed(7)}`); }
}
