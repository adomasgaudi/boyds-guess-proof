// boyd-s-smyth-classes.js — data check of Theorems S1/S2 (BOYD-S-SMYTH.md §2–3) and of the third-order table (§4).
// Exhaustive: monic P, coefficients in [-CB, CB], P(0) = ±1, P != ±P*, degree <= NMAX (reducible P included:
// the lemmas hold for every such P). For each P: l, a = a_l; if |a| = 1 and a_i = 0 for l < i < 2l: b = a_{2l};
// "regular to order 3" if also a_i = 0 for 2l < i < 3l, then e = a_{3l} normalised (a -> 1 by w -> -w: e -> -a*e).
'use strict';
const L = require('./boyd-s-smyth-lib.js');
const NMAX = +(process.argv[2] || 12), CB = +(process.argv[3] || 1);
function series(c, N) { const n = c.length - 1; const P = c.slice().reverse().map(BigInt), Ps = c.map(BigInt), p0 = P[0];
  const F = []; for (let m = 0; m < N; m++) { let s = m <= n ? P[m] * p0 : 0n; for (let i = 1; i <= Math.min(m, n); i++) s -= Ps[i] * F[m - i]; F.push(s); } return F; }
const TH0 = L.TH0, need = Math.pow(TH0, 1.5);
const S2 = b => (b === 0 || b === 1) ? 1 / 0.75488 : (b === -1 || b === 2) ? 1 / 0.68233 : 1 / 0.57195;
const stat = {}; let total = 0, viol = 0, irregular = 0; const irrEx = [];
const W = 2 * CB + 1;
for (let n = 2; n <= NMAX; n++) { const tot = Math.pow(W, n - 1) * 2;
  for (let code = 0; code < tot; code++) {
    const c = [1]; let x = code; for (let i = 0; i < n - 1; i++) { c.push((x % W) - CB); x = Math.floor(x / W); } c.push(x % 2 ? 1 : -1);
    if (L.isRecip(c)) continue; const F = series(c, 3 * n + 3); let l = 0; for (let m = 1; m < F.length; m++) if (F[m] !== 0n) { l = m; break; } if (!l) continue;
    total++; const a = Number(F[l]); const st = L.stats(c, 1e-9); const M = Math.exp(st.logM);
    let key, bound;
    if (Math.abs(a) >= 2) { key = '|a|>=2'; bound = (Math.abs(a) + Math.sqrt(a * a + 16)) / 4; }
    else { let reg = true; for (let i = l + 1; i < 2 * l; i++) if (F[i] !== 0n) reg = false;
      if (!reg) { irregular++; key = 'irregular'; bound = (1 + Math.sqrt(17)) / 4; if (irrEx.length < 400) irrEx.push({ c: c.join(','), logM: st.logM, k: st.k, n }); }
      else { const b = Number(F[2 * l]); bound = S2(b); let reg3 = true; for (let i = 2 * l + 1; i < 3 * l; i++) if (F[i] !== 0n) reg3 = false;
        key = 'b=' + (b < -1 ? '<-1' : b > 2 ? '>2' : b) + (reg3 ? ',e=' + (a * Number(F[3 * l]) + 0) : ',irr3'); } }
    if (M < bound * (1 - 1e-9)) { viol++; console.log('VIOLATION', c.join(','), M, key, bound); }
    const sObj = stat[key] || (stat[key] = { count: 0, minLogM: 9, ex: '', minR1margin: 9, exR1: '' }); sObj.count++;
    if (st.logM < sObj.minLogM) { sObj.minLogM = st.logM; sObj.ex = c.join(','); }
    if (3 * st.k > 2 * n && st.u === 0) { const mg = st.logM - 1.5 * st.k / n * L.LT; if (mg < sObj.minR1margin) { sObj.minR1margin = mg; sObj.exR1 = c.join(',') + ` (n=${n},k=${st.k})`; } }
  } }
console.log(`tested ${total}; violations of S1/S2 bounds: ${viol}; irregular (|a|=1, a_i != 0 for some l<i<2l): ${irregular}`);
const keys = Object.keys(stat).sort();
for (const k of keys) { const s = stat[k]; console.log(`${k.padEnd(14)} count=${String(s.count).padStart(7)} min M=${Math.exp(s.minLogM).toFixed(5)} [${s.ex}]  min S-margin (k>2n/3)=${s.minR1margin < 9 ? s.minR1margin.toFixed(5) + ' [' + s.exR1 + ']' : '-'}`); }
irrEx.sort((p, q) => p.logM - q.logM); console.log('smallest-M irregular examples:'); for (const e of irrEx.slice(0, 6)) console.log(`  [${e.c}] n=${e.n} k=${e.k} M=${Math.exp(e.logM).toFixed(5)}`);
