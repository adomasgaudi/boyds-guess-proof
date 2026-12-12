const fs=require("fs");const P="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/";
const now=new Date(Date.now()+2*3600e3).toISOString().slice(11,16);
const DK=[["Gödel × Monodromy: the plan","16 slides, voiced","https://claude.ai/artifact/MFEsuC9LidXtp5AJcVe9pH"],["Truth on a Circle: the Results","23 slides, narration in notes","https://claude.ai/artifact/KhLuZir7p8e9FVxVk8Kj6j"],["The liar in the Mandelbrot set","still being finished","https://claude.ai/artifact/4HGVJrApRp8up4vDSGpw6K"]];
const PAPER=["Research paper draft (not submitted)","page 6 of this board","https://claude.ai/artifact/4Cuw8QSFQ5ZkRrg4c92j2b#page-paper"];
const A=(t,u)=>`<a href="${u}" target="_blank" rel="noopener" style="color: #0b4a86; font-weight: 600">${t}</a>`;
const box=(title,items)=>`<!--links--><div style="padding: 14px 16px; border: 2px solid #0072b2; border-radius: 6px; display: flex; flex-direction: column; gap: 6px"><span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #0b4a86">${title}</span>${items.map(([t,s,u])=>`<div style="display: flex; flex-wrap: wrap; gap: 4px 10px; align-items: baseline"><span style="font-size: 15px; line-height: 21px">▶ ${A(t,u)}</span><span style="font-size: 12px; line-height: 16px; color: #575a63">${s}</span></div>`).join("")}</div><!--/links-->`;
const ins=(f,html)=>{let s=fs.readFileSync(P+f,"utf8");s=s.replace(/<!--links-->[\s\S]*?<!--\/links-->\n?/g,"");const k=s.indexOf("<!--/stamp-->");if(k<0)throw new Error("stamp "+f);const e=s.indexOf("\n",k)+1;
 // insert after the first block following the stamp (the header block)
 const hdrEnd=s.indexOf("</div>\n",s.indexOf("<h1",e));const at=s.indexOf("\n",hdrEnd)+1;
 s=s.slice(0,at)+html+"\n"+s.slice(at);
 s=s.replace(/Updated \d\d:\d\d Vilnius time/,"Updated "+now+" Vilnius time");
 fs.writeFileSync(P+f,s);};
ins("Timeline.dc.html",box("PRESENTATIONS AND PAPER · all in one place",[...DK,PAPER]));
ins("KnowMath-aqvo.dc.html",box("PRESENTATION OF THIS RECORD",[DK[1],PAPER]));
ins("Strategy.dc.html",box("EXPLAINED IN",[DK[1],DK[2],PAPER]));
// Map: placed links block bottom-right
let m=fs.readFileSync(P+"Map.dc.html","utf8");m=m.replace(/<!--links-->[\s\S]*?<!--\/links-->\n?/g,"");
const mb=`<!--links--><div style="position: absolute; left: 1136px; top: 940px; width: 400px; display: flex; flex-direction: column; gap: 4px; font-size: 13px; line-height: 18px"><span style="font-size: 11px; font-weight: 600; letter-spacing: 0.06em; color: #0b4a86">PRESENTATIONS · PAPER</span>${[...DK,PAPER].map(([t,s,u])=>`<span>▶ ${A(t,u)}</span>`).join("")}</div><!--/links-->\n`;
m=m.replace("</div>\n</x-dc>",mb+"</div>\n</x-dc>");
m=m.replace(/Updated \d\d:\d\d Vilnius time/,"Updated "+now+" Vilnius time");
fs.writeFileSync(P+"Map.dc.html",m);
console.log("ok",now);
