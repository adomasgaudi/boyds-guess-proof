// stress-sn-numbers.js — the claims of SN-ATTEMPT.md on actual algebraic integers. Part of STRESS-SN.md.
// (1) n*log house for named polynomials and families; (2) Dimitrov's hedgehog K = U[0,a_i^2] u [0,a_i^4]
// built from the actual conjugates, its capacity by two methods, and every inequality of the chain.
// node stress-sn-numbers.js
'use strict';
const L = require('./stress-sn-lib.js');
const { TAU } = L;
const xs = L.root(L.Dfun, 2.0001, 3), xr = L.root(L.Drfun, 2.0001, 6);
const cD = Math.log(xs) / 4, cR = Math.log(xr) / 4, cG = Math.log(1.324717957244746);

const isRecip = c => { const n = c.length - 1; let pal = true, anti = true; for (let i = 0; i <= n; i++) { if (c[i] !== c[n - i]) pal = false; if (c[i] !== -c[n - i]) anti = false; } return pal || anti; };
const fmt = c => { const n = c.length - 1; let s = ''; c.forEach((a, i) => { if (!a) return; const e = n - i; const t = e === 0 ? '1' : e === 1 ? 'x' : `x^${e}`; s += (a < 0 ? ' - ' : (s ? ' + ' : '')) + (Math.abs(a) !== 1 || e === 0 ? Math.abs(a) + (e ? '' : '') : '') + (e === 0 && Math.abs(a) === 1 ? '' : (Math.abs(a) !== 1 && e ? '' : '')) + (e === 0 ? (Math.abs(a) === 1 ? '1' : '') : t); }); return s; };
function house(c) { const z = L.roots(c).map(r => L.polish(c, r)); return { z, R: Math.max(...z.map(r => Math.hypot(...r))) }; }

const named = [
  ['Boyd/Smyth cubic x^3+x^2-1 (smallest known n·log house, 1.5·log plastic)', [1, 1, 0, -1]],
  ['plastic number x^3-x-1 (Smyth: smallest Mahler measure, non-reciprocal)', [1, 0, -1, -1]],
  ['x^6+x^4-1 = (x^3+x^2-1)(x^2) composed, i.e. x^3+x^2-1 at x^2', [1, 0, 1, 0, 0, 0, -1]],
  ['Lehmer x^10+x^9-x^7-x^6-x^5-x^4-x^3+x+1 (Salem, reciprocal)', [1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]],
  ['Salem deg 8: x^8-x^5-x^4-x^3+1', [1, 0, 0, -1, -1, -1, 0, 0, 1]],
  ['Salem deg 6: x^6-x^4-x^3-x^2+1', [1, 0, -1, -1, -1, 0, 1]],
  ['Salem deg 4: x^4-x^3-x^2-x+1', [1, -1, -1, -1, 1]],
  ['golden ratio x^2-x-1', [1, -1, -1]],
  ['x^2-3x+1 (reciprocal, two real conjugates off the circle)', [1, -3, 1]],
  ['x^4-x^3-1', [1, -1, 0, 0, -1]],
  ['x^5-x^4-1 (reducible: (x^2-x+1)(x^3-x-1))', [1, -1, 0, 0, 0, -1]],
];
for (let n = 2; n <= 12; n++) { const c = Array(n + 1).fill(0); c[0] = 1; c[n - 1] = -1; c[n] = -1; named.push([`x^${n}-x-1`, c]); }
for (const n of [20, 40, 80]) { const c = Array(n + 1).fill(0); c[0] = 1; c[n - 1] = -1; c[n] = -1; named.push([`x^${n}-x-1`, c]); }

console.log(`claimed bounds: Theorem D ${cD.toFixed(6)}, Theorem R (reciprocal) ${cR.toFixed(6)}, Corollary G ${cG.toFixed(6)}`);
console.log('\n=== n·log house on named numbers (n = degree of the polynomial; for a reducible one this is an upper bound for the factor carrying the house)');
for (const [name, c] of named) { const n = c.length - 1; const { R } = house(c); const v = n * Math.log(R); const rec = isRecip(c);
  const bound = rec ? cR : cD; console.log(`${v.toFixed(6)}  ${rec ? 'recip ' : 'nonrec'}  margin over ${rec ? 'R' : 'D'}: ${(v - bound).toFixed(4)}, over G: ${(v - cG).toFixed(4)}   house ${R.toFixed(9)}  ${name}`); }

// ---------- Dimitrov's hedgehog on actual conjugates
const cmul = (a, b) => [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]];
function hedgehogOf(c) { const { z, R } = house(c); const pts = []; for (const a of z) { const a2 = cmul(a, a), a4 = cmul(a2, a2); pts.push(a2, a4); }
  // merge spikes on the same ray (keep the longest); angle tolerance 1e-9
  const sp = pts.map(p => ({ d: L.mod(Math.atan2(p[1], p[0])), l: Math.hypot(...p) })).sort((u, v) => u.d - v.d); const out = [];
  for (const s of sp) { const last = out[out.length - 1]; if (last && Math.abs(s.d - last.d) < 1e-9) { last.l = Math.max(last.l, s.l); } else out.push({ ...s }); }
  if (out.length > 1 && Math.abs(out[0].d + TAU - out[out.length - 1].d) < 1e-9) { out[0].l = Math.max(out[0].l, out.pop().l); }
  return { R, z, dirs: out.map(s => s.d), lens: out.map(s => s.l) }; }

console.log('\n=== Dimitrov hedgehog K(alpha^2, alpha^4) on actual numbers: capacity by (A) exact conformal map, (B) boundary elements');
console.log('checks: (i) cap >= 1 (Dimitrov: cap < 1 forces a root of unity); (ii) J2: cap^n <= R^{4n}(1 - 1/E((R^2/R^4)^n)); (iii) Theorem J with the actual arc maxima; (iv) x = R^{4n} vs x* and x_r*; [calibration] Conjecture A: cap^n <= (R^{4n} + R^{2n})/4');
const hhList = named.filter(([nm, c]) => c.length - 1 <= 12 && !nm.includes('reducible'));
for (const [name, c] of hhList) { const n = c.length - 1; const H = hedgehogOf(c);
  const A = L.capGeom(H.dirs, H.lens); const B = L.capBEM(H.dirs, H.lens, 60), B2 = L.capBEM(H.dirs, H.lens, 120);
  const capn = Math.pow(A.cap, n), R = H.R; const j2 = L.J2bound(R ** 4, R ** 2, n), cA = (R ** (4 * n) + R ** (2 * n)) / 4;
  const h = H.lens.map(l => Math.pow(l / A.cap, n)); const J = { slack: L.JcapLogBound(H.lens, n) - n * Math.log(A.cap) };
  console.log(`${name.slice(0, 44).padEnd(44)} n=${String(n).padStart(2)} spikes ${String(H.dirs.length).padStart(2)}: cap A ${A.cap.toFixed(10)} (resid ${A.resid.toExponential(0)}) BEM ${B.toFixed(6)}/${B2.toFixed(6)} | (i) ${A.cap >= 1 ? 'ok' : 'FAIL'} | (ii) cap^n ${capn.toFixed(5)} <= ${j2.toFixed(5)} ${capn <= j2 ? 'ok' : 'FAIL'} | (iii) J log-margin ${J.slack.toFixed(4)} ${J.slack >= -1e-12 ? 'ok' : 'FAIL'} | (iv) x=${(R ** (4 * n)).toFixed(3)} | conjA ${capn <= cA ? 'ok' : 'FAIL'} ${cA.toFixed(5)}`); }
