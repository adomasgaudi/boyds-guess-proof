// Independent check of Conjecture A (explore/DIMITROV-CONSTANT.md) by a method different from the
// author's boundary-element solver: the exact exterior conformal map onto a radial-slit hedgehog.
//
//   F(w) = C * w * prod_k (1 - e^{i s_k}/w)^{t_k/pi},   |w| > 1,   t_k > 0, sum t_k = 2 pi.
//
// On |w| = 1, arg F is constant on each arc (s_k, s_{k+1}) and jumps by t_k at e^{i s_k}, so the circle
// goes onto N radial slits from 0 (the arcs are the slits, the points e^{i s_k} go to the centre).
// F(w) ~ C w at infinity, so the capacity (= transfinite diameter) of the hedgehog is exactly C.
// The slit lengths are C * max_{arc k} |F/C|. No linear system, no discretisation: lengths come from a
// 1-D maximisation on each arc (dense sampling + golden section), accurate to ~1e-12 relative.
//
// Maximising capacity over hedgehogs with spike-length bounds L_k (cyclic label order fixed) is then
//   sup over (s, t) of  min_k L_k / ell_k(s, t),   ell_k = max_{arc k} |F/C|.
// node explore/dimitrov-check-sc.js [quick]
const quick = process.argv.includes('quick');
const argOf = k => { const a = process.argv.find(x => x.startsWith(k + '=')); return a ? a.split('=')[1].split(',').map(Number) : null; };
const onlyN = argOf('n'), onlyB = argOf('b'), searchOnly = process.argv.includes('search-only');
// usage for parallel runs: node dimitrov-check-sc.js search-only n=4 b=0.5

// ---------- the map ----------
function logAbsF(s, g, x) { // log|F/C| at w = e^{ix}: log|w| = 0; sum g_k log|1 - e^{i(s_k - x)}| = g_k log|2 sin((x - s_k)/2)|
  let r = 0; for (let k = 0; k < s.length; k++) r += g[k] * Math.log(Math.abs(2 * Math.sin((x - s[k]) / 2)) + 1e-300); return r;
}
function argF(s, g, x) { // arg(F/C) at e^{ix}, mod 2 pi: x + sum g_k arg(1 - e^{i(s_k - x)})
  let a = x; for (let k = 0; k < s.length; k++) { const u = s[k] - x; a += g[k] * Math.atan2(-Math.sin(u), 1 - Math.cos(u)); } return a;
}
// lengths (and tip directions) of the N slits, for prevertices s (increasing, in [0, 2pi)) and angles t
function slits(s, t, S = 64) {
  const N = s.length, g = t.map(x => x / Math.PI), out = [];
  for (let k = 0; k < N; k++) {
    const a = s[k], b = (k + 1 < N ? s[k + 1] : s[0] + 2 * Math.PI);
    let bx = a, bv = -Infinity;
    for (let j = 1; j < S; j++) { const x = a + (b - a) * j / S; const v = logAbsF(s, g, x); if (v > bv) { bv = v; bx = x; } }
    let lo = Math.max(a, bx - (b - a) / S), hi = Math.min(b, bx + (b - a) / S); // golden section
    const r = (Math.sqrt(5) - 1) / 2; let x1 = hi - r * (hi - lo), x2 = lo + r * (hi - lo), f1 = logAbsF(s, g, x1), f2 = logAbsF(s, g, x2);
    for (let it = 0; it < 60; it++) { if (f1 < f2) { lo = x1; x1 = x2; f1 = f2; x2 = lo + r * (hi - lo); f2 = logAbsF(s, g, x2); } else { hi = x2; x2 = x1; f2 = f1; x1 = hi - r * (hi - lo); f1 = logAbsF(s, g, x1); } }
    const xm = (lo + hi) / 2; out.push({ len: Math.exp(logAbsF(s, g, xm)), dir: argF(s, g, xm), x: xm });
  }
  return out;
}
// parameters: N prevertex gaps and N angles, both via softmax (2N reals), rotation fixed by s_0 = 0
function decode(p, N) {
  const sm = v => { const m = Math.max(...v), e = v.map(x => Math.exp(x - m)), z = e.reduce((a, b) => a + b); return e.map(x => 2 * Math.PI * x / z); };
  const gaps = sm(p.slice(0, N)), t = sm(p.slice(N, 2 * N)); const s = [0]; for (let k = 1; k < N; k++) s.push(s[k - 1] + gaps[k - 1]);
  return { s, t };
}
function capFor(p, L) { const N = L.length, { s, t } = decode(p, N); const sl = slits(s, t, 24); let m = Infinity; for (let k = 0; k < N; k++) m = Math.min(m, L[k] / sl[k].len); return m; }

