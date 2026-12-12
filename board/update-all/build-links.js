// PRESENTATIONS strips (Links-now, Links-research, Links-team, Links-archive): all decks, paper, post draft 5, videos.
// node build-links.js [HH:MM] -> out/Links-*.dc.html (heights from measure.js, set below)
const L = require('./lib');
const t = process.argv[2] || L.now();
const B = 'https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b';
const ST = {
  ours: 'border: 3px solid #2563eb; background: #ffffff;',
  mixed: 'border: 3px solid #0b0b0c; background: #ffffff;',
  out: 'border: 3px dashed #e69f00; background: #fffbeb;',
};
const TAG = { ours: '<b style="color:#2563eb">OURS</b> · ', out: '<b style="color:#b45309">NOT OURS</b> · ', mixed: '' };
const tiles = [
  ['https://claude.ai/artifact/AeRL22MH57i4dcVdypBmGP', 'How it fits, tonight', 'Deck · 13 slides · voiced · ours and not ours labelled', 'mixed'],
  ['https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU', 'Theorem J, simply', 'Deck · 13 slides · voiced · checked by AI and Lean, no human', 'ours'],
  ['https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR', 'Claude Science', 'Deck · Anthropic product information', 'out'],
  ['https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j', 'The results', 'Deck · 23 slides · voiced · the Gödel phase', 'mixed'],
  ['https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K', 'The liar in the Mandelbrot set', 'Deck · 20 slides · voiced', 'mixed'],
  ['https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH', 'The plan', 'Deck · 16 slides · voiced · history', 'mixed'],
  [B + '#page-paper', 'Research paper draft', 'Page 6 of this board · not submitted', 'mixed'],
  [B + '#page-post', 'Post draft 5 (video)', 'Page 5 of this board · not posted', 'mixed'],
  [B + '#page-post', 'Two explainer videos', 'Page 5 of this board · mathematics only · not posted', 'mixed'],
];
const tile = ([u, title, sub, k]) => `<a href="${u}" target="_blank" rel="noopener" style="flex: 1 1 0; min-width: 0; display: flex; flex-direction: column; justify-content: center; gap: 8px; box-sizing: border-box; padding: 10px 14px; ${ST[k]} color: #0b0b0c; text-decoration: none"><span style="font-size: 21px; line-height: 26px; font-weight: 600; color: #1e3a8a">▶ ${title}</span><span style="font-size: 13px; line-height: 17px; color: #4b4b4f">${TAG[k]}${sub}</span></a>`;
const page = (W, H) => `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Presentations</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<!--ds:lima-mc-1--><helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
a:hover span:first-child{text-decoration: underline}
</style>
</helmet>
<div data-root style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 16px 20px; background: #ffffff; font-family: Geist, 'Helvetica Neue', system-ui, sans-serif; color: #0b0b0c; display: flex; flex-direction: column; gap: 10px">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #4b4b4f">Updated ${t} Vilnius time, 8 Dec · PRESENTATIONS, PAPER, POST, VIDEOS · links open in Play or full screen · blue = ours, orange dashed = not ours, black = both, labelled inside</div><!--/stamp-->
<div style="flex: 1 1 auto; display: flex; gap: 10px; align-items: stretch">${tiles.map(tile).join('')}</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
const H = { 2400: +(process.argv[3] || 300), 1800: +(process.argv[4] || 420) };
for (const [f, W] of [['Links-now.dc.html', 2400], ['Links-research.dc.html', 2400], ['Links-team.dc.html', 2400], ['Links-archive.dc.html', 1800]]) L.save(f, page(W, H[W]));
