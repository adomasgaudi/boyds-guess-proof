// boyd-s-smyth-prefix.js — obstruction check (BOYD-S-SMYTH.md §5): polynomials whose Smyth series F agrees with
// that of Boyd's cubic P0 = x^3 + x^2 - 1 up to z^N but which have k/n > 2/3. Any argument that reads only F mod z^N
// (plus |f|,|g| <= 1) cannot prove more than M >= θ0 for them, since P0 itself has that prefix.
// P = x^(n-3) P0 + P0 + (middle terms of degree in [N, n-N]).
'use strict';
const L = require('./boyd-s-smyth-lib.js');
function series(c, N) { const n = c.length - 1; const P = c.slice().reverse().map(BigInt), Ps = c.map(BigInt), p0 = P[0];
  const F = []; for (let m = 0; m < N; m++) { let s = m <= n ? P[m] * p0 : 0n; for (let i = 1; i <= Math.min(m, n); i++) s -= Ps[i] * F[m - i]; F.push(s); } return F; }
const F0 = series([1, 1, 0, -1], 40);
const N = 8; let shown = 0;
for (const n of [24, 30, 36]) for (let mask = 1; mask < 1 << 6 && shown < 12; mask++) for (const sg of [1, -1]) {
  const low = Array(n + 1).fill(0); // low-first
  low[0] = -1; low[2] = 1; low[3] = 1; low[n] = 1; low[n - 1] = 1; low[n - 3] = -1;
  const mids = []; for (let b = 0; b < 6; b++) if (mask >> b & 1) mids.push(N + Math.floor((n - 2 * N) * b / 5));
  mids.forEach((d, i) => { low[d] += (i % 2 ? -sg : sg); });
  const c = low.slice().reverse(); if (L.isRecip(c)) continue; const F = series(c, N);
  let agree = true; for (let i = 0; i < N; i++) if (F[i] !== F0[i]) agree = false; if (!agree) continue;
  const st = L.stats(c, 1e-9); if (st.u || 3 * st.k <= 2 * n) continue;
  const need = 1.5 * st.k / n * L.LT;
  console.log(`n=${n} middle=${mids.join(',')} sign=${sg}: F ≡ F0 mod z^${N}; k=${st.k} (k/n=${(st.k / n).toFixed(3)}) logM=${st.logM.toFixed(4)} S-need=${need.toFixed(4)} t=${st.t.toFixed(4)}`); shown++;
}
