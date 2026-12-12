// How stable are the candidate pipelines? Re-run each on 12 random 90% subsets; adjusted Rand index against the full run on the shared prompts.
const { pca, ward, cut, silhouette, eta2, jacobi } = require("./lib.js");
const E = require("./emb.json"); const N = E.ids.length;
function ari(a, b) { const ct = new Map(), ra = new Map(), rb = new Map(); a.forEach((x, i) => { const k = x + "|" + b[i]; ct.set(k, (ct.get(k) || 0) + 1); ra.set(x, (ra.get(x) || 0) + 1); rb.set(b[i], (rb.get(b[i]) || 0) + 1); });
  const c2 = (m) => (m * (m - 1)) / 2; let s = 0; for (const v of ct.values()) s += c2(v); let sa = 0, sb = 0; for (const v of ra.values()) sa += c2(v); for (const v of rb.values()) sb += c2(v); const e = (sa * sb) / c2(a.length); return (s - e) / ((sa + sb) / 2 - e); }
function lda(Z, lab, K) { const n = Z.length, d = Z[0].length, k = Math.max(...lab) + 1; const mu = new Array(d).fill(0); Z.forEach((r) => r.forEach((x, j) => (mu[j] += x / n)));
  const cm = Array.from({ length: k }, () => new Array(d).fill(0)), cnt = new Array(k).fill(0); Z.forEach((r, i) => { cnt[lab[i]]++; r.forEach((x, j) => (cm[lab[i]][j] += x)); }); cm.forEach((m, c) => m.forEach((_, j) => (m[j] /= cnt[c])));
  const Sw = Array.from({ length: d }, () => new Array(d).fill(0)), Sb = Array.from({ length: d }, () => new Array(d).fill(0));
  Z.forEach((r, i) => { const m = cm[lab[i]]; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sw[a][b] += (r[a] - m[a]) * (r[b] - m[b]); });
  cm.forEach((m, c) => { for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) Sb[a][b] += cnt[c] * (m[a] - mu[a]) * (m[b] - mu[b]); });
  const { vals, V } = jacobi(Sw); const W = V.map((r) => r.map((x, j) => x / Math.sqrt(vals[j])));
  const Bt = W[0].map((_, i) => W[0].map((_, j) => { let s = 0; for (let a = 0; a < d; a++) for (let b = 0; b < d; b++) s += W[a][i] * Sb[a][b] * W[b][j]; return s; }));
  const e = jacobi(Bt); const ord = e.vals.map((v, i) => [v, i]).sort((a, b) => b[0] - a[0]).slice(0, K); const dirs = ord.map(([v, i]) => W.map((r) => r.reduce((s, x, j) => s + x * e.V[j][i], 0)));
  return Z.map((r) => dirs.map((w) => r.reduce((s, x, j) => s + (x - mu[j]) * w[j], 0))); }
const best = (Z, lo, hi) => { const m = ward(Z); let b = null; for (let k = lo; k <= hi; k++) { const l = cut(m, Z.length, k); const s = silhouette(Z, l).mean; if (!b || s > b.s + 1e-12) b = { k, s, l }; } return b; };
const fixedK = (Z, k) => ({ k, l: cut(ward(Z), Z.length, k) });
const P = {
  "A seeds6-15 -> LDA -> Ward3-15": (X) => { const Z = pca(X, 10).scores; const s = best(Z, 6, 15); const Y = lda(Z, s.l, 5); return { ...best(Y, 3, 15), Y }; },
  "B PCA5 Ward3-15": (X) => { const Y = pca(X, 5).scores; return { ...best(Y, 3, 15), Y }; },
  "C PCA10 Ward4-15, LDA display": (X) => { const Z = pca(X, 10).scores; const s = best(Z, 4, 15); return { ...s, Y: s.k > 5 ? lda(Z, s.l, 5) : null }; },
  "D PCA10 Ward k=8 -> LDA -> Ward3-15": (X) => { const Z = pca(X, 10).scores; const s = fixedK(Z, 8); const Y = lda(Z, s.l, 5); return { ...best(Y, 3, 15), Y }; },
  "E PCA10 Ward6-15 -> LDA, same k": (X) => { const Z = pca(X, 10).scores; const s = best(Z, 6, 15); const Y = lda(Z, s.l, 5); return { k: s.k, l: cut(ward(Y), Y.length, s.k), Y }; },
  "F PCA5 Ward k=7": (X) => { const Y = pca(X, 5).scores; return { ...fixedK(Y, 7), Y }; },
};
let seed = 7; const rnd = () => ((seed = (seed * 16807) % 2147483647) / 2147483647);
const subs = Array.from({ length: 12 }, () => [...Array(N).keys()].filter(() => rnd() < 0.9));
const first144 = [...Array(144).keys()];
for (const [name, f] of Object.entries(P)) { const full = f(E.label); const ar = subs.map((s) => { const r = f(s.map((i) => E.label[i])); return ari(r.l, s.map((i) => full.l[i])); });
  const r144 = f(first144.map((i) => E.label[i])); const a144 = ari(r144.l, first144.map((i) => full.l[i]));
  let s2 = 0, c = 0; if (full.Y) for (let a = 0; a < 5; a++) for (let b = a + 1; b < 5; b++) { s2 += silhouette(full.Y.map((y) => [y[a], y[b]]), full.l).mean; c++; }
  const sz = []; full.l.forEach((x) => (sz[x] = (sz[x] || 0) + 1)); ar.sort((a, b) => a - b);
  console.log(`${name}: k=${full.k} sizes ${sz} | ARI 90% subsets median ${ar[6].toFixed(2)} min ${ar[0].toFixed(2)} | vs first-144 run ${a144.toFixed(2)} (k=${r144.k}) | 2-D sil ${c ? (s2 / c).toFixed(3) : "-"}`); }
