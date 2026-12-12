// Computed pictures for Lehmer v3. Every monic polynomial with other coefficients in {-1,0,1}, nonzero constant
// term, degree 1..D. Roots by Durand-Kerner (as video/spacetime/roots.mjs). Writes:
//   build/cloud.png        all roots, density image (1400 px, plane window [-1.75,1.75]^2)
//   build/cloud-clock.png  roots of the polynomials whose Mahler measure is 1 (exact clocks)
//   build/measures.json    Mahler measure of every polynomial: histogram, smallest values above 1, gap check
// Usage: node data.mjs [D=12]
import { writeFileSync, mkdirSync } from "node:fs";
import { png } from "./png.mjs";
const D = Number(process.argv[2] || 12), W = 1400, SPAN = 1.75;
const all = new Float64Array(W * W), clock = new Float64Array(W * W);
function solve(c) {
  const d = c.length - 1, re = new Float64Array(d), im = new Float64Array(d);
  for (let k = 0; k < d; k++) { const a = 2 * Math.PI * k / d + 0.4; re[k] = 1.3 * Math.cos(a); im[k] = 1.3 * Math.sin(a); }
  for (let it = 0; it < 800; it++) {
    let moved = 0;
    for (let k = 0; k < d; k++) {
      let pr = 1, pi = 0;
      for (let j = 1; j <= d; j++) { const t = pr * re[k] - pi * im[k] + c[j]; pi = pr * im[k] + pi * re[k]; pr = t; }
      let qr = 1, qi = 0;
      for (let j = 0; j < d; j++) if (j !== k) { const dr = re[k] - re[j], di = im[k] - im[j]; const t = qr * dr - qi * di; qi = qr * di + qi * dr; qr = t; }
      const den = qr * qr + qi * qi || 1e-300; const sr = (pr * qr + pi * qi) / den, si = (pi * qr - pr * qi) / den;
      re[k] -= sr; im[k] -= si; moved = Math.max(moved, Math.abs(sr) + Math.abs(si));
    }
    if (moved < 1e-13) return [re, im, true];
  }
  return [re, im, false];
}
const BIN = 0.002, HMAX = 2.2, hist = new Array(Math.round((HMAX - 1) / BIN)).fill(0);
let polys = 0, roots = 0, slow = 0, nClock = 0, inGap = 0;
const minByDeg = {}, closestByDeg = {}; // smallest measure above 1, and closest root to the circle (|1 - |z||, z off the circle), per degree
const small = new Map(); // rounded measure -> example polynomial
for (let d = 1; d <= D; d++) {
  const total = 3 ** d;
  for (let m = 0; m < total; m++) {
    const c = [1]; let x = m; for (let j = 0; j < d; j++) { c.push((x % 3) - 1); x = Math.floor(x / 3); }
    if (c[d] === 0) continue;
    const [re, im, ok] = solve(c); polys++; if (!ok) slow++;
    let M = 1; for (let k = 0; k < d; k++) M *= Math.max(1, Math.hypot(re[k], im[k]));
    // A slow (repeated-root) solve leaves roots of unity off the circle by ~1e-5; true measures above 1 here are >= 1.17.
    const isClock = M < 1.01;
    if (isClock) nClock++; else {
      if (M < 1.1762) inGap++;
      if (!(minByDeg[d] <= M)) minByDeg[d] = +M.toFixed(6);
      for (let k = 0; k < d; k++) { const r = Math.abs(1 - Math.hypot(re[k], im[k])); if (r > 1e-6 && !(closestByDeg[d] <= r)) closestByDeg[d] = +r.toPrecision(4); }
      const b = Math.floor((M - 1) / BIN); if (b < hist.length) hist[b]++;
      const key = M.toFixed(6); if (M < 1.5 && !small.has(key)) small.set(key, { M: +M.toFixed(8), d, c: c.join(",") });
    }
    for (let k = 0; k < d; k++) {
      const px = Math.floor((re[k] + SPAN) / (2 * SPAN) * W), py = Math.floor((SPAN - im[k]) / (2 * SPAN) * W);
      if (px >= 0 && py >= 0 && px < W && py < W) { all[py * W + px]++; if (isClock) clock[py * W + px]++; } roots++;
    }
  }
  console.log("degree", d, "done; polys so far", polys);
}
function img(h, rgb, sat) {
  const out = new Uint8Array(W * W * 4);
  for (let i = 0; i < W * W; i++) {
    if (!h[i]) continue; const v = Math.min(1, Math.log1p(h[i]) / Math.log1p(sat));
    out[i * 4] = rgb[0] + (255 - rgb[0]) * v * 0.5; out[i * 4 + 1] = rgb[1] + (255 - rgb[1]) * v * 0.5; out[i * 4 + 2] = rgb[2] + (255 - rgb[2]) * v * 0.5;
    out[i * 4 + 3] = Math.round(255 * Math.min(1, 0.22 + v * 1.4));
  }
  return png(W, W, out);
}
mkdirSync("build", { recursive: true });
writeFileSync("build/cloud.png", img(all, [255, 222, 170], 80));
writeFileSync("build/cloud-clock.png", img(clock, [255, 181, 71], 40));
const smallest = [...small.values()].sort((a, b) => a.M - b.M).slice(0, 12);
const facts = { minByDeg, closestByDeg, D, polys, roots, slowSolves: slow, clocks: nClock, measureAbove1: polys - nClock, inGapBelowLehmer: inGap, smallest, bin: BIN, hmax: HMAX, hist };
writeFileSync("build/measures.json", JSON.stringify(facts));
console.log(JSON.stringify({ ...facts, hist: undefined }, null, 1));
