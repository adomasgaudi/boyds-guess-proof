// referee-ruzsa.js — independent recomputation for explore/REFEREE-RUZSA.md
// Written without reading theorem-j-ruzsa*.js. Run: node referee-ruzsa.js > referee-ruzsa.log
// Parts: (A) m(rho) by a different quadrature; (B) thresholds of Corollary RZ by
// optimising over the real exponent n and lambda; (C) attempt to break Theorem J
// with random hedgehogs and real n; (D) true max capacity of 3-spike hedgehogs (e,e,c e).
'use strict';
const PI = Math.PI, SQE = Math.sqrt(Math.E);

// ---------- (A) m(rho) = 2 ∫_0^rho arcsin(s)/s ds = 2 ∫_0^{asin rho} phi*cot(phi) dphi
// Gauss–Legendre 40 points on the smooth phi-integrand (endpoint phi=0: phi*cot phi -> 1).
const GL = (() => { const N = 40, x = [], w = [];
  for (let i = 1; i <= N; i++) { let z = Math.cos(PI * (i - 0.25) / (N + 0.5)), pp;
    for (let it = 0; it < 100; it++) { let p1 = 1, p2 = 0;
      for (let j = 1; j <= N; j++) { const p3 = p2; p2 = p1; p1 = ((2 * j - 1) * z * p2 - (j - 1) * p3) / j; }
      pp = N * (z * p1 - p2) / (z * z - 1); const dz = p1 / pp; z -= dz; if (Math.abs(dz) < 1e-15) break; }
    x.push(z); w.push(2 / ((1 - z * z) * pp * pp)); }
  return { x, w }; })();
function m(rho) {
  if (rho <= 0) return 0; if (rho > 1) rho = 1;
  const A = Math.asin(rho); let s = 0;
  // split into two panels for accuracy near phi = pi/2 (rho=1 is fine: integrand -> 0)
  for (const [a, b] of [[0, A / 2], [A / 2, A]]) {
    for (let i = 0; i < GL.x.length; i++) { const p = (a + b) / 2 + (b - a) / 2 * GL.x[i];
      const f = p < 1e-12 ? 1 : p / Math.tan(p); s += (b - a) / 2 * GL.w[i] * f; } }
  return 2 * s;
}
const out = s => console.log(s);
out('(A) m(1) = ' + m(1).toFixed(13) + '   pi*log2 = ' + (PI * Math.log(2)).toFixed(13));
{ // cross-check m(0.5) with a crude midpoint rule on the original form
  let s = 0, N = 2e6, r = 0.5; for (let i = 0; i < N; i++) { const t = (i + 0.5) * r / N; s += Math.asin(t) / t; }
  out('    m(0.5) GL = ' + m(0.5).toFixed(10) + '   midpoint(2e6) = ' + (2 * s * r / N).toFixed(10)); }

