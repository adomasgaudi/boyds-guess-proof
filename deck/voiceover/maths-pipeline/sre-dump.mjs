// Dump raw SRE ClearSpeak SSML for every formula (to design the rule layer). Plays nothing.
import { readFileSync } from "node:fs"; import { mathToSsml, splitTex } from "./pipeline.mjs";
const L = JSON.parse(readFileSync("lines-tex.json", "utf8")); delete L._note;
for (const [id, src] of Object.entries(L)) for (const s of splitTex(src)) if (s.tex) console.log(id, "|", s.tex, "\n    ", (await mathToSsml(s.tex)).replace(/<say-as interpret-as="character">\s*([^<]*?)\s*<\/say-as>/g, "[$1]").replace(/<break time="(\d+)ms"\/>/g, "|$1|"));
