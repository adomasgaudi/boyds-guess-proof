// rigor_search.js -- AI-only work (one AI session, 12 Dec 2026; not checked by a human).
// Exhaustive search for monic P in Z[x] of degree n with all roots in |z| <= R_n = theta^(3/(2n)),
// theta = real root of x^3 = x + 1.  EVERY pruning decision is an exact integer inequality (BigInt).
// Floating point is used only to GUESS a test vector u; a bad guess can only weaken the pruning.
//
// Usage: node rigor_search.js <n> <outfile> [maxSeconds=500] [W=1] [w=0] [KX=3] [DELTA=1e-4] [G=num/den]
//
// Notation.  P = x^n + a_1 x^(n-1) + ... + a_n, roots z_i, power sums s_k = sum z_i^k (integers, s_0 = n,
// Newton: s_k = -k a_k - sum_{j=1}^{min(k-1,n)} a_j s_(k-j), a_k = 0 for k > n).
// rho = p / 2^BB is a dyadic rational with rho <= 1/R_n (checked exactly at start-up, see checkRho).
// So all roots in |z| <= R_n  ==>  all |rho z_i| <= 1.
//
// LEMMA (Caratheodory-Toeplitz + Cauchy-Schwarz).  If all |rho z_i| <= 1 then c_k = s_k rho^k (c_(-k) = c_k)
// are the Fourier coefficients of a positive measure on the unit circle (sum of the Poisson kernels of the
// points rho z_i; the c_k are real because the roots are closed under conjugation).  Hence every Toeplitz
// matrix T_m = [c_|i-j|], 0 <= i,j <= m, is positive semidefinite.  For ANY real vector U = (U_0..U_(m-1)) put
// x = (U, 0), y = (0, reverse(U)) in R^(m+1).  Then
//    x'T x = y'T y = Q    := sum_{i,j<m} U_i U_j c_|i-j|            (does not involve c_m)
//    x'T y        = Delta := sum_{i,j<m} U_i U_j c_|m-i-j| = U_0^2 c_m + REST   (REST does not involve c_m)
// and PSD gives Q >= 0 and |Delta| <= Q, i.e.
//    Q >= 0   and   -Q - REST <= U_0^2 s_m rho^m <= Q - REST.                                   (*)
// (*) is a necessary condition; with U integer and rho dyadic, both sides times 2^(BB m) are integers.
// A value of s_m (equivalently of a_m) is discarded ONLY if it violates (*), evaluated in BigInt.
// Other reductions, all exact: a_1 >= 0 (P(x) -> (-1)^n P(-x) flips a_1 and maps the set to itself);
// a_n in {1,-1} (0 < |a_n| = prod |z_i| <= R_n^n = theta^(3/2) < 2).
'use strict';
const fs = require('fs');
const n = +process.argv[2];
const out = process.argv[3];
const maxSec = +(process.argv[4] || 500);
const W = +(process.argv[5] || 1), w = +(process.argv[6] || 0);
const KX = +(process.argv[7] || 3);
const DELTA = +(process.argv[8] || 1e-4);
const stateFile = out + '.state.json';
const K = KX * n;
const BB = 30;                       // rho has BB fractional bits
const BBn = BigInt(BB);
const USCALE = 22;                   // |U_j| <= 2^22, so sums of <= 2*63 products stay below 2^53 (exact in doubles)

// ---- rho: dyadic lower bound of 1/R_n, verified exactly ------------------------------------------------
const thetaF = 1.3247179572447460;   // float guess only
// optional argv[9] = "num/den": search the disc |z| <= G^(1/n) for the rational G = num/den < 2 instead (minima runs)
const GARG = process.argv[9] || null;
const Gn = GARG ? BigInt(GARG.split('/')[0]) : 0n, Gd = GARG ? BigInt(GARG.split('/')[1]) : 1n;
if (GARG && !(Gn < 2n * Gd && Gn > Gd)) throw new Error('need 1 < G < 2');      // then |a_n| <= G < 2
const p = BigInt(Math.floor(Math.pow(2, BB) / (GARG ? Math.pow(Number(Gn) / Number(Gd), 1 / n) : Math.pow(thetaF, 1.5 / n)))) - 1n;
function checkRho(pp) {
  // G mode: rho <= G^(-1/n)  <=>  pp^n * Gn <= 2^(BB n) * Gd
  if (GARG) return pp ** BigInt(n) * Gn <= (1n << (BBn * BigInt(n))) * Gd;
  // rho = pp/2^BB <= 1/R_n  <=>  (2^BB/pp)^(2n) >= theta^3 = theta + 1  <=>  y := (2^BB/pp)^(2n) - 1 >= theta
  // <=>  y >= 1 and y^3 - y - 1 >= 0   (x^3 - x - 1 is increasing on x >= 1 and its only real root is theta > 1)
  const num = 1n << (BBn * BigInt(2 * n)), den = pp ** BigInt(2 * n);
  const yn = num - den, yd = den;
  return yn >= yd && yn * yn * yn - yn * yd * yd - yd * yd * yd >= 0n;
}
if (!checkRho(p)) throw new Error('rho check failed');
const rhoTight = !checkRho(p + 2n);  // information only: rho is within 2^(1-BB) of 1/R_n
const rhoF = Number(p) / Math.pow(2, BB);
// |a_n| <= R_n^n = theta^(3/2) < 2 exactly:  theta^3 = theta + 1 < 4  <=>  theta < 3, and 3^3 - 3 - 1 > 0.
// table Wt[D][e] = p^e * 2^(BB (D - e)), so that  sum_e c_e rho^e * 2^(BB D) = sum_e c_e Wt[D][e]
const pPow = [1n]; for (let e = 1; e <= K; e++) pPow.push(pPow[e - 1] * p);
const Wt = [];
for (let D = 0; D <= K; D++) { const row = []; for (let e = 0; e <= D; e++) row.push(pPow[e] << (BBn * BigInt(D - e))); Wt.push(row); }

