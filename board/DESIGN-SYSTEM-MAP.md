# Design-system map: LiMA Marketing Data (look) + Marks & Channels (logic)

Written 2026-12-08 21:40 Vilnius time by "Board - Design pass". User: "adjust all boards by the design systems", "use the lima marketing design system - the bertin system for style and system logic".

Sources
- **LiMA Marketing Data**, version `1796557922-7b86` (https://claude.ai/artifact/3cTRkT2eKqpJiRT1wBudF7). **Not reachable from this account today** (list_artifacts, get_artifact and the browser all fail). Its `tokens.json` and README were recovered verbatim from a session transcript of 6 Dec, where another session read that version: copies in `board/ds/lima-tokens.json`, `board/ds/lima-README.md`.
- **Marks & Channels**, version `1796757406-a74a` (https://claude.ai/artifact/91bawBwaVZCX7MgzorSeUW): copies in `board/ds/mc-README.md`, `board/ds/mc-tokens.json`.
- Tool that applies this map: `board/ds/lima-pass.js` (idempotent; marks a frame `data-ds="lima-mc-1"`).

## 1. Look: tokens (LiMA)

| Job | Marks & Channels (old) | LiMA token (new, light) | Dark notes frames (new) |
|---|---|---|---|
| Frame ground | surface `#fbfaf7` | `bg` `#ffffff` | `bg` `#0f0f10` (was `#141519`) |
| Panel / table head | warm tints `#f4f2ec` `#f1efea` `#f3f2ee` | `rail` `#fafafa` | `rail` `#131315` |
| Headings, done marks | ink `#1b1c20` | `fg` / `ink` `#0b0b0c` | `#f2f2f2` (was `#ecebe6`) |
| Body / labels | ink-muted `#575a63` | `fg-2` `#4b4b4f` | `#b5b5ba` (was `#a2a4ac`) |
| Captions, axis numbers (11–12 px) | `#8c8a84` `#8a8c93` `#6b6e76` | `fg-3` `#8a8a90` | `#7f7f86` |
| Rules, grid, card borders | grid `#ebe9e3` | `line` `#e6e6e8` | `#26262a` (was `#34363d`, `#24262c`) |
| Axis lines, outline pills | rule `#d8d6cf` | `line-2` `#cfcfd3` | `#3a3a40` (was `#4a4c54`, `#3a3c42`) |
| Comparison / closed / not started | context `#c4c2bb` | `soft` `#d9d9dc` | `#3a3a40` |
| Faint fill, midpoint | div-mid `#efede8` | `soft-2` `#eeeeef` | `#232326` |
| Links in notes | `#8acdf2` | – | `acc-blue` dark `#60a5fa` |

Type: **Geist** (sans) and **Geist Mono** (every number, file name, tick) from Google Fonts, replacing Inter and IBM Plex Mono. Sizes stay as built: frames are read zoomed out on a canvas, so LiMA's 22/15/14/12 px scale would be unreadable there; this is the one deliberate departure.

Components kept from LiMA: hairline `line` borders, no tinted cards (warm tints → `rail`), solid pills = ink ground + white text, outline pills = `line-2`, tooltips none (frames are static).

## 2. Look: colour has jobs (both systems)

LiMA: neutral first, data in `accent` = ink, comparison in `soft`. Marks & Channels: hue only for identity, ≤ 6 hues a view, ramps for magnitude. Mapped to LiMA's own accent pairs (`acc-*`, Tailwind 700/600 steps):

| Job on this board (meaning kept) | Old | New |
|---|---|---|
| Ours / live / working / open | cat-1 `#0072b2` | `acc-blue` `#2563eb` |
| Not ours / outside fact / Fable (always with a dashed border or "NOT OURS" label) | cat-2 `#e69f00`, tints `#fdf1dc` `#fdf8ee` `#f0d9ad`, text `#c97a00` `#8a4b00` `#8a5a00` `#5c3a10` | orange `#ea580c`, tints `#fff7ed` `#fff7ed` `#fed7aa`, text `#c2410c` (`acc-orange`) `#9a3412` `#9a3412` `#7c2d12` |
| Needs you / blocker / ignored / not met | cat-4 `#d55e00`, div-low `#c45a0c`, `#b3261e` `#a1410d` `#8a2a0a`, tint `#fbe6db` | red `#b91c1c`, `#b91c1c`, `#991b1b` `#991b1b` `#7f1d1d`, tint `#fee2e2` |
| Third/fourth/fifth category (Record topics) | `#009e73`, `#6a51a3`, `#cc79a7` | `acc-green` `#15803d`, `acc-violet` `#6d28d9`, pink `#db2777` |
| Magnitude ramp (one hue, luminance) | seq `#e3eef8` `#a9cde6` `#6aa8d3` `#2f78b5` `#0b4a86`; tints `#e8f1f8` `#e6f0f9` `#f4f8fb` `#c4d9ec` `#8fc3e3`; darks `#0b5394` `#073763` `#0b2f55` | `#dbeafe` `#93c5fd` `#60a5fa` `#2563eb` `#1e3a8a`; `#eff6ff` `#eff6ff` `#f8fafc` `#bfdbfe` `#93c5fd`; `#1d4ed8` `#1e3a8a` `#172554` |
| Archive frames | red 8 px outline, red banner | **unchanged** (meaning: superseded) |

Red and orange are both warm: outside facts also carry a dashed border (texture) and a text label, so the two never rely on hue alone.

## 3. Logic: the Marks & Channels checklist (run on every frame)

A frame passes when every applicable line holds:

1. **L1 tokens** — every colour in the frame is a token from §1–2 (no leftover Marks & Channels hex, no stray colour). Archive red excepted.
2. **L2 type** — fonts are Geist / Geist Mono; numbers, times and file names in mono.
3. **L3 stamp** — first line says when it was updated and from what, Vilnius time (unchanged by this pass).
4. **E1 encoding spec written** — for each chart: the mark (what one item is) and each channel → attribute. Kept in `board/ds/encodings.json` and printed in the frame's dark notes frame under "ENCODING".
5. **E2 type match** — ordered attributes on magnitude channels (position, length, size, luminance); categories on identity channels (hue, shape, region).
6. **E3 best channel first** — the attribute the frame is about sits on aligned position or length.
7. **E4 no conflict** — no channel carries two attributes; bar width fixed; point size by area.
8. **E5 no empty decoration** — no gradient, shadow, rounded data mark or colour that encodes nothing. Allowed: hatch = "no data / closed" texture, focus ring, 2 px swatch radius (UI chrome).
9. **E6 ≤ 6 hues** per frame.
10. **E7 ours vs not ours** — drawn differently (hue + border texture) and labelled in words.
11. **E8 notes stay dark** — notes frames on the LiMA dark ground, main frames on white.

Frames with no chart (documents, link tiles, source files, the paper) take L1–L3 and E5/E7 only.
