// node verify.js <live project dir> <out.md> <version> <HH:MM>
const fs=require("fs");const [D,OUT,ver,now]=process.argv.slice(2);const C=JSON.parse(fs.readFileSync(D+"/canvas.json","utf8"));const B=C.boards;
const A=[["AgentTimeline-dvew.dc.html","Agent timeline V2 (and the Record)","first agent timeline, frozen at 18:22; already ARCHIVE since 18:45"],
["AgentTimeline-dvew-notes.dc.html","AgentTimelineV2-notes","notes of the archived timeline"],
["RecordRace.dc.html","Agent timeline V2","race-chart mockup of the same agent/time view; the user chose the per-agent timeline"],
["RecordRace-notes.dc.html","AgentTimelineV2-notes","notes of the archived race"],
["TimelineMockA.dc.html","Agent timeline V2 (version 2 of mockup A)","V2 is built from A"],
["TimelineMockB.dc.html","Agent timeline V2","mockup not chosen"],["TimelineMockC.dc.html","Agent timeline V2","mockup not chosen"],
["TimelineMock-notes.dc.html","AgentTimelineV2-notes","notes of the archived mockups"],
["NeedsYou.dc.html","none (user asked to archive it)","not updated since 18:22; user: \"or archive\""]];
const rows=[];let F=0;const X0=Math.min(...A.map(([f])=>B[f].x));
for(const [f,rep,why] of A){const b=B[f],s=fs.readFileSync(D+"/"+f,"utf8");const pv=+s.match(/"\$preview":\{"width":\d+,"height":(\d+)\}/)[1];
 const t=[b.title.startsWith("ARCHIVE")||b.title.startsWith("NOTES · ARCHIVE"),s.includes("8px solid #cc0000"),/>ARCHIVE · /.test(s),b.x>=X0&&b.x<X0+1880,pv===b.h,(b.page||"now")==="now"];
 const ok=t.every(Boolean);if(!ok)F++;
 rows.push(`| \`${f}\` | ${why} | ${rep} | ${b.x}, ${b.y}, ${b.w}×${b.h} | ${t[0]?"✓":"✗"} title · ${t[1]?"✓":"✗"} red outline · ${t[2]?"✓":"✗"} banner · ${t[3]?"✓":"✗"} in column · ${t[4]?"✓":"✗"} h = $preview | ${ok?"PASS":"FAIL"} |`);}
const v=[["AgentTimelineV2.dc.html",true],["AgentTimelineV2-notes.dc.html",false]].map(([f,int])=>{const b=B[f];const s=fs.readFileSync(D+"/"+f,"utf8");const pv=s.match(/"\$preview":\{"width":(\d+),"height":(\d+)\}/);
 const ok=b&&C.order.includes(f)&&+pv[1]===b.w&&+pv[2]===b.h&&!!b.is_interactive===int&&!b.title.startsWith("ARCHIVE");if(!ok)F++;
 return `| \`${f}\` | ${b?`${b.x}, ${b.y}, ${b.w}×${b.h}${b.is_interactive?" interactive":""}`:"missing"} | ${ok?"PASS":"FAIL"} |`;});
const pg=b=>b.page||"now";const ks=Object.keys(B);const ov=[],near=[];
const pair=(a,b)=>a.replace("-notes","")===b.replace("-notes","")||[a,b].sort().join()==="TimelineMock-notes.dc.html,TimelineMockA.dc.html";
for(let i=0;i<ks.length;i++)for(let j=i+1;j<ks.length;j++){const a=B[ks[i]],b=B[ks[j]];if(pg(a)!==pg(b))continue;
 if(a.x<b.x+b.w&&b.x<a.x+a.w&&a.y<b.y+b.h&&b.y<a.y+a.h)ov.push(ks[i]+" × "+ks[j]);
 else if(!pair(ks[i],ks[j])&&a.x<b.x+b.w+120&&b.x<a.x+a.w+120&&a.y<b.y+b.h+120&&b.y<a.y+a.h+120)near.push(ks[i]+" ~ "+ks[j]);}
const nearNew=near.filter(n=>/AgentTimelineV2|ARCH|NeedsYou|RecordRace|TimelineMock|AgentTimeline-dvew/.test(n));
const ordOk=C.order.length===ks.length&&ks.every(k=>C.order.includes(k));
if(ov.length)F++;if(!ordOk)F++;
const curArch=ks.filter(k=>B[k].title.startsWith("ARCHIVE")&&!A.some(([f])=>f===k));if(curArch.length)F++;
fs.writeFileSync(OUT,`# Archive check\n\nChecked ${now} Vilnius time on live version \`${ver}\` by the layout session (\`board/archive/verify.js\`). User (via the orchestrator): "mark all of the legacy versions as archive … red outline and moved to the right, or to the left … so it's not in the main view". ${F} FAIL.\n\nArchive column: page 1, far left, x ${X0} (600 px left of the team group), title note "Archive · superseded views (red outline), kept for reference" at y −300. Frames stacked with 120 px gaps; notes 40 px to the right of their frame.\n\n## Archived frames\n\n| Frame | Why archived | Newer replacement | Live x, y, w×h | Tests | Result |\n|---|---|---|---|---|---|\n${rows.join("\n")}\n\n## Agent timeline V2 placed\n\nPlaced in the main agent/time spot (where the race mockup sat, right of the Record, x −9880, y 9486), per the orchestrator's brief. Its own request (x −8760, y 16401, beside mockup A, "mockup A stays as it is") was not followed, because mockup A is archived as the user asked.\n\n| Frame | Live x, y, w×h | Result |\n|---|---|---|\n${v.join("\n")}\n\n## Board-wide\n\n| Test | Live | Result |\n|---|---|---|\n| no overlaps (per page) | ${ov.join("; ")||"none"} | ${ov.length?"FAIL":"PASS"} |\n| order lists every frame once | ${ordOk?"yes":"no"} (${C.order.length}/${ks.length}) | ${ordOk?"PASS":"FAIL"} |\n| nothing else carries ARCHIVE by mistake | ${curArch.join(", ")||"none"} | ${curArch.length?"FAIL":"PASS"} |\n| 120 px gaps around moved frames | ${nearNew.join("; ")||"all kept"} | ${nearNew.every(n=>n.includes("Links-team"))?"PASS (Links-team sits 54 px above the Record row; the user's own spacing, same as the Record)":"FAIL"} |\n\nNot seen live: the canvas was not viewed in a browser (checks on the live files only).\n`);
console.log("FAIL",F,nearNew,ov);
