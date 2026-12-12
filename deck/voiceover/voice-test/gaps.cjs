// Speech/silence map of a WAV (16-bit mono): prints pauses > 0.25 s. No playback.
const fs=require("fs");
module.exports=function gaps(f){const b=fs.readFileSync(f),sr=b.readUInt32LE(24),n=b.readUInt32LE(40)/2,w=Math.round(sr*0.02);const act=[];
for(let i=0;i+w<=n;i+=w){let s=0;for(let j=i;j<i+w;j++){const v=b.readInt16LE(44+j*2)/32768;s+=v*v}act.push(Math.sqrt(s/w)>0.01)}
const g=[];let st=-1;act.forEach((a,i)=>{if(!a&&st<0)st=i;if(a&&st>=0){if((i-st)*0.02>0.25)g.push([+(st*0.02).toFixed(2),+((i-st)*0.02).toFixed(2)]);st=-1}});
return {dur:+(n/sr).toFixed(2),speech:+(act.filter(Boolean).length*0.02).toFixed(2),pauses:g};};
if(require.main===module) for(const f of process.argv.slice(2)) console.log(f, JSON.stringify(module.exports(f)));
