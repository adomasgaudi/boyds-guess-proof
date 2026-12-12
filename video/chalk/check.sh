#!/usr/bin/env bash
# Silent checks of chalk-dimitrov.mp4 (nothing is played). Run from video/chalk/ in Git Bash.
set -e
F=chalk-dimitrov.mp4
echo "== streams"; ffprobe -v error -show_entries format=duration:stream=codec_name,codec_type,width,height,r_frame_rate,duration,nb_frames,sample_rate -of compact "$F"
echo "== full decode (errors would print here)"; ffmpeg -v error -i "$F" -f null - && echo "decoded to the end: OK"
echo "== loudness"; ffmpeg -i "$F" -vn -af volumedetect -f null - 2>&1 | grep -E "mean_volume|max_volume"
echo "== sync: speech onsets in the MP4 vs narration timeline"
ffmpeg -i "$F" -vn -af silencedetect=noise=-40dB:d=0.2 -f null - 2>&1 | grep -oE "silence_(start|end): [0-9.]+" > build/silence.txt
node -e '
const fs=require("fs"); const tl=JSON.parse(fs.readFileSync("build/timeline.json","utf8"));
const ev=fs.readFileSync("build/silence.txt","utf8").trim().split("\n").map(l=>{const [k,v]=l.split(": ");return [k,+v]});
const ends=ev.filter(e=>e[0]=="silence_end").map(e=>e[1]);
let worst=0; for(const L of tl.lines){const near=ends.reduce((b,x)=>Math.abs(x-L.start)<Math.abs(b-L.start)?x:b,1e9); worst=Math.max(worst,Math.abs(near-L.start));}
console.log("lines", tl.lines.length, " worst |speech onset - timeline start| =", worst.toFixed(3), "s (0.05 s is the fixed trim pad)");'
echo "== frame grabs at the end of every scene, phone size 640x360 -> build/grabs"
mkdir -p build/grabs
T=$(node -e 'const t=require("./build/timeline.json");const o={};for(const l of t.lines)o[l.scene]=l.end;const a=Object.values(o).map(x=>x-0.2);a.splice(2,0,t.lines.filter(l=>l.scene=="s02")[1].end-0.2);a.push(t.total+2.5);console.log(a.map(x=>x.toFixed(2)).join(" "))')
i=0; for t in $T; do ffmpeg -v error -y -ss $t -i "$F" -frames:v 1 -vf scale=640:360 build/grabs/g$(printf %02d $i).png; i=$((i+1)); done
ffmpeg -v error -y $(for k in 00 01 02 03 04 05 06; do echo -n "-i build/grabs/g$k.png "; done) -i build/grabs/g07.png -filter_complex "[0][1][2][3]hstack=4[a];[4][5][6][7]hstack=4[b];[a][b]vstack" build/phone-1.png
ffmpeg -v error -y $(for k in 08 09 10 11 12 13; do echo -n "-i build/grabs/g$k.png "; done) -i build/grabs/g13.png -i build/grabs/g13.png -filter_complex "[0][1][2][3]hstack=4[a];[4][5][6][7]hstack=4[b];[a][b]vstack" build/phone-2.png
echo "contact sheets: build/phone-1.png build/phone-2.png"
