<!-- Copy of LiMA Marketing Data project/README.md, version 1796557922-7b86 (https://claude.ai/artifact/3cTRkT2eKqpJiRT1wBudF7), recovered 2026-12-08 from a session transcript of 2026-12-06: the artifact is not reachable from this account now. -->
A monochrome data viewer: a quiet left rail, one question per view, and charts in ink against grey. Every view is a query over an embedded SQLite file, drawn before it is described. Built for LiMA (Lietuvos marketingo asociacija) research on what marketing jobs pay, who hires and where marketers study.

## Content fundamentals

- **A view title is the question it answers**: "What marketing jobs pay now", "Who is hiring marketers", "How large is Lithuania's marketing community compared with other countries?". Numbered questions when a view tells a story ("1. How large is …").
- **The lede gives the numbers that frame the chart**, with source and date: "CV Online carried 1 796 live listings in Lithuania on 2026-09-30; 52 of them are marketing roles by the title rule. Their median advertised midpoint is 3 120 EUR gross per month (48 listings state a figure) against 2 450 EUR across all listings."
- **Define every derived term in place** with a dotted-underline `dfn` and a tooltip ("midpoints" → "(salary_from + salary_to) / 2 per listing; a minimum-only listing enters at its minimum").
- **Figure subtitles explain the encoding**, joined with a middle dot: "each line is one listing, sorted by the lower bound · dotted = minimum only".
- Numbers use a thin space as the thousands separator and a decimal comma in Lithuanian-facing figures ("1 796", "20,8"); currency after the number ("3 120 EUR"). Listing titles stay in their original language and case.
- Every chart has a "Query" disclosure under it showing the SQL that drew it.
- No emoji, no exclamation marks, sentence case.

## Colour

- Neutral first. Data is drawn in `accent`, which **is `ink` by default**; comparison data ("all other listings") is `soft`; a source not yet collected is a dashed `fg-3` outline. These three are the whole legend, shown in the rail.
- The appearance menu can swap `accent` for one of the `acc-*` pairs (blue, green, orange, violet). Each has its own light and dark value; paint marks with `accent`, never with a fixed colour, so the swap reaches them.
- One highlighted row or bar per view, e.g. Lithuania in a country comparison: `accent` bar, others `soft`; the table row gets `hover` fill and semibold text.
- Text tiers `fg` / `fg-2` / `fg-3`. `fg-3` sits at 3.4:1 (light) and is kept to 11–12px labels and axis numbers.
- Surfaces: `bg` for the stage and cards, `rail` for the sidebar and table headers. Borders are `line`; nothing uses a tinted card.

## Type

- Geist and Geist Mono (Google Fonts). Mono with tabular figures for every number: axis, values, counts, numeric cells, the SQL editor.
- Scale is small and flat: `t-view-title` 22/600, `t-brand` 18/700, `t-body` 15, `t-lede` and `t-fig-title` 14, `t-table` 13, `t-sub` 12; mono `t-num` 13, `t-axis` 11.

## Layout

- Two columns: the `rail` (`rail-w`) with brand, numbered nav, legend; the stage with views up to `view-max`. Under 820px the rail becomes a top strip with a horizontally scrolling nav and no legend.
- Figure card: 1px `line` border, `rad-12`, header row (title, subtitle, tools on the right), chart, then the Query disclosure.
- Charts are wide SVG (min 640px) in a horizontal scroll box; axis on top for range charts.

## Charts

- Range chart: one horizontal 7px rounded stroke per listing from lower to upper bound; minimum-only listings get a dot then a dotted line to the edge. Reference medians as dashed `fg-3` verticals.
- Bar chart: horizontal bars, labels right-aligned left of the axis, mono values after the bar end in `fg-3`.
- Hover a mark for `#tip`: `ink` ground, `ink-fg` text, `rad-8`, `shadow-2`, multi-line allowed.

## Motion

- `cubic-bezier(.2,.8,.2,1)`, 320ms: the nav's active pill slides between items; views rise 6px in; menus pop from 97%; the gear turns 60° when open. All off under `prefers-reduced-motion`.

## Focus and states

- Focus ring 2px solid `fg`, 3px offset. Pressed controls: `bg` fill with `shadow-1` on a `rail` track. Hover: `hover` fill or a `line-2` border.

## Iconography

- Inline SVG, 24px grid drawn at 16px, 1.6 stroke, round caps and joins, `currentColor`, no fill: bar chart (Pay), arrow (Roles), briefcase (Employers), mortarboard (Education), clock (LiMA courses), database (Sources), code brackets (SQL), gear (Appearance). No icon font, no emoji.
- No LiMA logo in the source: the brand is set as the word "LiMA" in `t-brand` with "Marketing data" in `t-sub` `fg-3`.