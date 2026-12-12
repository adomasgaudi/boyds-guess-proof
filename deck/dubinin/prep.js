// Splits deck/NARRATION-DUBININ.md into per-slide files for the voice and the slides.
// Usage: node prep.js <clipsDir>   writes <id>.tts.txt (spoken text, cue marks removed), <id>.notes.txt (speaker notes),
// ids.txt, and cues.json {id: [char offset of cue 1, cue 2, ...] in the clean text}. Cue marks are {n} in the narration.
const fs = require('fs'), path = require('path');
const out = process.argv[2]; fs.mkdirSync(out, { recursive: true });
const src = fs.readFileSync(path.join(__dirname, '..', 'NARRATION-DUBININ.md'), 'utf8');
const cues = {}, ids = [];
for (const p of src.split(/^## /m).slice(1)) {
  const lines = p.split('\n'); const m = lines[0].match(/^(\d+) · (\S+) — (.*)$/); if (!m) throw new Error('bad heading ' + lines[0]);
  const id = m[2]; let body = lines.slice(1).join(' ').replace(/\s+/g, ' ').trim();
  const offs = []; let clean = '';
  body.split(/(\{\d+\})/).forEach(t => { const c = t.match(/^\{(\d+)\}$/); if (c) offs[Number(c[1]) - 1] = clean.length; else clean += t; });
  clean = clean.replace(/ {2,}/g, ' ');
  if (/\d/.test(clean)) throw new Error(id + ': a digit would be spoken');
  fs.writeFileSync(path.join(out, id + '.tts.txt'), clean.replace(/’/g, "'"));
  fs.writeFileSync(path.join(out, id + '.notes.txt'), clean);
  cues[id] = offs; ids.push(id);
}
fs.writeFileSync(path.join(out, 'ids.txt'), ids.join('\n'));
fs.writeFileSync(path.join(out, 'cues.json'), JSON.stringify(cues));
console.log(ids.length, 'slides;', src.split(/\s+/).length, 'words in file');
