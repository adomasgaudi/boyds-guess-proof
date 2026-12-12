// boyd-reduction-search.js — numerics for BOYD-REDUCTION.md (self-contained, shares no code with other scripts).
// Enumerates monic integer polynomials P of degree n with coefficients in [-B, B] and P(0) = ±1 (units; non-units
// satisfy Boyd trivially, Lemma 1 of BOYD-REDUCTION.md), keeps those with n·log house < VMAX, tests irreducibility
// exactly enough (a proper factor must be a conjugation-closed subset of the roots whose product polynomial has
// integer coefficients), and classifies each irreducible non-cyclotomic P by: reciprocal or not, k = #roots outside,
// j = #roots inside, u = #roots on |z| = 1, Mahler measure M. It checks the reduction lemmas on every survivor.
// Usage: node boyd-reduction-search.js NMAX B VMAX   (defaults 12 1 0.75)
'use strict';
const NMAX = +(process.argv[2] || 12), B = +(process.argv[3] || 1), VMAX = +(process.argv[4] || 0.75);
const TH0 = (() => { let a = 1, b = 2; for (let i = 0; i < 200; i++) { const c = (a + b) / 2; if (c * c * c - c - 1 > 0) b = c; else a = c; } return (a + b) / 2; })();
const BOYD = 1.5 * Math.log(TH0);

// ---- Aberth–Ehrlich roots, coefficients highest degree first (monic) ----
function roots(c) {
  const n = c.length - 1; const z = [];
  let rad = 0; for (let i = 1; i <= n; i++) rad = Math.max(rad, Math.pow(Math.abs(c[i]), 1 / i)); rad = Math.max(rad, 1) * 1.1;
  for (let i = 0; i < n; i++) { const t = 2 * Math.PI * i / n + 0.4; z.push([rad * Math.cos(t), rad * Math.sin(t)]); }
  for (let it = 0; it < 500; it++) {
    let maxd = 0;
    for (let i = 0; i < n; i++) {
      // p and p'
      let pr = 1, pi = 0, dr = 0, di = 0; const [x, y] = z[i];
      for (let k = 1; k <= n; k++) { const ndr = dr * x - di * y + pr, ndi = dr * y + di * x + pi; dr = ndr; di = ndi; const npr = pr * x - pi * y + c[k], npi = pr * y + pi * x; pr = npr; pi = npi; }
      // ratio N = p/p'
      const dd = dr * dr + di * di; if (dd === 0) continue; const Nr = (pr * dr + pi * di) / dd, Ni = (pi * dr - pr * di) / dd;
      let sr = 0, si = 0; for (let j = 0; j < n; j++) if (j !== i) { const ar = x - z[j][0], ai = y - z[j][1], aa = ar * ar + ai * ai; sr += ar / aa; si -= ai / aa; }
      // w = N / (1 - N*S)
      const qr = 1 - (Nr * sr - Ni * si), qi = -(Nr * si + Ni * sr), qq = qr * qr + qi * qi;
      const wr = (Nr * qr + Ni * qi) / qq, wi = (Ni * qr - Nr * qi) / qq;
      z[i] = [x - wr, y - wi]; maxd = Math.max(maxd, Math.hypot(wr, wi));
    }
    if (maxd < 1e-15) break;
  }
  return z;
}
// product of (x - z) over a list of roots -> real coefficient array (highest first)
function polyFromRoots(zs) { let pr = [1], pi = [0];
  for (const [a, b] of zs) { const nr = Array(pr.length + 1).fill(0), ni = Array(pr.length + 1).fill(0);
    for (let k = 0; k < pr.length; k++) { nr[k] += pr[k]; ni[k] += pi[k]; nr[k + 1] -= pr[k] * a - pi[k] * b; ni[k + 1] -= pr[k] * b + pi[k] * a; }
    pr = nr; pi = ni; } return { pr, pi }; }
