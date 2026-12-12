// Maths speech pipeline: deck text with $LaTeX$  ->  spoken script with letter-name phonemes and pause marks.
//   1. MathJax (TeX -> MathML), 2. Speech Rule Engine, ClearSpeak rules, SSML output (letters, pauses),
//   3. "lecturer" rule layer: turns screen-reader wording into the way mathematicians say it aloud,
//   4. tokens -> script for tts-lib (letters as fixed IPA, pauses as ‖ms‖). Plays nothing.
import { createRequire } from "node:module";
import { join } from "node:path";
import { homedir } from "node:os";
const R = createRequire(join(process.env.SRE_DIR || join(homedir(), ".claude", "voice-tools", "sre"), "package.json"));
const { mathjax } = R("mathjax-full/js/mathjax.js");
const { TeX } = R("mathjax-full/js/input/tex.js");
const { AllPackages } = R("mathjax-full/js/input/tex/AllPackages.js");
const { liteAdaptor } = R("mathjax-full/js/adaptors/liteAdaptor.js");
const { RegisterHTMLHandler } = R("mathjax-full/js/handlers/html.js");
const { SerializedMmlVisitor } = R("mathjax-full/js/core/MmlTree/SerializedMmlVisitor.js");
const sre = R("speech-rule-engine");

RegisterHTMLHandler(liteAdaptor());
// Deck macros: things our slides define that no maths engine knows. Each becomes a named function.
export const MACROS = { house: ["\\operatorname{house}\\left(#1\\right)", 1] };
const doc = mathjax.document("", { InputJax: new TeX({ packages: AllPackages.filter((p) => p !== "bussproofs"), macros: MACROS }) });
const vis = new SerializedMmlVisitor();
export const texToMml = (t) => vis.visitTree(doc.convert(t, { display: false }));

// ClearSpeak, with the preferences closest to lecture speech: "over" for fractions, "to the power" for exponents,
// implied multiplication spoken as "times" when needed.
export const CLEARSPEAK = "Fraction_Over:Exponent_AfterPower:ImpliedTimes_MoreImpliedTimes";
let ready = null;
async function engine(style) {
  if (ready === style) return; await sre.setupEngine({ domain: "clearspeak", style, locale: "en", modality: "speech", markup: "ssml" });
  await sre.engineReady(); ready = style;
}
export async function mathToSsml(tex, style = CLEARSPEAK) { await engine(style); return sre.toSpeech(texToMml(tex)); }

// Split "prose $tex$ prose" into segments.
export const splitTex = (s) => s.split(/(\$[^$]+\$)/).filter(Boolean).map((p) => p.startsWith("$") ? { tex: p.slice(1, -1) } : { prose: p });

// SSML -> token string: letters ⟦x⟧, pauses ‖250‖, capitals (SRE marks them with a pitch rise) ⟦^M⟧.
export function ssmlToTokens(ssml) {
  return ssml.replace(/<\?xml[^>]*>|<\/?speak[^>]*>/g, "")
    .replace(/<prosody pitch="\+\d+%">\s*<say-as interpret-as="character">\s*(\S+?)\s*<\/say-as>\s*<\/prosody>/g, " ⟦^$1⟧ ")
    .replace(/<prosody pitch="\+\d+%">\s*([A-Z][a-z]+)\s*<\/prosody>/g, " capital $1 ")
    .replace(/<say-as interpret-as="character">\s*(\S+?)\s*<\/say-as>/g, " ⟦$1⟧ ")
    .replace(/<break time="(\d+)ms"\/>/g, " ‖$1‖ ")
    .replace(/<[^>]+>/g, " ").replace(/\s+/g, " ").trim();
}

