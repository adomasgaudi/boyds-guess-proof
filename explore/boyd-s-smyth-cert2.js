// boyd-s-smyth-cert2.js — exact (BigInt rational) certificate for Theorem S2 (BOYD-S-SMYTH.md §3).
// Claim: for c >= c0 the second-order system is infeasible for every integer b in the stated set.
// System (a = 1 normalised, d = c/(1-c^2)): exists γ in [-1, 1-d] with |L(γ)| <= R(γ),
//   L(γ) = (1 + 2cd)γ + c d^2 + b d,   R(γ) = 2 - γ^2 - (γ + d)^2.
// R - |L| is concave in γ, so its max over the interval is attained at an endpoint, at a vertex of R - L or
// R + L, or at the zero of L: all rational. We evaluate exactly. Feasibility is downward closed in c
// (multiply f and g by one Blaschke factor), so infeasible at c0 => infeasible for all c >= c0.
'use strict';
const gcd = (a, b) => { a = a < 0n ? -a : a; b = b < 0n ? -b : b; while (b) [a, b] = [b, a % b]; return a; };
class Q { constructor(n, d = 1n) { if (d < 0n) { n = -n; d = -d; } const g = gcd(n, d) || 1n; this.n = n / g; this.d = d / g; }
  add(o) { return new Q(this.n * o.d + o.n * this.d, this.d * o.d); } sub(o) { return new Q(this.n * o.d - o.n * this.d, this.d * o.d); }
  mul(o) { return new Q(this.n * o.n, this.d * o.d); } div(o) { return new Q(this.n * o.d, this.d * o.n); }
  neg() { return new Q(-this.n, this.d); } sign() { return this.n > 0n ? 1 : this.n < 0n ? -1 : 0; } cmp(o) { return this.sub(o).sign(); }
  abs() { return this.n < 0n ? this.neg() : this; } toNumber() { return Number(this.n) / Number(this.d); } }
const q = (n, d = 1) => new Q(BigInt(n), BigInt(d));
function maxSlack(c, b) { // max over γ of R(γ) - |L(γ)|  (negative => infeasible)
  const one = q(1), two = q(2), s = one.sub(c.mul(c)), d = c.div(s);
  const lo = q(-1), hi = one.sub(d); if (hi.cmp(lo) < 0) return { v: q(-1), note: 'empty interval' };
  const p = one.add(two.mul(c).mul(d)), qq = c.mul(d).mul(d).add(q(b).mul(d));
  const L = g => p.mul(g).add(qq), R = g => two.sub(g.mul(g)).sub(g.add(d).mul(g.add(d)));
  const cands = [lo, hi, qq.neg().div(p), d.mul(q(-2)).sub(p).div(q(4)), d.mul(q(-2)).add(p).div(q(4))];
  let best = null; for (const g of cands) { if (g.cmp(lo) < 0 || g.cmp(hi) > 0) continue; const v = R(g).sub(L(g).abs()); if (!best || v.cmp(best.v) > 0) best = { v, g }; }
  return best; }
function certify(label, c0, bs) { let ok = true;
  for (const b of bs) { const r = maxSlack(c0, b); if (r.v.sign() >= 0) { ok = false; console.log(`  FAIL b=${b} slack=${r.v.toNumber()}`); } }
  console.log(`${label}: c0 = ${c0.toNumber()} (M >= ${(1 / c0.toNumber()).toFixed(6)}) for b in {${bs.length > 12 ? bs[0] + '..' + bs[bs.length - 1] + ' minus hard set' : bs.join(',')}}: ${ok ? 'CERTIFIED infeasible' : 'NOT certified'}`); return ok; }
// tail |b| > 60: |L| >= |b|d - p - cd^2 > 2 >= R once |b|d > 2 + p + cd^2 (checked exactly at c0 for the smallest c0 used)
function tail(c0, B) { const s = q(1).sub(c0.mul(c0)), d = c0.div(s), p = q(1).add(q(2).mul(c0).mul(d));
  const lhs = q(B).mul(d), rhs = q(2).add(p).add(c0.mul(d).mul(d)); console.log(`tail |b| >= ${B} at c0=${c0.toNumber()}: |b|d = ${lhs.toNumber().toFixed(3)} > 2 + p + cd^2 = ${rhs.toNumber().toFixed(3)}: ${lhs.cmp(rhs) > 0}`); }
const rangeEx = (lo, hi, ex) => { const r = []; for (let b = lo; b <= hi; b++) if (!ex.includes(b)) r.push(b); return r; };
certify('Smyth class b in {0,1}', q(75488, 100000), [0, 1]);
certify('class b in {-1,2}', q(68233, 100000), [-1, 2]);
certify('class b not in [-1,2]', q(57195, 100000), rangeEx(-60, 60, [-1, 0, 1, 2]));
tail(q(57195, 100000), 60);
// lower sanity check: just below the claimed values the system IS feasible (so the constants are sharp for the system)
for (const [lab, c, b] of [['b=0', q(75487, 100000), 0], ['b=1', q(75487, 100000), 1], ['b=-1', q(68232, 100000), -1], ['b=3', q(57194, 100000), 3]]) {
  const r = maxSlack(c, b); console.log(`sharpness ${lab} at c=${c.toNumber()}: max slack ${r.v.toNumber().toExponential(3)} (>= 0 means feasible)`); }