// irreducible over Q (P monic integer): no proper conjugation-closed subset with integer product polynomial.
function irreducible(z) {
  const n = z.length; // group roots into real singletons and conjugate pairs
  const used = Array(n).fill(false), blocks = [];
  for (let i = 0; i < n; i++) { if (used[i]) continue; used[i] = true;
    if (Math.abs(z[i][1]) < 1e-7) { blocks.push([z[i]]); continue; }
    let best = -1, bd = 1e9; for (let j = 0; j < n; j++) if (!used[j]) { const d = Math.hypot(z[j][0] - z[i][0], z[j][1] + z[i][1]); if (d < bd) { bd = d; best = j; } }
    used[best] = true; blocks.push([z[i], z[best]]); }
  const m = blocks.length;
  for (let mask = 1; mask < (1 << m) - 1; mask++) {
    let deg = 0; for (let b = 0; b < m; b++) if (mask >> b & 1) deg += blocks[b].length; if (deg > n / 2) continue;
    const zs = []; for (let b = 0; b < m; b++) if (mask >> b & 1) zs.push(...blocks[b]);
    const { pr } = polyFromRoots(zs); let ok = true; for (const v of pr) if (Math.abs(v - Math.round(v)) > 1e-6) { ok = false; break; }
    if (ok) return false; }
  return true;
}
// exact square-free test: gcd(P, P') = 1 mod p implies P square-free over Q (P monic).
function squarefreeModP(c, p) { const P = BigInt(p); const md = x => ((x % P) + P) % P;
  let a = c.map(x => md(BigInt(x))), n = c.length - 1; let b = c.slice(0, n).map((x, i) => md(BigInt(x) * BigInt(n - i)));
  const strip = q => { let i = 0; while (i < q.length - 1 && q[i] === 0n) i++; return q.slice(i); };
  const inv = x => { let r = 1n, e = P - 2n, bb = md(x); while (e > 0n) { if (e & 1n) r = r * bb % P; bb = bb * bb % P; e >>= 1n; } return r; };
  a = strip(a); b = strip(b);
  while (!(b.length === 1 && b[0] === 0n)) { // a mod b
    let r = a.slice(); const ib = inv(b[0]);
    while (r.length >= b.length && !(r.length === 1 && r[0] === 0n)) { const f = r[0] * ib % P; for (let i = 0; i < b.length; i++) r[i] = md(r[i] - f * b[i]); r = r.slice(1); if (r.length === 0) r = [0n]; r = strip(r); if (r.length < b.length) break; }
    a = b; b = strip(r); }
  return a.length === 1; }
let nonSqfree = 0;
const fmt = c => c.map((a, i) => { const e = c.length - 1 - i; if (!a) return ''; const s = a < 0 ? '-' : '+'; const A = Math.abs(a);
  return `${s}${A === 1 && e ? '' : A}${e ? (e === 1 ? 'x' : 'x^' + e) : ''}`; }).join('').replace(/^\+/, '');