// The lecturer layer. Each rule: [what SRE says, what a mathematician says, why]. Order matters.
const N = String.raw`(?:‖\d+‖ )?`; // optional pause
export const LECTURER_RULES = [
  [/\b[Ll]amda\b/g, (m) => m[0] === "L" ? "Lambda" : "lambda", "SRE spells λ 'lamda'"],
  [/\bnormal first transfinite cardinal\b/g, "aleph", "ℵ is said 'aleph'"],
  [/\bnormal triangle\b/g, "normal Delta", "a lone Δ is the letter, not a triangle"],
  [/\bnormal (?:capital )?([A-Z][a-z]+)/g, (m, g) => "capital " + g.toLowerCase(), "upright Greek capitals: 'capital gamma'"],
  [/\baleph (?:‖\d+‖ )?sub 0\b/g, "aleph null", "ℵ₀ = 'aleph null'"],
  [/\b(alpha|beta|gamma|delta|epsilon|theta|lambda|mu|sigma|phi|psi|omega|⟦x⟧|⟦t⟧) (?:‖\d+‖ )?sub 0\b/g, "$1 nought", "θ₀ = 'theta nought'"],
  [/\bthe 2 by 1 column matrix ‖\d+‖ (⟦\S+⟧) ‖\d+‖ (⟦\S+⟧)/g, "$1 choose $2", "binomial coefficient = 'n choose k'"],
  [/\bthe metric of\b/g, "the norm of", "‖v‖ = 'the norm of v'"],
  [/\b(?:the fraction with numerator )?partial differential (⟦\S+⟧) (?:of slash |over |divided by |and denominator )?(?:‖\d+‖ )?partial differential (⟦\S+⟧)/g, "partial $1 ‖250‖ by partial $2", "∂f/∂x = 'partial f by partial x'"],
  [/\bpartial differential\b/g, "partial", ""],
  [/\bof slash\b/g, "over", ""],
  [/\bis identical to (.*?) (?:of )?(?:‖\d+‖ )?(?:of )?(?:open paren )?mod (⟦\S+⟧)(?: close paren)?/g, "is congruent to $1 ‖250‖ mod $2", "a ≡ b (mod p) = 'a is congruent to b, mod p'"],
  [/\bcolon (the \w+(?: \w+)?) right arrow (the \w+(?: \w+)?)/g, "maps $1 ‖250‖ to $2", "f: A → B = 'f maps A to B'"],
  [/(⟦[fghmpqFGHMPQL]⟧) times (?:‖\d+‖ )?open paren (?:‖\d+‖ )?(.*?) (?:‖\d+‖ )?close paren/g, "$1 of ‖250‖ $2", "m(x) with a function letter = 'm of x', not 'm times open paren'"],
  [/\bhouse of\b/g, "the house of", "house(α) = 'the house of alpha'"],
  [/\blog (?=the house)/g, "log of ", ""],
  [/raised to the power 2\b(?!\s*(?:‖\d+‖\s*)?(?:divided by|over)\b)/g, "squared", "x² = 'x squared'"],
  [/raised to the power 3\b(?!\s*(?:‖\d+‖\s*)?(?:divided by|over)\b)/g, "cubed", "x³ = 'x cubed'"],
  [/(⟦e⟧) raised to the power /g, "$1 to the ", "e^{x} = 'e to the x'"],
  [/(⟦[^⟧]+⟧|\b\w+) raised to the power /g, "$1 ‖250‖ to the power ", "'a to the power b', with a breath before"],
  [/\braised to the power\b/g, "to the power", ""],
  [/\bdivided by\b/g, "over", "a/b inside formulas = 'a over b'"],
  [/\bto the power 3 over 2\b/g, "to the power three halves", "simple fractions as words"],
  [/\bto the power 1 over 2\b/g, "to the power one half", ""],
  [/\b1 over 4 (?:‖\d+‖ )?times\b/g, "one quarter of", "¼ log 2 = 'one quarter of log two'"],
  [/\b1 over 4\b(?! ⟦)/g, "one quarter", ""],
  [/\b(for all|there exists) (⟦\S+⟧|\w+) is (greater|less)/g, "$1 $2 $3", "∀ε>0 = 'for all epsilon greater than zero'"],
  [/(\S) there exists\b/g, "$1 ‖250‖ there exists", "breath between quantifiers"],
  [/\bthe absolute value of (⟦[zw]⟧)/g, "the modulus of $1", "|z| for a complex variable = 'modulus'"],
  [/\btimes (?:‖\d+‖ )?(⟦d⟧) (?:times )?(⟦\w⟧)\s*$/g, "‖250‖ $1 $2", "the differential 'd s' closes an integral, no 'times'"],
  [/\barc sine\b/g, "arcsine", ""],
  [/\bsupremum\b|\bsup\b/g, "soup", "sup is said 'soup' (also 'lim soup')"],
  [/\b(the )?(limit inferior)\b/g, "lim inf", ""],
  [/\b(the )?(limit superior)\b/g, "lim soup", ""],
  [/^(lim inf|lim soup|soup) of\b/g, "the $1 of", "'the lim inf of a sub n'"],
  [/ subset of /g, (() => { let n = 0; return (m, off, str) => " " + (str.slice(0, off).includes("subset of") ? "‖250‖ which is a subset of" : "is a subset of") + " "; })(), "ℤ ⊂ ℚ ⊂ ℝ = 'Z is a subset of Q, which is a subset of R'"],
  [/\balmost equals\b|\bis approximately equal to\b/g, "is approximately", ""],
  [/\bis a member of\b|\bbelongs to\b/g, "is an element of", ""],
];
export function lecturer(tokens) {
  let t = tokens;
  for (const [re, to] of LECTURER_RULES) t = t.replace(re, to);
  return t.replace(/\s+/g, " ").replace(/ ,/g, ",").trim();
}
// Capitals: say "capital M" only where the same letter also appears in lower case in this formula.
export function capitals(tokens) {
  const lower = new Set([...tokens.matchAll(/⟦([a-z])⟧/g)].map((m) => m[1]));
  return tokens.replace(/⟦\^(\S)⟧/g, (m, L) => lower.has(L.toLowerCase()) ? `capital ⟦${L}⟧` : `⟦${L}⟧`);
}

