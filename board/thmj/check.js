// node check.js <canvas.json> <out.md> <version> : checks live canvas.json against every LAYOUT-REQUESTS.md entry
const fs=require("fs");const C=JSON.parse(fs.readFileSync(process.argv[2],"utf8"));const ver=process.argv[4];
const B=C.boards, O=C.order, N=C.notes;
const R=[];// [request, entry, expected obj, note]
const e=(req,f,x,note)=>R.push([req,f,x,note||""]);
const U="(user moved; position not checked)";
// Findings
e("Findings 18:33","Findings.dc.html",{h:2400,is_interactive:true,page:"now",w:1200,title:"RESULTS · All findings (S × I log scales, click the matrix to filter, list scrolls)",x:2200,y:0},"x 2200 from Declutter");
e("Findings 18:33","Findings-part2.dc.html",{absent:true});e("Findings 18:33","Findings-part3.dc.html",{absent:true});
// Page 2 (heights later changed by Declutter)
e("Page 2 18:40","ResAlpoge.dc.html",{page:"research",x:0,y:0,h:1720},"h per Declutter");
e("Page 2 18:40","ResMathpoc.dc.html",{page:"research",x:0,y:1880,h:1470},"h per Declutter");
e("Page 2 18:40","ResTools.dc.html",{page:"research",x:0,y:3500,h:1710},"h per Declutter");
e("Page 2 18:40","KnowLit-5zxt.dc.html",{page:"research",y:917,h:1870,title:"Literature"});
e("Page 2 18:40","KnowCritique-rc69.dc.html",{page:"research",y:2907,h:1730},"h per Declutter");
e("Page 2 18:40","KnowMath-aqvo.dc.html",{page:"research",x:-3768,y:917,h:5660},"per Declutter");
e("Page 2 18:40","KnowExplore.dc.html",{page:"research",x:-3768,y:6697},"y 6697 per Declutter (optional move up)");
// Lean & plan titles
e("Lean/plan titles 18:45","Strategy.dc.html",{title:"RESULTS · what we know (live lead first, then the earlier outcomes)",h:1690});
e("Lean/plan titles 18:45","Timeline.dc.html",{title:"DIRECTION · the live lead, route so far, next steps",x:-1800,h:1900});
e("Lean/plan titles 18:45","ValueSpaces.dc.html",{title:"SETTLED · S¹ vs ℤ/2 vs [0,1] (first phase, reference)",x:2200,y:2520,h:630});
// RecordRace
e("RecordRace 18:43/19:07","RecordRace.dc.html",{x:1800,y:5471,w:1200,h:2640,is_interactive:true,nopage:true},"final h from 19:07");
e("RecordRace 19:07","RecordRace-notes.dc.html",{x:3080,y:5471,w:640,h:1190,nopage:true});
// Paper
const PU="h and y changed by hand after the 18:55 placement (no session records it; kept): h still above the measured content, parts stacked with 120 px gaps";
e("Paper 18:52","Paper.dc.html",{page:"paper",x:0,y:0,w:1200,minh:5512,is_interactive:undefined},PU);
e("Paper 18:52","Paper-part2.dc.html",{page:"paper",x:0,w:1200,minh:5511,gapBelow:"Paper.dc.html"},PU);
e("Paper 18:52","Paper-part3.dc.html",{page:"paper",x:0,w:1200,minh:4493,gapBelow:"Paper-part2.dc.html"},PU);
e("Paper 18:52","Paper-part4.dc.html",{page:"paper",x:0,w:1200,minh:5402,gapBelow:"Paper-part3.dc.html"},PU);
// RecordTopics
e("RecordTopics 18:48","RecordTopics.dc.html",{x:0,y:7591,w:1200,h:1580,nopage:true,title:"RECORD BY TOPIC · five categories and a PCA of the rows (weak structure, read as a rough map)"});
// Declutter
const dn=[["Lean.dc.html",{x:-3600,h:1700}],["Lean-notes.dc.html",{x:-2360,y:0,w:440,h:780}],["Timeline-notes.dc.html",{x:-560,y:0,w:440,h:740}],["Map-notes.dc.html",{x:1640,y:0,w:440,h:250}],["Strategy-notes.dc.html",{x:1440,y:1220,w:440,h:800}],["Findings-notes.dc.html",{x:3440,y:0,w:440,h:1250}],["ValueSpaces-notes.dc.html",{x:3440,y:2520,w:440,h:370}],
["AgentTimeline-dvew.dc.html",{x:-3000,y:5471},"user moved to −3000 at ~19:12"],["AgentTimeline-dvew-notes.dc.html",{x:-1760,y:5471,w:440,h:520},"follows the user's move; h per round 2"],["Record-notes.dc.html",{x:1240,y:5471,w:440,h:640},"h 640 (two topic lines)"],
["ResAlpoge-notes.dc.html",{page:"research",x:1240,y:0,w:440,h:370}],["ResMathpoc-notes.dc.html",{page:"research",x:1240,y:1880,w:440,h:350}],["ResTools-notes.dc.html",{page:"research",x:1240,y:3500,w:440,h:470}],["KnowMath-aqvo-notes.dc.html",{page:"research",x:-2528,y:917,w:440,h:540}],["KnowExplore-notes.dc.html",{page:"research",x:-2528,y:6697,w:440,h:290},"y follows KnowExplore"],["KnowLit-5zxt-notes.dc.html",{page:"research",x:-728,y:917,w:440,h:330}],["KnowCritique-rc69-notes.dc.html",{page:"research",x:-728,y:2907,w:440,h:450}],["Links-archive.dc.html",{page:"research",x:-3080}]];
dn.forEach(([f,x,n])=>e("Declutter 18:53",f,x,n));
const nt=[["fringe-video",{x:-4040}],["title",{x:-3600,maxW:7480}],["fringe-o4",{x:2200}],["note-iacido",{x:-1800,maxW:6840},"maxW per 19:08"],["note-jn3m1y",{x:-3768,maxW:3480}],["post-title",{maxW:3400}]];
nt.forEach(([f,x,n])=>e("Declutter (notes)","note:"+f,x,n));
// Declutter 2
e("Declutter 2 19:06","RecordTopics-notes.dc.html",{x:1240,y:7591,w:440,h:1420,nopage:true});
e("Declutter 2 19:06","Paper-notes.dc.html",{page:"paper",x:1240,y:0,w:440,h:270});
e("Declutter 2 19:06","PostDraft2.dc.html",{page:"post",x:1720});
e("Declutter 2 19:06","PostDraft-notes.dc.html",{page:"post",x:1240,y:0,w:440,h:1400});
e("Declutter 2 19:06","PostDraft2-notes.dc.html",{page:"post",x:2960,y:0,w:440,h:1390});
// Rules
e("Rules 19:06/19:09","Rules.dc.html",{x:3840,y:5471,w:1200,h:4820,nopage:true,title:"RULES AND ADVICE · all 51, by priority, with what to do · 11 being ignored now"});
// Mockups (user moved A, B, C later)
e("Timeline mockups 19:14/19:25","TimelineMockA.dc.html",{w:1200,h:1424,is_interactive:true,nopage:true,title:"AGENT TIMELINE · mockup A · who is doing what, right now (press Play)"},U);
e("Timeline mockups 19:14/19:25","TimelineMockB.dc.html",{w:1200,h:1550,is_interactive:true,nopage:true,title:"AGENT TIMELINE · mockup B · every agent at its desk (press Play)"},U);
e("Timeline mockups 19:14/19:25","TimelineMockC.dc.html",{w:1200,h:2248,is_interactive:true,nopage:true,title:"AGENT TIMELINE · mockup C · the whole day, every agent (press Play)"},U);
e("Timeline mockups 19:14","TimelineMock-notes.dc.html",{x:3080,y:8231,w:640,h:1500,nopage:true});
// Goal
e("Goal 19:17","Goal.dc.html",{page:"now",x:-880,y:-1580,w:1600,h:920,title:"GOAL · your words, the hook's latest verdict, what is still missing",order0:0},"first among page-1 entries in order (order is global; page 2, 5, 6 entries come first)");
e("Goal 19:17","Goal-notes.dc.html",{page:"now",x:760,y:-1580,w:440,h:1100,title:"NOTES · GOAL",order0:1});
// Science
e("Claude Science deck 19:23","Links-science.dc.html",{page:"research",x:0,y:5330,w:1200,h:220});
e("Claude Science deck 19:23","Links-science-team.dc.html",{x:5160,y:5471,w:1200,h:220,nopage:true});
// GoalSrc
[["PRIOR-ART-3",0,"explore/PRIOR-ART-3.md"],["REFEREE-SN",1720,"explore/REFEREE-SN.md"],["POST-DRAFT-3",3440,"post/POST-DRAFT-3.md"],["PREPRINTS-CHECK",5160,"explore/PREPRINTS-CHECK.md"]].forEach(([n,y,p])=>e("GoalSrc 19:22/19:24","GoalSrc-"+n+".dc.html",{page:"now",x:-5320,y,w:1000,h:1600,is_interactive:true,title:"SOURCE · "+p+" (opened from GOAL)"}));
// Theorem J
e("Theorem J deck 19:59","Links-thmJ-goal.dc.html",{page:"now",x:-2200,y:-1580,w:1200,h:240},"beside the Goal (top of page 1)");
e("Theorem J deck 19:59","Links-thmJ-src.dc.html",{page:"now",x:-5320,y:-620,w:1000,h:260},"top of the referee / preprints source column");
e("Theorem J deck 19:59","Links-thmJ-paper.dc.html",{page:"paper",x:1240,y:390,w:1200,h:240},"paper page, under Paper-notes");
// evaluate
const rows=[];let fails=0;
for(const [req,f,x,note] of R){let live,ok=true,diff=[];
 if(f.startsWith("note:")){const n=N[f.slice(5)];live=n;if(!n){ok=false;diff.push("missing")}else for(const k in x)if(n[k]!==x[k]){ok=false;diff.push(k+" "+n[k])}}
 else{const b=B[f];live=b;
  if(x.absent){ok=!b&&!O.includes(f);if(!ok)diff.push("still present")}
  else if(!b){ok=false;diff.push("no boards entry")}
  else{for(const k in x){if(k==="nopage"){if(b.page&&b.page!=="now"){ok=false;diff.push("page "+b.page)}continue}
    if(k==="minh"){if(!(b.h>=x[k])){ok=false;diff.push("h "+b.h)}continue}
    if(k==="gapBelow"){const a=B[x[k]];if(!a||b.y!==a.y+a.h+120){ok=false;diff.push("y "+b.y)}continue}
    if(k==="order0"){const P1=O.filter(o=>B[o]&&(B[o].page||"now")==="now");if(P1.indexOf(f)!==x[k]){ok=false;diff.push("order "+O.indexOf(f))}continue}
    if(b[k]!==x[k]){ok=false;diff.push(k+" "+JSON.stringify(b[k]))}}
   if(!O.includes(f)){ok=false;diff.push("not in order")}}}
 if(!ok)fails++;
 const exp=x.absent?"removed":Object.entries(x).filter(([k])=>k!=="title").map(([k,v])=>k==="nopage"?"page 1 (no key)":k==="minh"?"h ≥ content "+v:k==="gapBelow"?"120 px under "+v:k==="order0"?"page-1 order #"+(v+1):k+" "+v).join(", ")+(x.title?", title as requested":"");
 const lv=x.absent?(B[f]?"present":"absent"):!live?"missing":(f.startsWith("note:")?Object.keys(x).map(k=>k+" "+live[k]).join(", "):`${live.page||"(page 1)"} x ${live.x} y ${live.y} ${live.w}×${live.h}${live.is_interactive?" int":""}`);
 rows.push(`| ${req} | \`${f}\` | ${exp} | ${lv}${diff.length?" — differs: "+diff.join("; "):""} | ${ok?"PASS":"FAIL"} | ${note} |`);}
