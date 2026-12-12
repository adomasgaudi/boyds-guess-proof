// V2 model. Steps (all deterministic):
//  1 sentence embedding of "Title. prompt text" (emb.json, label field, all-MiniLM-L6-v2, run locally)
//  2 PCA: the five main directions of the embeddings = the five axes shown
//  3 Ward clustering in those five, number of groups = best mean silhouette for k = 3..15
//  4 sub-groups: inside each group of >= 12 prompts, Ward split into 2..4 parts of >= 3 prompts each, the best by silhouette kept if its mean silhouette (inside the group) >= 0.30
// (A sharper but unstable alternative, discriminant axes on seed groups, is model-lda-rejected.js; see stability.out.)
// Usage: node model.js > model.json
const { pca, ward, cut, silhouette, eta2 } = require("./lib.js");
const E = require("./emb.json"); const n = E.ids.length;
const p = pca(E.label, 5), Y = p.scores;
const m1 = ward(Y); let cl = null; const clSil = [];
for (let k = 3; k <= 15; k++) { const lab = cut(m1, n, k); const s = silhouette(Y, lab).mean; clSil.push([k, s]); if (!cl || s > cl.s + 1e-12) cl = { k, s, lab }; }
const sub = new Array(n).fill(-1); const subInfo = [];
for (let c = 0; c < cl.k; c++) { const mem = cl.lab.map((l, i) => (l === c ? i : -1)).filter((i) => i >= 0); if (mem.length < 12) continue;
  const X = mem.map((i) => Y[i]); const mm = ward(X); let b = null;
  for (let k = 2; k <= 4; k++) { const lab = cut(mm, X.length, k); if (Math.min(...[...Array(k).keys()].map((q) => lab.filter((x) => x === q).length)) < 3) continue; const s = silhouette(X, lab).mean; if (!b || s > b.s + 1e-12) b = { k, s, lab }; }
  if (!b) { subInfo.push({ cluster: c, k: 0, sil: null, kept: false }); continue; }
  subInfo.push({ cluster: c, k: b.k, sil: b.s, kept: b.s >= 0.3 }); if (b.s >= 0.3) mem.forEach((i, j) => (sub[i] = b.lab[j])); }
const eta = [0, 1, 2, 3, 4].map((a) => eta2(Y.map((y) => y[a]), cl.lab));
const pairSil = []; for (let a = 0; a < 5; a++) for (let b = a + 1; b < 5; b++) pairSil.push({ a, b, sil: silhouette(Y.map((y) => [y[a], y[b]]), cl.lab).mean });
console.log(JSON.stringify({ n, shares: p.shares, share5: p.shares.reduce((s, x) => s + x, 0), shares10: p.shares10, eta, clK: cl.k, clSil, lab: cl.lab, sub, subInfo, pairSil, sil5: cl.s, Y: Y.map((y) => y.map((x) => +x.toFixed(6))) }));
