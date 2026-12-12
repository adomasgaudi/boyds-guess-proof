// boyd-verify-brute.js — independent completeness check of boyd-verify-search.js for small n.
// Enumerates the whole box |a_k| <= C(n,k) R^k (a_1 >= 0, a_n = +-1), finds roots numerically,
// keeps every polynomial with max|root| <= R(1 - 1e-9), and checks that each one is among the
// search's survivors for the same n and R.
// Usage: node explore/boyd-verify-brute.js <n> <R> <search-output.jsonl>
'use strict';
const fs = require('fs');
const { roots, abs } = require('./poly.js');
const n = +process.argv[2], R = +process.argv[3];
const have = new Set(fs.readFileSync(process.argv[4], 'utf8').split('\n').filter(Boolean));
const binom = (n, k) => { let r = 1; for (let i = 1; i <= k; i++) r = r * (n - k + i) / i; return r; };
const B = []; for (let k = 0; k <= n; k++) B.push(Math.floor(binom(n, k) * Math.pow(R, k) + 1e-9));
const a = new Array(n + 1).fill(0); a[0] = 1;
let tested = 0, inside = 0, missing = [];
function rec(k) {
  if (k === n) {
    for (const v of [-1, 1]) {
      a[n] = v; tested++;
      const z = roots(a); let m = 0; for (const w of z) m = Math.max(m, abs(w));
      if (m <= R * (1 - 1e-9)) { inside++; if (!have.has(JSON.stringify(a))) missing.push(a.slice()); }
    }
    return;
  }
  for (let v = (k === 1 ? 0 : -B[k]); v <= B[k]; v++) { a[k] = v; rec(k + 1); }
}
const t0 = Date.now(); rec(1);
console.log(JSON.stringify({ n, R, box: B, tested, inside, missingFromSearch: missing.length, examples: missing.slice(0, 5), sec: (Date.now() - t0) / 1000 }));
