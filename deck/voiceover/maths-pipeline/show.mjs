import { readFileSync } from "node:fs"; import { lineToParts } from "./pipeline.mjs";
const L = JSON.parse(readFileSync("lines-tex.json", "utf8")); delete L._note;
const mode = process.argv[2] || "lecturer";
for (const [id, src] of Object.entries(L)) { if (id[0] > "N" && id[0] !== "G") continue; const p = await lineToParts(src, { mode }); console.log(id, p.map((x) => x.math ? "{" + x.sre + "}" + (x.punct||"") : x.text).join(" ")); }
