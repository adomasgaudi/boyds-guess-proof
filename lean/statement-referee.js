// statement-referee.js — numeric tests for lean/STATEMENT-REFEREE.md
// Run: node lean/statement-referee.js   (Node 26, no packages). Deterministic (seeded RNG).
// Written 2026-12-09 by the session "Referee - Lean Statements". Reads nothing, writes nothing.
'use strict';
let seed = 12345;
const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648; };
const C = (re, im = 0) => ({ re, im });
const add = (a, b) => C(a.re + b.re, a.im + b.im), sub = (a, b) => C(a.re - b.re, a.im - b.im);
const mul = (a, b) => C(a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re);
const div = (a, b) => { const d = b.re * b.re + b.im * b.im; return C((a.re * b.re + a.im * b.im) / d, (a.im * b.re - a.re * b.im) / d); };
const abs = a => Math.hypot(a.re, a.im), conj = a => C(a.re, -a.im);
let fails = 0;
const check = (ok, msg) => { if (!ok) { fails++; console.log('  FAIL: ' + msg); } };

// ---------- Part 1: the number-field statements on concrete algebraic integers ----------
// coefficients low -> high, monic
function roots(c) {
  const n = c.length - 1; let z = [];
  for (let k = 0; k < n; k++) z.push(mul(C(0.4, 0.9), C(Math.cos(2.1 * k), Math.sin(2.1 * k))));
  const ev = x => { let r = C(c[n]); for (let i = n - 1; i >= 0; i--) r = add(mul(r, x), C(c[i])); return r; };
  for (let it = 0; it < 2000; it++) {
    z = z.map((zi, i) => { let d = C(1); z.forEach((zj, j) => { if (j !== i) d = mul(d, sub(zi, zj)); }); return sub(zi, div(ev(zi), d)); });
  }
  return z;
}
const reverse = c => c.slice().reverse(); // Polynomial.reverse when c[0] != 0 (natDegree preserved)
const eqv = (a, b) => a.length === b.length && a.every((x, i) => x === b[i]);
function analyse(name, c, isRootOfUnity) {
  const n = c.length - 1, alphaZero = c[0] === 0 && n === 1;
  const z = n >= 1 ? roots(c) : [];
  const house = Math.max(...z.map(abs));
  const rev = c[0] === 0 ? [1] : reverse(c); // reverse of X is 1
  const recip = eqv(rev, c), anti = eqv(rev, c.map(x => -x));
  const unitConst = Math.abs(c[0]) === 1;
  const bound = Math.pow(2, 1 / (2 * n));
  const args = new Set(z.filter(x => abs(x) > 1e-12).map(x => Math.atan2(x.im, x.re).toFixed(6)));
  const d = args.size, leanEval = d > 0 ? Math.pow(2, 1 / (4 * d)) : NaN;
  const hypRecip = !alphaZero && !recip && !anti;
  const hypUnit = !alphaZero && !unitConst;
  const hypDoubled = !alphaZero && !isRootOfUnity;
  const concl = house >= bound - 1e-12;
  console.log(`${name.padEnd(26)} n=${n} house=${house.toFixed(7)} 2^(1/2n)=${bound.toFixed(7)} ` +
    `recip=${recip} anti=${anti} unitConst=${unitConst} d=${d} 2^(1/4d)=${leanEval.toFixed(4)} ` +
    `hyp[notRecip,notUnit,doubled]=[${hypRecip},${hypUnit},${hypDoubled}] concl=${concl} n*log(house)=${(n * Math.log(house)).toFixed(5)}`);
  // every leg whose hypotheses hold must have its conclusion hold
  if (hypRecip || hypUnit || hypDoubled) check(concl, `${name}: hypotheses hold but conclusion fails`);
  return { house, bound, concl, d, leanEval, n };
}
console.log('Part 1: algebraic integers (coefficients low->high)');
analyse('x (alpha=0)', [0, 1], false);              // shows alpha != 0 is needed: reverse X = 1 is not +-X
analyse('x-1 (alpha=1)', [-1, 1], true);            // anti-reciprocal: shows the second He hypothesis is needed
analyse('x+1 (alpha=-1)', [1, 1], true);            // reciprocal
analyse('x^2+x+1 (cube root of 1)', [1, 1, 1], true);
analyse('x^4+1 (8th root of 1)', [1, 0, 0, 0, 1], true);
analyse('x^3-x-1 (plastic)', [-1, -1, 0, 1], false);
analyse('x^3+x^2-1', [-1, 0, 1, 1], false);
analyse('Lehmer (Salem)', [1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1], false);
analyse('x^2-3x+1 (tot. positive)', [1, -3, 1], false);
analyse('x^2-x-1 (golden)', [-1, -1, 1], false);
analyse('x^2-2', [-2, 0, 1], false);
analyse('x^4-x^3-x^2-x+1 (Salem)', [1, -1, -1, -1, 1], false);
// lean-eval comparison: a totally positive alpha of degree n has d = 1, where 2^(1/4) beats 2^(1/(2n)) for n >= 3
const tp = analyse('x^3-6x^2+9x-1 (tot. positive)', [-1, 9, -6, 1], false);
check(tp.d === 1 && tp.leanEval > tp.bound, 'expected d=1 and lean-eval bound stronger for this example');