// ---------- self-tests ----------
if (!searchOnly && require.main === module) {
console.log('=== self-tests of the conformal-map solver');
{ const sl = slits([0], [2 * Math.PI]); console.log(`one slit: C=1 gives length ${sl[0].len.toFixed(12)} (exact 4)`); }
for (const N of [2, 3, 5, 8]) { const s = [...Array(N)].map((_, k) => 2 * Math.PI * k / N), t = Array(N).fill(2 * Math.PI / N);
  const sl = slits(s, t); console.log(`regular ${N}-star: cap/len = ${(1 / sl[0].len).toFixed(12)}  exact 4^(-1/N) = ${Math.pow(4, -1 / N).toFixed(12)}`); }
for (const [n, b] of [[2, 0.5], [3, 0.7], [5, 0.9]]) { // alternating star: solve for the symmetric parameters by maximising
  const L = []; for (let k = 0; k < n; k++) { L.push(1); L.push(b); }
  const r = optimise(L, 1, 3000, 'alt'); console.log(`alternating n=${n} b=${b}: max cap ${r.best.toFixed(10)}  formula ((1+b^n)/4)^(1/n) = ${Math.pow((1 + b ** n) / 4, 1 / n).toFixed(10)}`);
}
// (alternating via the smooth method is in the search below)
// cross-check against the author's BEM solver on random hedgehogs produced by the map
{ let worst = 0; const { hedgehog, C } = require('./dimitrov-capacity.js'); let seed = 3; const rnd = () => { seed = (seed * 1103515245 + 12345) % 2147483648; return seed / 2147483648; };
  for (let trial = 0; trial < (quick ? 3 : 8); trial++) { const N = 2 + (trial % 5); const p = [...Array(2 * N)].map(() => rnd() * 2 - 1);
    const { s, t } = decode(p, N); const sl = slits(s, t); const verts = sl.map(o => C.mul([o.len, 0], C.exp(o.dir)));
    const bem = hedgehog(verts, 60); worst = Math.max(worst, Math.abs(bem - 1)); }
  console.log(`random hedgehogs built by the map (C = 1): author's BEM capacity differs from 1 by at most ${worst.toExponential(2)}`); }

}
// ---------- optimiser: Nelder-Mead on 2N reals, many restarts ----------
function nm(f, x0, iters, step) { const n = x0.length; let P = [x0.slice()]; for (let i = 0; i < n; i++) { const y = x0.slice(); y[i] += step; P.push(y); }
  let F = P.map(f); for (let it = 0; it < iters; it++) { const idx = [...F.keys()].sort((a, b) => F[b] - F[a]); P = idx.map(i => P[i]); F = idx.map(i => F[i]); // maximise
    const c = Array(n).fill(0); for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) c[j] += P[i][j] / n;
    const xr = c.map((v, j) => v + (v - P[n][j])), fr = f(xr);
    if (fr > F[0]) { const xe = c.map((v, j) => v + 2 * (v - P[n][j])), fe = f(xe); if (fe > fr) { P[n] = xe; F[n] = fe; } else { P[n] = xr; F[n] = fr; } }
    else if (fr > F[n - 1]) { P[n] = xr; F[n] = fr; }
    else { const xc = c.map((v, j) => v + 0.5 * (P[n][j] - v)), fc = f(xc); if (fc > F[n]) { P[n] = xc; F[n] = fc; } else { for (let i = 1; i <= n; i++) { P[i] = P[i].map((v, j) => P[0][j] + 0.5 * (v - P[0][j])); F[i] = f(P[i]); } } } }
  let bi = 0; for (let i = 1; i <= n; i++) if (F[i] > F[bi]) bi = i; return [P[bi], F[bi]]; }
