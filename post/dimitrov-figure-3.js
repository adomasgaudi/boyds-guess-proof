// post/dimitrov-figure-3.js — the figure for POST-DRAFT-3 (multi-length hedgehog inequality, Theorem J).
// Run: node post/dimitrov-figure-3.js  → post/dimitrov-figure-3.svg and post/dimitrov-figure-3.facts.json
// Constants computed here: (log 2)/4, log θ0 (θ0 = real root of x^3 − x − 1), x* and ¼·log x* (SN-ATTEMPT Thm D),
// ½·log((√17 − 1)/2) (Conjecture A), (log 2)/2.
// Constants cited from files: 0.378072 (SN-ATTEMPT Thm R; referee-sn-verify.log), 0.329 (PROVABLE-GAIN Thm R′),
// 0.4407 (Pritsker 2021, via PRIOR-ART-2 / NOVELTY-QUICK), 0.421799 and 1.18 (STRESS-SN §3).
const fs = require('fs'), path = require('path');

const bisect = (f, a, b) => { let fa = f(a); for (let i = 0; i < 200; i++) { const m = (a + b) / 2, fm = f(m); if ((fm > 0) === (fa > 0)) { a = m; fa = fm; } else b = m; } return (a + b) / 2; };
// m(ρ) = 2∫0^ρ arcsin(s)/s ds, via s = sin θ: 2∫0^{asin ρ} θ cot θ dθ (Simpson)
function m(rho) { const T = Math.asin(rho), N = 4000, h = T / N; let s = 0;
  for (let i = 0; i <= N; i++) { const t = i * h, f = t === 0 ? 1 : t / Math.tan(t); s += f * (i === 0 || i === N ? 1 : i % 2 ? 4 : 2); }
  return 2 * s * h / 3; }
const c0 = Math.log(2) / 4;
const theta0 = bisect(x => x ** 3 - x - 1, 1, 2), logTheta0 = Math.log(theta0);
const xStar = bisect(x => Math.PI * Math.log(2) + m(Math.pow(x, -0.5)) - 2 * Math.PI * Math.log(x / (x - 1)), 1.5, 4);
const cJ = Math.log(xStar) / 4;
const cA = 0.5 * Math.log((Math.sqrt(17) - 1) / 2);
const c6 = Math.log(2) / 2;
const F = { date: '2026-12-08', c0, theta0, logTheta0, xStar, cJ, cA, c6, cR: 0.378072, cR2: 0.329, pritsker: 0.4407,
  smallestNonRecip: 0.421799, smallestRecip: 1.18, randomHedgehogs: 5379 };
fs.writeFileSync(path.join(__dirname, 'dimitrov-figure-3.facts.json'), JSON.stringify(F, null, 1));

// ---------- drawing ----------
const W = 1600, H = 1180, X0 = 520, X1 = 1500, VMAX = 0.5;
const X = v => X0 + (X1 - X0) * v / VMAX;
const INK = '#1f2328', MUTED = '#5b636e', GRID = '#e3e6ea', KNOWN = '#8a929c', OURS = '#1f6fd1', OURS2 = '#7fb0ea', BG = '#ffffff';
const f3 = v => v.toFixed(4);
let s = `<svg xmlns="http://www.w3.org/2000/svg" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}" font-family="Segoe UI, Helvetica, Arial, sans-serif">
<rect width="${W}" height="${H}" fill="${BG}"/>
<text x="60" y="78" font-size="40" font-weight="600" fill="${INK}">How large must the house of an algebraic integer be?</text>
<text x="60" y="122" font-size="25" fill="${MUTED}">Lower bounds c in  n·log house(α) ≥ c  for α of degree n, not a root of unity (larger is stronger)</text>
`;
// legend
const LY = 172;
s += `<circle cx="72" cy="${LY}" r="11" fill="${KNOWN}"/><text x="92" y="${LY + 8}" font-size="23" fill="${INK}">published, other people's theorems</text>
<circle cx="520" cy="${LY}" r="11" fill="${OURS}"/><text x="540" y="${LY + 8}" font-size="23" fill="${INK}">claimed here: AI-proved and AI-refereed, no human check yet</text>
<circle cx="1260" cy="${LY}" r="10" fill="none" stroke="${OURS}" stroke-width="3" stroke-dasharray="5 4"/><text x="1280" y="${LY + 8}" font-size="23" fill="${INK}">open conjecture</text>
`;
// axis + grid
const TOP = 230, ROWH = 150, NR = 5, BOT = TOP + ROWH * NR;
for (let v = 0; v <= VMAX + 1e-9; v += 0.1) {
  s += `<line x1="${X(v)}" y1="${TOP}" x2="${X(v)}" y2="${BOT}" stroke="${GRID}" stroke-width="2"/>
<text x="${X(v)}" y="${BOT + 34}" font-size="22" fill="${MUTED}" text-anchor="middle">${v.toFixed(1)}</text>`;
}
s += `<text x="${(X0 + X1) / 2}" y="${BOT + 70}" font-size="22" fill="${MUTED}" text-anchor="middle">c  (in n·log house(α) ≥ c)</text>`;
const rows = [
  { t: ['Every α,', 'hedgehog step alone'] },
  { t: ['Reciprocal α with', 'conjugates on |z| = 1'] },
  { t: ['Reciprocal α with', 'none on |z| = 1'] },
  { t: ['Non-reciprocal α'] },
  { t: ['Every α, combined', '(weakest of rows 2–4)'], bold: true },
];
const cy = i => TOP + ROWH * i + ROWH / 2;
rows.forEach((r, i) => {
  if (i) s += `<line x1="60" y1="${TOP + ROWH * i}" x2="${X1}" y2="${TOP + ROWH * i}" stroke="${GRID}" stroke-width="1.5"/>`;
  r.t.forEach((line, k) => s += `<text x="60" y="${cy(i) - (r.t.length - 1) * 15 + k * 30 + 8}" font-size="25" ${r.bold && k === 0 ? 'font-weight="600"' : ''} fill="${INK}">${line}</text>`);
});
const dot = (v, i, col, hollow) => hollow
  ? `<circle cx="${X(v)}" cy="${cy(i)}" r="10" fill="${BG}" stroke="${col}" stroke-width="3" stroke-dasharray="5 4"/>`
  : `<circle cx="${X(v)}" cy="${cy(i)}" r="11" fill="${col}" stroke="${BG}" stroke-width="2"/>`;
