// Prints phonemes for every line: espeak alone (en-us, en-gb) and with the lexicon (en-us, en-gb). Plays nothing.
import { readFileSync, writeFileSync } from "node:fs";
import { spokenToPhonemes, loadLexicon, plain } from "./tts-lib.mjs";
const lines = JSON.parse(readFileSync("lines.json", "utf8")); const lex = loadLexicon();
const out = {};
for (const l of lines) out[l.id] = {
  "espeak-en-us": await spokenToPhonemes(plain(l.spoken), { lang: "en-us" }),
  "espeak-en-gb": await spokenToPhonemes(plain(l.spoken), { lang: "en" }),
  "lex-en-us": await spokenToPhonemes(l.spoken, { lang: "en-us", lex }),
  "lex-en-gb": await spokenToPhonemes(l.spoken, { lang: "en", lex }) };
writeFileSync("phonemes-dry.json", JSON.stringify(out, null, 1));
for (const [id, v] of Object.entries(out)) { console.log("==", id); for (const [k, p] of Object.entries(v)) console.log(k.padEnd(13), p); }
