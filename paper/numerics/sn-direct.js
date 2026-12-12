// paper/numerics/sn-direct.js -- direct numerical test of the circle inequality (S_n), written for the paper
// independently of the explore/ scripts (it shares no code with them).
//
// For 2n points e^{i x_j} on the unit circle and weights q_j > 0 with sum q_j = 2n, put
//   H(u) = prod_j |e^{iu} - e^{i x_j}|^{q_j} = prod_j |2 sin((u - x_j)/2)|^{q_j},
// and let M_(1) >= ... >= M_(2n) be the maxima of H on the 2n arcs between consecutive points.
// Conjecture A  <=>  (S_n): M_(1) + M_(n+1) >= 4 for every configuration (paper, Prop. 4.2 and Cor. 4.3).
//
// log H is strictly concave on each arc (second derivative -sum q_j / (4 sin^2((u-x_j)/2)) < 0), so each arc
// maximum is found to machine precision by golden-section search; no linear solve, no conformal-map inversion.
// We MINIMISE F = M_(1) + M_(n+1) over all 4n-2 free parameters by Nelder-Mead with many random restarts.
// A value of F below 4 would be a counterexample to Conjecture A.
//
// Usage: node paper/numerics/sn-direct.js [nmax=8] [starts=200] [seed=1] [it=1200]   (paper runs: nmax=5 starts=60 seed=1 it=1200, stopped after n=4; and steered-only nmax=3 starts=40 seed=3)
const arg = (k, d) => { const a = process.argv.find(s => s.startsWith(k + '=')); return a ? Number(a.split('=')[1]) : d; };
const NMAX = arg("nmax", 8), STARTS = arg("starts", 200), IT = arg("it", 1200);
let seed = arg('seed', 1) >>> 0;
const rnd = () => { seed = (seed * 1664525 + 1013904223) >>> 0; return seed / 4294967296; }; // LCG, reproducible

function logH(x, q, u) { let r = 0; for (let j = 0; j < x.length; j++) r += q[j] * Math.log(Math.abs(2 * Math.sin((u - x[j]) / 2)) + 1e-300); return r; }
function arcMaxLog(x, q, a, b) { // golden section on a strictly concave function
  const g = (Math.sqrt(5) - 1) / 2; let lo = a, hi = b, c = hi - g * (hi - lo), d = lo + g * (hi - lo), fc = logH(x, q, c), fd = logH(x, q, d);
  for (let it = 0; it < 90 && hi - lo > 1e-15; it++) {
    if (fc > fd) { hi = d; d = c; fd = fc; c = hi - g * (hi - lo); fc = logH(x, q, c); }
    else { lo = c; c = d; fc = fd; d = lo + g * (hi - lo); fd = logH(x, q, d); }
  }
  return Math.max(fc, fd);
}
// parameters p (length 4n): first 2n -> gaps between points (softmax, sum 2pi), last 2n -> weights (softmax, sum 2n)
function decode(p, N) {
  const sm = (v, tot) => { const m = Math.max(...v), e = v.map(t => Math.exp(t - m)), z = e.reduce((s, t) => s + t, 0); return e.map(t => tot * t / z); };
  const gaps = sm(p.slice(0, N), 2 * Math.PI), q = sm(p.slice(N), N), x = [0];
  for (let k = 1; k < N; k++) x.push(x[k - 1] + gaps[k - 1]);
  return { x, q, gaps };
}
function arcMaxima(x, q) { const N = x.length, M = [];
  for (let k = 0; k < N; k++) { const a = x[k], b = k + 1 < N ? x[k + 1] : x[0] + 2 * Math.PI; M.push(Math.exp(arcMaxLog(x, q, a, b))); }
  return M; }
function F(p, n) { const { x, q } = decode(p, 2 * n); const M = arcMaxima(x, q).sort((s, t) => t - s); return M[0] + M[n]; }

function nelderMead(f, p0, step, iters) {
  const d = p0.length; let S = [p0.slice()]; for (let i = 0; i < d; i++) { const p = p0.slice(); p[i] += step; S.push(p); }
  let V = S.map(f);
  for (let it = 0; it < iters; it++) {
    const idx = [...S.keys()].sort((i, j) => V[i] - V[j]); S = idx.map(i => S[i]); V = idx.map(i => V[i]);
    const c = Array(d).fill(0); for (let i = 0; i < d; i++) for (let k = 0; k < d; k++) c[k] += S[i][k] / d;
    const pt = t => c.map((ck, k) => ck + t * (S[d][k] - ck));
    const r = pt(-1), fr = f(r);
    if (fr < V[0]) { const e = pt(-2), fe = f(e); if (fe < fr) { S[d] = e; V[d] = fe; } else { S[d] = r; V[d] = fr; } }
    else if (fr < V[d - 1]) { S[d] = r; V[d] = fr; }
    else { const k = pt(fr < V[d] ? -0.5 : 0.5), fk = f(k);
      if (fk < Math.min(fr, V[d])) { S[d] = k; V[d] = fk; }
      else for (let i = 1; i <= d; i++) { S[i] = S[i].map((v, j) => S[0][j] + 0.5 * (v - S[0][j])); V[i] = f(S[i]); } }
  }
  let b = 0; for (let i = 1; i <= d; i++) if (V[i] < V[b]) b = i; return { p: S[b], v: V[b] };
}

