const fs=require("fs"),path=require("path");
const OUT="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/";
const D=require("./agents.js"); const T=D.T;
const F=fs.readFileSync("C:/Users/fresh prince/Desktop/coding/godel-monodromy/FINDINGS.md","utf8").split(String.fromCharCode(10)).filter(l=>/^\| F\d{3}/.test(l)).map(l=>{const c=l.split("|").map(s=>s.trim());return {id:c[1],text:c[3],src:c[4],S:+c[6],I:+c[7]};});
const esc=s=>String(s).replace(/&/g,"&amp;").replace(/</g,"&lt;").replace(/>/g,"&gt;").replace(/\{\{/g,"&#123;&#123;");
const SH=["#a9cde6","#6aa8d3","#2f78b5","#0b4a86"]; // surprise 0..3 (seq ramp)
const HATCH="repeating-linear-gradient(45deg, #ebe9e3 0 4px, #fbfaf7 4px 8px)";
const srcKey=s=>(s.match(/^[^ ,;§]+/)||["?"])[0];
function metrics(a){const rs=F.filter(r=>a.src.includes(srcKey(r.src)));
 if(!rs.length) return {n:0,i2:0,maxS:null};
 return {n:rs.length,i2:rs.filter(r=>r.I>=2).length,maxS:Math.max(...rs.map(r=>r.S))};}
const now=T(D.now);
for(const a of D.agents){a.m=metrics(a);a.startUnknown=!a.start;a.s=a.start?T(a.start):T(a.end);a.e=a.end?T(a.end):now;a.min=Math.round((a.e-a.s)*10)/10;a.running=!a.end;}
const sq=n=>n<=0?6:Math.min(24,Math.round(6+4*Math.sqrt(n)));
const fill=a=>a.m.maxS===null?HATCH:SH[a.m.maxS];
const modelTag=m=>m==="?"?`<span style="font-size: 12px; line-height: 16px; color: #575a63">model ?</span>`:m==="Fable"?`<span style="display: inline-block; padding: 1px 6px; font-size: 12px; line-height: 16px; font-weight: 600; background: #e69f00; color: #1b1c20; border: 2px solid #1b1c20; border-radius: 2px">Fable</span>`:`<span style="display: inline-flex; align-items: center; gap: 4px; font-size: 12px; line-height: 16px; color: #575a63"><span style="width: 10px; height: 10px; border-radius: 2px; background: ${m==="Sonnet"?"#009e73":"#0072b2"}"></span>${m}</span>`;
const legend=(extra="")=>`<div style="display: flex; flex-wrap: wrap; align-items: center; gap: 10px 20px; font-size: 13px; line-height: 18px; color: #575a63">
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 40px; height: 12px; background: #6aa8d3"></span>bar length = time taken</span>
<span style="display: flex; align-items: center; gap: 4px">shade = top surprise <span style="width: 12px; height: 12px; background: ${SH[0]}"></span><span style="width: 12px; height: 12px; background: ${SH[1]}"></span><span style="width: 12px; height: 12px; background: ${SH[2]}"></span><span style="width: 12px; height: 12px; background: ${SH[3]}"></span> S0→S3</span>
<span style="display: flex; align-items: center; gap: 4px">square size = findings that shape a verdict <span style="width: 8px; height: 8px; background: #1b1c20"></span><span style="width: 14px; height: 14px; background: #1b1c20"></span><span style="width: 22px; height: 22px; background: #1b1c20"></span></span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 24px; height: 12px; background: ${HATCH}; border: 1px solid #c4c2bb"></span>no findings logged</span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 24px; height: 12px; box-sizing: border-box; border: 2px dashed #0072b2"></span>still running</span>
<span style="display: flex; align-items: center; gap: 6px"><span style="width: 3px; height: 14px; background: #1b1c20"></span>end only (start unknown)</span><span>difficulty: not measured</span>${extra}</div>`;
const head=(title)=>`<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<title>${title}</title>
<script src="./support.js"></script>
</head>
<body>
<x-dc>
<helmet>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600&amp;family=IBM+Plex+Mono:wght@400;500&amp;display=swap">
<style>
body{margin:0}
</style>
</helmet>
`;
const tail=(w,h)=>`</x-dc>
<script type="text/x-dc" data-dc-script data-props='{"$preview":{"width":${w},"height":${h}}}'>
class Component extends DCLogic {
renderVals() { return {}; }
}
</script>
</body>
</html>
`;
const root=(h,inner,extra="")=>`<div style="width: 100%; ${h} box-sizing: border-box; padding: 40px 48px; background: #fbfaf7; font-family: Inter, 'Helvetica Neue', system-ui, sans-serif; color: #1b1c20; display: flex; flex-direction: column; gap: 24px${extra}">
${inner}
</div>
`;
const kicker=t=>`<span style="font-size: 12px; line-height: 16px; font-weight: 600; letter-spacing: 0.06em; color: #575a63">${t}</span>`;
// ---------- Gantt (all agents)
const a0=T(D.axisFrom),a1=T(D.axisTo),TW=600;
const xp=t=>Math.round((t-a0)/(a1-a0)*TW);
const span=Math.round(a1-a0);const ticks=Array.from({length:span/10+1},(_,k)=>k*10).map(m=>`<span style="position: absolute; left: ${Math.round(m/span*TW)}px; top: 0; bottom: 0; width: 1px; background: #ebe9e3"></span><span style="position: absolute; left: ${Math.round(m/span*TW)-18}px; top: -20px; width: 36px; text-align: center; font-family: 'IBM Plex Mono', monospace; font-size: 11px; color: #575a63">${String(15+Math.floor((40+m)/60)).padStart(2,"0")}:${String((40+m)%60).padStart(2,"0")}</span>`).join("");
function ganttRow(a){
 const L=xp(a.s),W=Math.max(3,xp(a.e)-xp(a.s)); const s=sq(a.m.i2);
 if(a.startUnknown){const xe=xp(a.e);const s=sq(a.m.i2);return `<div style="display: grid; grid-template-columns: 200px 72px ${TW+40}px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 40px; border-bottom: 1px solid #ebe9e3">
<span style="font-size: 14px; line-height: 18px; font-weight: 500">${esc(a.name)}</span>
<span>${modelTag(a.model)}</span>
<div style="position: relative; height: 40px"><span style="position: absolute; left: ${Math.max(0,xe-40)}px; top: 13px; width: 40px; height: 14px; box-sizing: border-box; background: repeating-linear-gradient(90deg, transparent 0 4px, ${fill(a)} 4px 8px)"></span><span style="position: absolute; left: ${xe-1}px; top: 9px; width: 3px; height: 22px; background: #1b1c20"></span><span style="position: absolute; left: ${xe+6}px; top: ${20-s/2}px; width: ${s}px; height: ${s}px; background: ${a.m.i2?"#1b1c20":"transparent"};${a.m.i2?"":" box-sizing: border-box; border: 1px solid #c4c2bb;"}"></span></div>
<span style="font-size: 12px; line-height: 16px; color: #575a63">${esc("finished "+String(+a.end.slice(0,2)+2)+a.end.slice(2,5)+" · start not in exported log"+(a.m.n?" · "+a.m.n+" findings":""))}</span>
</div>`;}
 const barStyle=`position: absolute; left: ${L}px; top: 13px; width: ${W}px; height: 14px; box-sizing: border-box; background: ${fill(a)};${a.running?" border: 2px dashed #0072b2;":""}`;
 const sqStyle=`position: absolute; left: ${L+W+6}px; top: ${20-s/2}px; width: ${s}px; height: ${s}px; background: ${a.m.i2?"#1b1c20":"transparent"};${a.m.i2?"":" box-sizing: border-box; border: 1px solid #c4c2bb;"}`;
 const note0=[a.running?`running ${Math.round(a.min)} min`:`${a.min} min${a.approx||a.startApprox?" (approx)":""}`, a.m.n?`${a.m.n} findings${a.shared?" (shared file)":""}`:""].filter(Boolean).join(" · ");const note=note0+(a.note?" · "+a.note:"");
 return `<div style="display: grid; grid-template-columns: 200px 72px ${TW+40}px minmax(0, 1fr); column-gap: 12px; align-items: center; min-height: 40px; border-bottom: 1px solid #ebe9e3">
<span style="font-size: 14px; line-height: 18px; font-weight: 500">${esc(a.name)}</span>
<span>${modelTag(a.model)}</span>
<div style="position: relative; height: 40px">${ticks.replace(/top: -20px[^>]*>[^<]*<\/span>/g,'top: -20px; display: none"></span>')}<span style="${barStyle}"></span><span style="${sqStyle}"></span></div>
<span style="font-size: 12px; line-height: 16px; color: #575a63">${esc(note)}</span>
</div>`;}
const g=D.agents;
const ganttInner=`<div style="display: flex; flex-direction: column; gap: 8px">
${kicker("TEAM &amp; PROCESS · every agent so far · Vilnius time (UTC+2)")}
<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">${g.length} agents in 90 minutes · most finished in under 15 minutes</h1>
<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63">Start = when the orchestrator launched the session · end = when its file was written or its result was reported · value from FINDINGS.md ratings</p>
${legend()}
</div>
<div style="display: flex; flex-direction: column">
<div style="display: grid; grid-template-columns: 200px 72px ${TW+40}px minmax(0, 1fr); column-gap: 12px; height: 28px; align-items: end"><span></span><span></span><div style="position: relative; height: 1px">${ticks}</div><span></span></div>
${g.map(ganttRow).join("\n")}
</div>`;
const gH=40+170+28+g.length*41+40+40;
fs.writeFileSync(OUT+"AgentTimeline.dc.html",head("Agent timeline")+root(`min-height: ${gH}px;`,ganttInner)+tail(1200,gH));
// ---------- Agents (active, Now page)
const act=g.filter(a=>a.running);
function actRow(a){const W=Math.min(260,Math.round(a.min*6)); const s=sq(a.m.i2);
 return `<div style="display: grid; grid-template-columns: 150px 64px minmax(0, 1fr); column-gap: 10px; align-items: center; min-height: 44px; border-bottom: 1px solid #ebe9e3">
<span style="font-size: 14px; line-height: 18px; font-weight: 500">${esc(a.name)}</span>
<span>${modelTag(a.model)}</span>
<div style="display: flex; align-items: center; gap: 8px; min-width: 0"><span style="display: block; width: ${W}px; height: 14px; box-sizing: border-box; background: ${fill(a)}; border: 2px dashed #0072b2; flex-shrink: 0"></span><span style="font-size: 12px; line-height: 16px; color: #575a63">${Math.round(a.min)} min</span></div>
</div>`;}
const fin=g.filter(a=>!a.running).length;
const agInner=`<div style="display: flex; flex-direction: column; gap: 6px">
<h1 style="margin: 0; font-size: 22px; line-height: 28px; font-weight: 600">${act.length} running · ${fin} finished</h1>
<p style="margin: 0; font-size: 13px; line-height: 18px; color: #575a63">Bar = minutes so far, as of ${String(+D.now.slice(0,2)+2)+D.now.slice(2,5)} Vilnius · dashed = still running · the full timeline is on the Team &amp; process page</p>
</div>
<div style="display: flex; flex-direction: column">${act.map(actRow).join("\n")}</div>`;
const agH=40+70+24+act.length*45+40+20;
fs.writeFileSync(OUT+"Agents.dc.html",head("Agents")+root(`min-height: ${agH}px;`,agInner).replace("padding: 40px 48px","padding: 32px 40px")+tail(560,agH));
// ---------- Findings (full log)
const mat=[0,1,2,3].map(s=>[0,1,2,3].map(i=>F.filter(r=>r.S===s&&r.I===i).length));
const cell=(n,s,i)=>{const side=n?Math.round(8+46*Math.sqrt(n/40)):0;return `<div style="height: 64px; display: flex; align-items: center; justify-content: center; border: 1px solid #ebe9e3; position: relative">${n?`<span style="width: ${side}px; height: ${side}px; background: ${SH[s]}; display: flex; align-items: center; justify-content: center; font-family: 'IBM Plex Mono', monospace; font-size: 11px; color: ${s>=2?"#ffffff":"#1b1c20"}">${n}</span>`:`<span style="font-size: 11px; color: #c4c2bb">0</span>`}</div>`;};
const matrix=`<div style="display: grid; grid-template-columns: 96px repeat(4, 64px); gap: 0; align-items: center">
<span></span>${[0,1,2,3].map(i=>`<span style="text-align: center; font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63; padding-bottom: 4px">I${i}</span>`).join("")}
${[3,2,1,0].map(s=>`<span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">S${s}</span>${[0,1,2,3].map(i=>cell(mat[s][i],s,i)).join("")}`).join("\n")}
</div>`;
const sMark=(s,i)=>{const side=[6,10,16,24][s];return `<span style="display: block; width: ${side}px; height: ${side}px; background: ${SH[s]};${i>=2?" box-shadow: 0 0 0 2px #1b1c20;":""}"></span>`;};
const iBar=i=>`<span style="display: block; height: 10px; width: ${i===0?4:i*24}px; background: ${i===0?"#c4c2bb":"#1b1c20"}"></span>`;
const fRows=F.map(r=>`<div style="display: grid; grid-template-columns: 52px 32px 80px minmax(0, 1fr) 220px; column-gap: 10px; align-items: center; min-height: 40px; padding: 6px 0; border-bottom: 1px solid #ebe9e3">
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 12px; color: #575a63">${r.id}</span>
<div style="display: flex; justify-content: center">${sMark(r.S,r.I)}</div>
<div>${iBar(r.I)}</div>
<span style="font-size: 14px; line-height: 20px${r.S>=2?"; font-weight: 600":""}">${esc(r.text)}</span>
<span style="font-family: 'IBM Plex Mono', monospace; font-size: 11px; line-height: 15px; color: #575a63; overflow-wrap: anywhere">${esc(r.src)}</span>
</div>`).join("\n");
const s2=F.filter(r=>r.S>=2).length;
const fInner=`<div style="display: flex; flex-direction: column; gap: 6px">
${kicker("FINDINGS · every row of FINDINGS.md (append-only) · growing")}
<h1 style="margin: 0; font-size: 26px; line-height: 32px; font-weight: 600">${F.length} findings · ${s2} changed a project belief · none an expert-level surprise yet</h1>
<p style="margin: 0; font-size: 14px; line-height: 20px; color: #575a63">Surprise S and importance I are rated against the whole list (FINDINGS.md scales). Surprises stand out only by comparison with the many ordinary rows.</p>
</div>
<div style="display: flex; flex-wrap: wrap; gap: 24px 48px; align-items: flex-start">
<div style="display: flex; flex-direction: column; gap: 8px">${kicker("HOW MANY · surprise × importance")}${matrix}</div>
<div style="display: flex; flex-direction: column; gap: 10px; font-size: 13px; line-height: 18px; color: #575a63; max-width: 520px">
${kicker("READING A ROW")}
<span style="display: flex; align-items: center; gap: 8px">${sMark(0,0)}${sMark(1,0)}${sMark(2,0)}${sMark(3,0)} square size and shade = surprise S0 → S3</span>
<span style="display: flex; align-items: center; gap: 8px">${iBar(0)}${iBar(1)}${iBar(2)}${iBar(3)} bar = importance I0 → I3</span>
<span style="display: flex; align-items: center; gap: 8px">${sMark(1,2)} outlined = shapes a verdict (I ≥ 2) · bold text = S ≥ 2</span>
<span>Scroll the list below in Play. New rows appear at the bottom.</span>
</div>
</div>
<div style="flex: 1 1 0; min-height: 0; overflow-y: auto; overflow-x: hidden; display: flex; flex-direction: column; padding-right: 8px">
${fRows}
</div>`;
fs.writeFileSync(OUT+"Findings.dc.html",head("Findings")+root("height: 1800px;",fInner)+tail(1200,1800));
fs.writeFileSync("C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/gen/agentmetrics.json",JSON.stringify(g.map(a=>({name:a.name,min:a.min,running:a.running,i2:a.m.i2,n:a.m.n,maxS:a.m.maxS,approx:!!(a.approx||a.startApprox),shared:!!a.shared}))));
console.log("gantt h",gH,"agents h",agH,"active",act.map(a=>a.name).join(","));
console.log(g.map(a=>a.name+" "+a.min+" i2="+a.m.i2+" S="+a.m.maxS).join("\n"));
