// Split a NARRATION*.md into per-slide texts: notes (as written) and tts (what the voice should say).
// Usage: node split.js <NARRATION.md> <clipsDir> [order.txt]
// Headings are either "## <n> · <slide id> — <title>" (id in the heading) or "## <n>. <title>";
// for the second form give order.txt, the deck's slide ids one per line (deck.json "order"), and
// section n gets the n-th id.
const fs = require('fs'), path = require('path');
const [md, outDir, orderFile] = process.argv.slice(2);
const order = orderFile ? fs.readFileSync(orderFile, 'utf8').split(/\r?\n/).filter(Boolean) : null;
const src = fs.readFileSync(md, 'utf8');
const parts = src.split(/^## /m).slice(1);
// Pronunciation fixes for Kokoro (espeak phonemes). Check a word with the <id>.phonemes.txt that
// kokoro-wav.mjs writes. "Gödel" is already read as "gur-del", so it is left alone.
const subs = [
  [/Łukasiewicz/g, 'Wookashevitch'], [/Hájek/g, 'Hi-yek'],
  [/Nielsen–Reidemeister/g, 'Neelsen Rydemeister'], [/Mathlib/g, 'Math lib'],
  [/Herzberger/g, 'Hertsberger'], [/Kauffman–Varela/g, 'Kauffman and Varela'],
  [/\bProductLiar\b/g, 'Product Liar'], [/\bO-?4\b/g, 'O four'],
  [/\bCORE\b/g, 'Core'], [/\bCOVER\b/g, 'Cover'], [/\bLAWVERE\b/g, 'Lawvere'],
  [/\b(\d)-cycle/g, (m, d) => ['zero', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine'][d] + '-cycle'],
  [/period-2\b/g, 'period-two'],
  // symbols, in case a script uses them in spoken text
  [/↦/g, ' goes to '], [/−/g, ' minus '], [/×/g, ' times '], [/·/g, ' times '], [/√/g, 'root '],
  [/²/g, ' squared'], [/½/g, ' one half'], [/¾/g, ' three quarters'], [/≠/g, ' is not '], [/…/g, ', and so on'],
  [/’/g, "'"], [/“|”/g, '"'], [/—|–/g, ', '], [/ {2,}/g, ' '],
];
const ids = [];
parts.forEach((p, i) => {
  const lines = p.split('\n');
  const m = lines[0].match(/^(\d+) · (\S+) — (.*)$/) || lines[0].match(/^(\d+)\. (.*)$/);
  if (!m) throw new Error('bad heading: ' + lines[0]);
  const id = m.length === 4 ? m[2] : order[Number(m[1]) - 1];
  if (!id) throw new Error('no slide id for section ' + m[1]);
  const body = lines.slice(1).join(' ').replace(/\s+/g, ' ').trim();
  let tts = body; subs.forEach(([a, b]) => { tts = tts.replace(a, b); });
  fs.writeFileSync(path.join(outDir, id + '.notes.txt'), body);
  fs.writeFileSync(path.join(outDir, id + '.tts.txt'), tts.trim());
  ids.push(id);
});
if (order && ids.length !== order.length) throw new Error(`${ids.length} sections but ${order.length} slides`);
fs.writeFileSync(path.join(outDir, 'ids.txt'), ids.join('\n'));
console.log(ids.length, ids.join(' '));
