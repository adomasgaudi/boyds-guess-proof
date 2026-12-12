// theorem-j-ruzsa.js — for explore/THEOREM-J-USES.md, §2 (Delaygue's Ruzsa paper, arXiv 2502.13068).
// Run from explore/:  node theorem-j-ruzsa.js
//
// Theorem J (SN-ATTEMPT §3.2), in the free-exponent form used here: for a hedgehog of capacity d whose
// spikes (in any directions) have lengths L_k, every real n > 0 and every lambda > max_k (L_k/d)^n give
//     (1/n) * sum_k m((L_k/d)^n / lambda) >= 2*pi*log(lambda/(lambda-1)),   m(r) = 2*int_0^r asin(s)/s ds.
// (SN-ATTEMPT states it with sum q_j = 2n; its proof never uses that n is an integer: §3.4 "gamma-variant".)
// So if lengths are bounded by l_k and some (n, lambda) makes the left side SMALLER than the right side
// with u_k = l_k/d0, then the capacity is < d0.
//
// Delaygue: f has radius rho > 1/e, r singular directions; the hedgehog has spikes of length 1/|alpha_i| < e;
// the argument closes iff capacity < sqrt(e) (Hankel determinants divisible by exp(n^2/2 + o(n^2))).
'use strict';
const { tips, nm, TAU } = require('./sn-core.js');

// m(r) = 2 int_0^{asin r} theta*cot(theta) dtheta   (substitution s = sin theta; smooth integrand)
function m(r) {
  if (r <= 0) return 0;
  const T = Math.asin(Math.min(r, 1)), N = 2000, h = T / N;
  const g = t => (t < 1e-12 ? 1 : t * Math.cos(t) / Math.sin(t));
  let s = g(0) + g(T);
  for (let i = 1; i < N; i++) s += (i % 2 ? 4 : 2) * g(i * h);
  return 2 * s * h / 3;
}

// Fast m for scans: table in theta = asin(r) (m is smooth in theta), linear interpolation; error < 1e-7.
const MT = 20000, mTab = Array.from({ length: MT + 1 }, (_, i) => m(Math.sin(i * Math.PI / 2 / MT)));
const mExact = m;
function mFast(r) { if (r <= 0) return 0; const t = Math.asin(Math.min(r, 1)) / (Math.PI / 2) * MT, i = Math.min(MT - 1, Math.floor(t)), f = t - i; return mTab[i] * (1 - f) + mTab[i + 1] * f; }
// Best slack of (J) over n and lambda for normalised spike bounds u (capacity normalised to 1).
// Negative slack => such a hedgehog cannot have capacity 1 => capacity < d0.
function jSlack(u) {
  const umax = Math.max(...u);
  if (umax < 1) return -Infinity; // a capacity-1 hedgehog has a spike of length >= 1
  let best = Infinity, arg = null;
  for (let n = 0.05; n <= 8; n *= 1.03) {
    const lo = Math.pow(umax, n);
    for (let t = 1e-6; t <= 3; t *= 1.15) {          // lambda = lo*(1+t), and lambda > 1
      const lam = Math.max(lo * (1 + t), 1 + 1e-9);
      let L = 0; for (const x of u) L += mFast(Math.pow(x, n) / lam);
      const s = L / n - TAU * Math.log(lam / (lam - 1));
      if (s < best) { best = s; arg = { n, lam }; }
    }
  }
  return best === Infinity ? Infinity : Object.assign({ s: best }, arg).s;
}
function jArg(u) { // same scan, returns the minimiser too
  const umax = Math.max(...u); let best = { s: Infinity };
  for (let n = 0.05; n <= 8; n *= 1.03) { const lo = Math.pow(umax, n);
    for (let t = 1e-6; t <= 3; t *= 1.15) { const lam = Math.max(lo * (1 + t), 1 + 1e-9);
      let L = 0; for (const x of u) L += mFast(Math.pow(x, n) / lam);
      const s = L / n - TAU * Math.log(lam / (lam - 1)); if (s < best.s) best = { s, n, lam }; } }
  return best;
}

// Largest c in (0,1] such that spikes (long x k, c*long x (r-k)) are refuted, by bisection on c.
function threshold(longU, k, r) {
  const ok = c => jSlack([...Array(k).fill(longU), ...Array(r - k).fill(c * longU)]) < 0;
  if (!ok(1e-9)) return 0; if (ok(1)) return 1;
  let a = 1e-9, b = 1; for (let i = 0; i < 40; i++) { const c = (a + b) / 2; if (ok(c)) a = c; else b = c; }
  return a;
}

