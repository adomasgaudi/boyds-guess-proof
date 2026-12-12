// boyd-s-smyth-coef.js — Smyth's series F(z) = P(0)P(z)/P*(z) (P* = z^n P(1/z)), exact BigInt coefficients.
// F = 1 + a_l z^l + ...; Lemma S1 (BOYD-S-SMYTH.md §2): M(P) >= (A + sqrt(A^2+16))/4 with A = |a_l|.
// Part 1: survivors of BOYD-REDUCTION §6 (JSON) + Boyd's cubic family. Part 2: exhaustive check over monic P,
// coefficients in {-1,0,1}, P(0) = ±1, P != ±P*, degree <= NMAX: Lemma S1 never violated; class statistics.
'use strict';
const L = require('./boyd-s-smyth-lib.js');
const NMAX = +(process.argv[2] || 12), NT = 40;
function series(c /* highest first */, N = NT) { // returns F coefficients BigInt[0..N)
  const n = c.length - 1; const P = c.slice().reverse().map(BigInt); // P[i] = coeff of x^i
  const Ps = c.map(BigInt); // P*[i] = coeff of x^{n-i} of P = c[i]
  const p0 = P[0]; const num = P.map(v => v * p0);
  const F = []; for (let m = 0; m < N; m++) { let s = m <= n ? num[m] : 0n; for (let i = 1; i <= Math.min(m, n); i++) s -= Ps[i] * F[m - i]; F.push(s); } // Ps[0] = 1
  return F; }
function lead(F) { for (let m = 1; m < F.length; m++) if (F[m] !== 0n) return [m, F[m]]; return [0, 0n]; }
const bound = A => (A + Math.sqrt(A * A + 16)) / 4;
function parse(s) { // "x^5-x^3-x^2+x+1" -> highest-first coeffs
  const terms = s.replace(/-/g, '+-').split('+').filter(Boolean); let deg = 0; const mp = {};
  for (let t of terms) { let sg = 1; if (t[0] === '-') { sg = -1; t = t.slice(1); } let co = 1, e = 0;
    const m = t.match(/^(\d*)\*?(x(\^(\d+))?)?$/); if (m[1]) co = +m[1]; if (m[2]) e = m[4] ? +m[4] : 1; mp[e] = (mp[e] || 0) + sg * co; deg = Math.max(deg, e); }
  const c = []; for (let e = deg; e >= 0; e--) c.push(mp[e] || 0); return c; }
console.log('Part 1: survivors (JSON R1smallest + nonrecipSmallest) and Boyd family');
const seen = new Set(); const rows = [];
for (const f of ['n18-b1', 'n10-b2', 'n8-b3']) { const J = require('./boyd-reduction-search-' + f + '.json');
  for (const e of [...J.R1smallest, ...J.nonrecipSmallest]) { if (seen.has(e.poly)) continue; seen.add(e.poly); rows.push(e.poly); } }
for (const m of [1, 2, 3, 4]) rows.push(`x^${3 * m}+x^${2 * m}-1`);
for (const s of rows) { const c = parse(s); const st = L.stats(c); const F = series(c); const [l, a] = lead(F);
  const A = Number(a < 0n ? -a : a); const M = Math.exp(st.logM); const need = 1.5 * st.k / st.n * L.LT;
  console.log(`${s.padEnd(44)} n=${st.n} k=${st.k} j=${st.j} t=${st.t.toFixed(4)} logM=${st.logM.toFixed(4)} S-need=${(st.k * 3 > 2 * st.n ? need : NaN).toFixed(4)} l=${l} a_l=${a} F[l..l+5]=${F.slice(l, l + 6).join(',')} S1:${(M >= bound(A) - 1e-12) ? 'ok' : 'VIOLATED'}`); }
console.log('\nPart 2: exhaustive, coefficients {-1,0,1}, P(0)=±1, P != ±P*, degree <= ' + NMAX);
const byA = {}; let viol = 0, total = 0; const hardR1 = [];
for (let n = 2; n <= NMAX; n++) for (let code = 0; code < Math.pow(3, n - 1) * 2; code++) {
  const c = [1]; let x = code; for (let i = 0; i < n - 1; i++) { c.push((x % 3) - 1); x = Math.floor(x / 3); } c.push(x % 2 ? 1 : -1);
  if (L.isRecip(c)) continue; // P = ±P*, F constant
  const F = series(c, 2 * n + 2); const [l, a] = lead(F); if (l === 0) continue; total++;
  const A = Number(a < 0n ? -a : a); const st = L.stats(c, 1e-9); const M = Math.exp(st.logM);
  if (M < bound(A) - 1e-9) { viol++; console.log('VIOLATION', c.join(','), M, A); }
  const key = A >= 4 ? '>=4' : String(A); const b = byA[key] || (byA[key] = { count: 0, minLogM: 9, minLogMR1: 9, minT: 9, ex: '' });
  b.count++; if (st.logM < b.minLogM) { b.minLogM = st.logM; b.ex = c.join(','); } if (st.t < b.minT && st.u === 0) b.minT = st.t;
  if (3 * st.k > 2 * n && st.u === 0) { b.minLogMR1 = Math.min(b.minLogMR1, st.logM); if (A === 1) hardR1.push({ c: c.join(','), n, k: st.k, logM: st.logM, need: 1.5 * st.k / n * L.LT }); }
}
console.log('polys tested', total, 'violations of S1', viol);
for (const k of Object.keys(byA)) { const b = byA[k]; console.log(`|a_l|=${k}: count=${b.count} min logM=${b.minLogM.toFixed(5)} (bound ${k === '>=4' ? '' : Math.log(bound(+k)).toFixed(5)}) min t (no circle roots)=${b.minT.toFixed(4)} min logM with k>2n/3=${b.minLogMR1.toFixed(5)}  ex ${b.ex}`); }
hardR1.sort((p, q) => (p.logM - p.need) - (q.logM - q.need));
console.log('k>2n/3, |a_l|=1, smallest S-margins:'); for (const h of hardR1.slice(0, 12)) console.log(`  [${h.c}] n=${h.n} k=${h.k} logM=${h.logM.toFixed(5)} need=${h.need.toFixed(5)} margin=${(h.logM - h.need).toFixed(5)}`);
