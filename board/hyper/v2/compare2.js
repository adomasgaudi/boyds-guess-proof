const { pca, ward, cut, silhouette, eta2, jacobi } = require("./lib.js");
const E = require("./emb.json"); const { L } = require("./labels-v2.js"); const n = E.ids.length;
function lda(Z, lab, K) { const d = Z[0].length, k = Math.max(...lab) + 1; const mu = new Array(d).fill(0); Z.forEach((r) => r.forEach((x, j) => (mu[j] += x / n)));
  const cm = Array.from({ length: k }, () => new Array(d).fill(0)), cnt = new Array(k).fill(0); Z.forEach((r, i) => { cnt[lab[i]]++; r.forEach((x, j) => (cm[lab[i]][j] += x)); }); cm.forEach((m, c) => m.forEach((_, j) => (m[j] /= cnt[c])));
  const Sw = Array.from({ length: d }, () => new Array(d).fill(0)), Sb = Array.from({ length: d }, () => new Array(d).fill(0));
  Z.forEach((r, i) => { const m = cm[lab[i]]; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sw[a][b] += (r[a] - m[a]) * (r[b] - m[b]); });
  cm.forEach((m, c) => { for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sb[a][b] += cnt[c] * (m[a] - mu[a]) * (m[b] - mu[b]); });
  // whiten Sw (+ small ridge), eigen of whitened Sb
  const { vals, V } = jacobi(Sw.map((r, a) => r.map((x, b) => x + (a === b ? 1e-6 : 0)))); const W = V.map((r) => r.map((x, j) => x / Math.sqrt(vals[j])));
  const Bt = W[0].map((_, i) => W[0].map((_, j) => { let s = 0; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) s += W[a][i] * Sb[a][b] * W[b][j]; return s; }));
  const e = jacobi(Bt); const ord = e.vals.map((v, i) => [v, i]).sort((a, b) => b[0] - a[0]).slice(0, K);
  const dirs = ord.map(([v, i]) => W.map((r) => r.reduce((s, x, j) => s + x * e.V[j][i], 0)));
  return { vals: ord.map((o) => o[0]), Y: Z.map((r) => dirs.map((w) => r.reduce((s, x, j) => s + x * (w[j]), 0) - mu.reduce((s, x, j) => s + x * w[j], 0))) }; }
for (const src of ["text", "label"]) for (const D of [10, 20]) {
  const p = pca(E[src], D); const Z = p.scores; const m = ward(Z); let best = null;
  for (let k = 6; k <= 15; k++) { const lab = cut(m, n, k); const s = silhouette(Z, lab).mean; if (!best || s > best.s) best = { k, s, lab }; }
  const l = lda(Z, best.lab, 5); const Y = l.Y; const m2 = ward(Y); let b2 = null; const sils = [];
  for (let k = 3; k <= 15; k++) { const lab = cut(m2, n, k); const s = silhouette(Y, lab).mean; sils.push(k + ":" + s.toFixed(2)); if (!b2 || s > b2.s) b2 = { k, s, lab }; }
  let s2 = 0, c = 0; for (let a = 0; a < 5; a++) for (let b = a + 1; b < 5; b++) { s2 += silhouette(Y.map((r) => [r[a], r[b]]), b2.lab).mean; c++; }
  const et = [0, 1, 2, 3, 4].map((a) => eta2(Y.map((r) => r[a]), b2.lab)); const sz = []; b2.lab.forEach((x) => (sz[x] = (sz[x] || 0) + 1));
  console.log(`${src} PCA${D} (${(100 * p.shares.reduce((s, x) => s + x, 0)).toFixed(0)}%) k0=${best.k} sil=${best.s.toFixed(2)} -> LDA5 k*=${b2.k} sil5=${b2.s.toFixed(3)} sil2avg=${(s2 / c).toFixed(3)} eta2=[${et.map((x) => x.toFixed(2))}] sizes ${sz}\n  ${sils.join(" ")}`);
}
