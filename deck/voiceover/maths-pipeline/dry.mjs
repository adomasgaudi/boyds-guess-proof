import { readFileSync } from "node:fs"; import { lineToParts } from "./pipeline.mjs"; import { plan, P } from "./render.mjs";
const L = JSON.parse(readFileSync("lines-tex.json", "utf8")); delete L._note;
const [name, ...ids] = process.argv.slice(2);
for (const id of ids) { const parts = await lineToParts(L[id], { mode: P[name].mode, lang: "en-us" }); console.log(id); for (const c of plan(parts, P[name])) console.log("   ", c.speed, c.pauseAfter, "|", c.script); }
