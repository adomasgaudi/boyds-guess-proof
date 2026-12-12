// V2 model. Steps (all deterministic):
//  1 sentence embedding of "Title. prompt text" (emb.json, label field)   2 PCA to 10 components
//  3 Ward clustering in those 10, number of seed groups = best mean silhouette for k = 6..15
//  4 linear discriminant analysis on the seed groups -> 5 axes (the 5-D space shown)
//  5 Ward clustering in the 5-D space, number of clusters = best mean silhouette for k = 3..15
//  6 sub-groups: inside each cluster of >= 12 prompts, Ward split into 2..4, kept if its mean silhouette (inside the cluster) >= 0.30
// Usage: node model.js > model.json
const { pca, ward, cut, silhouette, eta2, jacobi } = require("./lib.js");
const E = require("./emb.json"); const n = E.ids.length;
function lda(Z, lab, K) { const d = Z[0].length, k = Math.max(...lab) + 1; const mu = new Array(d).fill(0); Z.forEach((r) => r.forEach((x, j) => (mu[j] += x / n)));
  const cm = Array.from({ length: k }, () => new Array(d).fill(0)), cnt = new Array(k).fill(0); Z.forEach((r, i) => { cnt[lab[i]]++; r.forEach((x, j) => (cm[lab[i]][j] += x)); }); cm.forEach((m, c) => m.forEach((_, j) => (m[j] /= cnt[c])));
  const Sw = Array.from({ length: d }, () => new Array(d).fill(0)), Sb = Array.from({ length: d }, () => new Array(d).fill(0));
  Z.forEach((r, i) => { const m = cm[lab[i]]; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sw[a][b] += (r[a] - m[a]) * (r[b] - m[b]); });
  cm.forEach((m, c) => { for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sb[a][b] += cnt[c] * (m[a] - mu[a]) * (m[b] - mu[b]); });
  const { vals, V } = jacobi(Sw); const W = V.map((r) => r.map((x, j) => x / Math.sqrt(vals[j])));
  const Bt = W[0].map((_, i) => W[0].map((_, j) => { let s = 0; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) s += W[a][i] * Sb[a][b] * W[b][j]; return s; }));
  const e = jacobi(Bt); const ord = e.vals.map((v, i) => [v, i]).sort((a, b) => b[0] - a[0]).slice(0, K);
  let dirs = ord.map(([v, i]) => W.map((r) => r.reduce((s, x, j) => s + x * e.V[j][i], 0)));
  // scale each axis to within-group standard deviation 1 (n - k degrees of freedom) and sign it so the long tail is positive
  let Y = Z.map((r) => dirs.map((w) => r.reduce((s, x, j) => s + (x - mu[j]) * w[j], 0)));
  const sw = dirs.map((_, a) => { let s = 0; Y.forEach((y, i) => { const m = Y.filter((_, q) => lab[q] === lab[i]).reduce((t, yy) => t + yy[a], 0) / cnt[lab[i]]; s += (y[a] - m) ** 2; }); return Math.sqrt(s / (n - k)); });
  Y = Y.map((y) => y.map((x, a) => x / sw[a]));
  for (let a = 0; a < K; a++) if (Y.reduce((s, y) => s + y[a] ** 3, 0) < 0) Y.forEach((y) => (y[a] = -y[a]));
  return { ratio: ord.map((o) => o[0]), Y }; }
const p10 = pca(E.label, 10), Z = p10.scores;
const m0 = ward(Z); let seed = null; const seedSil = [];
for (let k = 6; k <= 15; k++) { const lab = cut(m0, n, k); const s = silhouette(Z, lab).mean; seedSil.push([k, s]); if (!seed || s > seed.s + 1e-12) seed = { k, s, lab }; }
const L5 = lda(Z, seed.lab, 5), Y = L5.Y;
const m1 = ward(Y); let cl = null; const clSil = [];
for (let k = 3; k <= 15; k++) { const lab = cut(m1, n, k); const s = silhouette(Y, lab).mean; clSil.push([k, s]); if (!cl || s > cl.s + 1e-12) cl = { k, s, lab }; }
// sub-groups
const sub = new Array(n).fill(-1); const subInfo = [];
for (let c = 0; c < cl.k; c++) { const mem = cl.lab.map((l, i) => (l === c ? i : -1)).filter((i) => i >= 0); if (mem.length < 12) continue;
  const X = mem.map((i) => Y[i]); const mm = ward(X); let b = null;
  for (let k = 2; k <= 4; k++) { const lab = cut(mm, X.length, k); const s = silhouette(X, lab).mean; if (!b || s > b.s + 1e-12) b = { k, s, lab }; }
  subInfo.push({ cluster: c, k: b.k, sil: b.s, kept: b.s >= 0.3 }); if (b.s >= 0.3) mem.forEach((i, j) => (sub[i] = b.lab[j])); }