const arrow = (a, b, i) => `<line x1="${X(a) + 14}" y1="${cy(i)}" x2="${X(b) - 18}" y2="${cy(i)}" stroke="${OURS}" stroke-width="3"/>
<path d="M${X(b) - 16},${cy(i) - 7} L${X(b) - 4},${cy(i)} L${X(b) - 16},${cy(i) + 7} Z" fill="${OURS}"/>`;
// label: dy < 0 above, > 0 below; anchor
const lab = (v, i, dy, anchor, l1, l2, col = INK, w = 400) => `<text x="${X(v)}" y="${cy(i) + dy}" font-size="22" text-anchor="${anchor}" fill="${col}" font-weight="${w}">${l1}${l2 ? `<tspan x="${X(v)}" dy="26" font-weight="400" fill="${MUTED}">${l2}</tspan>` : ''}</text>`;
// row 0
s += arrow(c0, cJ, 0) + dot(c0, 0, KNOWN) + dot(cJ, 0, OURS) + dot(cA, 0, OURS, true);
s += lab(c0, 0, 44, 'end', `${f3(c0)} = (log 2)/4`, 'Dimitrov 2019');
s += lab(cJ, 0, -46, 'middle', `${f3(cJ)}  (+22%)`, '', OURS, 600);
s += lab(cA, 0, 44, 'start', `${f3(cA)} if Conjecture A`, 'two-length, open');
// row 1
s += arrow(c0, F.cR, 1) + dot(c0, 1, KNOWN) + dot(F.cR2, 1, OURS2) + dot(F.cR, 1, OURS);
s += lab(c0, 1, 44, 'end', `${f3(c0)}`, 'previous best (Dimitrov)');
s += lab(F.cR2, 1, 44, 'middle', '0.329', 'second, independent route', INK);
s += lab(F.cR, 1, -30, 'start', `  ${F.cR.toFixed(3)}  (Theorem J)`, '', OURS, 600);
// row 2
s += dot(c6, 2, KNOWN) + dot(F.pritsker, 2, KNOWN);
s += lab(c6, 2, 44, 'middle', `${f3(c6)}`, 'Dimitrov 2019, Thm 6');
s += lab(F.pritsker, 2, 44, 'middle', `${F.pritsker}`, 'Pritsker 2021');
// row 3
s += dot(logTheta0, 3, KNOWN);
s += lab(logTheta0, 3, 44, 'middle', `${f3(logTheta0)} = log θ₀`, 'Smyth 1971 (θ₀ = plastic number)');
// row 4
s += arrow(c0, logTheta0, 4) + dot(c0, 4, KNOWN) + dot(logTheta0, 4, OURS);
s += lab(c0, 4, 44, 'end', `${f3(c0)}`, 'Dimitrov 2019');
s += lab(logTheta0, 4, 44, 'start', `${f3(logTheta0)}: now set by Smyth's`, 'bound, not by the hedgehog step', INK, 600);
// footer
const FY = BOT + 120;
s += `<text x="60" y="${FY}" font-size="22" fill="${INK}"><tspan font-weight="600">How far checked:</tspan> two AI proofs by different routes, one hostile AI referee, one numerical attack (${F.randomHedgehogs.toLocaleString('en-US')} random hedgehogs, no violation).</text>
<text x="60" y="${FY + 32}" font-size="22" fill="${INK}">No human has checked it. Not in Lean. Novelty not confirmed by a specialist. Smallest real values found: ${F.smallestNonRecip} (x³ + x² − 1), ${F.smallestRecip} (reciprocal).</text>
<text x="60" y="${FY + 64}" font-size="19" fill="${MUTED}">Draft figure, 2026-12-08 (Vilnius). Numbers: post/dimitrov-figure-3.facts.json; sources explore/SN-ATTEMPT.md, PROVABLE-GAIN.md, REFEREE-SN.md, STRESS-SN.md.</text>
</svg>`;
fs.writeFileSync(path.join(__dirname, 'dimitrov-figure-3.svg'), s);
console.log(JSON.stringify(F));
