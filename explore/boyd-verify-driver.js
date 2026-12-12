// boyd-verify-driver.js — runs boyd-verify-search.js + boyd-verify-certify.py over a range of degrees
// within a wall-clock budget, resuming unfinished degrees from their state files.
// Usage: node explore/boyd-verify-driver.js <mode> <nFrom> <nTo> [budgetSeconds=560]
//   mode "boyd": radius theta0^(3/(2n))  (proves house^n >= theta0^{3/2} for every non-cyclotomic
//                α of degree n, if nothing below is found)
//   mode "m":    radius = literature m(n) * (1 + 2e-8)   (reproduces Rhin–Wu's m(n), n <= 28)
// Results go to explore/boyd-verify-runs/results-<mode>.json (one entry per finished degree).
'use strict';
const fs = require('fs'), path = require('path'), { spawnSync } = require('child_process');
const dir = path.join(__dirname, 'boyd-verify-runs', 'v3');
const PY = path.join(process.env.USERPROFILE, '.claude', 'math-venv', 'Scripts', 'python.exe');
const [mode, nFrom, nTo] = [process.argv[2], +process.argv[3], +process.argv[4]];
const budget = +(process.argv[5] || 560);
const MLIT = { 4: 1.18375181, 5: 1.12164517, 7: 1.09284559, 8: 1.07562047, 10: 1.05907751, 11: 1.05712485,
  13: 1.05372001, 14: 1.04539255, 16: 1.03712124, 17: 1.03930211, 19: 1.03641032, 20: 1.02911491,
  22: 1.02816577, 23: 1.02932014, 25: 1.02322489, 26: 1.02650865, 28: 1.02244440 };
const resFile = path.join(dir, `results-${mode}.json`);
const results = fs.existsSync(resFile) ? JSON.parse(fs.readFileSync(resFile, 'utf8')) : {};
const t0 = Date.now();
for (let n = nFrom; n <= nTo; n++) {
  if (results[n] && results[n].certified) continue;
  let R;
  if (mode === 'boyd') R = 'boyd';
  else { if (!MLIT[n]) continue; R = String(MLIT[n] * (1 + 2e-8)); }
  const base = path.join(dir, `${mode}-${n}`);
  let st;
  while (true) {
    const left = budget - (Date.now() - t0) / 1000;
    if (left < 20) { console.log('budget used; stopping at n =', n); process.exit(0); }
    const r = spawnSync('node', [path.join(__dirname, 'boyd-verify-search.js'), n, R, base + '.jsonl',
      Math.floor(left - 10), base + '.state'], { encoding: 'utf8' });
    st = JSON.parse(fs.readFileSync(base + '.state', 'utf8'));
    if (st.done) break;
  }
  const c = spawnSync(PY, ['-I', path.join(__dirname, 'boyd-verify-certify.py'), n, base + '.jsonl', base + '.sum.json'], { encoding: 'utf8' });
  if (c.status !== 0) { console.log('certify failed', n, c.stderr); process.exit(1); }
  const sum = JSON.parse(fs.readFileSync(base + '.sum.json', 'utf8'));
  results[n] = { n, R: st.R, nodes: st.nodes, leaves: st.leaves, survivors: st.leafPass, numTrouble: st.numTrouble,
    searchSec: st.secTotal, certifySec: sum.seconds, noncyclotomic: sum.noncyclotomic_factors,
    minHouseDegN: sum.min_house_deg_n, minHousePowN: sum.min_house_pow_deg_n, argmin: sum.argmin_deg_n,
    belowBoyd: sum.any_below_boyd.length, undecided: sum.undecided.length, boydFamily: sum.boyd_family_found.length,
    certified: true, finished: new Date().toISOString() };
  fs.writeFileSync(resFile, JSON.stringify(results, null, 1));
  console.log(JSON.stringify(results[n]));
}
