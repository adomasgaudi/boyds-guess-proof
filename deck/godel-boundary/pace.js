// Reads render.log lines "<id> <secs> s <wpm> wpm ..." and writes a redo dir with the ids whose pace is outside [lo, hi],
// each with speed = 0.95 * target / wpm (relative to the speed they were rendered at, passed as argv[4] json map).
// Usage: node pace.js <clipsDir> <render.log> <redoDir> [speeds.json]
const fs = require('fs'), path = require('path');
const [clips, logf, redo, spf] = process.argv.slice(2);
const sp = spf && fs.existsSync(spf) ? JSON.parse(fs.readFileSync(spf, 'utf8')) : {};
const lo = 147, hi = 159, target = 153;
const rows = fs.readFileSync(logf, 'utf8').split(/\r?\n/).map(l => l.match(/^(\S+) ([\d.]+) s (\d+) wpm/)).filter(Boolean);
const last = {}; for (const m of rows) last[m[1]] = +m[3];
fs.mkdirSync(redo, { recursive: true });
const ids = [];
for (const [id, wpm] of Object.entries(last)) {
  const cur = sp[id] || 0.95;
  if (wpm < lo || wpm > hi) { sp[id] = +(cur * target / wpm).toFixed(3); ids.push(id);
    fs.copyFileSync(path.join(clips, id + '.tts.txt'), path.join(redo, id + '.tts.txt')); }
}
fs.writeFileSync(path.join(redo, 'ids.txt'), ids.join('\n') + '\n');
if (spf) fs.writeFileSync(spf, JSON.stringify(sp, null, 1));
console.log(ids.map(i => `${i}:${last[i]}wpm->speed ${sp[i]}`).join('\n') || 'all within pace');
