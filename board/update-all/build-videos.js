// New frame "Videos": the two explainer videos (re-encoded to 720p so they fit the board's 32 MB file limit).
// node build-videos.js [HH:MM]  -> out/Videos.dc.html
const L = require('./lib');
const t = process.argv[2] || L.now();
const MONO = "font-family:'Geist Mono',monospace;font-size:0.9em;color:#4b4b4f";
const vid = (src, poster, title, sub, facts) => `
<div style="display:flex;flex-direction:column;gap:10px">
<div style="display:flex;align-items:baseline;gap:12px;flex-wrap:wrap"><span style="font-size:22px;line-height:28px;font-weight:600">${title}</span><span style="font-size:13px;color:#4b4b4f">${sub}</span></div>
<video src="${src}" poster="${poster}" controls preload="metadata" playsinline style="width:1104px;height:621px;background:#0b0b0c;border-radius:8px;display:block"></video>
<div style="font-size:14px;line-height:20px;color:#0b0b0c">${facts}</div>
</div>`;
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Videos</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<!--ds:lima-mc-1--><helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Geist:wght@400;500;600;700&amp;family=Geist+Mono:wght@400;500;600&amp;display=swap">
<style>body{margin:0}</style>
</helmet>
<div data-ds="lima-mc-1" data-root style="width:100%;min-height:1720px;box-sizing:border-box;padding:40px 48px;background:#ffffff;font-family:Geist,'Helvetica Neue',system-ui,sans-serif;color:#0b0b0c;display:flex;flex-direction:column;gap:28px">
<!--stamp--><div style="font-size:12px;line-height:17px;color:#4b4b4f;border-bottom:1px solid #e6e6e8;padding-bottom:8px"><b style="color:#0b0b0c">Updated ${t} Vilnius time, 8 Dec 2026</b> · from <span style="${MONO}">video/chalk/CHECK.md</span>, <span style="${MONO}">video/spacetime/CHECK.md</span>, <span style="${MONO}">video/spacetime/SOURCES.md</span>, FINDINGS F350, F352 · NOT POSTED</div><!--/stamp-->
<div style="display:flex;flex-direction:column;gap:6px"><span style="font-size:12px;line-height:16px;font-weight:600;letter-spacing:0.06em;color:#4b4b4f">VIDEOS · two explainers of Conjecture A · mathematics only · not posted</span>
<h1 style="margin:0;font-size:26px;line-height:32px;font-weight:600">Dimitrov’s theorem, the two-length conjecture, and the November preprints, explained</h1>
<span style="font-size:14px;line-height:20px;color:#4b4b4f">Board copies at 1280×720 (the originals are 1080p, 55–65 MB, in <span style="${MONO}">video/</span>). Conjecture A is stated as open; the preprints are <b>not ours</b> and unrefereed.</span></div>
${vid('./Video-chalk.mp4', './Video-chalk-poster.jpg', 'Hand-drawn explainer', '5:51 · Kokoro voice · brown-paper marker style',
  'Dimitrov 2019 (not ours), the hedgehog picture, Conjecture A (ours, open), Dubinin’s work and exercise (not ours), the two Nov 2026 preprints (not ours). Version 2: everything about the people and tools who made it removed, at your request.')}
${vid('./Video-spacetime.mp4', './Video-spacetime-poster.jpg', 'Layered science explainer', '7:08 · Kokoro voice · animated graphics',
  'Dimitrov’s theorem, Conjecture A as open, the numerical evidence, Dubinin’s Exercise 4.4(7), the unrefereed preprints (F352), in a calm layered style; every statement traced to project files and every number recomputed (video/spacetime/CHECK.md, six tests pass).')}
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":1720}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
L.save('Videos.dc.html', html);
