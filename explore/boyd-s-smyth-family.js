// boyd-s-smyth-family.js — For each A from boyd-s-smyth-limit.js (1–3 roots outside, log M(A) < 0.4218),
// search integer B (coeffs in [-CB,CB], deg <= deg A + EXTRA, B(0) = ±1, B != ±A*) with |B| <= |A| on |z| = 1
// (grid test), then compute Q_m = x^m A + B for several m: #roots outside, M, and the Conjecture-S margin
// log M - (3k/(2n)) log θ0 for alpha = 1/root (k = n - #outside(Q)). Negative margin = counterexample candidate.
'use strict';
const L = require('./boyd-s-smyth-lib.js');
const D = +(process.argv[2] || 6), CB = +(process.argv[3] || 1), EXTRA = +(process.argv[4] || 1);
const evalAt = (c, cr, ci) => { let re = 0, im = 0; for (const a of c) { const nr = re * cr - im * ci + a, ni = re * ci + im * cr; re = nr; im = ni; } return Math.hypot(re, im); };
const G = 720, grid = []; for (let s = 0; s < G; s++) grid.push([Math.cos(2 * Math.PI * (s + 0.5) / G), Math.sin(2 * Math.PI * (s + 0.5) / G)]);
const As = [];
for (let d = 2; d <= D; d++) for (let code = 0; code < Math.pow(3, d); code++) {
  const c = [1]; let x = code; for (let i = 0; i < d; i++) { c.push((x % 3) - 1); x = Math.floor(x / 3); }
  if (c[d] === 0) continue; const s = L.stats(c, 1e-7); if (s.u || s.k < 1 || s.k > 3 || s.logM >= L.BOYD) continue;
  As.push({ c, out: s.k, logM: s.logM, absA: grid.map(([a, b]) => evalAt(c, a, b)) });
}
console.log('A candidates:', As.length);
const res = [];
for (const A of As) {
  const dA = A.c.length - 1, rev = A.c.slice().reverse();
  for (let dB = 0; dB <= dA + EXTRA; dB++) {
    const tot = Math.pow(2 * CB + 1, dB + 1);
    for (let code = 0; code < tot; code++) {
      const b = []; let x = code; for (let i = 0; i <= dB; i++) { b.push((x % (2 * CB + 1)) - CB); x = Math.floor(x / (2 * CB + 1)); }
      if (b[0] === 0) continue; // leading coefficient nonzero (b highest first)
      if (Math.abs(b[dB]) !== 1) continue; // B(0) = ±1, so Q_m(0) = ±1 (unit)
      if (dB === dA && (b.every((v, i) => v === rev[i]) || b.every((v, i) => v === -rev[i]))) continue;
      let ok = true; for (let s = 0; s < G; s++) { if (evalAt(b, grid[s][0], grid[s][1]) > A.absA[s] * (1 + 1e-9)) { ok = false; break; } }
      if (!ok) continue;
      if (dB === dA && (b.every((v, i) => v === A.c[i]) || b.every((v, i) => v === -A.c[i]))) continue;
      // Q_m for several m
      const rows = [];
      for (const m of [6, 12, 24, 48]) {
        const n = dA + m; const q = Array(n + 1).fill(0);
        for (let i = 0; i <= dA; i++) q[i] += A.c[i];
        for (let i = 0; i <= dB; i++) q[n - dB + i] += b[i];
        if (q[n] === 0) { rows.push(null); continue; }
        const s = L.stats(q, 1e-8); const kk = s.n - s.k; // alpha = 1/root: outside count of alpha = inside count of Q
        rows.push({ m, n, outQ: s.k, u: s.u, recip: L.isRecip(q), logM: s.logM, margin: s.logM - 1.5 * kk / n * L.LT, tAlpha: -s.n * Math.min(...s.z.map(([u, v]) => Math.log(Math.hypot(u, v)))) });
      }
      if (rows.some(w => w && w.u === 0)) res.push({ A: A.c, out: A.out, logMA: A.logM, B: b, rows });
    }
  }
}
res.sort((p, q) => p.logMA - q.logMA);
for (const r of res) {
  console.log(`A=[${r.A}] out=${r.out} logM(A)=${r.logMA.toFixed(5)}  B=[${r.B}]`);
  for (const w of r.rows) if (w) console.log(`   m=${w.m} n=${w.n} outQ=${w.outQ} u=${w.u} recip=${w.recip} logM=${w.logM.toFixed(5)} S-margin=${w.margin.toFixed(5)} n·log house(1/root)=${w.tAlpha.toFixed(4)}`);
}
console.log('pairs (A,B):', res.length);
