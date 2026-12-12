// boyd-verify-search.js — exhaustive search for monic integer polynomials of degree n whose roots
// all lie in the closed disc |z| <= R. Writes every survivor ("leaf") to a JSON-lines file; the
// survivors are then classified exactly (factorisation, cyclotomic test, certified house) by
// boyd-verify-certify.py.  Part of explore/BOYD-VERIFY.md.
//
// Usage: node explore/boyd-verify-search.js <n> <R> <outfile> [maxSeconds] [statefile]
//   R may be "boyd" (= theta0^(3/(2n)), Boyd's conjectured bound) or a decimal number.
//
// Why the search is complete (every pruning step is a NECESSARY condition for "all roots in |z|<=R"):
//  * P(0) = a_n is a non-zero integer with |a_n| = prod|z_i| <= R^n (so a_n = +-1 when R^n < 2).
//  * z -> -z maps the set to itself and flips the sign of a_1, so we may assume a_1 >= 0.
//  * Power sums s_k = sum z_i^k are integers given by Newton: s_k = -k a_k - sum_{j<k} a_j s_{k-j}
//    (a_j = 0 for j > n).  For points in the disc of radius R, t_k = s_k/(n R^k) (t_0 = 1) are the
//    Fourier coefficients of a probability measure on the unit circle (replace each point w = z/R by
//    its Poisson measure, which has the same analytic moments w^k).  So the real symmetric Toeplitz
//    matrix [t_|j-k|] is positive semidefinite (Caratheodory–Toeplitz).  Levinson's recursion turns
//    this into an interval [c - E, c + E] for t_k given t_1..t_{k-1}; hence an interval for a_k.
//  * Floating point: we test the matrix T + DELTA*I (DELTA = 1e-4), which is PSD whenever T is, and
//    whose Levinson prediction errors are then >= DELTA in exact arithmetic for every genuine branch
//    (E_m >= lambda_min(T + DELTA I) >= DELTA).  This bounds the condition number (~ m/DELTA), so the
//    rounding error of the recursion stays far below the widening SLACK (1e-9 + 1e-9|c|) used on
//    every interval.  Branches whose error would drop below 0.9*DELTA are pruned (a genuine branch
//    has E >= DELTA exactly, and the rounding error, ~1e-8, is far below the 1e-5 margin).
//    "numTrouble" counts branches pruned because the computed E fell below 0.8*DELTA after the
//    interval test let them through (possible only via the tiny SLACK).
//  * Leaves (all coefficients chosen) must also pass the same test for s_{n+1}..s_{KX*n}.
// R is used inflated by 1e-12 relative, so nothing with house exactly R is lost to rounding.
'use strict';
const fs = require('fs');
const n = +process.argv[2];
const theta0 = 1.3247179572447460;
let R = process.argv[3] === 'boyd' ? Math.pow(theta0, 1.5 / n) : +process.argv[3];
R *= 1 + 1e-12;
const out = process.argv[4];
const maxSec = +(process.argv[5] || 590);
const stateFile = process.argv[6] || (out + '.state.json');
// optional split for parallel workers: worker w of W keeps only the branches whose prefix
// (a_1..a_SPLITD) hashes to w.  The hash depends only on the prefix values, so it is stable under resume.
const W = +(process.argv[7] || 1), w = +(process.argv[8] || 0);
const SPLITD = Math.min(4, n - 1);
function keep() {
  let h = 17;
  for (let j = 1; j <= SPLITD; j++) h = (Math.imul(h, 1000003) + a[j] * 2654435761) | 0;
  h ^= h >>> 15; h = Math.imul(h, 0x2c1b3c6d); h ^= h >>> 12;
  return ((h % W) + W) % W === w;
}
const KX = 3;                      // check power sums up to KX*n at the leaves
const DELTA = 1e-4, SLACK = 1e-9;
let numTrouble = 0;
const K = KX * n;
const Rk = [1]; for (let k = 1; k <= K; k++) Rk.push(Rk[k - 1] * R);

const a = new Array(n + 1).fill(0); a[0] = 1;
const s = new Array(K + 1).fill(0); s[0] = n;
const t = new Array(K + 1).fill(0); t[0] = 1 + DELTA;
// Levinson state per depth: phi[m] (array of length m), E[m]
const phi = []; const E = new Array(K + 2).fill(0);
for (let m = 0; m <= K + 1; m++) phi.push(new Float64Array(m + 1));
E[0] = 1 + DELTA;
const toep = new Array(K + 2).fill(true); // whether the Toeplitz test is still active at depth m

let nodes = 0, leaves = 0, leafPass = 0;
const t0 = Date.now();
let lines = [];

