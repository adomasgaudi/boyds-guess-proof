const fs=require("fs");const P="C:/Users/fresh prince/AppData/Local/Temp/claude/s/424676740019/scratchpad/board/project/";
const now=new Date(Date.now()+2*3600e3).toISOString().slice(11,16);
const plus2=(h,m)=>String((+h+2)%24).padStart(2,"0")+":"+m;
// [file, updatedAt (Vilnius) or null=now, sources]
const S=[
["Map.dc.html",null,"HANDOFF.md, STRATEGY.md, FINDINGS.md, lean/README.md"],
["Timeline.dc.html","17:08","HANDOFF.md, STRATEGY.md, explore/TARGETS-2.md, dimitrov/STATUS.md"],
["Strategy.dc.html","17:08","math/*.md, explore/*.md, review/REVIEW-1-response.md, dimitrov/STATUS.md"],
["Lean.dc.html",null,"lean/README.md, lean/STATEMENTS.md, lean/comparator.json, tooling/ADOPTION.md, lean/GodelMonodromy/*.lean"],
["NeedsYou.dc.html","17:08","HANDOFF.md, tooling/ADOPTION.md, audit/ADVICE-AUDIT-1.md, post/POST-DRAFT-1.md, rethink/RETHINK-1.md"],
["Agents.dc.html",null,"orchestrator log (session starts and reports), deliverable file times"],
["AgentTimeline.dc.html",null,"orchestrator log (session starts and reports), deliverable file times, FINDINGS.md ratings"],
["ValueSpaces.dc.html","16:35","math/CORE.md §5.1, review/REVIEW-1-lit-core.md F2"],
["Archive-8e7u.dc.html","17:08","HANDOFF.md"],
["Decisions-g1vp.dc.html","17:08","PLAN.md §5, STRATEGY.md, dimitrov/STATUS.md, post/POST-DRAFT-1.md, conversation"],
["AuditCost.dc.html","17:08","audit/ADVICE-AUDIT-1.md, cost/README.md"],
["Main-wgaa.dc.html","16:10","snapshot, superseded by Direction and the agent timeline"],
["Transcript-jqyo.dc.html","16:40","archive/TRANSCRIPT.md (export of 16:33)"],
["ResAlpoge.dc.html","16:36","research/ALPOGE.md"],
["ResMathpoc.dc.html","16:35","research/MATHPOCALYPSE.md"],
["ResTools.dc.html","16:35","research/TOOLS.md"],
["KnowMath-aqvo.dc.html","16:42","math/CORE.md, LAWVERE.md, COVER.md, O4.md, review/REVIEW-1-lit-core.md"],
["KnowLit-5zxt.dc.html","16:42","lit/LITMAP.md, explore/*.js"],
["KnowCritique-rc69.dc.html","17:08","review/REVIEW-1-lit-core.md, rethink/RETHINK-1.md, ledger/LEDGER.md, insights/, research/"],
["KnowExplore.dc.html","17:08","explore/*.md, dimitrov/STATUS.md"]];
for(const [f,t,src] of S){
 if(f==="AgentTimeline.dc.html"){ fs.copyFileSync(P+f,P+"AgentTimeline-dvew.dc.html"); }
 const file=f==="AgentTimeline.dc.html"?"AgentTimeline-dvew.dc.html":f;
 let s=fs.readFileSync(P+file,"utf8");
 const had=s.includes("<!--stamp-->");
 s=s.replace(/<!--stamp-->[\s\S]*?<!--\/stamp-->\n?/,"");
 // time conversions
 s=s.replace(/(\d{2}):(\d{2}) UTC/g,(m,h,mm)=>plus2(h,mm)+" Vilnius");
 s=s.replace(/~(\d{2}):(\d{2}) Vilnius/g,"~$1:$2 Vilnius");
 if(!had&&file==="Timeline.dc.html"){ s=s.replace("ROUTE SO FAR · 2026-12-08 UTC","ROUTE SO FAR · 8 Dec, Vilnius time"); s=s.replace(/(color: #575a63">)(1[3-5]):(\d{2})(<\/span><div style="display: flex; justify-content: center; position: relative">)/g,(m,a,h,mm,b)=>a+plus2(h,mm)+b); }
 if(!had&&file==="Transcript-jqyo.dc.html"){ s=s.replace(/(color: #575a63">)(1[34]):(\d{2})(<\/span>)/g,(m,a,h,mm,b)=>a+plus2(h,mm)+b); s=s.replace("2026-12-08, 13:32–14:32","8 Dec, 15:32–16:32 Vilnius time"); s=s.replace("exported 2026-12-08 14:33 UTC","exported 8 Dec 16:33 Vilnius time"); }
 if(!had&&file==="Decisions-g1vp.dc.html"){ s=s.replace(/(color: #575a63">)([^<]*?)(\d{2}):(\d{2})([^<]*<\/span>)/g,(m,a,pre,h,mm,post)=>a+pre+plus2(h,mm)+post); }
 const when=t||now;
 const stamp=`<!--stamp--><div style="font-size: 12px; line-height: 16px; color: #575a63; border-bottom: 1px solid #ebe9e3; padding-bottom: 8px">Updated ${when} Vilnius time, 8 Dec · from <span style="font-family: 'IBM Plex Mono', monospace">${src}</span></div><!--/stamp-->\n`;
 if(file==="Map.dc.html"){
  s=s.replace(/(<div style="position: relative; width: 1600px; height: 1100px;[^>]*>\n)/,`$1<!--stamp--><div style="position: absolute; left: 420px; top: 24px; width: 1116px; font-size: 12px; line-height: 16px; color: #575a63; text-align: right">Updated ${when} Vilnius time, 8 Dec · from <span style="font-family: 'IBM Plex Mono', monospace">${src}</span></div><!--/stamp-->\n`);
 } else {
  const k=s.indexOf('<div style="width: 100%');if(k<0)throw new Error("root "+file);
  const e=s.indexOf(">",k)+1;
  s=s.slice(0,e)+"\n"+stamp+s.slice(e+1);
 }
 if(!s.includes("<!--stamp-->"))throw new Error("no stamp "+file);
 fs.writeFileSync(P+file,s);
}
console.log("stamped",S.length,"now",now);