// Exact upper envelope: max capacity of a hedgehog with spike lengths <= l_k (given order around 0 is free).
// Chart: capacity-1 hedgehogs <-> atoms x_j, weights p_j > 0, sum p = 2 (SN-ATTEMPT §1.1); spike lengths = arc maxima.
// Capacity of the scaled hedgehog fitting under bounds l: min_k l_{sigma(k)} / L_k, maximised over chart and order.
function perms(a) { if (a.length <= 1) return [a]; const o = []; a.forEach((x, i) => perms([...a.slice(0, i), ...a.slice(i + 1)]).forEach(p => o.push([x, ...p]))); return o; }
function maxCap(l, restarts = 12) {
  const N = l.length; let best = 0;
  const seen = new Set();
  for (const pl of perms(l)) { const key = pl.join(','); if (seen.has(key)) continue; seen.add(key);
    const f = y => { // y: N-1 gap logits + N weight logits
      const g = y.slice(0, N).map(Math.exp), gs = g.reduce((a, b) => a + b);
      const x = []; let acc = 0; for (let j = 0; j < N; j++) { x.push(acc); acc += TAU * g[j] / gs; }
      const w = y.slice(N).map(Math.exp), ws = w.reduce((a, b) => a + b), p = w.map(v => 2 * v / ws);
      const T = tips(x, p); let c = Infinity;
      for (let k = 0; k < N; k++) c = Math.min(c, pl[k] / Math.exp(T[k].v));
      return -c;
    };
    for (let rs = 0; rs < restarts; rs++) {
      const y0 = Array.from({ length: 2 * N }, () => (Math.random() - 0.5) * 1.5);
      let r = nm(f, y0, 3000, 0.4); r = nm(f, r.x, 3000, 0.05);
      if (-r.v > best) best = -r.v;
    }
  }
  return best;
}

const E = Math.E, d0 = Math.sqrt(E), uL = E / d0; // normalised length of a spike of length e: sqrt(e) = 1.6487
const out = [];
const log = s => { console.log(s); out.push(s); };

log('# theorem-j-ruzsa.js output');
log(`m(1) = ${m(1).toFixed(10)}  (pi log 2 = ${(Math.PI * Math.LN2).toFixed(10)})`);
// Sanity 1: J reproduces Dubinin for r equal spikes: capacity <= l * 4^(-1/r).
for (const r of [1, 2, 3, 4, 6]) {
  // find largest normalised equal length refuted: Dubinin says u^r < 4  <=>  refuted iff u < 4^(1/r)
  let a = 1, b = 5; for (let i = 0; i < 40; i++) { const c = (a + b) / 2; if (jSlack(Array(r).fill(c)) < 0) a = c; else b = c; }
  log(`sanity r=${r}: J refutes equal spikes up to u=${a.toFixed(5)}; Dubinin 4^(1/r)=${Math.pow(4, 1 / r).toFixed(5)}`);
}
log(`Delaygue r=2: normalised long spike u=${uL.toFixed(5)}; J slack (negative = works) ${jSlack([uL, uL]).toFixed(5)}; Dubinin e/2=${(E / 2).toFixed(4)} < sqrt(e)=${d0.toFixed(4)}`);
log(`Delaygue r=3 all long: J slack ${jSlack([uL, uL, uL]).toFixed(5)} (positive: fails, as Dubinin: e*4^(-1/3)=${(E * Math.pow(4, -1 / 3)).toFixed(4)} > sqrt(e))`);

log('\n## Thresholds: k spikes of length up to e, r-k spikes of length up to c*e; largest c that J refutes (capacity < sqrt(e))');
log('| r | k long | c* (J) | shortest allowed |alpha| of the short directions = 1/(c* e) |');
log('|---|---|---|---|');
const rows = [];
for (const [r, k] of [[3, 2], [4, 2], [5, 2], [6, 2], [8, 2], [10, 2], [20, 2], [4, 3], [3, 1], [4, 1]]) {
  const c = threshold(uL, k, r); rows.push({ r, k, c });
  log(`| ${r} | ${k} | ${c.toFixed(4)} | ${c > 0 ? (1 / (c * E)).toFixed(4) : '–'} |`);
}

log('\n## Exact envelope (numerical max over all hedgehogs), r = 3, lengths (e, e, c*e): is capacity < sqrt(e)?');
for (const c of [0.3, 0.5, 0.6, 0.7, 0.8, 0.9]) {
  const mc = maxCap([E, E, c * E], 6);
  log(`c=${c}: max capacity ~ ${mc.toFixed(5)} vs sqrt(e)=${d0.toFixed(5)} -> ${mc < d0 ? 'below' : 'NOT below'}; J refutes: ${jSlack([uL, uL, c * uL]) < 0}`);
}
const c32 = rows[0].c;
const mc32 = maxCap([E, E, c32 * E], 10);
log(`at J's threshold c*=${c32.toFixed(4)}: max capacity ~ ${mc32.toFixed(5)} (must be <= sqrt(e) if J is right)`);
const a32 = jArg([uL, uL, c32 * 0.999 * uL]); log(`J minimiser just below c*: n=${a32.n.toFixed(3)}, lambda/umax^n=${(a32.lam / Math.pow(uL, a32.n)).toFixed(4)}`);
// exact threshold by bisection on c with maxCap
let a = 0.3, b = 1; for (let i = 0; i < 14; i++) { const c = (a + b) / 2; if (maxCap([E, E, c * E], 6) < d0) a = c; else b = c; }
log(`exact threshold (numerical, r=3, k=2): c ~ ${a.toFixed(3)}  (method limit; J gives ${c32.toFixed(4)})`);

require('fs').writeFileSync(__dirname + '/theorem-j-ruzsa.log', out.join('\n') + '\n');
