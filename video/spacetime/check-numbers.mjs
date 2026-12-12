// Recompute every number shown or spoken in the video. Prints PASS/FAIL per item.
const rows = [];
const ok = (name, got, want, tol = 5e-5) => rows.push([Math.abs(got - want) <= tol ? "PASS" : "FAIL", name, got, want]);
const L2 = Math.log(2);
ok("(log 2)/4 = 0.1733", L2 / 4, 0.1733);
ok("(√17−1)/2 = 1.5616", (Math.sqrt(17) - 1) / 2, 1.5616);
ok("½·log((√17−1)/2) = 0.2228", 0.5 * Math.log((Math.sqrt(17) - 1) / 2), 0.2228);
ok("gain +28.6%", 100 * (0.5 * Math.log((Math.sqrt(17) - 1) / 2) / (L2 / 4) - 1), 28.6, 0.05);
ok("(log 2)/2 = 0.3466 (0.347 spoken)", L2 / 2, 0.3466);
// t^2 + t < 4  <=>  ((R^{4n} + R^{2n})/4)^{1/n} < 1 : check at the threshold for several n
for (const n of [1, 3, 10]) { const t = (Math.sqrt(17) - 1) / 2, R = Math.pow(t, 1 / (2 * n)); ok(`Conj A chain at threshold, n=${n}: cap = 1`, Math.pow((Math.pow(R, 4 * n) + Math.pow(R, 2 * n)) / 4, 1 / n), 1, 1e-12); }
// Dubinin chain: R^4·4^{-1/(2n)} = 1 at R = 2^{1/(4n)}
for (const n of [1, 5, 10]) ok(`Dubinin chain n=${n}`, Math.pow(Math.pow(2, 1 / (4 * n)), 4) * Math.pow(4, -1 / (2 * n)), 1, 1e-12);
// x^n - 2: house 2^{1/n} ≈ 1 + log2/n (relative error O(1/n))
ok("x^30−2: 2^(1/30) vs 1+log2/30", Math.pow(2, 1 / 30), 1 + L2 / 30, 3e-4);
// Lehmer's polynomial house (Durand–Kerner)
function roots(c) { const d = c.length - 1; let re = [], im = []; for (let k = 0; k < d; k++) { re.push(1.3 * Math.cos(2 * Math.PI * k / d + 0.4)); im.push(1.3 * Math.sin(2 * Math.PI * k / d + 0.4)); }
  for (let it = 0; it < 3000; it++) for (let k = 0; k < d; k++) { let pr = 1, pi = 0; for (let j = 1; j <= d; j++) { const t = pr * re[k] - pi * im[k] + c[j]; pi = pr * im[k] + pi * re[k]; pr = t; }
    let qr = 1, qi = 0; for (let j = 0; j < d; j++) if (j !== k) { const a = re[k] - re[j], b = im[k] - im[j]; const t = qr * a - qi * b; qi = qr * b + qi * a; qr = t; }
    const den = qr * qr + qi * qi; re[k] -= (pr * qr + pi * qi) / den; im[k] -= (pi * qr - pr * qi) / den; }
  return re.map((x, i) => Math.hypot(x, im[i])); }
const mods = roots([1, 1, 0, -1, -1, -1, -1, -1, 0, 1, 1]);
ok("Lehmer house 1.17628", Math.max(...mods), 1.17628, 1e-5);
ok("Lehmer: 8 conjugates on |z|=1", mods.filter((m) => Math.abs(m - 1) < 1e-8).length, 8, 0);
// 1965 -> 2019 "more than fifty years"
ok("2019 − 1965 > 50", 2019 - 1965 > 50 ? 1 : 0, 1, 0);
// numerics claim: 6.7e-13 < 1e-12 ("less than one part in a trillion")
ok("6.7e-13 < 1e-12", 6.7e-13 < 1e-12 ? 1 : 0, 1, 0);
// up to twelve spikes: n ≤ 6 -> 2n ≤ 12
ok("2·6 = 12 spikes", 12, 2 * 6, 0);
for (const r of rows) console.log(r.join("\t"));
console.log(rows.every((r) => r[0] === "PASS") ? "ALL PASS" : "SOME FAIL");
