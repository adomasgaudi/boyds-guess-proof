// usage: node rep.js file '[["old","new"],...]'  -- each old must be unique
const fs=require("fs");const f=process.argv[2];let s=fs.readFileSync(f,"utf8");
for(const [a,b] of JSON.parse(fs.readFileSync(process.argv[3],"utf8"))){const n=s.split(a).length-1;if(n!==1){console.error("count "+n+": "+a.slice(0,90));process.exit(1);}s=s.replace(a,()=>b);}
fs.writeFileSync(f,s);console.log("ok "+f);