let seedG = 12345; const rndG = () => { seedG = (seedG * 1103515245 + 12345) % 2147483648; return seedG / 2147483648; };
function optimise(L, restarts, iters, mode) { const N = L.length, f = p => capFor(p, L); let best = -1, bp = null;
  for (let r = 0; r < restarts; r++) { let p;
    if (mode === 'alt' && r === 0) p = Array(2 * N).fill(0); else p = [...Array(2 * N)].map(() => (rndG() * 2 - 1) * (r % 3 === 0 ? 0.3 : 1.5));
    let x = p, fx; for (let round = 0; round < 4; round++) { [x, fx] = nm(f, x, iters, round === 0 ? 0.5 : 0.1); }
    if (fx > best) { best = fx; bp = x; } }
  return { best, bp }; }

// ---------- smooth formulation: prescribed lengths L and angles t; Newton-solve the prevertices ----------
// unknowns: gaps g_1..g_{N-1} between prevertices (g_N = 2pi - sum), equations log ell_k - log ell_N = log L_k - log L_N.
function solvePrev(t, L, gInit) { const N = L.length; let g = gInit ? gInit.slice() : Array(N - 1).fill(2 * Math.PI / N);
  const prev = g => { const s = [0]; for (let k = 1; k < N; k++) s.push(s[k - 1] + g[k - 1]); return s; };
  const res = g => { const sl = slits(prev(g), t, 32); const lN = Math.log(sl[N - 1].len); return sl.slice(0, N - 1).map((o, k) => Math.log(o.len) - lN - (Math.log(L[k]) - Math.log(L[N - 1]))); };
  const ok = g => g.every(x => x > 1e-9) && g.reduce((a, b) => a + b, 0) < 2 * Math.PI - 1e-9;
  let r = res(g), nr = Math.hypot(...r);
  for (let it = 0; it < 60 && nr > 1e-12; it++) { const J = []; const h = 1e-7;
    for (let j = 0; j < N - 1; j++) { const gp = g.slice(); gp[j] += h; const rp = res(gp); J.push(rp.map((v, i) => (v - r[i]) / h)); } // J[j][i] = d r_i / d g_j
    const A = r.map((_, i) => J.map(col => col[i])); const dx = lsolve(A, r.map(v => -v));
    let lam = 1; for (; lam > 1e-6; lam /= 2) { const gn = g.map((v, j) => v + lam * dx[j]); if (!ok(gn)) continue; const rn = res(gn), nn = Math.hypot(...rn); if (nn < nr) { g = gn; r = rn; nr = nn; break; } }
    if (lam <= 1e-6) break; }
  const sl = slits(prev(g), t, 48); return { cap: L[N - 1] / sl[N - 1].len, g, resid: nr }; }
function lsolve(A, b) { const n = b.length; A = A.map(r => r.slice()); b = b.slice(); for (let k = 0; k < n; k++) { let p = k; for (let i = k + 1; i < n; i++) if (Math.abs(A[i][k]) > Math.abs(A[p][k])) p = i; [A[k], A[p]] = [A[p], A[k]]; [b[k], b[p]] = [b[p], b[k]];
  for (let i = k + 1; i < n; i++) { const f = A[i][k] / A[k][k]; for (let j = k; j < n; j++) A[i][j] -= f * A[k][j]; b[i] -= f * b[k]; } }
  const x = Array(n).fill(0); for (let i = n - 1; i >= 0; i--) { let s = b[i]; for (let j = i + 1; j < n; j++) s -= A[i][j] * x[j]; x[i] = s / A[i][i]; } return x; }
