// boyd-he-lib.js — tools for BOYD-HE-PUSH.md (He Qijun's non-reciprocal bound and refinements).
// Polynomials: arrays of integers (Number or BigInt), highest degree first, monic.
'use strict';
const { roots: aberth, polish } = require('./stress-sn-lib.js');

const big = a => a.map(v => BigInt(v));
// reversal P*(x) = x^n P(1/x)
const rev = p => p.slice().reverse();

// exact determinant (Bareiss, BigInt)
function detBig(A) {
  const n = A.length; A = A.map(r => r.slice()); let sign = 1n, prev = 1n;
  for (let k = 0; k < n - 1; k++) {
    if (A[k][k] === 0n) { let i = k + 1; while (i < n && A[i][k] === 0n) i++; if (i === n) return 0n; [A[k], A[i]] = [A[i], A[k]]; sign = -sign; }
    for (let i = k + 1; i < n; i++) for (let j = k + 1; j < n; j++) A[i][j] = (A[i][j] * A[k][k] - A[i][k] * A[k][j]) / prev;
    prev = A[k][k];
  }
  return sign * A[n - 1][n - 1];
}
// exact resultant via Sylvester matrix; p, q BigInt arrays (highest first), leading coeffs nonzero
function resultant(p, q) {
  p = big(p); q = big(q); const m = p.length - 1, n = q.length - 1, N = m + n; if (N === 0) return 1n;
  const S = [];
  for (let i = 0; i < n; i++) { const r = Array(N).fill(0n); for (let j = 0; j <= m; j++) r[i + j] = p[j]; S.push(r); }
  for (let i = 0; i < m; i++) { const r = Array(N).fill(0n); for (let j = 0; j <= n; j++) r[i + j] = q[j]; S.push(r); }
  return detBig(S);
}
// strip leading zeros (for P* when P(0)=0 — we only use P(0) != 0)
function heRes(p) { return resultant(p, rev(p)); }

function rootsOf(p) { const c = p.map(Number); return aberth(c).map(z => polish(c, z)); }
const abs = z => Math.hypot(z[0], z[1]);

// coefficient vectors c_m of x^m mod P in basis 1..x^{n-1}; exact BigInt
function powVecs(p, N) { p = big(p); const n = p.length - 1; const out = []; let v = Array(n).fill(0n); v[0] = 1n; // v[i] = coeff of x^i
  for (let m = 0; m < N; m++) { out.push(v.slice()); // multiply by x, reduce x^n = -(p1 x^{n-1}+...+pn)
    const top = v[n - 1]; for (let i = n - 1; i > 0; i--) v[i] = v[i - 1]; v[0] = 0n;
    for (let i = 0; i < n; i++) v[i] -= top * p[n - i]; }
  return out; }
// det(C_N C_N^T), C_N = [c_0 .. c_{N-1}] (n x N)
function gramDet(p, N) { const n = p.length - 1, cs = powVecs(p, N); const G = [];
  for (let i = 0; i < n; i++) { G.push([]); for (let j = 0; j < n; j++) { let s = 0n; for (const c of cs) s += c[i] * c[j]; G[i].push(s); } }
  return detBig(G); }
const logBig = b => { if (b < 0n) b = -b; const s = b.toString(); const k = Math.max(0, s.length - 15); return Math.log(Number(s.slice(0, s.length - k))) + k * Math.LN10; };

// summary data of one polynomial
function info(p) { const n = p.length - 1, z = rootsOf(p), r = z.map(abs); const H = Math.max(...r);
  const out = r.filter(x => x > 1), s = out.length; const logM = out.reduce((a, x) => a + Math.log(x), 0);
  return { n, z, r, house: H, t: n * Math.log(H), s, sigma: s / n, logM }; }
// He's right side, log: sum log|1-|a|^{2N}|
const heRHS = (r, N) => r.reduce((a, x) => a + Math.log(Math.abs(1 - Math.pow(x, 2 * N))), 0);

module.exports = { big, rev, detBig, resultant, heRes, rootsOf, abs, powVecs, gramDet, logBig, info, heRHS };