function keep() {                    // worker split on the prefix (a_1, a_2, a_3); depends on the prefix only
  let h = 17;
  for (let j = 1; j <= SPLITD; j++) h = (Math.imul(h, 1000003) + a[j] * 2654435761) | 0;
  h ^= h >>> 15; h = Math.imul(h, 0x2c1b3c6d); h ^= h >>> 12;
  return ((h % W) + W) % W === w;
}
const SPLITD = Math.min(3, n - 1);

const a = new Array(n + 1).fill(0); a[0] = 1;
const s = new Array(K + 1).fill(0); s[0] = n;
// ---- float heuristic: Levinson recursion on T/n + DELTA*I, only to produce the test vector ---------------
const t = new Float64Array(K + 1); t[0] = 1 + DELTA;
const rhoPowF = new Float64Array(K + 1); rhoPowF[0] = 1; for (let k = 1; k <= K; k++) rhoPowF[k] = rhoPowF[k - 1] * rhoF;
const phi = []; const E = new Float64Array(K + 2);
for (let m = 0; m <= K + 1; m++) phi.push(new Float64Array(m + 1));
E[0] = 1 + DELTA;
function levUpdate(m) {              // never prunes
  const pPrev = phi[m - 1], q = phi[m];
  let c = 0; for (let j = 1; j <= m - 1; j++) c += pPrev[j] * t[m - j];
  let kap = (t[m] - c) / E[m - 1];
  if (!(kap <= 0.999999)) kap = 0.999999; if (kap < -0.999999) kap = -0.999999;
  for (let j = 1; j <= m - 1; j++) q[j] = pPrev[j] - kap * pPrev[m - j];
  q[m] = kap;
  E[m] = E[m - 1] * (1 - kap * kap);
  if (!(E[m] >= 0.5 * DELTA)) E[m] = 0.5 * DELTA;
}
function newtonT(k) {
  let T = 0; const J = Math.min(k - 1, n);
  for (let j = 1; j <= J; j++) T += a[j] * s[k - j];
  if (!Number.isSafeInteger(T)) throw new Error('integer overflow in Newton');
  return T;
}
// ---- the exact test ---------------------------------------------------------------------------------------
const U = new Float64Array(K + 1), A = new Float64Array(K + 1), B = new Float64Array(2 * K + 2);
function fdiv(x, y) { let q = x / y; if ((x % y !== 0n) && ((x < 0n) !== (y < 0n))) q -= 1n; return q; }   // floor, y > 0
function cdiv(x, y) { return -fdiv(-x, y); }
function fdivN(x, y) { const r = ((x % y) + y) % y; return (x - r) / y; }       // exact for safe integers, y > 0
let numFallback = 0, numNegQ = 0;
const range = [0, 0];
// exact admissible interval [range[0], range[1]] for s_m given s_1..s_(m-1); returns false if Q < 0 (node infeasible)
function sRange(m) {
  const ph = phi[m - 1];
  let mx = 1; for (let j = 1; j < m; j++) { const v = Math.abs(ph[j]); if (v > mx) mx = v; }
  let sc = Math.pow(2, Math.floor(USCALE - Math.log2(mx)));
  let ok = isFinite(mx) && sc >= 1;
  if (ok) {
    U[0] = sc;
    for (let j = 1; j < m; j++) { const v = Math.round(-ph[j] * sc); if (!(Math.abs(v) <= 4194304)) { ok = false; break; } U[j] = v; }
  }
  if (!ok) { numFallback++; U[0] = 1; for (let j = 1; j < m; j++) U[j] = 0; }   // trivial vector: |s_m rho^m| <= n
  // autocorrelation A_l = sum_i U_i U_(i+l), convolution B_q = sum_{i+j=q} U_i U_j   (exact: all partial sums < 2^53)
  for (let l = 0; l < m; l++) { let x = 0; for (let i = 0; i + l < m; i++) x += U[i] * U[i + l]; A[l] = x; }
  for (let q = 1; q <= 2 * m - 2; q++) {
    let x = 0; const i0 = Math.max(0, q - (m - 1)), i1 = Math.min(m - 1, q);
    for (let i = i0; i <= i1; i++) x += U[i] * U[q - i];
    B[q] = x;
  }
  const row = Wt[m];
  // Q * 2^(BB m)    = A_0 s_0 Wt[m][0] + sum_{l=1}^{m-1} 2 A_l s_l Wt[m][l]
  // REST * 2^(BB m) = B_m s_0 Wt[m][0] + sum_{e=1}^{m-1} (B_(m-e) + B_(m+e)) s_e Wt[m][e]     (B_q = 0 for q > 2m-2)
  let Q = BigInt(A[0]) * BigInt(n) * row[0];
  let REST = (m >= 2 ? BigInt(B[m]) * BigInt(n) * row[0] : 0n);
  for (let e = 1; e < m; e++) {
    const se = s[e]; if (se === 0) continue;
    const sb = BigInt(se);
    Q += BigInt(2 * A[e]) * sb * row[e];
    const bb = B[m - e] + (m + e <= 2 * m - 2 ? B[m + e] : 0);
    REST += BigInt(bb) * sb * row[e];
  }
  if (Q < 0n) { numNegQ++; return false; }
  const main = BigInt(U[0] * U[0]) * row[m];          // U_0^2 p^m  > 0
  const lo = cdiv(-Q - REST, main), hi = fdiv(Q - REST, main);
  range[0] = Number(lo); range[1] = Number(hi);
  if (!Number.isSafeInteger(range[0]) || !Number.isSafeInteger(range[1])) throw new Error('range overflow');
  return true;
}