// ---------- (B) Corollary RZ: with u_k = L_k/sqrt(e) (L_k = 1/rho_k), condition
//   exists n>0, lambda > max u^n :  (1/n) sum m(u_k^n/lambda) < 2 pi log(lambda/(lambda-1)).
// Worst case for the free spikes: u = sqrt(e) (rho -> 1/e). Write lambda = e^{n/2} * mu, mu>1 (mu -> 1 allowed as a limit).
function gap(n, mu, free, cs) { // cs: list of c's for the short spikes (u = c sqrt e)
  const lam = Math.exp(n / 2) * mu;
  let L = free * m(1 / mu); for (const c of cs) L += m(Math.pow(c, n) / mu);
  return L / n - 2 * PI * Math.log(lam / (lam - 1));
}
function bestGap(free, cs) { // minimise over n in (0, 12], mu in [1, 6] : grid then coordinate refinement
  let best = [Infinity, 0, 0];
  for (let i = 1; i <= 240; i++) { const n = i * 0.05;
    for (let j = 0; j <= 100; j++) { const mu = 1 + (j === 0 ? 0 : Math.pow(10, -6 + 6.8 * j / 100));
      const g = gap(n, mu, free, cs); if (g < best[0]) best = [g, n, mu]; } }
  let [g, n, mu] = best, hn = 0.05, hm = (mu - 1) * 0.5 + 1e-4;
  for (let it = 0; it < 4000 && (hn > 1e-10 || hm > 1e-12); it++) {
    let moved = false;
    for (const [dn, dm] of [[hn, 0], [-hn, 0], [0, hm], [0, -hm]]) {
      const n2 = n + dn, mu2 = Math.max(1, mu + dm); if (n2 <= 0) continue;
      const g2 = gap(n2, mu2, free, cs); if (g2 < g) { g = g2; n = n2; mu = mu2; moved = true; } }
    if (!moved) { hn /= 2; hm /= 2; } }
  return [g, n, mu];
}
function threshold(free, nShort) { // largest c with bestGap < 0 (bisection on c)
  let lo = 0.01, hi = 1.0;
  if (bestGap(free, Array(nShort).fill(lo))[0] >= 0) return NaN;
  for (let it = 0; it < 45; it++) { const c = (lo + hi) / 2; if (bestGap(free, Array(nShort).fill(c))[0] < 0) lo = c; else hi = c; }
  return lo;
}
out('\n(B1) r = 3, fixed n = 3/2, mu -> 1: solve gap = 0 by bisection');
{ let lo = 0, hi = 1; for (let it = 0; it < 60; it++) { const c = (lo + hi) / 2; if (gap(1.5, 1, 2, [c]) < 0) lo = c; else hi = c; }
  out('    rhs(n=3/2,lambda=e^{3/4}) = ' + (2 * PI * Math.log(Math.exp(.75) / (Math.exp(.75) - 1))).toFixed(10));
  out('    c* = ' + lo.toFixed(7) + '  modulus >= 1/(c* e) = ' + (1 / (lo * Math.E)).toFixed(6));
  for (const c of [0.5, 0.8, 0.85, 0.86]) out('    c=' + c + ' gap = ' + gap(1.5, 1, 2, [c]).toFixed(6)); }

out('\n(B2) two free directions (u = sqrt e), r-2 short ones (u = c sqrt e); optimise n and lambda');
out('    r   c_max      best n    best mu-1     R_r = 1/(c e)');
for (const r of [3, 4, 5, 6, 8, 10, 20]) { const c = threshold(2, r - 2); const [, n, mu] = bestGap(2, Array(r - 2).fill(c - 1e-9));
  out('    ' + String(r).padEnd(4) + c.toFixed(6) + '   ' + n.toFixed(4) + '   ' + (mu - 1).toExponential(2) + '      ' + (1 / (c * Math.E)).toFixed(5));
  const cc = Math.floor(c * 1e4) / 1e4, nn = Math.round(n * 100) / 100, mm = 1 + Math.round((mu - 1) * 1e4) / 1e4;
  out('        certificate: c=' + cc + ' n=' + nn + ' lambda=e^(n/2)*' + mm + ' -> gap ' + gap(nn, mm, 2, Array(r - 2).fill(cc)).toExponential(3) + '  => R_r <= ' + (1 / (cc * Math.E)).toFixed(4)); }
out('\n(B3) one free direction, r-1 short');
for (const r of [3, 4]) { const c = threshold(1, r - 1); out('    r=' + r + '  c_max=' + c.toFixed(6) + '  modulus >= ' + (1 / (c * Math.E)).toFixed(4)); }
out('\n(B4) three free directions: e*4^(-1/3) = ' + (Math.E * Math.pow(4, -1 / 3)).toFixed(5) + ' vs sqrt e = ' + SQE.toFixed(5) +
    ';  J condition for 3 equal at u = sqrt e, best gap = ' + bestGap(3, [])[0].toFixed(6));

