// Small numeric helpers for V2: PCA by Jacobi on the Gram matrix, varimax, Ward clustering, silhouette, eta squared.
function jacobi(A) { const m = A.length; A = A.map((r) => r.slice()); const V = A.map((_, i) => A.map((_, j) => (i === j ? 1 : 0)));
  for (let sweep = 0; sweep < 100; sweep++) { let off = 0; for (let p = 0; p < m; p++) for (let q = p + 1; q < m; q++) off += A[p][q] ** 2; if (off < 1e-24) break;
    for (let p = 0; p < m; p++) for (let q = p + 1; q < m; q++) { if (Math.abs(A[p][q]) < 1e-16) continue;
      const th = (A[q][q] - A[p][p]) / (2 * A[p][q]); const t = Math.sign(th || 1) / (Math.abs(th) + Math.sqrt(th * th + 1)); const c = 1 / Math.sqrt(t * t + 1), s = t * c;
      for (let k = 0; k < m; k++) { const a = A[k][p], b = A[k][q]; A[k][p] = c * a - s * b; A[k][q] = s * a + c * b; }
      for (let k = 0; k < m; k++) { const a = A[p][k], b = A[q][k]; A[p][k] = c * a - s * b; A[q][k] = s * a + c * b; }
      for (let k = 0; k < m; k++) { const a = V[k][p], b = V[k][q]; V[k][p] = c * a - s * b; V[k][q] = s * a + c * b; } } }
  return { vals: A.map((r, i) => r[i]), V }; }
const center = (X) => { const n = X.length, d = X[0].length, mu = new Array(d).fill(0); X.forEach((v) => v.forEach((x, j) => (mu[j] += x / n))); return X.map((v) => v.map((x, j) => x - mu[j])); };
const dot = (a, b) => { let s = 0; for (let j = 0; j < a.length; j++) s += a[j] * b[j]; return s; };
// PCA: scores (n x K), loadings (d x K), shares
function pca(X0, K) { const X = center(X0), n = X.length, d = X[0].length; const G = X.map((a) => X.map((b) => dot(a, b)));
  const { vals, V } = jacobi(G); const order = vals.map((v, i) => [v, i]).sort((a, b) => b[0] - a[0]); const total = vals.reduce((s, v) => s + Math.max(v, 0), 0);
  const scores = X.map(() => []), load = Array.from({ length: d }, () => []), shares = [];
  for (let k = 0; k < K; k++) { const [lam, i] = order[k]; let sc = V.map((r) => r[i] * Math.sqrt(lam));
    if (sc.reduce((s, x) => s + x ** 3, 0) < 0) sc = sc.map((x) => -x);
    sc.forEach((x, r) => scores[r].push(x)); for (let j = 0; j < d; j++) { let s = 0; for (let r = 0; r < n; r++) s += X[r][j] * sc[r]; load[j].push(s / lam); }
    shares.push(lam / total); }
  return { X, scores, load, shares, total, shares10: order.slice(0, 10).map(([v]) => v / total) }; }
// varimax rotation of the score matrix (n x K) (Kaiser's criterion on the scores' columns); returns rotated scores and the rotation
function varimax(S, iters = 500) { const n = S.length, K = S[0].length; let R = Array.from({ length: K }, (_, i) => Array.from({ length: K }, (_, j) => (i === j ? 1 : 0))); let Y = S.map((r) => r.slice());
  for (let it = 0; it < iters; it++) { let moved = 0;
    for (let a = 0; a < K; a++) for (let b = a + 1; b < K; b++) { let A = 0, B = 0, C = 0, D = 0;
      for (let r = 0; r < n; r++) { const x = Y[r][a], y = Y[r][b], u = x * x - y * y, v = 2 * x * y; A += u; B += v; C += u * u - v * v; D += 2 * u * v; }
      const phi = 0.25 * Math.atan2(D - 2 * A * B / n, C - (A * A - B * B) / n); if (Math.abs(phi) < 1e-12) continue; moved++;
      const c = Math.cos(phi), s = Math.sin(phi);
      for (let r = 0; r < n; r++) { const x = Y[r][a], y = Y[r][b]; Y[r][a] = c * x + s * y; Y[r][b] = -s * x + c * y; }
      for (let r = 0; r < K; r++) { const x = R[r][a], y = R[r][b]; R[r][a] = c * x + s * y; R[r][b] = -s * x + c * y; } }
    if (!moved) break; }
  // order columns by variance, sign so that the long tail is positive
  const vv = Array.from({ length: K }, (_, k) => Y.reduce((s, r) => s + r[k] ** 2, 0)); const ord = vv.map((v, k) => [v, k]).sort((a, b) => b[0] - a[0]).map((x) => x[1]);
  Y = Y.map((r) => ord.map((k) => r[k])); R = R.map((r) => ord.map((k) => r[k]));
  for (let k = 0; k < K; k++) if (Y.reduce((s, r) => s + r[k] ** 3, 0) < 0) { Y.forEach((r) => (r[k] = -r[k])); R.forEach((r) => (r[k] = -r[k])); }
  return { Y, R }; }
