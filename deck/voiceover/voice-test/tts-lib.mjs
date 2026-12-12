// Shared text -> phoneme front end for the voice test. Plays nothing.
// spokenToPhonemes(script, {lang, lexicon}) does what kokoro-js does (espeak-ng via the `phonemizer` package,
// same post-fixes), but first swaps in lexicon words and inline [text](/ipa/) overrides as fixed IPA.
import { readFileSync } from "node:fs";
import { join, dirname } from "node:path";
import { homedir } from "node:os";
import { pathToFileURL, fileURLToPath } from "node:url";
const here = dirname(fileURLToPath(import.meta.url));
export const NM = join(process.env.KOKORO_DIR || join(homedir(), ".claude", "kokoro-tts"), "node_modules");
const { phonemize } = await import(pathToFileURL(join(NM, "phonemizer/dist/phonemizer.js")).href);

// UK form of a US lexicon entry, by rule, unless given explicitly.
const toGB = (s) => s.replace(/oʊ/g, "əʊ").replace(/ɑːɹ/g, "ɑː").replace(/ɔːɹ/g, "ɔː").replace(/ɚ/g, "ə").replace(/ɛɹ(?=[^aeiouæɑɒɔəɛɪʊʌ]|$)/g, "ɛə");
export function loadLexicon(file = join(here, "lexicon.json")) {
  const raw = JSON.parse(readFileSync(file, "utf8")); delete raw._note;
  const us = {}, gb = {};
  for (const [w, v] of Object.entries(raw)) { const u = typeof v === "string" ? v : v.us; us[w] = u; gb[w] = typeof v === "string" ? toGB(u) : (v.gb || toGB(u)); }
  return { us, gb, words: Object.keys(raw) };
}
// Script with inline overrides reduced to their text (what an engine without a phoneme hook is given).
export const plain = (t) => t.replace(/\[([^\]]+)\]\(\/[^)]*\/\)/g, "$1");

const PUNCT = /(\s*[;:,.!?¡¿—…"«»“”(){}\[\]]+\s*)+/g; // kokoro-js passes punctuation through unphonemized
// kokoro-js post-processing (dist/kokoro.js, 1.2.1), applied to espeak output only.
const kokoroFix = (s, lang) => { let i = s.replace(/ʲ/g, "j").replace(/r/g, "ɹ").replace(/x/g, "k").replace(/ɬ/g, "l")
  .replace(/(?<=[a-zɹː])(?=hˈʌndɹɪd)/g, " ").replace(/ z(?=[;:,.!?¡¿—…"«»“” ]|$)/g, "z");
  if (lang === "en-us") i = i.replace(/(?<=nˈaɪn)ti(?!ː)/g, "di"); return i; };

export async function spokenToPhonemes(script, { lang = "en-us", lex = null, fix = kokoroFix } = {}) {
  const table = lex ? (lang === "en-us" ? lex.us : lex.gb) : {};
  const keys = Object.keys(table).sort((a, b) => b.length - a.length).map((w) => w.replace(/[.*+?^${}()|[\]\\]/g, "\\$&"));
  // Fixed: the old voice-test regex used "\p{L}" inside a template string, which JS turned into "p{L}".
  const re = new RegExp(String.raw`\[([^\]]+)\]\(/([^)]*)/\)` + (keys.length ? String.raw`|(?<![\p{L}])(${keys.join("|")})('s)?(?![\p{L}])` : ""), "giu");
  const lookup = (w) => table[w] ?? table[w.toLowerCase()] ?? Object.entries(table).find(([k]) => k.toLowerCase() === w.toLowerCase())?.[1];
  // Each lexicon word / override becomes the placeholder "Bob" so espeak still sees the whole phrase
  // (fixed: phonemizing the gaps alone turned the article "a" into the letter "ˈeɪ" and "the" into "ðˈə").
  const ipas = []; let text = "", last = 0, m;
  while ((m = re.exec(script))) {
    if (m[1] === undefined) { const k = m[3]; const isLower = k === k.toLowerCase();
      // Proper-noun keys must match case exactly; lower-case keys match any case ("Nabla" at a sentence start).
      if (!isLower && !Object.prototype.hasOwnProperty.call(table, k)) continue; }
    text += script.slice(last, m.index) + "Bob" + (m[4] || "");
    ipas.push(m[1] !== undefined ? m[2] : lookup(m[3]));
    last = m.index + m[0].length;
  }
  text += script.slice(last);
  text = text.replace(/(?<=\p{L})[–—](?=\p{L})/gu, " "); // Schur–Siegel–Smyth: say the names one after another
  const say = async (seg) => { if (!seg.trim()) return seg.length ? " " : "";
    return (/^\s/.test(seg) ? " " : "") + fix((await phonemize(seg.trim(), lang)).join(" "), lang) + (/\s$/.test(seg) ? " " : ""); };
  let out = "", i = 0;
  for (const mm of text.matchAll(PUNCT)) { if (mm.index > i) out += await say(text.slice(i, mm.index)); out += mm[0].replace(/[–—]/g, " "); i = mm.index + mm[0].length; }
  if (i < text.length) out += await say(text.slice(i));
  let n = 0;
  out = out.replace(/b[ˈˌ]?(?:ɑː|ɒ|ɑ)b/g, () => { const r = ipas[n++]; if (r === undefined) throw new Error("placeholder mismatch: " + script); return r; });
  if (n !== ipas.length) throw new Error(`placeholder count ${n} != ${ipas.length}: ${script}`);
  return out.replace(/ {2,}/g, " ").trim();
}
// Symbols a model's vocabulary does not have are silently dropped by its tokenizer: report them.
export const dropped = (ph, vocab) => [...new Set([...ph].filter((c) => !vocab.has(c)))];