// ---------- chart: capacity-1 hedgehog from points x_j (angles) and weights p_j (sum 2).
// Spike k <-> arc (x_k, x_{k+1}); length = max over arc of prod |e^{iu} - z_j|^{p_j}.
function logH(u, xs, ps) { let s = 0; for (let j = 0; j < xs.length; j++) s += ps[j] * Math.log(Math.abs(2 * Math.sin((u - xs[j]) / 2))); return s; }
function arcMaxLog(a, b, xs, ps) { // log H strictly concave on (a,b): golden section
  let lo = a + 1e-13, hi = b - 1e-13; const g = (Math.sqrt(5) - 1) / 2;
  let c = hi - g * (hi - lo), d = lo + g * (hi - lo), fc = logH(c, xs, ps), fd = logH(d, xs, ps);
  for (let it = 0; it < 200 && hi - lo > 1e-14; it++) {
    if (fc > fd) { hi = d; d = c; fd = fc; c = hi - g * (hi - lo); fc = logH(c, xs, ps); }
    else { lo = c; c = d; fc = fd; d = lo + g * (hi - lo); fd = logH(d, xs, ps); } }
  return Math.max(fc, fd);
}
function spikes(xs, ps) { // xs sorted ascending in [0,2pi)
  const N = xs.length, L = [];
  for (let k = 0; k < N; k++) { const a = xs[k], b = k + 1 < N ? xs[k + 1] : xs[0] + 2 * PI; L.push(Math.exp(arcMaxLog(a, b, xs, ps))); }
  return L;
}
// sanity: regular star of N spikes, p = 2/N each -> length 4^{1/N}
{ const N = 3, xs = [0, 2 * PI / 3, 4 * PI / 3]; out('\n(C0) chart sanity, regular 3-star: spike = ' + spikes(xs, [2 / 3, 2 / 3, 2 / 3])[0].toFixed(10) + '  4^(1/3) = ' + Math.pow(4, 1 / 3).toFixed(10));
  out('     two points x=(0,1), p=(1,1) -> opposite spikes of lengths ' + spikes([0, 1], [1, 1]).map(v => v.toFixed(8)).join(', ') + '  (sum must be 4: segment of capacity 1)'); }

// ---------- (C) try to break Theorem J: random hedgehogs, random real n, many lambda.
let rng = 12345; const rand = () => { rng = (rng * 1103515245 + 12345) % 2147483648; return rng / 2147483648; };
{ let worst = Infinity, worstInfo = '';
  for (let t = 0; t < 4000; t++) {
    const N = 1 + Math.floor(rand() * 7); const xs = []; for (let j = 0; j < N; j++) xs.push(rand() * 2 * PI); xs.sort((a, b) => a - b);
    let ps = []; for (let j = 0; j < N; j++) ps.push(Math.pow(rand(), 2) + 1e-3); const S = ps.reduce((a, b) => a + b); ps = ps.map(p => 2 * p / S);
    const L = spikes(xs, ps); const n = 0.1 + rand() * 5;
    const h = L.map(l => Math.pow(l, n)); const M = Math.max(...h);
    for (const f of [1 + 1e-9, 1.001, 1.01, 1.1, 1.5, 3, 10]) { const lam = M * f;
      const s = h.reduce((a, hk) => a + m(hk / lam), 0) / n - 2 * PI * Math.log(lam / (lam - 1));
      // scale-free slack relative to rhs
      const rel = s / (2 * PI * Math.log(lam / (lam - 1)));
      if (rel < worst) { worst = rel; worstInfo = 'N=' + N + ' n=' + n.toFixed(3) + ' lam/M=' + f + ' L=[' + L.map(v => v.toFixed(4)).join(',') + ']'; } } }
  out('\n(C) 4000 random hedgehogs (N=1..7 spikes), random real n in (0.1,5.1), 7 lambdas each:');
  out('    min relative slack of J = ' + worst.toExponential(3) + '   at ' + worstInfo); }

