// node verify.js Name  -> checks every word run removed from live/Name.dc.html appears in out/Name-notes.dc.html
const fs = require('fs');
const n = process.argv[2];
const txt = f => fs.readFileSync(f, 'utf8').replace(/<script[\s\S]*?<\/script>/g, m => m.replace(/<[^>]+>/g, ' '))
  .replace(/<style[\s\S]*?<\/style>/g, ' ').replace(/<[^>]+>/g, ' ').replace(/&amp;/g, '&').replace(/&lt;/g, '<').replace(/&gt;/g, '>')
  .replace(/\\u00b7/g, '·').split(/\s+/).filter(Boolean);
const a = txt(`live/${n}.dc.html`), b = txt(`out/${n}.dc.html`);
const notes = ' ' + txt(`out/${n}-notes.dc.html`).join(' ') + ' ';
// LCS-based diff on words
const m = a.length, k = b.length;
const dp = Array.from({ length: m + 1 }, () => new Uint16Array(k + 1));
for (let i = m - 1; i >= 0; i--) for (let j = k - 1; j >= 0; j--) dp[i][j] = a[i] === b[j] ? dp[i + 1][j + 1] + 1 : Math.max(dp[i + 1][j], dp[i][j + 1]);
let i = 0, j = 0, run = [], runs = [];
while (i < m) {
  if (j < k && a[i] === b[j]) { if (run.length) runs.push(run), run = []; i++; j++; }
  else if (j < k && dp[i][j + 1] >= dp[i + 1][j]) { j++; }
  else { run.push(a[i]); i++; }
}
if (run.length) runs.push(run);
let bad = 0;
const clean = w => w.replace(/[(),.;:·]/g, '');
const nset = new Set(notes.split(/\s+/).map(clean));
for (const r of runs) {
  const miss = r.filter(w => clean(w) && !nset.has(clean(w)));
  if (miss.length) { bad++; console.log('  MISSING in notes:', r.join(' ').slice(0, 160), '| words:', miss.slice(0, 8).join(' ')); }
}
console.log(n, 'removed runs', runs.length, 'missing', bad);
