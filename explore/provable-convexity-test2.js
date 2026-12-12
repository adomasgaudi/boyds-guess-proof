// Harder tests: (1) submodularity only on cases where s and t are not ordered; (2) convexity along lines
// through near-extremal (regular) configurations; (3) anchor at the regular A-star (where it is sharp)
// with B spikes in the worst places (mid-gaps).
const { hedgehog, C } = require('./dimitrov-capacity.js');
let seed = 11; const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648; };
const f = (dirs, s, M = 40) => Math.log(hedgehog(dirs.map((t, j) => C.mul([Math.exp(s[j]), 0], C.exp(t))), M));
let w1 = -Infinity, cnt = 0;
for (let trial = 0; trial < 40; trial++) {
  const N = 3 + (trial % 4); const dirs = [...Array(N)].map((_, j) => 2 * Math.PI * j / N + 0.6 * (rnd() - 0.5));
  const s = dirs.map(() => 1.2 * (rnd() - 0.5)), t = dirs.map(() => 1.2 * (rnd() - 0.5));
  if (!(s.some((v, j) => v > t[j]) && s.some((v, j) => v < t[j]))) continue; cnt++;
  const d = f(dirs, s.map((v, j) => Math.max(v, t[j]))) + f(dirs, s.map((v, j) => Math.min(v, t[j]))) - f(dirs, s) - f(dirs, t);
  w1 = Math.max(w1, d);
}
console.log(`(1) unordered cases ${cnt}: max f(s v t)+f(s ^ t)-f(s)-f(t) = ${w1.toExponential(2)}`);
// (2) second differences along random lines, step h, at regular directions with lengths 1 on A, varied on B
let w2 = -Infinity;
for (let trial = 0; trial < 30; trial++) {
  const N = 4 + (trial % 4); const dirs = [...Array(N)].map((_, j) => 2 * Math.PI * j / N + 0.2 * (rnd() - 0.5));
  const s = dirs.map(() => 0.4 * (rnd() - 0.5)), d = dirs.map(() => rnd() - 0.5), h = 0.25;
  const p = k => s.map((v, j) => v + k * h * d[j]);
  w2 = Math.max(w2, -(f(dirs, p(1)) + f(dirs, p(-1)) - 2 * f(dirs, s)));
}
console.log(`(2) max of -(second difference) along 30 random lines (should be <= ~1e-3): ${w2.toExponential(2)}`);
// (3) anchor at regular A-star, B spikes at mid-gaps of length eps
for (const [MA, MB, eps] of [[2, 6, 0.5], [3, 9, 0.5], [3, 3, 0.8], [4, 8, 0.7], [2, 2, 0.9], [1, 5, 0.5]]) {
  const v = []; for (let j = 0; j < MA; j++) v.push(C.exp(2 * Math.PI * j / MA));
  for (let j = 0; j < MB; j++) v.push(C.mul([eps, 0], C.exp(2 * Math.PI * (j + 0.5) / MB + 0.01)));
  const lc = Math.log(hedgehog(v, 40)), bound = -Math.log(4) / MA + 2 / MA * Math.log(1 + eps ** MA);
  console.log(`(3) MA=${MA} MB=${MB} eps=${eps}: log cap ${lc.toFixed(5)}  anchor bound ${bound.toFixed(5)}  ok=${lc <= bound + 1e-3}`);
}
