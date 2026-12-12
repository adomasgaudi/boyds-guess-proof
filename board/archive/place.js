// node place.js <live canvas.json> <out canvas.json> <v2.json> : V2 entries in, legacy views to one ARCHIVE column at the far left of page 1
const fs=require("fs");const [IN,OUT,V2]=process.argv.slice(2);const C=JSON.parse(fs.readFileSync(IN,"utf8"));const B=C.boards;
const v2=JSON.parse(fs.readFileSync(V2,"utf8"));// {entries:{file:{x,y,w,h,title,is_interactive?}}, after:"Record-notes.dc.html"}
const pairs=[["AgentTimeline-dvew.dc.html","AgentTimeline-dvew-notes.dc.html"],["RecordRace.dc.html","RecordRace-notes.dc.html"],["TimelineMockA.dc.html","TimelineMock-notes.dc.html"],["TimelineMockB.dc.html",null],["TimelineMockC.dc.html",null],["NeedsYou.dc.html",null]];
const ADD={"AgentTimeline-dvew.dc.html":0};
const arch=pairs.flat().filter(Boolean);
// 1. V2 first (it takes the legacy spot), using the live positions of everything else
for(const [f,e] of Object.entries(v2.entries))B[f]=Object.assign({},e,{page:"now"});
// 2. archive column left of everything else on page 1
const pg=b=>b.page||"now";
const rest=Object.entries(B).filter(([k,b])=>pg(b)==="now"&&!arch.includes(k));
const notesNow=Object.entries(C.notes).filter(([k,n])=>(n.page||"now")==="now"&&k!=="archive-title");
const minX=Math.min(...rest.map(([,b])=>b.x),...notesNow.map(([,n])=>n.x));
const X=minX-600-1880;let y=0;
for(const [f,n] of pairs){const b=B[f];b.h+= (ADD[f]??48);b.x=X;b.y=y;b.page="now";
 if(!b.title.startsWith("ARCHIVE"))b.title="ARCHIVE · "+b.title;
 let bottom=y+b.h;
 if(n){const m=B[n];m.h+=48;m.x=X+1240;m.y=y;m.page="now";if(!m.title.startsWith("NOTES · ARCHIVE")&&!m.title.startsWith("ARCHIVE"))m.title=m.title.replace(/^NOTES · /,"NOTES · ARCHIVE · ");bottom=Math.max(bottom,y+m.h);}
 y=bottom+120;}
C.notes["archive-title"]={kind:"title1",maxW:1880,page:"now",text:"Archive · superseded views (red outline), kept for reference",w:240,x:X,y:-300};
if(!C.noteOrder.includes("archive-title"))C.noteOrder.push("archive-title");
// 3. order: V2 after its anchor; archived entries moved to the end of order
C.order=C.order.filter(o=>!arch.includes(o)&&!(o in v2.entries));
let at=C.order.indexOf(v2.after);for(const f of Object.keys(v2.entries))C.order.splice(++at,0,f);
C.order.push(...arch);
const s={};Object.keys(B).sort().forEach(k=>{const e=B[k],o={};Object.keys(e).sort().forEach(q=>o[q]=e[q]);s[k]=o});C.boards=s;
fs.writeFileSync(OUT,JSON.stringify(C,null,2)+"\n");
// checks
const ks=Object.keys(C.boards),ov=[];const gap=120;const near=[];
for(let i=0;i<ks.length;i++)for(let j=i+1;j<ks.length;j++){const a=C.boards[ks[i]],b=C.boards[ks[j]];if(pg(a)!==pg(b))continue;
 if(a.x<b.x+b.w&&b.x<a.x+a.w&&a.y<b.y+b.h&&b.y<a.y+a.h)ov.push(ks[i]+" × "+ks[j]);
 else if((arch.includes(ks[i])||arch.includes(ks[j])||ks[i] in v2.entries||ks[j] in v2.entries)&&a.x<b.x+b.w+gap&&b.x<a.x+a.w+gap&&a.y<b.y+b.h+gap&&b.y<a.y+a.h+gap&&!(ks[i].replace("-notes","")===ks[j].replace("-notes","")))near.push(ks[i]+" ~ "+ks[j]);}
console.log("X",X,"column ends y",y-120,"overlaps",ov,"under-120 gaps",near,"order ok",C.order.length===ks.length&&ks.every(k=>C.order.includes(k)));
