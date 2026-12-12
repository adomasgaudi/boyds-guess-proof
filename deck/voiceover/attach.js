// Puts a voiceover tile and the narration (as speaker notes) into each slide file.
// Usage: node attach.js <slidesDir> <clipsDir> <assets.json> [auto|click] [sound|silent] [notes|tile-only]
//   auto (default): the clip starts by itself when the slide is shown in Present mode. click: only when clicked.
//   silent: leaves out data-video-sound, so clips play muted (for testing without audio).
//   tile-only: swaps just the <img class="vo"> tile and leaves the slide's <aside> notes as they are
//     (use it to re-voice a deck whose notes its owner may have edited).
// assets.json: {"<slide id>": {"mp4": "<asset id>", "png": "<asset id>"}, ...}  (ids from upload_asset's /_blob/<id> urls)
// Needs a `.vo { position:absolute; ... }` rule in project/deck.css (e.g. left:1536px; top:808px; width:256px;
// height:144px; border-radius:6px; object-fit:cover) and the bottom-right corner of every slide kept empty.
const fs = require('fs'), path = require('path');
const [slidesDir, clipsDir, mapFile, start = "auto", sound = "sound", notesMode = "notes"] = process.argv.slice(2);
const attrs = (sound === "silent" ? "" : " data-video-sound=\"on\"") + " data-video-loop=\"off\"" + (start === "click" ? " data-video-start=\"click\"" : "");
const assets = JSON.parse(fs.readFileSync(mapFile, 'utf8'));
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const when = start === "click" ? "it plays when clicked" : "it starts when the slide is presented";
for (const [id, a] of Object.entries(assets)) {
  const f = path.join(slidesDir, id + '.html');
  let s = fs.readFileSync(f, 'utf8');
  const tile = `<img class="vo" src="/_blob/${a.png}" data-video="/_blob/${a.mp4}"${attrs} alt="Voiceover for this slide: a voice reading the narration in the speaker notes; ${when}">\n`;
  const had = /<img class="vo"[^>]*>\n?/.test(s);
  if (notesMode === "tile-only") {
    if (had) s = s.replace(/<img class="vo"[^>]*>\n?/, tile);
    else if (/<aside>/.test(s)) s = s.replace(/<aside>/, tile + '<aside>');
    else s = s.replace(/<\/section>\s*$/, tile + '</section>\n');
  } else {
    const notes = fs.readFileSync(path.join(clipsDir, id + '.notes.txt'), 'utf8');
    if (notes.length > 4000) throw new Error(id + ': speaker notes over 4000 characters');
    s = s.replace(/<img class="vo"[^>]*>\n?/, '');
    if (/<aside>[\s\S]*<\/aside>/.test(s)) s = s.replace(/<aside>[\s\S]*<\/aside>/, tile + '<aside>' + esc(notes) + '</aside>');
    else s = s.replace(/<\/section>\s*$/, tile + '<aside>' + esc(notes) + '</aside>\n</section>\n');
  }
  fs.writeFileSync(f, s);
  console.log(id, had ? 'tile replaced' : 'tile added');
}