let nodes = 0, leaves = 0, leafPass = 0;
const t0 = Date.now();
let lines = [];
let resume = null, prevSec = 0;
if (fs.existsSync(stateFile)) {
  const st = JSON.parse(fs.readFileSync(stateFile, 'utf8'));
  if ((st.G || null) !== GARG || st.W !== W || st.w !== w || st.n !== n || st.KX !== KX || st.DELTA !== DELTA || st.p !== p.toString()) throw new Error('state file belongs to a different run');
  if (st.done) { console.log('already done ' + JSON.stringify(st)); process.exit(0); }
  resume = st.prefix; nodes = st.nodes; leaves = st.leaves; leafPass = st.leafPass; prevSec = st.secTotal || 0;
  numFallback = st.numFallback; numNegQ = st.numNegQ;
  // drop output lines written after the checkpoint (none are, since output is flushed with the state) -- see finish()
}
let stopped = false, stopPrefix = null;

function leafCheck() {
  for (let k = n + 1; k <= K; k++) {
    const sk = -newtonT(k);
    if (!sRange(k)) return false;
    if (sk < range[0] || sk > range[1]) return false;
    s[k] = sk; t[k] = sk * rhoPowF[k] / n;
    levUpdate(k);
  }
  return true;
}
function rec(k) {
  if (stopped) return;
  nodes++;
  if ((nodes & 0xfff) === 0 && (Date.now() - t0) / 1000 > maxSec) { stopped = true; stopPrefix = a.slice(1, k); return; }
  const T = newtonT(k);
  if (!sRange(k)) { if (resume && resume.length >= k) resume = null; return; }
  const sLo = range[0], sHi = range[1];
  let aLo, aHi;
  if (k < n) {
    // s_k = -k a_k - T in [sLo, sHi]  <=>  a_k in [ceil((-sHi - T)/k), floor((-sLo - T)/k)]
    aLo = -fdivN(sHi + T, k); aHi = fdivN(-sLo - T, k);
    if (k === 1) aLo = Math.max(aLo, 0);
  } else { aLo = -1; aHi = 1; }
  if (resume && resume.length >= k) aLo = Math.max(aLo, resume[k - 1]);
  for (let v = aLo; v <= aHi; v++) {
    if (k === n && v === 0) continue;
    if (resume && resume.length >= k && v > resume[k - 1]) resume = null;
    const sk = -k * v - T;
    if (sk < sLo || sk > sHi) continue;         // only possible at k = n
    a[k] = v; s[k] = sk; t[k] = sk * rhoPowF[k] / n;
    levUpdate(k);
    if (k === n) {
      leaves++;
      if (leafCheck()) { leafPass++; lines.push(JSON.stringify(a.slice())); }
    } else if (k !== SPLITD || keep()) rec(k + 1);
    if (stopped) return;
  }
  if (resume && resume.length >= k) resume = null;
}

if (!resume) fs.writeFileSync(out, '');
rec(1);
if (lines.length) fs.appendFileSync(out, lines.join('\n') + '\n');
const sec = (Date.now() - t0) / 1000;
const st = { n, G: GARG, W, w, KX, DELTA, BB, p: p.toString(), rhoTight, done: !stopped, prefix: stopPrefix, nodes, leaves, leafPass, numFallback, numNegQ, secThisRun: sec, secTotal: sec + prevSec };
fs.writeFileSync(stateFile, JSON.stringify(st));
console.log(JSON.stringify(st));
