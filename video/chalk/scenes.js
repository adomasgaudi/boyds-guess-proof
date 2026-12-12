// Storyboard as code. Each sheet() is one sheet of brown paper; elements are timed to narration lines:
// at: [lineIndex, fractionOfLine, extraSeconds] within the sheet's scene. See STORYBOARD.md.
"use strict";

// --- small maths helpers ---
function polyRoots(coeffs) { // coeffs highest degree first, monic; Durand-Kerner
  const n = coeffs.length - 1;
  let z = Array.from({ length: n }, (_, k) => [0.9 * Math.cos(0.4 + 2 * Math.PI * k / n), 0.9 * Math.sin(0.4 + 2 * Math.PI * k / n)]);
  const mul = (a, b) => [a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]];
  const div = (a, b) => { const d = b[0] * b[0] + b[1] * b[1]; return [(a[0] * b[0] + a[1] * b[1]) / d, (a[1] * b[0] - a[0] * b[1]) / d]; };
  const ev = (x) => coeffs.reduce((acc, c) => { const m = mul(acc, x); return [m[0] + c, m[1]]; }, [0, 0]);
  for (let it = 0; it < 500; it++) {
    z = z.map((zi, i) => { let den = [1, 0]; z.forEach((zj, j) => { if (j !== i) den = mul(den, [zi[0] - zj[0], zi[1] - zj[1]]); });
      const q = div(ev(zi), den); return [zi[0] - q[0], zi[1] - q[1]]; });
  }
  return z;
}
const cpow = (z, k) => { const r = Math.hypot(z[0], z[1]) ** k, a = Math.atan2(z[1], z[0]) * k; return [r * Math.cos(a), r * Math.sin(a)]; };

function plane(c, cx, cy, u, o = {}) {
  const xr = o.xr ?? 2.2, yr = o.yr ?? 1.6, at = o.at;
  c.arrow(cx - xr * u, cy, cx + xr * u, cy, { w: 4, at, dur: 0.6, head: 20 });
  c.arrow(cx, cy + yr * u, cx, cy - yr * u, { w: 4, at: at && [at[0], at[1], (at[2] ?? 0) + 0.5], dur: 0.5, head: 20 });
  if (o.circle !== false) c.circle(cx, cy, u, { w: 3.5, color: GREY, dash: "14 12", at: at && [at[0], at[1], (at[2] ?? 0) + 1.0], dur: 0.9 });
  if (o.ticks !== false) {
    c.line(cx + u, cy - 12, cx + u, cy + 12, { w: 4, at: at && [at[0], at[1], (at[2] ?? 0) + 1.2], dur: 0.2 });
    c.text(cx + u - 34, cy + 58, "1", { size: 46, color: GREY, at: at && [at[0], at[1], (at[2] ?? 0) + 1.3] });
  }
}

// a hedgehog drawn as spikes from (cx,cy); spikes: [{ang (rad), len (px), color}]
function hedgehog(c, cx, cy, spikes, o = {}) {
  const t0 = o.at, step = o.step ?? 0.18;
  spikes.forEach((s, i) => {
    const x = cx + s.len * Math.cos(s.ang), y = cy - s.len * Math.sin(s.ang);
    c.line(cx, cy, x, y, { color: s.color ?? INK, w: o.w ?? 6, at: t0 && [t0[0], t0[1], (t0[2] ?? 0) + i * step], dur: o.dur ?? 0.3 });
  });
}