// structural
const pg=b=>b.page||"now";const ks=Object.keys(B);const ov=[];
for(let i=0;i<ks.length;i++)for(let j=i+1;j<ks.length;j++){const a=B[ks[i]],b=B[ks[j]];if(pg(a)!==pg(b))continue;
 if(a.x<b.x+b.w&&b.x<a.x+a.w&&a.y<b.y+b.h&&b.y<a.y+a.h)ov.push(ks[i]+" × "+ks[j]);}
const ordOk=O.length===ks.length&&ks.every(k=>O.includes(k))&&new Set(O).size===O.length;
const tooTall=ks.filter(k=>B[k].h>8000);
const st=[`| Board-wide | no overlaps (per page) | ${ov.length?ov.join("; "):"none"} | ${ov.length?"FAIL":"PASS"} |`,`| Board-wide | \`order\` lists every boards entry once | ${ordOk?"yes":"no"} (${O.length} / ${ks.length}) | ${ordOk?"PASS":"FAIL"} |`,`| Board-wide | no frame over 8000 px | ${tooTall.join(", ")||"none"} | ${tooTall.length?"FAIL":"PASS"} |`];
fails+=ov.length?1:0;fails+=ordOk?0:1;fails+=tooTall.length?1:0;
const out=`# Layout check: LAYOUT-REQUESTS.md against the live canvas.json\n\nChecked ${process.argv[5]||""} Vilnius time against live version \`${ver}\` by the layout session (script \`board/thmj/check.js\`). Where a later request replaced an earlier one, the later value is expected. ${fails} FAIL.\n\n| Request | Entry | Expected | Live | Result | Note |\n|---|---|---|---|---|---|\n${rows.join("\n")}\n\n| Scope | Test | Live | Result |\n|---|---|---|---|\n${st.join("\n")}\n`;
fs.writeFileSync(process.argv[3],out);console.log("fails",fails);rows.filter(r=>r.includes("FAIL")).forEach(r=>console.log(r));st.forEach(s=>console.log(s));