const eta = [0, 1, 2, 3, 4].map((a) => eta2(Y.map((y) => y[a]), cl.lab));
const varShare = [0, 1, 2, 3, 4].map((a) => { const m = Y.reduce((s, y) => s + y[a], 0) / n; return Y.reduce((s, y) => s + (y[a] - m) ** 2, 0); }); const vt = varShare.reduce((s, x) => s + x, 0);
// pairs: silhouette of the clusters as seen in each 2-D view
const pairSil = []; for (let a = 0; a < 5; a++) for (let b = 0; b < 5; b++) if (a !== b && a < b) pairSil.push({ a, b, sil: silhouette(Y.map((y) => [y[a], y[b]]), cl.lab).mean });
// leave-one-out check of the discriminant axes: refit PCA-free LDA without prompt i, place it, nearest cluster centre in 5-D
let loo = 0; for (let i = 0; i < n; i++) { const keep = [...Array(n).keys()].filter((q) => q !== i); const Zk = keep.map((q) => Z[q]), lk = keep.map((q) => seed.lab[q]);
  // seeds are numbered by size; a removed prompt can empty no group here (smallest seed has >= 2)
  const r = ldaFit(Zk, lk); const yi = r.place(Z[i]); const Yk = r.Y; let best = -1, bd = Infinity;
  for (let c = 0; c < cl.k; c++) { const ms = keep.filter((q) => cl.lab[q] === c); if (!ms.length) continue; const cen = [0, 1, 2, 3, 4].map((a) => ms.reduce((s, q) => s + Yk[keep.indexOf(q)][a], 0) / ms.length); const dd = cen.reduce((s, x, a) => s + (x - yi[a]) ** 2, 0); if (dd < bd) { bd = dd; best = c; } }
  if (best === cl.lab[i]) loo++; }
function ldaFit(Zk, lk) { const nn = Zk.length, d = Zk[0].length, k = Math.max(...lk) + 1; const mu = new Array(d).fill(0); Zk.forEach((r) => r.forEach((x, j) => (mu[j] += x / nn)));
  const cm = Array.from({ length: k }, () => new Array(d).fill(0)), cnt = new Array(k).fill(0); Zk.forEach((r, i) => { cnt[lk[i]]++; r.forEach((x, j) => (cm[lk[i]][j] += x)); }); cm.forEach((m, c) => m.forEach((_, j) => (m[j] /= cnt[c] || 1)));
  const Sw = Array.from({ length: d }, () => new Array(d).fill(0)), Sb = Array.from({ length: d }, () => new Array(d).fill(0));
  Zk.forEach((r, i) => { const m = cm[lk[i]]; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sw[a][b] += (r[a] - m[a]) * (r[b] - m[b]); });
  cm.forEach((m, c) => { for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sb[a][b] += cnt[c] * (m[a] - mu[a]) * (m[b] - mu[b]); });
  const { vals, V } = jacobi(Sw); const W = V.map((r) => r.map((x, j) => x / Math.sqrt(vals[j])));
  const Bt = W[0].map((_, i) => W[0].map((_, j) => { let s = 0; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) s += W[a][i] * Sb[a][b] * W[b][j]; return s; }));
  const e = jacobi(Bt); const ord = e.vals.map((v, i) => [v, i]).sort((a, b) => b[0] - a[0]).slice(0, 5); const dirs = ord.map(([v, i]) => W.map((r) => r.reduce((s, x, j) => s + x * e.V[j][i], 0)));
  const place = (z) => dirs.map((w) => z.reduce((s, x, j) => s + (x - mu[j]) * w[j], 0)); return { place, Y: Zk.map(place) }; }
console.log(JSON.stringify({ n, pca10share: p10.shares.reduce((s, x) => s + x, 0), pca10shares: p10.shares, seedK: seed.k, seedSil, seedLab: seed.lab, ratio: L5.ratio, axisVarShare: varShare.map((v) => v / vt), eta, clK: cl.k, clSil, lab: cl.lab, sub, subInfo, pairSil, loo: loo / n, Y: Y.map((y) => y.map((x) => +x.toFixed(6))) }));
