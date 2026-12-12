// Tests for explore/PROVABLE-GAIN.md.
// (1) submodularity of log capacity on hedgehogs with fixed directions:
//     f(s v s') + f(s ^ s') <= f(s) + f(s'),  f(s) = log cap( U [0, e^{s_j} v_j] )
// (2) midpoint convexity of f in s.
// (3) the anchor  log cap(H_A(1) U H_B(eps)) <= -log4/M + (2/M) log(1+eps^M)   (M = #A spikes)
// BEM solver from dimitrov-capacity.js (error ~3e-4 relative).
const { hedgehog, C } = require('./dimitrov-capacity.js');
let seed = 7; const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648; };
const f = (dirs, s, M = 40) => Math.log(hedgehog(dirs.map((t, j) => C.mul([Math.exp(s[j]), 0], C.exp(t))), M));
let worstSub = -Infinity, worstConv = -Infinity;
for (let trial = 0; trial < 30; trial++) {
  const N = 2 + (trial % 4); const dirs = [...Array(N)].map(() => 2 * Math.PI * rnd());
  const s = dirs.map(() => 1.5 * (rnd() - 0.5)), t = dirs.map(() => 1.5 * (rnd() - 0.5));
  const mx = s.map((v, j) => Math.max(v, t[j])), mn = s.map((v, j) => Math.min(v, t[j])), mid = s.map((v, j) => (v + t[j]) / 2);
  const fs = f(dirs, s), ft = f(dirs, t);
  worstSub = Math.max(worstSub, f(dirs, mx) + f(dirs, mn) - fs - ft);
  worstConv = Math.max(worstConv, f(dirs, mid) - (fs + ft) / 2);
}
console.log('(1) max of f(s v t)+f(s ^ t)-f(s)-f(t) over 30 random cases (should be <= 0 up to ~1e-3):', worstSub.toExponential(2));
console.log('(2) max of f((s+t)/2)-(f(s)+f(t))/2 (should be <= 0 up to ~1e-3):', worstConv.toExponential(2));
let worstAnchor = -Infinity;
for (let trial = 0; trial < 30; trial++) {
  const MA = 1 + (trial % 3), MB = 1 + ((trial >> 1) % 4), eps = [0.1, 0.3, 0.6][trial % 3];
  const v = [];
  for (let j = 0; j < MA; j++) v.push(C.exp(2 * Math.PI * rnd()));
  for (let j = 0; j < MB; j++) v.push(C.mul([eps, 0], C.exp(2 * Math.PI * rnd())));
  const lc = Math.log(hedgehog(v, 40)), bound = -Math.log(4) / MA + 2 / MA * Math.log(1 + eps ** MA);
  worstAnchor = Math.max(worstAnchor, lc - bound);
}
console.log('(3) max of logcap - anchor bound over 30 random cases (should be <= 0):', worstAnchor.toExponential(2));
