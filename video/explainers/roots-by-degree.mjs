// Roots of every monic polynomial with other coefficients in {-1,0,1}, degree 1..10, as a density image.
// Cumulative by degree (copied from ../spacetime/roots.mjs): cloud/roots-d1.png … roots-d10.png and cloud/counts.json.
// Usage: node roots-by-degree.mjs  (old note:) build/roots.png (1400x1400, plane window [-1.75,1.75]^2) and prints counts.
import { writeFileSync, mkdirSync } from "node:fs";
import { png } from "../spacetime/png.mjs";
const W = 1400, SPAN = 1.75, D = 10;
const hist = new Float64Array(W * W);
let polys = 0, roots = 0, bad = 0;
function solve(c) { // c: coefficients, monic, c[0] = 1 (leading), degree d = c.length - 1. Aberth-free Durand-Kerner.
  const d = c.length - 1, re = new Float64Array(d), im = new Float64Array(d);
  for (let k = 0; k < d; k++) { const a = 2 * Math.PI * k / d + 0.4; re[k] = 1.3 * Math.cos(a); im[k] = 1.3 * Math.sin(a); }
  for (let it = 0; it < 500; it++) {
    let moved = 0;
    for (let k = 0; k < d; k++) {
      let pr = 1, pi = 0; // Horner
      for (let j = 1; j <= d; j++) { const t = pr * re[k] - pi * im[k] + c[j]; pi = pr * im[k] + pi * re[k]; pr = t; }
      let qr = 1, qi = 0;
      for (let j = 0; j < d; j++) if (j !== k) { const dr = re[k] - re[j], di = im[k] - im[j]; const t = qr * dr - qi * di; qi = qr * di + qi * dr; qr = t; }
      const den = qr * qr + qi * qi || 1e-300; const sr = (pr * qr + pi * qi) / den, si = (pi * qr - pr * qi) / den;
      re[k] -= sr; im[k] -= si; moved = Math.max(moved, Math.abs(sr) + Math.abs(si));
    }
    if (moved < 1e-12) return [re, im, true];
  }
  return [re, im, false];
}
const counts = [];
function snap(dd) {
const rgba = new Uint8Array(W * W * 4);
for (let i = 0; i < W * W; i++) {
  const v = Math.min(1, Math.log1p(hist[i]) / Math.log1p(60));
  rgba[i * 4] = 255; rgba[i * 4 + 1] = Math.round(225 + 30 * v); rgba[i * 4 + 2] = Math.round(170 + 85 * v);
  rgba[i * 4 + 3] = Math.round(255 * Math.min(1, 0.25 + v * 1.4) * (hist[i] > 0 ? 1 : 0));
}
writeFileSync(`cloud/roots-d${dd}.png`, png(W, W, rgba));
}
for (let d = 1; d <= D; d++) {
  const total = 3 ** d;
  for (let m = 0; m < total; m++) {
    const c = [1]; let x = m; for (let j = 0; j < d; j++) { c.push((x % 3) - 1); x = Math.floor(x / 3); }
    if (c[d] === 0) continue; // constant term 0: root 0 plus a lower-degree polynomial already counted
    const [re, im, ok] = solve(c); polys++; if (!ok) bad++;
    for (let k = 0; k < d; k++) {
      const px = Math.floor((re[k] + SPAN) / (2 * SPAN) * W), py = Math.floor((SPAN - im[k]) / (2 * SPAN) * W);
      if (px >= 0 && py >= 0 && px < W && py < W) hist[py * W + px]++; roots++;
    }
  }
  snap(d); counts.push({ d, polys, roots }); console.log(d, polys, roots);
}
writeFileSync("cloud/counts.json", JSON.stringify(counts));
console.log({ polys, roots, notConverged: bad });
