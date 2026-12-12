// Checks the plan deck's slide files: every slide in order has one tile (sound on, loop off, no start attr),
// speaker notes equal to its narration, no digits in the spoken text, and lists each slide's visible words.
const fs = require('fs'), path = require('path');
const clips = process.argv[2];
const d = JSON.parse(fs.readFileSync('project/deck.json', 'utf8'));
const unesc = s => s.replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&amp;/g, '&');
let ok = true;
for (const id of d.order) {
  const s = fs.readFileSync(path.join('project/slides', id + '.html'), 'utf8');
  const tiles = s.match(/<img class="vo"[^>]*>/g) || [];
  const t = tiles[0] || '';
  const notes = unesc((s.match(/<aside>([\s\S]*)<\/aside>/) || [])[1] || '');
  const narr = fs.readFileSync(path.join(clips, id + '.notes.txt'), 'utf8');
  const tts = fs.readFileSync(path.join(clips, id + '.tts.txt'), 'utf8');
  const words = s.replace(/<aside>[\s\S]*<\/aside>/, '').replace(/<[^>]+>/g, ' ').replace(/\s+/g, ' ').trim().split(' ').length;
  const r = { id, tiles: tiles.length, sound: /data-video-sound="on"/.test(t), loopOff: /data-video-loop="off"/.test(t), autostart: !/data-video-start/.test(t), notesMatch: notes === narr, noDigits: !/\d/.test(tts), words };
  if (!(r.tiles === 1 && r.sound && r.loopOff && r.autostart && r.notesMatch && r.noDigits)) ok = false;
  console.log(JSON.stringify(r));
}
console.log(ok ? 'ALL PASS' : 'SOME FAIL');
