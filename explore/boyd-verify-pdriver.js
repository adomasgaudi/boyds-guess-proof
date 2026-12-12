// boyd-verify-pdriver.js — parallel version of boyd-verify-driver.js: W search workers (prefix-hash
// split, see boyd-verify-search.js), then W certification processes on chunks of the survivors, then a
// merge.  Resumable: unfinished workers continue from their state files on the next call.
// Usage: node explore/boyd-verify-pdriver.js <mode boyd|R=<radius>> <nFrom> <nTo> [budgetSec=560] [W=8] [tag]
// Results: explore/boyd-verify-runs/v3/results-<tag or mode>.json
'use strict';
const fs = require('fs'), path = require('path'), { spawn } = require('child_process');
const dir = path.join(__dirname, 'boyd-verify-runs', 'v3');
const PY = path.join(process.env.USERPROFILE, '.claude', 'math-venv', 'Scripts', 'python.exe');
const mode = process.argv[2], nFrom = +process.argv[3], nTo = +process.argv[4];
const budget = +(process.argv[5] || 560), W = +(process.argv[6] || 8);
const tag = process.argv[7] || mode;
const resFile = path.join(dir, `results-${tag}.json`);
const results = fs.existsSync(resFile) ? JSON.parse(fs.readFileSync(resFile, 'utf8')) : {};
const t0 = Date.now();
const left = () => budget - (Date.now() - t0) / 1000;
const run = (cmd, args) => new Promise(res => {
  const p = spawn(cmd, args, { stdio: ['ignore', 'pipe', 'pipe'] }); let o = '', e = '';
  p.stdout.on('data', d => o += d); p.stderr.on('data', d => e += d); p.on('close', c => res({ c, o, e }));
});
(async () => {
  for (let n = nFrom; n <= nTo; n++) {
    if (results[n] && results[n].certified) continue;
    const R = mode === 'boyd' ? 'boyd' : mode.replace(/^R=/, '');
    const base = path.join(dir, `${tag}-${n}`);
    // 1. search
    while (true) {
      const sts = [...Array(W).keys()].map(w => fs.existsSync(`${base}.w${w}.state`) ? JSON.parse(fs.readFileSync(`${base}.w${w}.state`, 'utf8')) : null);
      if (sts.every(s => s && s.done)) break;
      if (left() < 30) { console.log('budget used during search, n =', n); return; }
      await Promise.all([...Array(W).keys()].filter(w => !(sts[w] && sts[w].done)).map(w =>
        run('node', [path.join(__dirname, 'boyd-verify-search.js'), n, R, `${base}.w${w}.jsonl`, Math.floor(left() - 20), `${base}.w${w}.state`, W, w])));
    }
    const sts = [...Array(W).keys()].map(w => JSON.parse(fs.readFileSync(`${base}.w${w}.state`, 'utf8')));
    // 2. certify, in W chunks
    if (left() < 60) { console.log('budget used before certify, n =', n); return; }
    const lines = [];
    for (let w = 0; w < W; w++) for (const l of fs.readFileSync(`${base}.w${w}.jsonl`, 'utf8').split('\n')) if (l) lines.push(l);
    const per = Math.ceil(lines.length / W) || 1;
    const chunks = [];
    for (let i = 0; i < W; i++) { const f = `${base}.c${i}.jsonl`; fs.writeFileSync(f, lines.slice(i * per, (i + 1) * per).join('\n') + '\n'); chunks.push(f); }
    const tc = Date.now();
    const rr = await Promise.all(chunks.map((f, i) => run(PY, ['-I', path.join(__dirname, 'boyd-verify-certify.py'), n, f, `${base}.c${i}.sum.json`])));
    if (rr.some(r => r.c !== 0)) { console.log('certify failed', rr.map(r => r.e).join('\n')); process.exit(1); }
    const sums = chunks.map((f, i) => JSON.parse(fs.readFileSync(`${base}.c${i}.sum.json`, 'utf8')));
    const keyset = new Map();
    for (const s of sums) for (const f of s.factors) keyset.set(JSON.stringify(f.coeffs_low_to_high), f);
    const nonc = sums.reduce((m, s) => m + s.noncyclotomic_factors, 0); // may double count across chunks
    const degn = sums.filter(s => s.min_house_pow_deg_n).sort((x, y) => x.min_house_pow_deg_n[0] - y.min_house_pow_deg_n[0]);
    results[n] = { n, R: sts[0].R, W, nodes: sts.reduce((m, s) => m + s.nodes, 0), survivors: lines.length,
      numTrouble: sts.reduce((m, s) => m + (s.numTrouble || 0), 0),
      searchCpuSec: sts.reduce((m, s) => m + s.secTotal, 0), searchWallSecMax: Math.max(...sts.map(s => s.secTotal)),
      certifyWallSec: (Date.now() - tc) / 1000, noncyclotomicFactorsFoundUpToChunkDup: nonc,
      minHouseDegN: degn.length ? degn[0].min_house_deg_n : null, minHousePowN: degn.length ? degn[0].min_house_pow_deg_n : null,
      argmin: degn.length ? degn[0].argmin_deg_n : null,
      belowBoyd: sums.reduce((m, s) => m + s.any_below_boyd.length, 0), undecided: sums.reduce((m, s) => m + s.undecided.length, 0),
      boydFamily: [...new Set(sums.flatMap(s => s.boyd_family_found.map(x => JSON.stringify(x))))].length,
      certified: true, finished: new Date().toISOString() };
    fs.writeFileSync(resFile, JSON.stringify(results, null, 1));
    for (const f of chunks) fs.unlinkSync(f);
    console.log(JSON.stringify(results[n]));
  }
})();