window.SCENES = function (sheet) {
  const F = window.FACTS;

  // ================= s01: three polynomials and their houses =================
  sheet("s01", "scene", (c) => {
    const cx = 1390, cy = 560, u = 175;
    c.text(110, 250, "x^{2} − 2", { size: 120, at: [0, 0.15] });
    plane(c, cx, cy, u, { at: [0, 0.55], xr: 2.45, yr: 2.0 });
    const r2 = Math.SQRT2;
    c.dot(cx + r2 * u, cy, { at: [1, 0.25] }); c.dot(cx - r2 * u, cy, { at: [1, 0.35] });
    c.text(cx + r2 * u, cy + 70, "√2", { size: 52, anchor: "middle", at: [1, 0.3] });
    c.text(cx - r2 * u, cy + 70, "−√2", { size: 52, anchor: "middle", at: [1, 0.4] });
    c.text(110, 340, "biggest root ≈ 1.41", { size: 60, at: [1, 0.7] });
    // a little house on the biggest root
    const hx = cx + r2 * u, hy = cy - 30;
    c.poly([[hx - 34, hy], [hx - 34, hy - 50], [hx, hy - 84], [hx + 34, hy - 50], [hx + 34, hy]], { w: 5, at: [2, 0.45], dur: 0.8 });
    c.text(110, 430, "= the HOUSE", { size: 72, color: RED, at: [2, 0.55] });

    c.text(110, 600, "x^{2} − x − 1", { size: 110, color: RED, at: [3, 0.05] });
    const phi = (1 + Math.sqrt(5)) / 2;
    c.dot(cx + phi * u, cy, { color: RED, at: [3, 0.35] }); c.dot(cx - (phi - 1) * u, cy, { color: RED, at: [3, 0.5] });
    c.text(cx + phi * u + 10, cy + 130, "1.618", { size: 46, color: RED, anchor: "middle", at: [3, 0.38] });
    c.text(cx - (phi - 1) * u - 4, cy - 30, "−0.618", { size: 46, color: RED, anchor: "start", at: [3, 0.52] });
    c.text(110, 690, "house ≈ 1.618", { size: 60, color: RED, at: [3, 0.8] });

    c.text(110, 860, "x^{3} − 1", { size: 110, color: GREEN, at: [4, 0.05] });
    for (let k = 0; k < 3; k++) { const a = 2 * Math.PI * k / 3; c.dot(cx + u * Math.cos(a), cy - u * Math.sin(a), { color: GREEN, r: 15, at: [4, 0.3, k * 0.25] }); }
    c.circle(cx, cy, u, { w: 6, color: GREEN, at: [4, 0.55], dur: 0.9 });
    c.text(110, 950, "house = 1 exactly", { size: 60, color: GREEN, at: [4, 0.75] });
  });

  // ================= s02: Kronecker, how much bigger, n log house, Lehmer =================
  sheet("s02", "scene", (c) => {
    c.tag(90, 60, "PROVED · Kronecker, 1857", { at: [0, 0.02] });
    c.text(90, 230, "whole-number coefficients, leading 1,", { size: 60, at: [0, 0.12] });
    c.text(90, 320, "every root on or inside the circle, none 0", { size: 60, at: [0, 0.35] });
    c.text(90, 430, "⇒ every root is a root of unity", { size: 70, color: GREEN, at: [0, 0.75] });
    const cx = 1560, cy = 330, u = 170;
    c.circle(cx, cy, u, { w: 5, color: GREEN, at: [0, 0.6] });
    for (let k = 0; k < 8; k++) { const a = 2 * Math.PI * k / 8 + 0.2; c.dot(cx + u * Math.cos(a), cy - u * Math.sin(a), { color: GREEN, r: 11, at: [0, 0.82, k * 0.08] }); }
    c.text(90, 640, "anything else: house > 1", { size: 80, color: RED, at: [1, 0.1] });
    c.text(90, 800, "…but how much bigger?", { size: 100, at: [1, 0.55] });
    c.dot(cx + 1.35 * u * Math.cos(0.9), cy - 1.35 * u * Math.sin(0.9), { color: RED, r: 15, at: [1, 0.2] });
    c.text(1380, 820, "?", { size: 240, color: RED, at: [1, 0.8], dur: 0.6 });
  });
  sheet("s02", [2, 0], (c) => {
    c.text(90, 180, "x^{n} − 2 :   house = 2^{1/n}", { size: 88, at: [2, 0.1] });
    const rows = [["n = 1", "2"], ["n = 10", "1.072"], ["n = 100", "1.007"]];
    rows.forEach((r, i) => { c.text(170, 300 + i * 80, r[0], { size: 60, at: [2, 0.55 + i * 0.12] }); c.text(470, 300 + i * 80, "house ≈ " + r[1], { size: 60, at: [2, 0.6 + i * 0.12] }); });
    c.text(1080, 330, "measure:", { size: 64, at: [3, 0.1] });
    c.text(1080, 440, "n · log(house)", { size: 92, color: RED, at: [3, 0.2] });
    c.box(1050, 360, 640, 115, { color: RED, w: 5, at: [3, 0.4] });
    c.text(90, 640, "x^{n} − 2 :   n · log 2^{1/n} = log 2 ≈ 0.693", { size: 70, at: [3, 0.6] });
    c.text(90, 800, "Lehmer's polynomial, degree 10:", { size: 66, at: [4, 0.05] });
    c.text(90, 900, "house ≈ 1.176,   n · log(house) ≈ 1.62", { size: 70, at: [4, 0.45] });
  });

  // ================= s03: Schinzel-Zassenhaus, Dimitrov =================
  sheet("s03", "scene", (c) => {
    c.tag(90, 50, "CONJECTURE · Schinzel & Zassenhaus, 1965", { color: RED, at: [0, 0.05] });
    c.text(90, 250, "n · log(house) ≥ some c > 0,  for every degree n ?", { size: 70, at: [0, 0.3] });
    // number line 0..1.8
    const x0 = 160, sc = 860, y = 760, X = (v) => x0 + v * sc;
    c.arrow(x0 - 20, y, X(1.85), y, { w: 5, at: [0, 0.6], head: 22 });
    [0, 0.5, 1, 1.5].forEach((v, i) => { c.line(X(v), y - 14, X(v), y + 14, { w: 4, at: [0, 0.7, i * 0.12], dur: 0.15 }); c.text(X(v), y + 70, String(v), { size: 46, color: GREY, anchor: "middle", at: [0, 0.72, i * 0.12] }); });
    c.dot(X(Math.LN2), y, { at: [0, 0.85] }); c.text(X(Math.LN2), y - 40, "x^{n} − 2", { size: 50, anchor: "middle", at: [0, 0.86] });
    c.dot(X(F.lehmerNLogHouse), y, { at: [0, 0.9] }); c.text(X(F.lehmerNLogHouse), y - 40, "Lehmer", { size: 50, anchor: "middle", at: [0, 0.91] });
    // Dimitrov floor 0.1733: hatch
    const d = Math.LN2 / 4;
    for (let i = 0; i < 8; i++) { const xa = X(0) + i * (X(d) - X(0)) / 8; c.line(xa, y + 40, xa + 40, y - 70, { color: PURPLE === "" ? INK : INK, w: 3, at: [1, 0.45, i * 0.05], dur: 0.12 }); }
    c.line(X(d), y - 110, X(d), y + 40, { color: INK, w: 6, at: [1, 0.4] });
    c.tag(90, 380, "PROVED · Dimitrov, 2019", { at: [1, 0.05] });
    c.text(X(d) - 30, y + 150, "¼ · log 2 ≈ 0.173", { size: 56, at: [1, 0.6] });
    c.text(90, 560, "house ≥ 2^{1/(4n)}", { size: 84, at: [2, 0.2] });
    c.text(1080, 560, "why ¼ ?", { size: 96, color: RED, at: [3, 0.1] });
    // tiny hedgehog doodle
    const hx = 1610, hy = 500;
    for (let k = 0; k < 9; k++) { const a = Math.PI * (0.1 + 0.8 * k / 8); c.line(hx + 50 * Math.cos(a), hy - 30 * Math.sin(a), hx + 95 * Math.cos(a), hy - 70 * Math.sin(a), { w: 4, at: [3, 0.55, k * 0.05], dur: 0.1 }); }
    c.ellipse(hx, hy, 70, 38, { w: 5, at: [3, 0.45], dur: 0.4 });
    c.dot(hx + 55, hy - 8, { r: 6, at: [3, 0.7] });
  });

  // ================= s04: building the hedgehog (Lehmer's polynomial, n = 10) =================
  sheet("s04", "scene", (c) => {
    const roots = polyRoots([1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]);
    const cx = 1390, cy = 545, u = 225;
    c.text(80, 138, "Lehmer's polynomial, n = 10", { size: 50, color: GREY, at: [0, 0.0] });
    plane(c, cx, cy, u, { at: [0, 0.05], xr: 2.2, yr: 2.15, ticks: false });
    c.text(80, 230, "α and its n conjugates", { size: 62, at: [0, 0.3] });
    roots.forEach((z, i) => c.dot(cx + z[0] * u, cy - z[1] * u, { r: 11, at: [0, 0.45, i * 0.06] }));
    c.text(80, 320, "squares  α_{i}^{2}", { size: 62, color: RED, at: [1, 0.05] });
    c.text(80, 410, "fourth powers  α_{i}^{4}", { size: 62, color: PURPLE, at: [1, 0.5] });
    roots.forEach((z, i) => { const w = cpow(z, 2); c.dot(cx + w[0] * u, cy - w[1] * u, { r: 9, color: RED, at: [1, 0.2, i * 0.05] }); });
    roots.forEach((z, i) => { const w = cpow(z, 4); c.dot(cx + w[0] * u, cy - w[1] * u, { r: 9, color: PURPLE, at: [1, 0.6, i * 0.05] }); });
    const sp = [];
    roots.forEach((z) => { const w = cpow(z, 2); sp.push({ ang: Math.atan2(w[1], w[0]), len: Math.hypot(...w) * u, color: RED }); });
    roots.forEach((z) => { const w = cpow(z, 4); sp.push({ ang: Math.atan2(w[1], w[0]), len: Math.hypot(...w) * u, color: PURPLE }); });
    hedgehog(c, cx, cy, sp, { at: [2, 0.25], step: 0.13, dur: 0.22, w: 5 });
    c.text(80, 510, "2n spikes = the HEDGEHOG  K", { size: 62, at: [2, 0.7] });
    c.text(80, 640, "f = √( P_{2} · P_{4} )", { size: 66, at: [3, 0.1] });
    c.text(80, 725, "P_{4} ≡ P_{2}  (mod 4)  ⇒  whole numbers", { size: 54, at: [3, 0.5] });
    c.text(80, 870, "capacity(K) < 1  ⇒  f rational", { size: 62, at: [4, 0.15] });
    c.text(80, 960, "⇒  α is a root of unity", { size: 62, color: GREEN, at: [4, 0.75] });
    c.tag(80, 30, "PROVED · Dimitrov, 2019", { size: 34, at: [3, 0.02] });
  });

  // ================= s05: capacity, Dubinin, where the quarter comes from =================
  sheet("s05", "scene", (c) => {
    c.line(140, 260, 640, 260, { w: 8, at: [0, 0.4] });
    c.text(390, 210, "L", { size: 64, anchor: "middle", at: [0, 0.55] });
    c.text(140, 360, "capacity = L / 4", { size: 70, at: [0, 0.75] });
    c.tag(980, 60, "PROVED · Dubinin", { at: [1, 0.02] });
    const cx = 1500, cy = 360, L = 190;
    for (let k = 0; k < 6; k++) { const a = Math.PI / 2 + 2 * Math.PI * k / 6; c.line(cx, cy, cx + L * Math.cos(a), cy - L * Math.sin(a), { w: 6, at: [1, 0.15, k * 0.12], dur: 0.2 }); }
    c.text(cx, cy + 250, "regular star: the worst case", { size: 44, anchor: "middle", color: GREY, at: [1, 0.85] });
    c.text(140, 560, "N spikes, each ≤ L  ⇒  capacity ≤ L / 4^{1/N}", { size: 66, at: [1, 0.35] });
    c.text(140, 700, "Dimitrov:  N = 2n,  L = R^{4}   (R = house)", { size: 62, color: INK, at: [2, 0.2] });
    const tq = c.text(140, 850, "capacity ≤ R^{4} / 4^{1/(2n)} < 1   ⇔   R < 2^{1/(4n)}", { size: 66, at: [3, 0.1] });
    c.ellipse(tq.bbox.x + tq.bbox.w - 125, tq.bbox.y + tq.bbox.h / 2, 175, 70, { color: RED, w: 5, at: [3, 0.85] });
  });

  // ================= s06: the lossy step =================
  sheet("s06", "scene", (c) => {
    const cx = 620, cy = 560, R4 = 380, R2 = 240;
    const longA = [0.3, 2.4, 4.1], shortA = [1.2, 3.3, 5.3];
    c.circle(cx, cy, R4, { w: 3.5, color: GREY, dash: "14 12", at: [0, 0.0], dur: 0.8 });
    longA.forEach((a, i) => c.line(cx, cy, cx + R4 * Math.cos(a), cy - R4 * Math.sin(a), { color: PURPLE, w: 7, at: [0, 0.1, i * 0.15], dur: 0.25 }));
    shortA.forEach((a, i) => c.line(cx, cy, cx + R2 * Math.cos(a), cy - R2 * Math.sin(a), { color: RED, w: 7, at: [0, 0.35, i * 0.25], dur: 0.3 }));
    c.text(1150, 300, "α_{i}^{4} :  length ≤ R^{4}", { size: 66, color: PURPLE, at: [0, 0.15] });
    c.text(1150, 420, "α_{i}^{2} :  length ≤ R^{2}", { size: 66, color: RED, at: [0, 0.55] });
    c.text(1150, 620, "Dubinin charges", { size: 66, at: [1, 0.05] });
    c.text(1150, 710, "every spike at R^{4}", { size: 66, at: [1, 0.3] });
    shortA.forEach((a, i) => c.line(cx + R2 * Math.cos(a), cy - R2 * Math.sin(a), cx + R4 * Math.cos(a), cy - R4 * Math.sin(a), { color: RED, w: 4, dash: "10 14", at: [1, 0.35, i * 0.2], dur: 0.35 }));
    c.text(1120, 860, "full price for the short ones!", { size: 56, color: RED, at: [1, 0.6] });
  });

  // ================= s07: Conjecture A, alternating star, the fold =================
  sheet("s07", "scene", (c) => {
    c.tag(90, 50, "CONJECTURE A", { color: RED, at: [0, 0.02] });
    c.text(90, 250, "n spikes of length ≤ a", { size: 66, color: PURPLE, at: [0, 0.4] });
    c.text(90, 345, "n spikes of length ≤ b", { size: 66, color: RED, at: [0, 0.6] });
    c.text(90, 440, "any directions", { size: 66, at: [0, 0.85] });
    // a random hedgehog
    const cx = 1430, cy = 330, A = 210, B = 125;
    [0.2, 1.9, 3.6].forEach((a, i) => c.line(cx, cy, cx + A * Math.cos(a), cy - A * Math.sin(a), { color: PURPLE, w: 6, at: [0, 0.45, i * 0.15], dur: 0.2 }));
    [0.9, 2.3, 5.0].forEach((a, i) => c.line(cx, cy, cx + B * Math.cos(a), cy - B * Math.sin(a), { color: RED, w: 6, at: [0, 0.65, i * 0.15], dur: 0.2 }));
    c.text(90, 700, "capacity(K)^{n}  ≤  ( a^{n} + b^{n} ) / 4", { size: 96, at: [1, 0.15] });
    c.box(60, 590, 1330, 160, { color: RED, w: 6, at: [1, 0.5], dur: 0.9 });
  });
  sheet("s07", [2, 0], (c) => {
    // alternating star (n = 3), then fold by z -> z^n
    const n = 3, a = 1, b = 0.75, cx = 760, cy = 640, S = 300;
    c.text(90, 150, "alternating star:  long, short, long, short …", { size: 64, at: [2, 0.05] });
    const g = c.el("g", {});
    const lines = [];
    for (let k = 0; k < 2 * n; k++) {
      const l = c.el("path", { stroke: k % 2 ? RED : PURPLE, "stroke-width": 8, "stroke-linecap": "round", fill: "none" });
      lines.push(l);
    }
    const draw = (s, grow) => {
      lines.forEach((l, k) => {
        const r0 = k % 2 ? b : a, th0 = Math.PI * k / n;
        const e = 1 + (n - 1) * s, r = r0 ** e, th = th0 * e;
        const len = r * S * grow;
        l.setAttribute("d", `M${cx},${cy} L${(cx + len * Math.cos(th)).toFixed(1)},${(cy - len * Math.sin(th)).toFixed(1)}`);
      });
    };
    const ghost = c.el("g", { opacity: 0 });
    for (let k = 0; k < 2 * n; k++) { const r0 = (k % 2 ? b : a) * S, th = Math.PI * k / n;
      el("path", { d: `M${cx},${cy} L${(cx + r0 * Math.cos(th)).toFixed(1)},${(cy - r0 * Math.sin(th)).toFixed(1)}`, stroke: GREY, "stroke-width": 4, "stroke-dasharray": "10 10", fill: "none" }, ghost); }
    const tGrow = c.at([2, 0.12]);
    c.custom(["abs", tGrow], 1.2, (p) => { if (p > 0 || true) draw(0, p); }, (p) => [cx + p * S, cy]);
    c.text(1230, 330, "raise to the n-th power", { size: 58, at: [2, 0.45] });
    c.text(1230, 420, "z ↦ z^{n}", { size: 80, at: [2, 0.5] });
    const tFold = c.at([2, 0.55]);
    c.custom(["abs", tFold], Math.max(2.5, c.at([2, 1]) - tFold - 0.2), (p) => { ghost.setAttribute("opacity", p > 0 ? 0.55 : 0); if (p > 0) draw(ease(p), 1); });
    c.text(cx + S * Math.cos(Math.PI * 2 / 3) - 40, cy - S * Math.sin(Math.PI * 2 / 3), "a", { size: 60, color: PURPLE, at: [2, 0.3] });
    c.text(cx + S * b * Math.cos(Math.PI / 3) + 18, cy - S * b * Math.sin(Math.PI / 3), "b", { size: 60, color: RED, at: [2, 0.33] });
    c.dot(cx, cy, { r: 9, at: [2, 0.12] }); c.text(cx - 14, cy + 70, "0", { size: 44, color: GREY, at: [3, 0.0] });
    c.text(cx + S * a ** n, cy + 80, "a^{n}", { size: 60, color: PURPLE, anchor: "middle", at: [3, 0.25] });
    c.text(cx - S * b ** n, cy + 80, "−b^{n}", { size: 60, color: RED, anchor: "middle", at: [3, 0.15] });
    c.text(1200, 620, "one segment, length a^{n} + b^{n}", { size: 54, at: [3, 0.4] });
    c.text(1200, 720, "capacity = (a^{n} + b^{n}) / 4  ✓", { size: 54, color: GREEN, at: [3, 0.7] });
    c.text(90, 960, "Any other arrangement bigger?", { size: 84, color: RED, at: [4, 0.05] });
  });

  // ================= s08: the computer search =================
  sheet("s08", "scene", (c) => {
    c.tag(90, 50, "COMPUTED · numerical evidence", { color: BLUE, at: [0, 0.02] });
    c.text(90, 220, "exact capacity solver, free directions", { size: 58, at: [0, 0.15] });
    c.text(90, 305, "up to 6 long + 6 short spikes", { size: 58, at: [0, 0.4] });
    c.text(90, 390, "all orders up to 4 + 4;  samples for 5, 6", { size: 58, at: [0, 0.65] });
    // chart from post/dimitrov-figure.facts.json: best capacity / formula, n = 2 and 3
    const x0 = 1080, x1 = 1820, y0 = 470, y1 = 150, X = (bb) => x0 + (bb - 0.05) / 0.9 * (x1 - x0), Y = (r) => y0 - (r - 0.991) / 0.0105 * (y0 - y1);
    c.arrow(x0, y0, x1 + 20, y0, { w: 4, at: [0, 0.3], head: 18 }); c.arrow(x0, y0, x0, y1 - 30, { w: 4, at: [0, 0.33], head: 18 });
    c.text(x1, y0 + 55, "b / a", { size: 42, color: GREY, anchor: "end", at: [0, 0.4] });
    c.text(x0 - 12, Y(1.0) + 14, "1", { size: 42, color: GREY, anchor: "end", at: [0, 0.4] });
    c.text(x0 - 12, Y(0.9925) + 14, "0.99", { size: 40, color: GREY, anchor: "end", at: [0, 0.4] });
    c.text(x0 + 10, y1 - 40, "best capacity / formula  (n = 2, 3)", { size: 40, color: GREY, at: [0, 0.42] });
    for (const nn of [2, 3]) {
      const alt = F.points.filter((p) => p.n === nn && p.order === "alt").map((p) => [X(p.b), Y(p.cap / p.formula)]);
      const clu = F.points.filter((p) => p.n === nn && p.order === "clu").map((p) => [X(p.b), Y(p.cap / p.formula)]);
      c.poly(alt, { color: PURPLE, w: 5, at: [0, 0.75], dur: 0.8 });
      c.poly(clu, { color: RED, w: 4, at: [0, 0.85, nn === 3 ? 0.5 : 0], dur: 0.9 });
    }
    c.text(x1, Y(1.0) - 18, "alternating", { size: 42, color: PURPLE, anchor: "end", at: [0, 0.9] });
    c.text(X(0.5), Y(0.9915) + 8, "clustered", { size: 42, color: RED, anchor: "middle", at: [0, 0.95] });
    c.text(90, 610, "worst ratio found:  1 + 6.7 · 10^{−13}", { size: 80, at: [1, 0.25] });
    c.text(90, 720, "= rounding error", { size: 64, color: GREY, at: [1, 0.75] });
    c.text(90, 900, "a computer search is NOT a proof", { size: 84, color: RED, at: [2, 0.0], dur: 1.1 });
    c.line(85, 925, 1290, 920, { color: RED, w: 6, at: [2, 0.62], dur: 0.45 });
  });

  // ================= s09: the payoff, worked on paper =================
  sheet("s09", "scene", (c) => {
    c.tag(1250, 50, "IF Conjecture A holds", { color: RED, at: [0, 0.02] });
    c.text(90, 170, "a = R^{4},   b = R^{2},   t = R^{2n}", { size: 76, at: [0, 0.2] });
    c.text(90, 320, "capacity^{n} ≤ (R^{4n} + R^{2n}) / 4 = (t^{2} + t) / 4 < 1", { size: 70, at: [1, 0.05] });
    c.text(90, 460, "t^{2} + t < 4", { size: 90, at: [1, 0.7] });
    c.text(90, 610, "t < (√17 − 1) / 2 ≈ 1.5616", { size: 84, at: [2, 0.15] });
    c.text(90, 800, "n · log(house) ≥ ½ · log((√17 − 1)/2) ≈ 0.2228", { size: 72, color: RED, at: [3, 0.05] });
    c.box(60, 715, 1690, 120, { color: RED, w: 6, at: [3, 0.45] });
    c.text(90, 960, "instead of  ¼ · log 2 ≈ 0.1733   (+28.6 %)", { size: 66, at: [3, 0.6] });
  });

  // ================= s10: is it known? Dubinin's exercise =================
  sheet("s10", "scene", (c) => {
    c.text(90, 190, "Is it known?", { size: 130, color: RED, at: [0, 0.05] });
    // book doodle
    c.poly([[120, 330], [520, 330], [520, 860], [120, 860]], { closed: true, w: 6, at: [1, 0.02], dur: 0.6 });
    c.line(165, 330, 165, 860, { w: 5, at: [1, 0.07], dur: 0.3 });
    c.text(330, 450, "Dubinin", { size: 64, anchor: "middle", at: [1, 0.1] });
    c.text(330, 530, "2014", { size: 58, anchor: "middle", at: [1, 0.15] });
    c.text(330, 650, "Exercise", { size: 52, anchor: "middle", color: RED, at: [1, 0.3] });
    c.text(330, 730, "4.4 (7)", { size: 64, anchor: "middle", color: RED, at: [1, 0.36] });
    // the four-spike cross, alternating, and a generic one
    const cx = 900, cy = 560, A = 200, B = 120;
    [0, Math.PI].forEach((a, i) => c.line(cx, cy, cx + A * Math.cos(a), cy - A * Math.sin(a), { color: PURPLE, w: 8, at: [1, 0.55, i * 0.2], dur: 0.25 }));
    [Math.PI / 2, 3 * Math.PI / 2].forEach((a, i) => c.line(cx, cy, cx + B * Math.cos(a), cy - B * Math.sin(a), { color: RED, w: 8, at: [1, 0.62, i * 0.2], dur: 0.25 }));
    c.text(cx, cy + 250, "alternating cross", { size: 46, anchor: "middle", color: GREY, at: [1, 0.75] });
    const gx = 1580;
    [0.3, 1.1].forEach((a, i) => c.line(gx, cy, gx + A * Math.cos(a), cy - A * Math.sin(a), { color: PURPLE, w: 8, at: [1, 0.78, i * 0.15], dur: 0.25 }));
    [3.0, 4.4].forEach((a, i) => c.line(gx, cy, gx + B * Math.cos(a), cy - B * Math.sin(a), { color: RED, w: 8, at: [1, 0.82, i * 0.15], dur: 0.25 }));
    c.text(gx, cy + 250, "any directions", { size: 46, anchor: "middle", color: GREY, at: [1, 0.86] });
    c.text(1250, cy + 30, "≥ ?", { size: 110, anchor: "middle", color: RED, at: [1, 0.9] });
    c.text(640, 950, "no answer · no hint · no reference", { size: 62, at: [2, 0.15] });
    c.tag(1200, 60, "OPEN, as far as the literature shows", { color: RED, at: [3, 0.1] });
  });

  // ================= s11: the twist (other methods) =================
  sheet("s11", "scene", (c) => {
    const x0 = 150, sc = 3900, y = 560, X = (v) => x0 + v * sc;
    c.arrow(x0 - 20, y, X(0.41), y, { w: 5, at: [0, 0.0], head: 22 });
    [0, 0.1, 0.2, 0.3, 0.4].forEach((v, i) => { c.line(X(v), y - 12, X(v), y + 12, { w: 4, at: [0, 0.03, i * 0.1], dur: 0.12 }); c.text(X(v), y + 66, v.toFixed(1), { size: 44, color: GREY, anchor: "middle", at: [0, 0.05, i * 0.1] }); });
    const mark = (v, col, label, sub, up, at, sub2, dx = 0) => {
      c.dot(X(v), y, { color: col, r: 15, at });
      const yy = up ? y - 260 : y + 190, lx = X(v) + dx;
      if (up) c.line(X(v), y - 25, lx, yy + 85, { color: col, w: 4, at: [at[0], at[1], 0.1], dur: 0.3 });
      else c.line(X(v), y + 25, lx, yy - 60, { color: col, w: 4, at: [at[0], at[1], 0.1], dur: 0.3 });
      c.text(lx, up ? yy - 70 : yy, label, { size: 54, color: col, anchor: "middle", at: [at[0], at[1], 0.3] });
      c.text(lx, up ? yy - 10 : yy + 60, sub, { size: 42, color: col, anchor: "middle", at: [at[0], at[1], 0.5] });
      if (sub2) c.text(lx, up ? yy + 40 : yy + 110, sub2, { size: 42, color: col, anchor: "middle", at: [at[0], at[1], 0.7] });
    };
    mark(Math.LN2 / 4, INK, "0.1733", "Dimitrov 2019", true, [0, 0.02], null, -190);
    mark(0.2228404, RED, "0.2228", "Conjecture A", true, [0, 0.4], "(if true)", 110);
    mark(Math.LN2 / 2, INK, "0.3466", "two Nov 2026 preprints", true, [0, 0.3], "½ · log 2", 120);
    c.text(X(Math.LN2 / 2), y + 200, "linear algebra, heights", { size: 40, anchor: "middle", at: [0, 0.8] });
    c.text(X(Math.LN2 / 2), y + 250, "no hedgehogs", { size: 40, anchor: "middle", at: [0, 0.85] });
    c.tag(1160, 900, "PREPRINTS · not refereed", { at: [1, 0.05] });
    c.text(90, 120, "n · log(house) ≥ …", { size: 70, at: [0, 0.01] });
  });

  // ================= s12: close =================
  sheet("s12", "scene", (c) => {
    const cx = 640, cy = 520, A = 270, B = 160;
    [0, Math.PI].forEach((a, i) => c.line(cx, cy, cx + A * Math.cos(a), cy - A * Math.sin(a), { color: PURPLE, w: 10, at: [0, 0.2, i * 0.2], dur: 0.3 }));
    [Math.PI / 2, 3 * Math.PI / 2].forEach((a, i) => c.line(cx, cy, cx + B * Math.cos(a), cy - B * Math.sin(a), { color: RED, w: 10, at: [0, 0.3, i * 0.2], dur: 0.3 }));
    c.text(cx + A, cy - 30, "a", { size: 64, color: PURPLE, at: [0, 0.35] });
    c.text(cx + 20, cy - B - 10, "b", { size: 64, color: RED, at: [0, 0.4] });
    c.text(1180, 320, "Dubinin's question", { size: 72, at: [0, 0.05] });
    c.text(1180, 420, "(2014): no answer found", { size: 66, at: [0, 0.15] });
    c.text(1180, 640, "computer:  yes ✓", { size: 72, color: GREEN, at: [1, 0.05] });
    c.text(1180, 760, "proof:  ?", { size: 72, color: RED, at: [1, 0.3] });
    c.text(cx, 1000, "biggest of all four-spike hedgehogs?", { size: 54, anchor: "middle", at: [0, 0.75] });
  });
  // end card
  sheet("s12", [1, 1, 1.2], (c) => {
    const t = c.at([1, 1, 1.25]);
    const L = [
      ["Sources", 64, INK],
      ["Dimitrov, Annals of Mathematics (arXiv 1912.12545, 2019)", 42, INK],
      ["Dubinin, Condenser Capacities and Symmetrization … (2014), Exercise 4.4(7)", 42, INK],
      ["Preprints: Zenodo 24143384 (shou) and 24225091 (He Qijun), Nov 2026, not refereed", 42, INK],
      ["Numerical evidence: exact capacity search, up to 6 long + 6 short spikes", 42, BLUE],
      ["black = proved  ·  red = conjectures and open questions  ·  blue = numerical evidence", 44, GREY],
    ];
    L.forEach(([s, sz, col], i) => c.text(110, 170 + i * 105, s, { size: sz, color: col, at: ["abs", t + 0.1], dur: 0.01 }));
  }, { rot: 0 });
};
