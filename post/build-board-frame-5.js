// Builds the board frame for post draft 5: node build-board-frame-5.js <checks.tsv> <out.dc.html> <stamp>
// The video is served beside the frame as project/PostDraft5.mp4 (poster project/PostDraft5-poster.jpg).
const fs = require('fs'), path = require('path');
const [checksPath, out, stamp] = process.argv.slice(2);
const md = fs.readFileSync(path.join(__dirname, 'POST-DRAFT-5.md'), 'utf8');
const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const body = md.split('## The post')[1].split('---')[0].split('\n').filter((l) => l.trim() && !l.startsWith('[video'));
const link = 'https://claude.ai/artifact/6aujgWe8SRsvznFdf3RGH9';
const paras = body.map((l) => `<p style="margin:0 0 14px">${esc(l).replace(link, `<a href="${link}" style="color:#0b6aa6;font-weight:600">${link}</a>`)}</p>`).join('');
const checks = fs.readFileSync(checksPath, 'utf8').trim().split('\n').map((r) => r.split('\t'));
const allPass = checks.every((c) => c[0] === 'PASS');
const rows = checks.map(([p, n, d]) => `<div style="display:grid;grid-template-columns:64px 300px minmax(0,1fr);gap:12px;padding:8px 0;border-top:1px solid #e3e4e8;font-size:15px;line-height:21px"><span style="font-weight:600;color:${p === 'PASS' ? '#1d7a46' : '#b3261e'}">${p}</span><span style="font-weight:600">${esc(n)}</span><span style="color:#575a63">${esc(d)}</span></div>`).join('');
const H = 2280;
const html = `<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Post draft 5</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>body{margin:0}</style>
</helmet>
<div style="width:100%;height:${H}px;box-sizing:border-box;padding:40px 48px 48px;background:#fbfaf7;font-family:Inter,'Helvetica Neue',system-ui,sans-serif;color:#1b1c20;display:flex;flex-direction:column;gap:28px">
<div style="display:flex;flex-direction:column;gap:6px">
<span style="font-size:12px;line-height:16px;font-weight:600;letter-spacing:0.06em;color:#575a63">POST DRAFT 5 · post/POST-DRAFT-5.md · video + short text + one link · replaces drafts 1–4</span>
<h1 style="margin:0;font-size:28px;line-height:34px;font-weight:600">LinkedIn post draft 5: a 76-second video with voiceover, mathematics only</h1>
<span style="font-size:14px;line-height:20px;color:#575a63">Updated ${esc(stamp)} Vilnius · from post/POST-DRAFT-5.md, post/video/narration.json, explore/PREPRINTS-CHECK.md, lean/HE-LEG.md, lean/THEOREM-J-LEG.md · <b style="color:#b3261e">NOT POSTED</b></span>
</div>
<div style="display:grid;grid-template-columns:repeat(4,minmax(0,1fr));border:2px solid #1b1c20;border-radius:6px">
<div style="padding:12px 16px;display:flex;flex-direction:column;gap:2px"><span style="font-size:12px;font-weight:600;letter-spacing:0.06em;color:#575a63">STATUS</span><span style="font-size:16px;font-weight:600">Complete draft</span><span style="font-size:13px;color:#575a63">not posted, links still private</span></div>
<div style="padding:12px 16px;border-left:1px solid #d9dade;display:flex;flex-direction:column;gap:2px"><span style="font-size:12px;font-weight:600;letter-spacing:0.06em;color:#575a63">VIDEO</span><span style="font-size:16px;font-weight:600">1:16 · 1280×720 · captions</span><span style="font-size:13px;color:#575a63">Kokoro af_heart; nobody has listened yet</span></div>
<div style="padding:12px 16px;border-left:1px solid #d9dade;display:flex;flex-direction:column;gap:2px"><span style="font-size:12px;font-weight:600;letter-spacing:0.06em;color:#575a63">TEXT</span><span style="font-size:16px;font-weight:600">${body.join(' ').split(/\s+/).length} words, one link</span><span style="font-size:13px;color:#575a63">was about 350 words in draft 4</span></div>
<div style="padding:12px 16px;border-left:1px solid #d9dade;display:flex;flex-direction:column;gap:2px"><span style="font-size:12px;font-weight:600;letter-spacing:0.06em;color:#575a63">CHECKS</span><span style="font-size:16px;font-weight:600;color:${allPass ? '#1d7a46' : '#b3261e'}">${checks.filter((c) => c[0] === 'PASS').length} of ${checks.length} pass</span><span style="font-size:13px;color:#575a63">table at the bottom</span></div>
</div>
<video src="./PostDraft5.mp4" poster="./PostDraft5-poster.jpg" controls preload="metadata" playsinline style="width:1104px;height:621px;background:#1b1c20;border-radius:8px;display:block"></video>
<div style="display:grid;grid-template-columns:minmax(0,640px) minmax(0,1fr);gap:40px">
<div style="background:#fff;border:1px solid #d9dade;border-radius:10px;padding:22px 26px;font-size:17px;line-height:25px">
<div style="font-size:12px;font-weight:600;letter-spacing:0.06em;color:#575a63;margin-bottom:12px">POST TEXT (goes above the video)</div>${paras}</div>
<div style="display:flex;flex-direction:column;gap:18px;font-size:15px;line-height:22px">
<a href="${link}" style="display:block;background:#0b6aa6;color:#fff;text-decoration:none;border-radius:10px;padding:18px 22px;font-size:18px;line-height:24px;font-weight:600">More detail: resources page ▸<br><span style="font-weight:400;font-size:14px">paper draft, decks, board, Lean files, each marked finished or unfinished</span></a>
<div><b>Ours vs theirs in the video.</b> Orange dashed = not ours (Dimitrov, Dubinin, He Qijun, shou). Blue = ours, claimed (checked by AI only; the video does not say who checked). Grey = known mathematics.</div>
<div><b>Mathematics only</b>, as you asked: nothing about you, Claude, AI agents, tokens or cost in the video, captions or text. Honesty kept by the words claimed, unrefereed, not a referee report, not yet checked by a specialist; the resources page still says the checks were done by AI.</div>
<div><b>Before posting</b> (your call): share the linked pages or they fail for readers; the Lean files are only on this PC; refresh the two preprints; ideally a specialist reads Theorem J; listen to the video once (names He Qijun and shou). Full list in POST-DRAFT-5.md.</div>
</div>
</div>
<div><div style="font-size:12px;font-weight:600;letter-spacing:0.06em;color:#575a63;margin-bottom:6px">CHECK LOOP · the file was probed and decoded, not played aloud</div>${rows}</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":${H}}}'>
class Component extends DCLogic {
renderVals() {
return {};
}
}
</script>
</body>
</html>
`;
fs.writeFileSync(out, html);
console.log('wrote', out, 'checks', allPass ? 'all pass' : 'some fail');
