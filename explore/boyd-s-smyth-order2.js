// boyd-s-smyth-order2.js — second-order Smyth bound (BOYD-S-SMYTH.md §3).
// F = 1 + a w + b w^2 + ... (w = z^l; assumes a_i = 0 for l < i < 2l), f = F g, f(0) = g(0) = c > 0.
// Necessary: (c, x1, x2) and (c, x1 + a c, x2 + a x1 + b c) are Schur prefixes (real coefficients suffice).
// Schur prefix (c, y1, y2), 0 < c < 1:  |y1| <= 1 - c^2  and  |y2/(1-c^2) + c*g1^2| <= 1 - g1^2, g1 = y1/(1-c^2).
// c*(a,b) = sup feasible c. Computed by bisection on c with an exact feasibility test (the feasible set in (x1,x2)
// is, for fixed c and x1, an interval in x2: intersect the two intervals).
'use strict';
function interval(c, y1) { const s = 1 - c * c, g1 = y1 / s; if (Math.abs(g1) > 1) return null; const r = s * (1 - g1 * g1), m = -s * c * g1 * g1; return [m - r, m + r]; }
function feasible(c, a, b, N = 20000) {
  const s = 1 - c * c;
  for (let i = 0; i <= N; i++) { const x1 = -s + 2 * s * i / N; // need |x1| <= s and |x1 + a c| <= s
    if (Math.abs(x1 + a * c) > s + 1e-15) continue;
    const I = interval(c, x1), Jf = interval(c, x1 + a * c); if (!I || !Jf) continue;
    // x2 in I and x2 + a x1 + b c in Jf
    const lo = Math.max(I[0], Jf[0] - a * x1 - b * c), hi = Math.min(I[1], Jf[1] - a * x1 - b * c);
    if (lo <= hi + 1e-15) return { x1, x2: (lo + hi) / 2 };
  }
  return null; }
function cstar(a, b) { let lo = 0.01, hi = 0.9999; if (!feasible(lo, a, b)) return NaN; for (let it = 0; it < 50; it++) { const m = (lo + hi) / 2; if (feasible(m, a, b)) lo = m; else hi = m; } return lo; }
const TH0 = 1.324717957244746, need = Math.pow(TH0, 1.5);
console.log('first-order only (|a|=1): c <= (sqrt(17)-1)/4 =', ((Math.sqrt(17) - 1) / 4).toFixed(6), ' M >=', (4 / (Math.sqrt(17) - 1)).toFixed(6));
console.log('targets: 1/θ0 =', (1 / TH0).toFixed(6), ' θ0^{-3/2} =', (1 / need).toFixed(6));
for (const a of [1]) for (let b = -4; b <= 4; b++) { const c = cstar(a, b); const M = 1 / c;
  console.log(`a=${a} b=${b}: c* = ${c.toFixed(6)}  M >= ${M.toFixed(6)}  log M >= ${Math.log(M).toFixed(5)}  ${M >= need ? '>= θ0^{3/2}: Boyd+S hold' : M >= TH0 ? '>= θ0' : '< θ0 (needs more)'}`); }
