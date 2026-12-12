try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// node science/build-link.js <outdir> <HH:MM> : one big outside-facts link tile to the Claude Science deck
const fs=require("fs");const OUT=process.argv[2];const now=process.argv[3];
const U="https://claude.ai/artifact/YCz9kiWEEX2tUBrt65xEkR";
function make(name,W,H){
const html=`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Claude Science deck</title>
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
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63">Updated ${now} Vilnius time, 8 Dec · from board/LAYOUT-REQUESTS.md (Claude Science deck session, 19:23) · link opens in Play or full screen</div><!--/stamp-->
<a href="${U}" target="_blank" rel="noopener" style="flex: 1 1 auto; display: flex; flex-direction: column; justify-content: center; gap: 8px; box-sizing: border-box; padding: 16px 20px; border: 3px solid #e69f00; background: #ffffff; color: #1b1c20; text-decoration: none">
<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #8a5a00">OUTSIDE FACTS · product information from Anthropic, not our finding</span>
<span class="t" style="font-size: 30px; line-height: 36px; font-weight: 600; color: #0b4a86">▶ Deck · Claude Science for this project</span>
<span style="font-size: 15px; line-height: 20px; color: #575a63">11 slides, narration starts by itself in Present mode. What Anthropic’s Claude Science (beta) is, four uses for this project, what it adds, and its limits. Product facts cited from Anthropic’s docs.</span>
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
make("Links-science.dc.html",1200,220);make("Links-science-team.dc.html",1200,220);
