// node relayout.js in.json out.json
const fs=require("fs");const c=JSON.parse(fs.readFileSync(process.argv[2],"utf8"));
const B=c.boards,N=c.notes;const pg=o=>o.page||"now";
const items=[...Object.entries(B).map(([k,v])=>({k,t:"b",o:v,h:()=>v.h})),...Object.entries(N).map(([k,v])=>({k,t:"n",o:v,h:()=>100}))];
const log=[];const TEAMY=N["note-iacido"].y;const team=new Set(items.filter(it=>pg(it.o)==="now"&&it.o.y>=TEAMY).map(it=>it.k));const isTeam=k=>team.has(k);
const srcKey=o=>{for(const it of items)if(it.o===o)return it.k;return "";};
function shiftBelow(src,oldBottom,delta,page,done){ // cascade; move only as far as needed to keep the old gap (capped at 120)
  const newBottom=oldBottom+delta;
  for(const it of items){ if(it.o===src||done.has(it.k)||pg(it.o)!==page)continue; if(page==="now"&&isTeam(it.k)!==isTeam(srcKey(src)))continue;
    const xo=it.o.x< src.x+src.w && it.o.x+(it.o.w||240) > src.x; if(!xo)continue;
    if(it.o.y>=oldBottom-1){ const gap=Math.min(it.o.y-oldBottom,120); const need=newBottom+gap-it.o.y; if(need<=0)continue; const ob=it.o.y+it.h(); it.o.y+=need; done.add(it.k); log.push(it.k+" y+"+need); shiftBelow(it.o,ob,need,page,done); } } }
function grow(k,newH){const b=B[k];const old=b.h;if(newH<=old){return;}const ob=b.y+old;b.h=newH;log.push(k+" h "+old+"→"+newH);shiftBelow(b,ob,newH-old,pg(b),new Set([k]));}
const H={"AgentTimeline-dvew.dc.html":1800,"Decisions-g1vp.dc.html":1094,"Transcript-jqyo.dc.html":1420,"KnowCritique-rc69.dc.html":1990,"KnowExplore.dc.html":1774,"KnowLit-5zxt.dc.html":1490,"KnowMath-aqvo.dc.html":3510,"Lean.dc.html":1928,"Strategy.dc.html":1764};
// process top-down so cascades use current coords
Object.keys(H).sort((a,b)=>B[a].y-B[b].y).forEach(k=>grow(k,H[k]));
// Findings split: grow part 1 to cover all three parts + gaps, then carve
const F=B["Findings.dc.html"];const P=[6524,4808,5376],G=40;const total=P[0]+G+P[1]+G+P[2];
grow("Findings.dc.html",total);F.h=P[0];F.title="RESULTS · All findings, part 1 of 3 (grouped by S × I cell)";
B["Findings-part2.dc.html"]={x:F.x,y:F.y+P[0]+G,w:F.w,h:P[1],page:F.page,title:"RESULTS · All findings, part 2 of 3"};
B["Findings-part3.dc.html"]={x:F.x,y:F.y+P[0]+G+P[1]+G,w:F.w,h:P[2],page:F.page,title:"RESULTS · All findings, part 3 of 3"};
delete F.is_interactive;
const oi=c.order.indexOf("Findings.dc.html");c.order.splice(oi+1,0,"Findings-part2.dc.html","Findings-part3.dc.html");
// move the whole team block below the top cluster if needed
{let maxB=-1e9;for(const it of items){if(pg(it.o)==="now"&&!isTeam(it.k))maxB=Math.max(maxB,it.o.y+it.h());}
 for(const k of ["Findings-part2.dc.html","Findings-part3.dc.html"])maxB=Math.max(maxB,B[k].y+B[k].h);
 const d=maxB+300-TEAMY; if(d>0){for(const it of items)if(isTeam(it.k)){it.o.y+=d;} log.push("team block y+"+d);}}
// link strips (placed in free space beside the group titles)
const L={"Links-now.dc.html":{x:-1320,y:-300,w:2400,h:230,page:"now",title:"PRESENTATIONS · decks, paper, post drafts"},
"Links-team.dc.html":{x:-560,y:4200,w:2400,h:230,title:"PRESENTATIONS · decks, paper, post drafts"},
"Links-research.dc.html":{x:600,y:-300,w:2400,h:230,page:"research",title:"PRESENTATIONS · decks, paper, post drafts"},
"Links-archive.dc.html":{x:-2600,y:640,w:1800,h:230,page:"research",title:"PRESENTATIONS · decks, paper, post drafts"}};
// team strip y follows the team title note if it moved
L["Links-team.dc.html"].y=N["note-iacido"].y+16;
L["Links-archive.dc.html"].y=N["note-jn3m1y"].y+23;
for(const [k,v] of Object.entries(L)){B[k]=v;c.order.push(k);}
// overlap check per page
const all=[...Object.entries(B).map(([k,v])=>[k,v.x,v.y,v.w,v.h,pg(v)]),...Object.entries(N).filter(([k,v])=>v.kind!=="title1").map(([k,v])=>[k,v.x,v.y,v.w,100,pg(v)])];
const ov=[];for(let i=0;i<all.length;i++)for(let j=i+1;j<all.length;j++){const a=all[i],b=all[j];if(a[5]!==b[5])continue;if(a[1]<b[1]+b[3]&&b[1]<a[1]+a[3]&&a[2]<b[2]+b[4]&&b[2]<a[2]+a[4])ov.push(a[0]+" × "+b[0]);}
fs.writeFileSync(process.argv[3],JSON.stringify(c,null,1));
console.log(log.join("\n"));console.log("OVERLAPS:",ov.join("; ")||"none");