// ---------- Part 2: frozen he_product_ineq on random points ----------
console.log('\nPart 2: he_product_ineq, random tests (frozen form: distinct points, no z_j conj z_k = 1)');
let worst = -Infinity;
for (let t = 0; t < 20000; t++) {
  const n = 1 + Math.floor(rnd() * 7);
  const z = [];
  for (let j = 0; j < n; j++) { const r = rnd() < 0.5 ? 2 * rnd() : 1 + 0.1 * (rnd() - 0.5), a = 2 * Math.PI * rnd(); z.push(C(r * Math.cos(a), r * Math.sin(a))); }
  let lhs = 0, rhs = 0;
  for (let j = 0; j < n; j++) { for (let k = 0; k < n; k++) lhs += Math.log(abs(sub(C(1), mul(z[j], conj(z[k]))))); rhs += Math.log(Math.abs(1 - Math.pow(abs(z[j]), 2 * n))); }
  worst = Math.max(worst, lhs - rhs);
}
console.log(`  max log(LHS/RHS) over 20000 cases = ${worst.toExponential(3)} (must be <= ~0)`);
check(worst < 1e-9, 'he_product_ineq violated numerically');

// ---------- Part 3: theorem_J ----------
// m(rho) = int_0^rho 2 arcsin(s)/s ds, composite Simpson (integrand -> 2 at 0, smooth on [0,rho], rho<1)
function mfun(rho) {
  if (rho <= 0) return 0;
  const N = 4000, h = rho / N, f = s => (s === 0 ? 2 : 2 * Math.asin(s) / s);
  let S = f(0) + f(rho);
  for (let i = 1; i < N; i++) S += (i % 2 ? 4 : 2) * f(i * h);
  return S * h / 3;
}
console.log(`\nPart 3: theorem_J.  m(1-) check: m(0.999999)=${mfun(0.999999).toFixed(6)} vs pi*log2=${(Math.PI * Math.log(2)).toFixed(6)}`);
const H = (th, xs, qs) => xs.reduce((p, x, j) => p * Math.pow(Math.abs(2 * Math.sin((th - x) / 2)), qs[j]), 1);
// arcs between consecutive distinct zeros; exact arc max by ternary search (log H strictly concave on an arc)
function arcMaxima(xs, qs) {
  const s = [...new Set(xs.map(x => ((x % (2 * Math.PI)) + 2 * Math.PI) % (2 * Math.PI)))].sort((a, b) => a - b);
  const res = [];
  for (let k = 0; k < s.length; k++) {
    let a = s[k], b = k + 1 < s.length ? s[k + 1] : s[0] + 2 * Math.PI;
    let lo = a, hi = b;
    for (let it = 0; it < 200; it++) { const m1 = lo + (hi - lo) / 3, m2 = hi - (hi - lo) / 3; if (H(m1, xs, qs) < H(m2, xs, qs)) lo = m1; else hi = m2; }
    res.push(H((lo + hi) / 2, xs, qs));
  }
  return res;
}
// slack = RHS - LHS of theorem_J; must be >= 0 when caps >= arc maxima and lam > all caps
function slack(Ms, lam, n) { return (1 / n) * Ms.reduce((S, M) => S + mfun(M / lam), 0) - 2 * Math.PI * Math.log(lam / (lam - 1)); }
function testJ(name, xs, qs, lamFactors = [1 + 1e-9, 1.01, 1.5, 3, 100]) {
  const n = qs.reduce((a, b) => a + b, 0) / 2, Ms = arcMaxima(xs, qs), mx = Math.max(...Ms);
  const out = lamFactors.map(f => { const lam = mx * f; return [f, slack(Ms, lam, n)]; });
  console.log(`  ${name.padEnd(34)} n=${n.toFixed(3)} arcs=${Ms.length} maxH=${mx.toFixed(5)} slack@lam/maxH=` + out.map(([f, s]) => `${f === 1 + 1e-9 ? '1+' : f}:${s.toFixed(5)}`).join(' '));
  out.forEach(([f, s]) => check(s >= -1e-6, `${name}: theorem_J slack ${s} < 0 at lam/max=${f}`));
  check(mx > 1, `${name}: max H should exceed 1 (Jensen), so lam > 1 is automatic`);
  return { Ms, n, mx };
}
for (const n of [0.05, 0.5, 1, 3]) testJ(`one point, q=2n, n=${n}`, [0], [2 * n]);
testJ('two antipodal, q=(1,1), n=1', [0, Math.PI], [1, 1]);
testJ('two antipodal, unequal q=(1.7,0.3)', [0, Math.PI], [1.7, 0.3]);
testJ('repeated point w0=w1 (Lean allows)', [0, 0, 2], [0.5, 0.5, 1]);
// tightness: regular 2n-gon, unit weights: max H = 2 on every arc; lam -> 2 gives slack -> 0 (Dubinin equality)
const reg = testJ('regular 6-gon, q=1, n=3', [0, 1, 2, 3, 4, 5].map(k => k * Math.PI / 3), [1, 1, 1, 1, 1, 1]);
check(Math.abs(slack(reg.Ms, 2 * (1 + 1e-9), 3)) < 1e-3, 'regular 2n-gon should be (nearly) an equality case');
// lam < 2 is possible: one point with small n has max H = 4^n < 2
const small = testJ('one point n=0.2 (maxH<2, lam<2 used)', [0], [0.4], [1.0001, 1.1]);
check(small.mx < 2, 'expected max H < 2');
let worstJ = Infinity;
for (let t = 0; t < 300; t++) {
  const N = 1 + Math.floor(rnd() * 6), xs = [], qs = [];
  for (let j = 0; j < N; j++) { xs.push(2 * Math.PI * rnd()); qs.push(0.05 + 2 * rnd()); }
  const n = qs.reduce((a, b) => a + b, 0) / 2, Ms = arcMaxima(xs, qs), mx = Math.max(...Ms);
  for (const f of [1 + 1e-9, 1.05, 2, 10]) worstJ = Math.min(worstJ, slack(Ms, mx * f, n));
}
console.log(`  300 random configurations (N<=6, real weights), min slack = ${worstJ.toFixed(6)} (must be >= 0)`);
check(worstJ >= -1e-6, 'random theorem_J violation');
// the cap hypothesis hM matters: caps below the true arc max can break the inequality
{ const Ms = arcMaxima([0], [2]); const bad = Ms.map(M => M / 3); const s = slack(bad, Math.max(...bad) * 1.0001, 1);
  console.log(`  control: one point n=1 with caps = (true max)/3 (violates hM): slack = ${s.toFixed(4)} (negative => hM is not decorative)`);
  check(s < 0, 'expected a violation when caps are below the arc max'); }
// Theorem R use (item 3 of the brief): caps x, sqrt x, 1 in groups kappa*n, kappa*n, 2(1-2kappa)n, lam just above x
{ const x = 4.4, n = 10, k = 5, lam = x * (1 + 1e-9);
  const rhs = (1 / n) * (k * mfun(x / lam) + k * mfun(Math.sqrt(x) / lam) + 2 * (n - 2 * k) * mfun(1 / lam));
  console.log(`  Theorem R shape (x=4.4<x_r*, kappa=1/2): (1/n)*sum m = ${rhs.toFixed(5)} < 2pi log(lam/(lam-1)) = ${(2 * Math.PI * Math.log(lam / (lam - 1))).toFixed(5)} -> theorem_J would be contradicted, as Theorem R needs`);
  check(rhs < 2 * Math.PI * Math.log(lam / (lam - 1)), 'Theorem R contradiction shape not reproduced'); }

console.log(`\n${fails === 0 ? 'ALL CHECKS PASS' : fails + ' CHECK(S) FAILED'}`);
process.exitCode = fails ? 1 : 0;
