// Does the hedgehog cut set limit Dimitrov's series? (explore/SN-ATTEMPT.md §5)
// sqrt(P2 P4) has branch points at alpha_i^2 and alpha_i^4. Bertrandias only needs SOME compact K with
// connected complement on which the function is single-valued. Any union of segments pairing each alpha_i^2
// with some alpha_j^4 (a perfect matching) works: every component contains an even number of branch points.
// Test: the configurations that are extremal for the hedgehog (alternating, odd n) at the hedgehog threshold
// R*, where the hedgehog has capacity exactly 1. Capacity of the matching cuts by the author's BEM solver
// (dimitrov-capacity.js, error ~3e-4).  node explore/sn-cuts.js
const { capacity, C } = require('./dimitrov-capacity.js');
const tstar = (Math.sqrt(17) - 1) / 2;
function perms(a) { if (a.length <= 1) return [a]; const r = []; a.forEach((x, i) => perms(a.slice(0, i).concat(a.slice(i + 1))).forEach(p => r.push([x].concat(p)))); return r; }
for (const n of [3, 5]) {
  const R = Math.pow(tstar, 1 / (2 * n));
  const th = [...Array(n)].map((_, k) => (2 * k + 1) * Math.PI / (2 * n)); // alpha_k = R e^{i th_k}; squares at odd multiples of pi/n
  const sq = th.map(t => C.mul([R * R, 0], C.exp(2 * t))), fo = th.map(t => C.mul([R ** 4, 0], C.exp(4 * t)));
  const hedge = capacity(sq.concat(fo).map(v => [[0, 0], v]), 30);
  let best = Infinity, worst = 0, bp = null; const P = perms([...Array(n).keys()]);
  for (const p of P) { const c = capacity(sq.map((v, i) => [v, fo[p[i]]]), 30); if (c < best) { best = c; bp = p; } worst = Math.max(worst, c); }
  const own = capacity(sq.map((v, i) => [v, fo[i]]), 30);
  console.log(`n=${n}, R = t*^(1/2n) = ${R.toFixed(6)} (n log R = ${(n * Math.log(R)).toFixed(5)}): hedgehog cap ${hedge.toFixed(4)} (exact 1);`);
  console.log(`   matching cuts over ${P.length} matchings: min cap ${best.toFixed(4)} (matching ${bp}), own-index chords [a_i^2, a_i^4] ${own.toFixed(4)}, max ${worst.toFixed(4)}`);
  // how far can R go for the best matching before its capacity reaches 1?
  let lo = R, hi = 3; for (let it = 0; it < 40; it++) { const m = (lo + hi) / 2; const s2 = th.map(t => C.mul([m * m, 0], C.exp(2 * t))), f4 = th.map(t => C.mul([m ** 4, 0], C.exp(4 * t)));
    const c = capacity(s2.map((v, i) => [v, f4[bp[i]]]), 24); if (c < 1) lo = m; else hi = m; }
  console.log(`   best matching keeps cap < 1 up to n log R = ${(n * Math.log(lo)).toFixed(4)} for THIS configuration (hedgehog ceiling 0.2228)`);
}
