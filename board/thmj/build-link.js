try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// node thmj/build-link.js <outdir> <HH:MM> : big "ours" link tiles to the Theorem J deck (one file per placement)
const fs=require("fs");const OUT=process.argv[2];const now=process.argv[3];
const U="https://claude.ai/artifact/BQSUc6fDTo1PM2AeeGtqaU";
function make(name,W,H){
const html=`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Theorem J deck</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;display=swap">
<style>
body{margin:0}
a:hover span.t{text-decoration: underline}
</style>
</helmet>
<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 16px 20px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 10px">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63">Updated ${now} Vilnius time, 8 Dec · from board/LAYOUT-REQUESTS.md (Theorem J deck session, 19:59) · link opens in Play or full screen</div><!--/stamp-->
<a href="${U}" target="_blank" rel="noopener" style="flex: 1 1 auto; display: flex; flex-direction: column; justify-content: center; gap: 8px; box-sizing: border-box; padding: 16px 20px; border: 3px solid #0072b2; background: #ffffff; color: #1b1c20; text-decoration: none">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #0072b2">OURS · a claimed result of this project, checked only by AI · no human has checked it</span>
<span class="t" style="font-size: 30px; line-height: 36px; font-weight: 600; color: #0b4a86">▶ Deck · Theorem J, simply</span>
<span style="font-size: 15px; line-height: 20px; color: #575a63">13 slides, narration starts by itself in Present mode. Hedgehogs, capacity, Dubinin’s bound, what Theorem J adds, the proof idea in pictures, the 0.378 reciprocal bound, and what is ours and how far it is checked (AI only).</span>
</a>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;fs.writeFileSync(OUT+"/"+name,html);}
make("Links-thmJ-goal.dc.html",1200,240);make("Links-thmJ-src.dc.html",1000,260);make("Links-thmJ-paper.dc.html",1200,240);