// ---------- (D) true maximum capacity of 3-spike hedgehogs with spikes <= (e, e, c e), any directions.
// capacity d = min_k (allowed_k / L_k) for the capacity-1 chart hedgehog; maximise over chart parameters.
function capFor(params, allowed) { // params: [g1,g2,a1,a2] -> gaps via softmax, weights via softmax
  const e1 = Math.exp(params[0]), e2 = Math.exp(params[1]), gs = [e1, e2, 1].map(v => v / (e1 + e2 + 1) * 2 * PI);
  const f1 = Math.exp(params[2]), f2 = Math.exp(params[3]), ps = [f1, f2, 1].map(v => 2 * v / (f1 + f2 + 1));
  const xs = [0, gs[0], gs[0] + gs[1]]; const L = spikes(xs, ps);
  return Math.min(...L.map((l, k) => allowed[k] / l));
}
function nelderMead(f, x0, step, iters) { // maximise f
  const n = x0.length; let S = [x0.slice()]; for (let i = 0; i < n; i++) { const x = x0.slice(); x[i] += step; S.push(x); }
  let F = S.map(x => f(x));
  for (let it = 0; it < iters; it++) {
    const idx = F.map((v, i) => i).sort((a, b) => F[b] - F[a]); S = idx.map(i => S[i]); F = idx.map(i => F[i]);
    const c = Array(n).fill(0); for (let i = 0; i < n; i++) for (let j = 0; j < n; j++) c[j] += S[i][j] / n;
    const xr = c.map((v, j) => v + (v - S[n][j])), fr = f(xr);
    if (fr > F[0]) { const xe = c.map((v, j) => v + 2 * (v - S[n][j])), fe = f(xe); if (fe > fr) { S[n] = xe; F[n] = fe; } else { S[n] = xr; F[n] = fr; } }
    else if (fr > F[n - 1]) { S[n] = xr; F[n] = fr; }
    else { const xc = c.map((v, j) => v + 0.5 * (S[n][j] - v)), fc = f(xc);
      if (fc > F[n]) { S[n] = xc; F[n] = fc; } else { for (let i = 1; i <= n; i++) { S[i] = S[i].map((v, j) => S[0][j] + 0.5 * (v - S[0][j])); F[i] = f(S[i]); } } } }
  let b = 0; for (let i = 1; i <= n; i++) if (F[i] > F[b]) b = i; return [F[b], S[b]];
}
function maxCap3(c, restarts) {
  let best = 0;
  for (const allowed of [[Math.E, Math.E, c * Math.E], [Math.E, c * Math.E, Math.E], [c * Math.E, Math.E, Math.E]])
    for (let r = 0; r < restarts; r++) { const x0 = [rand() * 2 - 1, rand() * 2 - 1, rand() * 2 - 1, rand() * 2 - 1];
      let [v, x] = nelderMead(p => capFor(p, allowed), x0, 0.5, 600); [v, x] = nelderMead(p => capFor(p, allowed), x, 0.05, 600);
      if (v > best) best = v; }
  return best;
}
out('\n(D) max capacity of hedgehogs with spikes <= (e, e, c e), Nelder–Mead, 3 spike orders x 8 restarts');
out('    c=1 (Dubinin equality e*4^(-1/3) = ' + (Math.E * Math.pow(4, -1 / 3)).toFixed(5) + '): ' + maxCap3(1, 8).toFixed(5));
for (const c of [0.8, 0.8617, 0.88, 0.886, 0.89, 0.9]) { const v = maxCap3(c, 8); out('    c=' + c + ': max cap = ' + v.toFixed(5) + (v < SQE ? '  < sqrt e' : '  >= sqrt e') + '   (sqrt e = ' + SQE.toFixed(5) + ')'); }
{ let lo = 0.86, hi = 0.92; for (let it = 0; it < 14; it++) { const c = (lo + hi) / 2; if (maxCap3(c, 6) < SQE) lo = c; else hi = c; }
  out('    numerical true threshold of the capacity method: c ~ ' + ((lo + hi) / 2).toFixed(4) + '  (modulus >= ' + (1 / ((lo + hi) / 2 * Math.E)).toFixed(4) + ')'); }