// maximise capacity over the directions (angles t) for fixed lengths L
function maxOverDirections(L, restarts, iters) { const N = L.length; let best = -1, bt = null, bres = 0;
  const sm = v => { const m = Math.max(...v), e = v.map(x => Math.exp(x - m)), z = e.reduce((a, b) => a + b); return e.map(x => 2 * Math.PI * x / z); };
  for (let r = 0; r < restarts; r++) { let gw = null;
    const f = q => { const t = sm(q); if (t.some(x => x < 1e-6)) return -1; const o = solvePrev(t, L, gw); if (o.resid > 1e-8) { const o2 = solvePrev(t, L, null); if (o2.resid > 1e-8) return -1; gw = o2.g; return o2.cap; } gw = o.g; return o.cap; };
    let q = r === 0 ? Array(N).fill(0) : [...Array(N)].map(() => (rndG() * 2 - 1) * 1.0), fq;
    for (let round = 0; round < 3; round++) [q, fq] = nm(f, q, iters, round === 0 ? 0.4 : 0.05);
    if (fq > best) { best = fq; bt = sm(q); } }
  return { best, t: bt }; }

module.exports = { slits, decode, capFor, optimise, solvePrev, maxOverDirections };
if (require.main !== module) return; // library use: stop here

// ---------- the search for a counterexample to Conjecture A ----------
console.log('\n=== Conjecture A: n spikes <= 1 and n spikes <= b, all cyclic label orders up to rotation/reflection (n<=4), random orders (n>=5)');
function orders(n) { // cyclic binary words with n ones (a) and n zeros (b), up to rotation
  const N = 2 * n, seen = new Set(), res = [];
  for (let m = 0; m < (1 << N); m++) { let c = 0; for (let i = 0; i < N; i++) c += (m >> i) & 1; if (c !== n) continue;
    let canon = Infinity; for (let r = 0; r < N; r++) { const rot = ((m >> r) | (m << (N - r))) & ((1 << N) - 1); canon = Math.min(canon, rot); }
    if (!seen.has(canon)) { seen.add(canon); res.push(canon); } }
  return res; }
const ns = onlyN || (quick ? [1, 2, 3] : [1, 2, 3, 4, 5, 6]);
const bs = onlyB || (quick ? [0.5, 0.9] : [0.05, 0.3, 0.5, 0.7, 0.9, 0.99]);
let worstRatio = 0, worstCase = '';
for (const n of ns) { let ords = orders(n); if (n >= 5) { ords = ords.filter((_, i) => i % Math.ceil(ords.length / 12) === 0); }
  for (const b of bs) { const formula = Math.pow((1 + b ** n) / 4, 1 / n); let rowBest = 0, rowOrd = '';
    for (const m of ords) { const L = []; for (let i = 0; i < 2 * n; i++) L.push((m >> i) & 1 ? 1 : b);
      const restarts = quick ? 2 : (n <= 3 ? 6 : 3); const iters = quick ? 150 : 60 * 2 * n;
      const r = maxOverDirections(L, restarts, iters);
      const ratio = r.best / formula; if (ratio > rowBest) { rowBest = ratio; rowOrd = L.map(v => v === 1 ? 'a' : 'b').join(''); }
      if (ratio > worstRatio) { worstRatio = ratio; worstCase = `n=${n} b=${b} order ${L.map(v => v === 1 ? 'a' : 'b').join('')}`; } }
    console.log(`n=${n} b=${b}: ${ords.length} orders; best cap / formula - 1 = ${(rowBest-1).toExponential(3)} (order ${rowOrd})`); } }
console.log(`WORST ratio over all searched cases: ${worstRatio.toFixed(9)} at ${worstCase}`);