// interval for t_m given t_1..t_{m-1} (Levinson order m-1)
function tInterval(m) {
  if (!toep[m - 1]) return [-1 - SLACK, 1 + SLACK];
  let c = 0; const p = phi[m - 1];
  for (let j = 1; j <= m - 1; j++) c += p[j] * t[m - j];
  const e = E[m - 1];
  const sl = SLACK * (1 + Math.abs(c));
  // T PSD  =>  every Levinson error of T + DELTA*I is >= DELTA; we demand >= 0.9*DELTA (margin
  // 1e-5 for rounding, whose size is ~1e-8):  e*(1 - kappa^2) >= 0.9*DELTA.
  const half = e * Math.sqrt(Math.max(0, 1 - 0.9 * DELTA / e));
  const lo = Math.max(-1 - DELTA, c - half) - sl, hi = Math.min(1 + DELTA, c + half) + sl;
  return [lo, hi];
}
// after t_m fixed, update Levinson to order m
function levUpdate(m) {
  if (!toep[m - 1]) { toep[m] = false; return true; }
  const pPrev = phi[m - 1], p = phi[m];
  let c = 0; for (let j = 1; j <= m - 1; j++) c += pPrev[j] * t[m - j];
  let kap = (t[m] - c) / E[m - 1];
  if (kap > 1) kap = 1; if (kap < -1) kap = -1;
  for (let j = 1; j <= m - 1; j++) p[j] = pPrev[j] - kap * pPrev[m - j];
  p[m] = kap;
  E[m] = E[m - 1] * (1 - kap * kap);
  if (E[m] < 0.8 * DELTA) { numTrouble++; return false; } // impossible for a genuine branch: prune
  toep[m] = true;
  return true;
}
function newtonT(k) { // T = sum_{j=1}^{min(k-1,n)} a_j s_{k-j}
  let T = 0; const J = Math.min(k - 1, n);
  for (let j = 1; j <= J; j++) T += a[j] * s[k - j];
  return T;
}

// resumable: the state is the prefix (a_1..a_d) at which we stopped, for depth-first order
let resume = null; let prevSec = 0;
if (fs.existsSync(stateFile)) {
  const st = JSON.parse(fs.readFileSync(stateFile, 'utf8'));
  if (st.done) { console.log('already done', st); process.exit(0); }
  resume = st.prefix; nodes = st.nodes; leaves = st.leaves; leafPass = st.leafPass; numTrouble = st.numTrouble || 0; prevSec = st.secTotal || 0;
}
let stopped = false, stopPrefix = null;

function leafCheck() {
  // s_{n+1}.. s_K with a_j = 0 for j>n
  for (let k = n + 1; k <= K; k++) {
    const T = newtonT(k);
    s[k] = -T; t[k] = s[k] / (n * Rk[k]);
    const [lo, hi] = tInterval(k);
    if (t[k] < lo || t[k] > hi) return false;
    if (!levUpdate(k)) return false;
  }
  return true;
}

function rec(k) {
  if (stopped) return;
  nodes++;
  if ((nodes & 0xfffff) === 0 && (Date.now() - t0) / 1000 > maxSec) {
    stopped = true; stopPrefix = a.slice(1, k); return;
  }
  const T = newtonT(k);
  let aLo, aHi;
  if (k < n) {
    const [lo, hi] = tInterval(k);
    const sLo = lo * n * Rk[k], sHi = hi * n * Rk[k];
    // s_k = -k a_k - T  in [sLo, sHi]  =>  a_k in [(-sHi - T)/k, (-sLo - T)/k]
    aLo = Math.ceil((-sHi - T) / k - 1e-9); aHi = Math.floor((-sLo - T) / k + 1e-9);
    if (k === 1) aLo = Math.max(aLo, 0);
  } else { aHi = Math.floor(Rk[n] + 1e-9); aLo = -aHi; } // |a_n| = prod|z_i| <= R^n
  if (resume && resume.length >= k) aLo = Math.max(aLo, resume[k - 1]);
  for (let v = aLo; v <= aHi; v++) {
    if (k === n && v === 0) continue;
    if (resume && resume.length >= k && v > resume[k - 1]) resume = null; // passed the resume point
    a[k] = v;
    s[k] = -k * v - T; t[k] = s[k] / (n * Rk[k]);
    const [lo, hi] = tInterval(k);
    if (t[k] < lo || t[k] > hi) continue;
    if (!levUpdate(k)) continue;
    if (k === n) {
      leaves++;
      if (leafCheck()) {
        leafPass++;
        lines.push(JSON.stringify(a.slice()));
        if (lines.length > 5000) { fs.appendFileSync(out, lines.join('\n') + '\n'); lines = []; }
      }
    } else if (W === 1 || k !== SPLITD || keep()) rec(k + 1);
    if (stopped) return;
  }
  if (resume && resume.length >= k) resume = null;
}

if (!resume) fs.writeFileSync(out, '');
rec(1);
if (lines.length) fs.appendFileSync(out, lines.join('\n') + '\n');
const sec = (Date.now() - t0) / 1000;
const st = { n, R, done: !stopped, prefix: stopPrefix, nodes, leaves, leafPass, numTrouble, secThisRun: sec, secTotal: sec + prevSec };
fs.writeFileSync(stateFile, JSON.stringify(st));
console.log(JSON.stringify(st));
