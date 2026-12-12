// DUBININ-EXERCISE: independent numerical attacks on each lemma of DUBININ-EXERCISE.md.
'use strict';
const { hs, arcMax, logH } = require('./dubinin-ex-chart.js');
const { innerRadius } = require('./dubinin-ex-condenser.js');
const { capByChart } = require('./dubinin-ex-crosscheck.js');
const PI = Math.PI, TAU = 2 * PI;
let seed = 2026; const rnd = () => (seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648;
const randSimplex = (n, tot) => { const e = [...Array(n)].map(() => -Math.log(rnd() + 1e-15)); const s = e.reduce((a, b) => a + b); return e.map(v => v * tot / s); };
// --- Lemma S (squaring map): chart (2x, q) has capacity 1 and its arc maxima equal max over pieces of H(u)H(u+pi)
{ let worst = 0;
  for (let t = 0; t < 200; t++) { const g = randSimplex(4, TAU), q = randSimplex(4, 4); const x = [0, g[0], g[0] + g[1], g[0] + g[1] + g[2]];
    // K2 chart points y = 2x mod 2pi, sorted, weights carried along
    const pts = x.map((v, j) => ({ y: (2 * v) % TAU, q: q[j] })).sort((a, b) => a.y - b.y); const y = pts.map(p => p.y), q2 = pts.map(p => p.q);
    const h2 = hs(y, q2); // arc maxima of H2(v) = prod |e^{iv} - e^{i y_j}|^{q_j}
    // direct: for v on arc k of K2, H2(v) = H(v/2) H(v/2 + pi); maximise by dense sampling
    for (let k = 0; k < 4; k++) { const a = y[k], b = k < 3 ? y[k + 1] : y[0] + TAU; let best = -Infinity;
      for (let i = 1; i < 4000; i++) { const v = a + (b - a) * i / 4000; best = Math.max(best, logH(x, q, v / 2) + logH(x, q, v / 2 + PI)); }
      worst = Math.max(worst, Math.abs(Math.exp(best) / h2[k] - 1)); } }
  console.log(`Lemma S: max relative gap between K2 arc maxima and max of H(u)H(u+pi) over 200 random charts: ${worst.toExponential(2)} (dense sampling error ~1e-6 expected)`); }
// --- Prop 3: antipodal charts, random weights: L1L3 + L2L4 >= 4 and h_(1)+h_(3) >= 4
{ let w1 = Infinity, w2 = Infinity;
  for (let t = 0; t < 20000; t++) { const a = rnd() * PI, q = randSimplex(4, 4); const x = [0, a, PI, PI + a]; const h = hs(x, q, 24); const L = h.map(Math.sqrt);
    w1 = Math.min(w1, L[0] * L[2] + L[1] * L[3]); const s = [...h].sort((p, r) => r - p); w2 = Math.min(w2, s[0] + s[2]); }
  console.log(`Prop 3 (antipodal charts, 20000 random): min of L1L3+L2L4 = ${w1.toFixed(8)} (claim >= 4), min of h(1)+h(3) = ${w2.toFixed(8)} (claim >= 4)`); }
// --- Prop 3 is not vacuous for the exercise's own lengths? count antipodal charts with h1=h3, h2=h4 that are NOT Z2-symmetric (q1!=q3)
{ const { nelder } = require('./dubinin-ex-chart.js'); let maxAsym = 0;
  for (let t = 0; t < 40; t++) { const a0 = 0.3 + 2.5 * rnd(); const f = p => { const q = [p[0], p[1], p[2], 4 - p[0] - p[1] - p[2]]; if (q.some(v => v <= 0.02)) return 1e9; const h = hs([0, a0, PI, PI + a0], q, 24); return (h[0] - h[2]) ** 2 + (h[1] - h[3]) ** 2; };
    const r = nelder(f, randSimplex(4, 4).slice(0, 3), 800, 0.3); if (r.f < 1e-16) { const q = [...r.p, 4 - r.p[0] - r.p[1] - r.p[2]]; maxAsym = Math.max(maxAsym, Math.abs(q[0] - q[2]), Math.abs(q[1] - q[3])); } }
  console.log(`Prop 3 vs Z2 symmetry: among antipodal charts with h1=h3, h2=h4 found by search, max |q1-q3|,|q2-q4| = ${maxAsym.toExponential(2)} (0 means: inside the exercise's own family the antipodal charts are exactly the Z2-symmetric ones)`); }
// --- Prop 2: convexity in q of log h_k (fixed x): midpoint test
{ let worst = Infinity;
  for (let t = 0; t < 3000; t++) { const g = randSimplex(4, TAU), x = [0, g[0], g[0] + g[1], g[0] + g[1] + g[2]]; const q1 = randSimplex(4, 4), q2 = randSimplex(4, 4), qm = q1.map((v, i) => (v + q2[i]) / 2);
    const a = hs(x, q1), b = hs(x, q2), m = hs(x, qm); for (let k = 0; k < 4; k++) worst = Math.min(worst, (Math.log(a[k]) + Math.log(b[k])) / 2 - Math.log(m[k])); }
  console.log(`Prop 2: min over 3000 random pairs of [ (log h(q1)+log h(q2))/2 - log h((q1+q2)/2) ] = ${worst.toExponential(2)} (claim >= 0)`); }
// --- Equal-length case (Dubinin, b = a): sorted form says d^2 <= a^2/2: regular star equality; random hedgehogs below
{ let worst = Infinity; for (let t = 0; t < 4000; t++) { const g = randSimplex(4, TAU), q = randSimplex(4, 4); const h = hs([0, g[0], g[0] + g[1], g[0] + g[1] + g[2]], q, 24); worst = Math.min(worst, Math.max(...h)); }
  console.log(`Dubinin (equal lengths) in chart form: min over 4000 random charts of max_k h_k = ${worst.toFixed(6)} (claim >= 2)`); }
// --- condenser version, equal lengths and b -> 0 ends, by BEM (alternating vs random directions)
{ for (const [sa, sb] of [[0.4, 0.4], [0.3, 0.999], [0.05, 0.98]]) { const alt = innerRadius([0, 1, 2, 3].map(k => ({ th: k * PI / 2, s: k % 2 ? sb : sa })), 120); let worst = Infinity;
    for (let t = 0; t < 60; t++) { const th = [0, rnd() * TAU, rnd() * TAU, rnd() * TAU]; const r = innerRadius(th.map((v, k) => ({ th: v, s: k % 2 ? sb : sa })).filter(z => z.s < 1), 120); worst = Math.min(worst, r / alt - 1); }
    console.log(`condenser sa=${sa} sb=${sb}: min over 60 random direction sets of r(E)/r(E*) - 1 = ${worst.toExponential(2)} (claim >= 0)`); } }
