// Proposition 2 of SN-ATTEMPT.md, numerical confirmation: n-fold symmetric two-length hedgehogs
// (long spikes at 2 pi k/n, short at delta + 2 pi k/n) have capacity <= ((1 + b^n)/4)^(1/n) for EVERY delta,
// with equality only at delta = pi/n. Exact solver; the proof (z -> z^n plus the n = 1 contraction) is in the md file.
// Also: closed form via the n = 1 case: cap^n = capacity of two segments of lengths 1 and b^n at angle n*delta.
// node explore/sn-symmetric.js
const { solvePrev } = require('./dimitrov-check-sc.js');
for (const [n, b] of [[2, 0.7], [3, 0.5], [4, 0.9]]) {
  const L = []; for (let k = 0; k < n; k++) { L.push(1); L.push(b); } const formula = Math.pow((1 + b ** n) / 4, 1 / n);
  const row = []; for (const frac of [0.05, 0.2, 0.35, 0.5, 0.65, 0.8, 0.95]) { const d = frac * 2 * Math.PI / n; const t = []; for (let k = 0; k < n; k++) { t.push(d); t.push(2 * Math.PI / n - d); }
    const two = solvePrev([n * d, 2 * Math.PI - n * d], [1, b ** n], null).cap; // two spikes 1 and b^n at angle n*delta
    const c = solvePrev(t, L, null).cap; row.push(`${frac}: ${(c / formula).toFixed(6)} [cap^n vs 2-spike ${(c ** n - two).toExponential(1)}]`); }
  console.log(`n=${n} b=${b}: cap/formula at delta = frac*(2pi/n): ` + row.join('; '));
}