// Letter names as fixed phonemes (Kokoro / misaki symbols). Variables are always said as the letter.
const LET_US = { a: "ˈeɪ", b: "bˈi", c: "sˈi", d: "dˈi", e: "ˈi", f: "ˈɛf", g: "ʤˈi", h: "ˈeɪʧ", i: "ˈaɪ", j: "ʤˈeɪ", k: "kˈeɪ", l: "ˈɛl", m: "ˈɛm",
  n: "ˈɛn", o: "ˈoʊ", p: "pˈi", q: "kjˈu", r: "ˈɑɹ", s: "ˈɛs", t: "tˈi", u: "jˈu", v: "vˈi", w: "dˈʌbəljˌu", x: "ˈɛks", y: "wˈaɪ", z: "zˈi" };
const LET_GB = { ...Object.fromEntries(Object.entries(LET_US).map(([k, v]) => [k, v.replace(/i$/, "iː").replace(/u$/, "uː")])), o: "ˈəʊ", r: "ˈɑː", z: "zˈɛd", w: "dˈʌbəljuː" };
export const letterIpa = (L, lang) => (lang === "en-us" ? LET_US : LET_GB)[L.toLowerCase()];

const NUM = ["zero", "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten"];
// Tokens -> tts-lib script: ⟦x⟧ -> [x](/ipa/), digits -> words, pauses kept as ‖ms‖.
export function tokensToScript(tokens, lang) {
  return tokens.replace(/⟦(\S+?)⟧/g, (m, L) => letterIpa(L, lang) ? `[${L}](/${letterIpa(L, lang)}/)` : L)
    .replace(/\b(\d+)\b/g, (m, d) => NUM[+d] ?? d);
}

// Whole line -> list of parts {text, math, pauseAfter}. mode: "raw" (SRE alone) or "lecturer".
export async function lineToParts(src, { mode = "lecturer", lang = "en-us" } = {}) {
  const parts = [];
  for (const seg of splitTex(src)) {
    if (seg.prose) {
      let t = seg.prose.trim(); const lead = t.match(/^[.,;:]+/);
      if (lead && parts.length) { parts.at(-1).punct = lead[0]; t = t.slice(lead[0].length).trim(); }
      if (t) { const tail = t.match(/[.,;:]$/); parts.push({ text: tail ? t.slice(0, -1) : t, math: false, punct: tail ? tail[0] : "" }); }
      continue;
    }
    let tok = ssmlToTokens(await mathToSsml(seg.tex));
    tok = capitals(mode === "lecturer" ? lecturer(tok) : tok);
    // A formula that opens with the letter a or i right after a prose word ("and a is congruent…"): a short breath
    // before the letter, so it is heard as the letter A, not the article "a" / the pronoun "I".
    const prev = parts.at(-1);
    if (mode === "lecturer" && /^⟦[aAiI]⟧/.test(tok) && prev && !prev.math && !prev.punct) prev.text += ",";
    parts.push({ tex: seg.tex, sre: tok, text: tokensToScript(tok, lang), math: true });
  }
  return parts;
}
