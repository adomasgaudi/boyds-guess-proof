try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
const fs=require("fs");const OUT=process.argv[2];const now=process.argv[3];
const T=[["The plan","Slide deck · 16 slides · voiced","https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH"],["The results","Slide deck · 23 slides · voiced","https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j"],["The liar in the Mandelbrot set","Slide deck · 20 slides","https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K"],["Research paper draft","Page 6 of this board · not submitted","https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b#page-paper"],["LinkedIn post drafts","Page 5 of this board · not posted","https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b#page-post"]];
function make(name,W,H){
const tiles=T.map(([t,s,u])=>`<a href="${u}" target="_blank" rel="noopener" style="flex: 1 1 0; min-width: 0; display: flex; flex-direction: column; justify-content: center; gap: 8px; box-sizing: border-box; padding: 16px 20px; border: 3px solid #1b1c20; background: #ffffff; color: #1b1c20; text-decoration: none"><span style="font-size: 30px; line-height: 36px; font-weight: 600; color: #0b4a86">▶ ${t}</span><span style="font-size: 15px; line-height: 20px; color: #575a63">${s}</span></a>`).join("");
const html=`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>Presentations</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
a:hover span:first-child{text-decoration: underline}
</style>
</helmet>
<div style="width: 100%; min-height: ${H}px; box-sizing: border-box; padding: 16px 20px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 10px">
<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63">Updated ${now} Vilnius time, 8 Dec · PRESENTATIONS AND PAGES · links open in Play or full screen</div><!--/stamp-->
<div style="flex: 1 1 auto; display: flex; gap: 14px; align-items: stretch">${tiles}</div>
</div>
</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${W},"height":${H}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;fs.writeFileSync(OUT+name,html);}
make("Links-now.dc.html",2400,230);make("Links-team.dc.html",2400,230);make("Links-research.dc.html",2400,230);make("Links-archive.dc.html",1800,230);
