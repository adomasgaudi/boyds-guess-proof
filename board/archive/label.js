// node label.js <live project dir> <outdir> : ARCHIVE banner + red 8 px outline on the legacy agent/time views; prints new heights
const fs=require("fs");const [IN,OUT]=process.argv.slice(2);const ADD=48;
const R="superseded by Agent timeline V2 (archived 8 Dec at the user's request; kept for reference)";
const F={"AgentTimeline-dvew":null,"AgentTimeline-dvew-notes":"notes for the archived Agent timeline",
"RecordRace":"mockup "+R,"RecordRace-notes":"notes for the archived race mockup",
"TimelineMockA":"mockup A "+R,"TimelineMockB":"mockup B "+R,"TimelineMockC":"mockup C "+R,"TimelineMock-notes":"notes for the archived mockups A, B, C","NeedsYou":"not updated since 18:22; archived at the user's request (no replacement)"};
const res={};
for(const [n,txt] of Object.entries(F)){let s=fs.readFileSync(`${IN}/${n}.dc.html`,"utf8");
 if(txt===null){// already has outline + banner: update the banner text only
  const old="ARCHIVE · superseded by the Record frame next to it";if(!s.includes(old))throw n;
  s=s.replace(old,"ARCHIVE · superseded by the Record and by Agent timeline V2 (kept for reference)");res[n]=0;}
 else{if(s.includes("8px solid #cc0000"))throw n+" already archived";
  const i=s.indexOf("</helmet>");const j=s.indexOf("<div",i);const k=s.indexOf(">",j);let tag=s.slice(j,k+1);
  const dark=tag.includes("#141519");
  const m=tag.match(/min-height: (\d+)px/);const h0=+m[1];
  tag=tag.replace(`min-height: ${h0}px`,`min-height: ${h0+ADD}px`).replace(/style="/,'style="outline: 8px solid #cc0000; outline-offset: -8px; ');
  const ban=`<div style="font-size: 15px; line-height: 20px; font-weight: 600; color: ${dark?"#ff8a80":"#cc0000"}; background: ${dark?"#141519":"#ffffff"}; border: 2px solid #cc0000; padding: 8px 12px">ARCHIVE · ${txt}</div>`;
  s=s.slice(0,j)+tag+ban+s.slice(k+1);
  const pv=s.match(/"\$preview":\{"width":(\d+),"height":(\d+)\}/);
  s=s.replace(pv[0],`"$preview":{"width":${pv[1]},"height":${+pv[2]+ADD}}`);res[n]=ADD;}
 fs.writeFileSync(`${OUT}/${n}.dc.html`,s);}
console.log(JSON.stringify(res));
