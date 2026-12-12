# rebuild out/ and test pages. usage: bash mk.sh <SHOWH>
cd "$(dirname "$0")"
node apply.js live out || exit 1
sed -i "s/top: SHOWH;/top: $1;/" out/Findings.dc.html
node syncheck.js out
node -e '
const fs=require("fs");const h=fs.readFileSync("harness.js","utf8");const add=(src,dst)=>{let s=fs.readFileSync(src,"utf8");s=s.replace("</body>",()=>"<script>"+h+"</script></body>");fs.writeFileSync("test/"+dst,s);};
for(const f of ["AgentTimelineV2","Record","Findings","RecordRace"])add("out/"+f+".dc.html",f+".html");
for(const f of ["TimelineMockA","TimelineMockB","TimelineMockC"])add("live/"+f+".dc.html",f+".html");'
grep -c "top: $1;" out/Findings.dc.html
