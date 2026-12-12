// Attack on the box bound of dubinin-ex-cap.js: for random boxes, the bound must not exceed
// max_A h + max_B h at random points of the box with random weights q (Lemma C + box monotonicity).
process.argv[2] = process.argv[2] || 'alt';
const { certificate, boxLower } = require('./dubinin-ex-cap.js'); const { hs } = require('./dubinin-ex-chart.js');
const PI = Math.PI, TAU = 2 * PI; const split = process.argv[2];
const A = split === 'alt' ? [0, 2] : [0, 1], B = split === 'alt' ? [1, 3] : [2, 3];
let seed = 31; const rnd = () => (seed = (seed * 1103515245 + 12345) % 2147483648) / 2147483648;
let viol = 0, tests = 0, minGap = Infinity;
for (let t = 0; t < 150; t++) {
  const e = [rnd(), rnd(), rnd(), rnd()].map(v => -Math.log(v + 1e-9)), s = e.reduce((a, b) => a + b), g = e.map(v => v * TAU / s);
  const w = 0.05 * rnd(); const lo = g.slice(0, 3).map(v => v - w / 2), hi = g.slice(0, 3).map(v => v + w / 2);
  const c = certificate(g); const bnd = boxLower(c, lo, hi); if (!isFinite(bnd)) continue;
  for (let k = 0; k < 20; k++) { const gg = lo.map((l, i) => l + rnd() * (hi[i] - l)); const g4 = TAU - gg[0] - gg[1] - gg[2]; if (g4 <= 0) continue;
    const x = [0, gg[0], gg[0] + gg[1], gg[0] + gg[1] + gg[2]]; const eq = [rnd(), rnd(), rnd(), rnd()].map(v => -Math.log(v + 1e-9)), sq = eq.reduce((a, b) => a + b), q = eq.map(v => 4 * v / sq);
    const h = hs(x, q); const G = Math.max(h[A[0]], h[A[1]]) + Math.max(h[B[0]], h[B[1]]); tests++; minGap = Math.min(minGap, G - bnd); if (G < bnd - 1e-9) viol++; } }
console.log(`${split}: ${tests} (box, point, q) tests, violations ${viol}, min (G - box bound) = ${minGap.toExponential(3)}`);