// ---- self-tests
console.log('# self-tests');
{ // regular 2n-gon, unit weights: H = |2 sin(n u)|, every arc maximum is 2, F = 4 exactly
  for (const n of [1, 2, 5]) { const N = 2 * n, x = [...Array(N)].map((_, j) => Math.PI * j / n), q = Array(N).fill(1);
    console.log(`regular ${N}-gon, unit weights: arc maxima ${arcMaxima(x, q).map(v => v.toFixed(12)).slice(0, 2).join(', ')} ... (exact 2)`); }
  // one point with weight 2 (a single slit of capacity 1): max |2 sin(u/2)|^2 = 4
  console.log(`single point, weight 2: max H = ${arcMaxima([0], [2])[0].toFixed(12)} (exact 4: the segment of capacity 1 has length 4)`);
}
console.log('\n# minimise F = M_(1) + M_(n+1) over all configurations of 2n weighted points (F < 4 would refute Conjecture A)');
console.log('n  starts  min F found          min F - 4      weights at the minimiser (sorted)');
let worst = Infinity;
for (let n = 1; n <= (process.argv.includes("steered-only") ? 0 : NMAX); n++) { // "steered-only" skips this unconstrained part
  let best = { v: Infinity };
  const starts = Math.max(20, Math.round(STARTS / Math.max(1, n / 2)));
  for (let s = 0; s < starts; s++) {
    const p0 = [...Array(4 * n)].map(() => (rnd() * 2 - 1) * 1.5);
    let r = nelderMead(p => F(p, n), p0, 0.5, IT * n);
    for (const st of [0.1, 0.02, 0.005]) r = nelderMead(p => F(p, n), r.p, st, IT * n); // restarts with shrinking simplices
    if (r.v < best.v) best = r;
  }
  const { q } = decode(best.p, 2 * n);
  worst = Math.min(worst, best.v - 4);
  console.log(`${n}  ${String(starts).padStart(6)}  ${best.v.toFixed(12)}  ${(best.v - 4).toExponential(2).padStart(10)}   ${q.slice().sort((a, b) => b - a).map(t => t.toFixed(3)).join(' ')}`);
}
// The unconstrained infimum 4 is also approached by degenerate configurations (short spikes shrinking to length 0,
// where Conjecture A is trivially an equality). To test the non-degenerate regime, steer the search to a fixed ratio
// beta = M_(n+1)/M_(1) (= b^n/a^n) by a penalty. The penalty only steers: ANY configuration with F < 4 is a counterexample.
// beta = 1/t* = 0.6404 is the ratio in Dimitrov's application (a^n = t^2, b^n = t).
const TSTAR = (Math.sqrt(17) - 1) / 2;
console.log('\n# steered search at fixed length ratio beta = M_(n+1)/M_(1) (penalty 50 (log ratio - log beta)^2)');
console.log('n  beta    starts  min true F found    min F - 4   ratio reached');
for (let n = 2; n <= NMAX; n++) for (const beta of [0.1, 0.4, 1 / TSTAR, 0.9]) {
  const G = p => { const { x, q } = decode(p, 2 * n); const M = arcMaxima(x, q).sort((s, t) => t - s); const f = M[0] + M[n];
    return { f, ratio: M[n] / M[0], g: f + 50 * Math.log(M[n] / M[0] / beta) ** 2 }; };
  let best = { f: Infinity }; const starts = Math.max(10, Math.round(STARTS / (2 * n)));
  for (let s = 0; s < starts; s++) {
    const p0 = [...Array(4 * n)].map(() => (rnd() * 2 - 1) * 1.5);
    let r = nelderMead(p => G(p).g, p0, 0.5, IT * n); for (const st of [0.1, 0.02, 0.005]) r = nelderMead(p => G(p).g, r.p, st, IT * n);
    const e = G(r.p); if (e.f < best.f) best = e;
  }
  worst = Math.min(worst, best.f - 4);
  console.log(`${n}  ${beta.toFixed(4)}  ${String(starts).padStart(6)}  ${best.f.toFixed(12)}  ${(best.f - 4).toExponential(2).padStart(10)}   ${best.ratio.toFixed(4)}`);
}
console.log(`\nsmallest value of F - 4 found over all searches: ${worst.toExponential(3)}  (${worst < -1e-9 ? 'COUNTEREXAMPLE CANDIDATE' : 'no counterexample'})`);
// arithmetic used in the paper
const ts = (Math.sqrt(17) - 1) / 2;
console.log(`\n# constants: t* = (sqrt17-1)/2 = ${ts.toFixed(10)}, t*^2 + t* = ${(ts * ts + ts).toFixed(12)}`);
console.log(`(log 2)/4 = ${(Math.log(2) / 4).toFixed(10)};  (1/2) log t* = ${(Math.log(ts) / 2).toFixed(10)};  ratio ${(Math.log(ts) / 2 / (Math.log(2) / 4)).toFixed(6)}`);
console.log(`log t* = ${Math.log(ts).toFixed(10)};  (1/2) log(1+sqrt2) = ${(Math.log(1 + Math.SQRT2) / 2).toFixed(10)};  log theta0 = ${Math.log(1.324717957244746).toFixed(10)}`);
