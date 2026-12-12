// Picture-change share for one of our mp4s, as in rubric.json 'scene_change': frames every 10 s, 16x9 grey thumbnails,
// share of steps whose mean absolute grey difference is above 8 of 255.
// Usage: node scene-change.mjs <id> <mp4>   (prints the entry; add --write to merge it into scene-change.json)
import { spawnSync } from "node:child_process";
import { readFileSync, writeFileSync } from "node:fs";
const [id, mp4, flag] = process.argv.slice(2);
const r = spawnSync("ffmpeg", ["-loglevel", "error", "-i", mp4, "-vf", "fps=1/10,scale=16:9:flags=bicubic,format=gray", "-f", "rawvideo", "-"], { maxBuffer: 1 << 26 });
const b = r.stdout, n = Math.floor(b.length / 144), d = [];
for (let k = 1; k < n; k++) { let s = 0; for (let i = 0; i < 144; i++) s += Math.abs(b[k * 144 + i] - b[(k - 1) * 144 + i]); d.push(s / 144); }
const sorted = d.slice().sort((x, y) => x - y);
const e = { steps: d.length, share: +(100 * d.filter((x) => x > 8).length / d.length).toFixed(1), median_diff: +sorted[sorted.length >> 1].toFixed(1), complete: true };
console.log(id, JSON.stringify(e));
if (flag === "--write") { const f = new URL("./scene-change.json", import.meta.url); const j = JSON.parse(readFileSync(f, "utf8")); j[id] = e; writeFileSync(f, JSON.stringify(j, null, 1)); }