const out = { params: { NMAX, B, VMAX, theta0: TH0, boyd: BOYD }, perDegree: [], best: [] };
const t0 = Date.now(); let lemmaViol = 0, ambiguous = 0;
for (let n = 1; n <= NMAX; n++) {
  const lim = n * Math.exp(VMAX) ** 0; // placeholder (see filter below)
  const c = Array(n + 1).fill(0); c[0] = 1; let cnt = 0, surv = 0; const found = [];
  const T = 3 * n; // power sums s_1..s_T for the filter |s_m| <= n R^m <= n exp(VMAX m / n)
  const bound = []; for (let m = 1; m <= T; m++) bound[m] = n * Math.exp(VMAX * m / n) + 1e-6;
  const rec = idx => {
    if (idx === n) {
      for (const a0 of [1, -1]) { c[n] = a0; cnt++;
        // Newton: s_m = -(m e_m' + sum_{i=1}^{m-1} c_i s_{m-i}) with c_i the coefficients (c_i = 0 for i > n)
        const s = [0]; let bad = false;
        for (let m = 1; m <= T; m++) { let v = m <= n ? -m * c[m] : 0; for (let i = 1; i < m && i <= n; i++) v -= c[i] * s[m - i]; s.push(v); if (Math.abs(v) > bound[m]) { bad = true; break; } }
        if (bad) continue; surv++;
        const z = roots(c.slice()); const R = Math.max(...z.map(w => Math.hypot(w[0], w[1]))); const v = n * Math.log(R);
        if (!(v < VMAX) || R <= 1 + 1e-9) continue; // cyclotomic or too big
        if (!squarefreeModP(c, 1000000007) && !squarefreeModP(c, 998244353)) { nonSqfree++; continue; } // repeated root => reducible (exact)
        if (!irreducible(z)) continue;
        // reciprocal test on coefficients: P = ±P*
        const rev = c.slice().reverse(); const recip = rev.every((x, i) => x === c[i]) || rev.every((x, i) => x === -c[i]);
        let k = 0, j = 0, u = 0, logM = 0; for (const w of z) { const r = Math.hypot(w[0], w[1]); if (Math.abs(r - 1) < 1e-9) { u++; if (!recip) ambiguous++; } else if (r > 1) { k++; logM += Math.log(r); } else j++; }
        // Lemma checks: k*log R >= log M (always); non-reciprocal => log M >= log theta0 (Smyth, cited) ; Boyd if k <= 2n/3 non-recip
        if (k * Math.log(R) < logM - 1e-12) lemmaViol++;
        if (!recip && logM < Math.log(TH0) - 1e-9) lemmaViol++;
        if (!recip && 3 * k <= 2 * n && v < BOYD - 1e-9) lemmaViol++;
        found.push({ n, poly: fmt(c), recip, k, j, u, M: Math.exp(logM), house: R, v, region: recip ? (2 * k === n ? 'R0-recip-no-circle' : (logM >= BOYD * k / n ? 'R2-covered-by-M' : 'R2open-recip-M-too-small')) : (3 * k <= 2 * n ? 'A-nonrecip-k<=2n/3' : (logM >= BOYD * k / n ? 'R1-covered-by-M' : 'R1open-nonrecip-M-too-small')) });
      }
      return;
    }
    for (let a = -B; a <= B; a++) { c[idx] = a; rec(idx + 1); }
  };
  if (n === 1) { /* x ± 1 only: roots of unity */ } else rec(1);
  // dedupe P(x) ~ P(-x) (same house, same k, j): keep both, they are counted separately; summarise
  const sum = {}; for (const f of found) { const r = f.region; if (!sum[r] || f.v < sum[r].v) sum[r] = f; }
  out.perDegree.push({ n, enumerated: cnt, passedFilter: surv, kept: found.length, minByRegion: sum });
  out.best.push(...found);
  console.log(`n=${n} enumerated=${cnt} filter=${surv} kept=${found.length} ` + Object.entries(sum).map(([r, f]) => `${r}: ${f.v.toFixed(6)} ${f.poly} (k=${f.k},j=${f.j},u=${f.u},M=${f.M.toFixed(4)})`).join(' | ') + `  t=${((Date.now() - t0) / 1000).toFixed(1)}s`);
}
out.best.sort((a, b) => a.v - b.v);
out.lemmaViolations = lemmaViol; out.ambiguousCircleRootsNonRecip = ambiguous;
// global minima per region
const g = {}; for (const f of out.best) if (!g[f.region] || f.v < g[f.region].v) g[f.region] = f; out.globalMinByRegion = g;
// R1 detail: smallest values with k > 2n/3, and the k/n of the 40 smallest non-reciprocal values
out.R1smallest = out.best.filter(f => f.region.startsWith('R1')).slice(0, 25);
out.nonrecipSmallest = out.best.filter(f => !f.recip).slice(0, 40).map(f => ({ n: f.n, poly: f.poly, v: +f.v.toFixed(6), k: f.k, j: f.j, kOverN: +(f.k / f.n).toFixed(4), M: +f.M.toFixed(6) }));
console.log('non-square-free skipped:', nonSqfree, ' lemma violations:', lemmaViol, ' ambiguous circle roots (non-recip):', ambiguous);
console.log('global min by region:'); for (const [r, f] of Object.entries(g)) console.log(`  ${r}: v=${f.v.toFixed(6)} n=${f.n} ${f.poly} k=${f.k} j=${f.j} u=${f.u} M=${f.M.toFixed(6)}`);
console.log('R1 smallest:'); for (const f of out.R1smallest.slice(0, 15)) console.log(`  v=${f.v.toFixed(6)} n=${f.n} ${f.poly} k=${f.k} j=${f.j} M=${f.M.toFixed(6)} needs log M >= ${(BOYD * f.k / f.n).toFixed(4)}, has ${Math.log(f.M).toFixed(4)}`);
delete out.best;
require('fs').writeFileSync(`boyd-reduction-search-n${NMAX}-b${B}.json`, JSON.stringify(out, null, 1));