const d2 = (a, b) => { let s = 0; for (let j = 0; j < a.length; j++) s += (a[j] - b[j]) ** 2; return s; };
// Ward agglomerative clustering (Lance-Williams), deterministic; returns the merge list
function ward(X) { const n = X.length; let D = X.map((a) => X.map((b) => d2(a, b))); const size = new Array(n).fill(1), alive = new Array(n).fill(true), merges = [];
  for (let step = 0; step < n - 1; step++) { let bi = -1, bj = -1, bd = Infinity;
    for (let i = 0; i < n; i++) if (alive[i]) for (let j = i + 1; j < n; j++) if (alive[j] && D[i][j] < bd - 1e-15) { bd = D[i][j]; bi = i; bj = j; }
    merges.push([bi, bj, bd]); const si = size[bi], sj = size[bj];
    for (let k = 0; k < n; k++) if (alive[k] && k !== bi && k !== bj) { const sk = size[k]; const v = ((si + sk) * D[bi][k] + (sj + sk) * D[bj][k] - sk * D[bi][bj]) / (si + sj + sk); D[bi][k] = D[k][bi] = v; }
    size[bi] += sj; alive[bj] = false; }
  return merges; }
// cut the Ward tree into k clusters; labels 0..k-1 numbered by size (largest first), ties by first member
function cut(merges, n, k) { const par = Array.from({ length: n }, (_, i) => i); const f = (i) => (par[i] === i ? i : (par[i] = f(par[i])));
  for (let s = 0; s < n - k; s++) { const [i, j] = merges[s]; par[f(j)] = f(i); }
  const roots = new Map(); for (let i = 0; i < n; i++) { const r = f(i); if (!roots.has(r)) roots.set(r, []); roots.get(r).push(i); }
  const groups = [...roots.values()].sort((a, b) => b.length - a.length || a[0] - b[0]); const lab = new Array(n); groups.forEach((g, c) => g.forEach((i) => (lab[i] = c))); return lab; }
function silhouette(X, lab) { const n = X.length, k = Math.max(...lab) + 1; const D = X.map((a) => X.map((b) => Math.sqrt(d2(a, b)))); let s = 0; const per = [];
  for (let i = 0; i < n; i++) { const sums = new Array(k).fill(0), cnt = new Array(k).fill(0); for (let j = 0; j < n; j++) if (j !== i) { sums[lab[j]] += D[i][j]; cnt[lab[j]]++; }
    if (cnt[lab[i]] === 0) { per.push(0); continue; } const a = sums[lab[i]] / cnt[lab[i]]; let b = Infinity; for (let c = 0; c < k; c++) if (c !== lab[i] && cnt[c]) b = Math.min(b, sums[c] / cnt[c]);
    const v = (b - a) / Math.max(a, b); per.push(v); s += v; }
  return { mean: s / n, per }; }
// share of one coordinate's variance explained by group membership
function eta2(vals, lab) { const n = vals.length, m = vals.reduce((s, x) => s + x, 0) / n; const g = new Map(); vals.forEach((x, i) => { if (!g.has(lab[i])) g.set(lab[i], []); g.get(lab[i]).push(x); });
  let tot = 0, bet = 0; vals.forEach((x) => (tot += (x - m) ** 2)); for (const a of g.values()) { const mm = a.reduce((s, x) => s + x, 0) / a.length; bet += a.length * (mm - m) ** 2; } return bet / tot; }
module.exports = { jacobi, center, pca, varimax, ward, cut, silhouette, eta2, d2, dot };
