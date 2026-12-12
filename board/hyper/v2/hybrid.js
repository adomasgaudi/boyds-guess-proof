const { pca, ward, cut, silhouette, eta2, jacobi } = require("./lib.js");
const E = require("./emb.json"); const n = E.ids.length;
const p = pca(E.label, 5), S = p.scores; const m = ward(S); let b = null; for (let k = 3; k <= 15; k++) { const l = cut(m, n, k); const s = silhouette(S, l).mean; if (!b || s > b.s) b = { k, s, l }; }
const k = b.k, l = b.l, d = 5; const mu = [0,1,2,3,4].map((a) => S.reduce((s, y) => s + y[a], 0) / n);
const cm = Array.from({ length: k }, () => new Array(d).fill(0)), cnt = new Array(k).fill(0); S.forEach((r, i) => { cnt[l[i]]++; r.forEach((x, j) => (cm[l[i]][j] += x)); }); cm.forEach((mm, c) => mm.forEach((_, j) => (mm[j] /= cnt[c])));
const Sb = Array.from({ length: d }, () => new Array(d).fill(0)), Sw = Array.from({ length: d }, () => new Array(d).fill(0));
cm.forEach((mm, c) => { for (let a = 0; a < d; a++) for (let q = 0; q < d; q++) Sb[a][q] += cnt[c] * (mm[a] - mu[a]) * (mm[q] - mu[q]); });
S.forEach((r, i) => { const mm = cm[l[i]]; for (let a = 0; a < d; a++) for (let q = 0; q < d; q++) Sw[a][q] += (r[a] - mm[a]) * (r[q] - mm[q]); });
const rep = (name, Y) => { let s2 = 0, c = 0, best = 0; for (let a = 0; a < 5; a++) for (let q = a + 1; q < 5; q++) { const s = silhouette(Y.map((y) => [y[a], y[q]]), l).mean; s2 += s; c++; best = Math.max(best, s); }
  console.log(name, "sil5", silhouette(Y, l).mean.toFixed(3), "2D mean", (s2 / c).toFixed(3), "best pair", best.toFixed(3), "eta", [0,1,2,3,4].map((a) => eta2(Y.map((y) => y[a]), l).toFixed(2)).join(" ")); };
rep("PCA5 raw", S);
// orthogonal: eigenvectors of Sb
{ const e = jacobi(Sb); const ord = e.vals.map((v, i) => [v, i]).sort((x, y) => y[0] - x[0]); const Y = S.map((r) => ord.map(([v, i]) => r.reduce((s, x, j) => s + (x - mu[j]) * e.V[j][i], 0))); rep("orthogonal between-group rotation", Y); }
// LDA in 5-D (invertible)
{ const { vals, V } = jacobi(Sw); const W = V.map((r) => r.map((x, j) => x / Math.sqrt(vals[j]))); const Bt = W[0].map((_, i) => W[0].map((_, j) => { let s = 0; for (let a = 0; a < d; a++) for (let q = 0; q < d; q++) s += W[a][i] * Sb[a][q] * W[q][j]; return s; }));
  const e = jacobi(Bt); const ord = e.vals.map((v, i) => [v, i]).sort((x, y) => y[0] - x[0]); const dirs = ord.map(([v, i]) => W.map((r) => r.reduce((s, x, j) => s + x * e.V[j][i], 0))); const Y = S.map((r) => dirs.map((w) => r.reduce((s, x, j) => s + (x - mu[j]) * w[j], 0))); rep("LDA in 5-D (same clusters)", Y); }
console.log("k", k, "sil", b.s.toFixed(3), "share5", p.shares.map((x) => (100 * x).toFixed(1)).join(" "));
