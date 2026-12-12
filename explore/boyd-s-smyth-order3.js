// boyd-s-smyth-order3.js — exploratory third-order Smyth bound (BOYD-S-SMYTH.md §4). NOT a certificate:
// a grid over (x1, x2) can miss thin feasible sets, which would make the printed M-bound too large.
// F = 1 + a w + b w^2 + e w^3 + ..., a = 1 (normalised), w = z^l (needs a_i = 0 for l ∤ i, i <= 3l).
// g prefix (c, x1, x2, x3), f prefix (c, x1 + c, x2 + x1 + b c, x3 + x2 + b x1 + e c); both Schur prefixes.
'use strict';
// Schur parameters of a real prefix y[0..N]; returns array of gammas (stops if |gamma| >= 1).
function schurParams(y) { let s = y.slice(); const out = [];
  while (s.length) { const g0 = s[0]; out.push(g0); if (Math.abs(g0) >= 1) break; if (s.length === 1) break;
    // s1(z) = (s(z) - g0) / (z (1 - g0 s(z)))  as series
    const N = s.length; const num = s.slice(1); // (s - g0)/z
    const den = s.map((v, i) => (i === 0 ? 1 - g0 * v : -g0 * v)); // 1 - g0 s
    const q = []; for (let i = 0; i < N - 1; i++) { let v = num[i]; for (let k = 1; k <= i; k++) v -= den[k] * q[i - k]; q.push(v / den[0]); }
    s = q; }
  return out; }
// interval of y3 such that (y0,y1,y2,y3) is a Schur prefix, given (y0,y1,y2) strictly inside
function y3interval(y0, y1, y2) { const p0 = schurParams([y0, y1, y2, 0]), p1 = schurParams([y0, y1, y2, 1]);
  if (p0.length < 4 || p1.length < 4) return null; for (let i = 0; i < 3; i++) if (Math.abs(p0[i]) >= 1) return null;
  const A = p0[3], B = p1[3] - p0[3]; // gamma3 = A + B*y3
  const lo = (-1 - A) / B, hi = (1 - A) / B; return B > 0 ? [lo, hi] : [hi, lo]; }
function feasible(c, b, e, G = 240) { const s = 1 - c * c;
  for (let i = 0; i <= G; i++) { const x1 = -s + 2 * s * (i + 0.5) / (G + 1); if (Math.abs(x1 + c) >= s) continue;
    const g1 = x1 / s; const r = s * (1 - g1 * g1), m = -s * c * g1 * g1;
    for (let k = 0; k <= G; k++) { const x2 = m - r + 2 * r * (k + 0.5) / (G + 1);
      const Ig = y3interval(c, x1, x2); if (!Ig) continue; const If = y3interval(c, x1 + c, x2 + x1 + b * c); if (!If) continue;
      const sh = x2 + b * x1 + e * c; if (Math.max(Ig[0], If[0] - sh) <= Math.min(Ig[1], If[1] - sh)) return true; } }
  return false; }
function cstar(b, e) { let lo = 0.3, hi = 0.8; if (!feasible(lo, b, e)) return NaN; for (let it = 0; it < 22; it++) { const m = (lo + hi) / 2; if (feasible(m, b, e)) lo = m; else hi = m; } return lo; }
const TH0 = 1.324717957244746, need = Math.pow(TH0, 1.5), he = Math.sqrt(2);
console.log('third-order classes (a=1, l=1-type): M >= 1/c*  [grid estimate]');
for (const b of [-1, 0, 1, 2]) { const row = [];
  for (let e = -3; e <= 3; e++) { const c = cstar(b, e); const M = 1 / c; row.push(`e=${e}: ${isNaN(M) ? 'inf' : M.toFixed(4)}${M >= need ? '*' : M >= he ? '+' : ''}`); }
  console.log(`b=${b}  ` + row.join('  ')); }
console.log('* = >= θ0^{3/2} (Boyd and S hold in the class); + = >= sqrt2 (log M >= (log 2)/2: beats He for every k)');
