try { require(require('path').join(__dirname, '../ds/hook.js')); } catch (e) { console.warn('design-system hook not loaded: ' + e.message); } // LiMA + Marks & Channels pass on every .dc.html written (board/DESIGN-SYSTEM-MAP.md)
// Findings split into stacked parts, no inner scroll. Run build5.js first (writes Findings.dc.html template).
const fs=require("fs");
const OUT=process.argv[2]; const CH=JSON.parse(process.argv[3]||"[95,85]"); // rows in part1, part2; rest -> part3
const src=fs.readFileSync(OUT+"Findings.dc.html","utf8");
const FP="C:/Users/fresh prince/Desktop/coding/godel-monodromy/FINDINGS.md";
const md=fs.readFileSync(FP,"utf8");
const hdr=md.split("\n").find(l=>/^\| # \| Date/.test(l)).split("|").map(s=>s.trim());
const iS=hdr.indexOf("S"), iI=hdr.indexOf("I");
const esc=s=>s.replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;");
const rows=md.split("\n").filter(l=>/^\| F\d{3}/.test(l)).map(l=>{const c=l.split("|").map(s=>s.trim());return [c[1],c[3],c[4],+c[iS],+c[iI]];}).filter(r=>!isNaN(r[3])&&!isNaN(r[4]));
const SH=['#e3eef8','#a9cde6','#6aa8d3','#2f78b5','#0b4a86'],SZ=[6,10,14,20,26];
rows.sort((a,b)=>(b[3]+b[4])-(a[3]+a[4])||b[3]-a[3]||b[4]-a[4]||a[0].localeCompare(b[0]));
const key=r=>"S"+r[3]+" · I"+r[4];
const cnt={};rows.forEach(r=>cnt[key(r)]=(cnt[key(r)]||0)+1);
const rowHtml=r=>`<div style="display: grid; grid-template-columns: 52px 32px 110px minmax(0, 1fr) 210px; column-gap: 10px; align-items: center; min-height: 40px; padding: 6px 0; border-bottom: 1px solid #ebe9e3"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${r[0]}</span><div style="display: flex; justify-content: center"><span style="display: block; width: ${SZ[r[3]]}px; height: ${SZ[r[3]]}px; background: ${SH[r[3]]};${r[3]===0?" box-shadow: inset 0 0 0 1px #a9cde6;":""}"></span></div><div style="display: flex; align-items: center; gap: 6px"><span style="display: block; height: 10px; width: ${r[4]===0?4:r[4]*16}px; background: ${r[4]===0?"#c4c2bb":"#1b1c20"};"></span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; color: #575a63">W${r[3]+r[4]}</span></div><span style="font-size: 14px; line-height: 20px;${r[3]+r[4]>=2?" font-weight: 600;":""}">${esc(r[1])}</span><span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">${esc(r[2])}</span></div>`;
const grpHtml=(k,cont)=>`<div style="display: flex; align-items: baseline; gap: 10px; padding: 14px 0 4px; border-bottom: 2px solid #1b1c20"><span style="font-family: 'IBM Plex Mono', monospace; font-size: 15px; font-weight: 600">${k}</span><span style="font-size: 13px; color: #575a63">${cnt[k]} findings${cont?" (continued)":""}</span></div>`;
function list(chunk){let out="",last=null;chunk.forEach((r,i)=>{const k=key(r);if(k!==last){out+=grpHtml(k,i===0&&rows.indexOf(r)>0&&key(rows[rows.indexOf(r)-1])===k);last=k;}out+=rowHtml(r);});return out;}
const parts=[rows.slice(0,CH[0]),rows.slice(CH[0],CH[0]+CH[1]),rows.slice(CH[0]+CH[1])];
const rng=p=>`rows ${rows.indexOf(p[0])+1}–${rows.indexOf(p[p.length-1])+1} of ${rows.length}`;
// part 1 from template
let p1=src;
const a=p1.indexOf('<div style="flex: 1 1 0; min-height: 0; overflow-y: auto');
const b=p1.indexOf('</sc-for>',a)+'</sc-for>'.length; const b2=p1.indexOf('</div>',b)+6;
p1=p1.slice(0,a)+'<div style="display: flex; flex-direction: column">'+list(parts[0])+'</div>'+p1.slice(b2);
p1=p1.replace(/ onClick="\{\{[^}]*\}\}"/g,"");
p1=p1.replace("Press Play, then click a cell, a row (S) or a column (I) to filter; \"All\" resets.","Below, every finding is listed, grouped by its cell in this grid, most notable first. The list continues in parts 2 and 3 directly underneath.");
p1=p1.replace("{{filterLabel}}","Part 1 · "+rng(parts[0])+" · bold = W ≥ 2");
p1=p1.replace(/height: (1800|2000)px; box-sizing/,"min-height: 100px; box-sizing");
fs.writeFileSync(OUT+"Findings.dc.html",p1);
// parts 2,3 static
const head=p1.slice(0,p1.indexOf("<x-dc>")+6);
const stamp=p1.slice(p1.indexOf("<!--stamp-->"),p1.indexOf("<!--/stamp-->")+13);
const rootOpen=p1.slice(p1.indexOf('<div style="width: 100%'),p1.indexOf('>',p1.indexOf('<div style="width: 100%'))+1);
[1,2].forEach(n=>{const pc=parts[n];
 const body=`${rootOpen}${stamp}<div style="display: flex; align-items: baseline; justify-content: space-between; gap: 12px; border-bottom: 1px solid #d8d6cf; padding-bottom: 6px"><span style="font-size: 14px; line-height: 20px; font-weight: 600">Findings, part ${n+1} of 3 · ${rng(pc)} · continued from the part above</span><span style="font-size: 12px; line-height: 16px; color: #575a63">square = surprise S · bar = importance I · W = S + I</span></div><div style="display: flex; flex-direction: column">${list(pc)}</div></div>`;
 const html=head.replace("<title>Findings</title>","<title>Findings "+(n+1)+"</title>")+body+`</x-dc>\n<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":1200,"height":100}}'>\nclass Component extends DCLogic {\nrenderVals() { return {}; }\n}\n</script>\n</body>\n</html>\n`;
 fs.writeFileSync(OUT+"Findings-part"+(n+1)+".dc.html",html);});
console.log(rows.length,parts.map(p=>p.length));
