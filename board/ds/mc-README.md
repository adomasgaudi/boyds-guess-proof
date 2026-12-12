# Marks & Channels

A design system for charts, built from Tamara Munzner's talk **"Marks Revisited: Beyond Bertin"** (IDDV Vancouver, July 2024). The talk argues that Bertin's 1967 marks-and-channels model is still the right foundation, but that its idea of a *mark* is too thin to explain treemaps, cartograms, tile heatmaps, coxcombs and line charts. This system turns her refinements into rules you can design and review against.

Source: [video](https://www.youtube.com/watch?v=hdCSWQqKVSY) · [slides](https://www.cs.ubc.ca/~tmm/talks/mit24/mit24.pdf). Wording below is my synthesis of the talk, not a quote.

## The core model

**Marks stand for items. Channels stand for attributes.** Every chart is a set of marks whose visual properties (position, length, angle, area, hue, luminance, shape…) are bound to data attributes. Before drawing anything, write the encoding spec (see the `EncodingSpec` component).

## Principles

### 1. Rank channels by effectiveness, match them by type

Ordered attributes (quantities, ranks) go on **magnitude channels**, best first: aligned position, unaligned position, length, angle, area, luminance (`seq-1`…`seq-5`), saturation, curvature, volume. Categorical attributes go on **identity channels**: spatial region, hue (`cat-1`…`cat-6`), motion, shape. Put the most important attribute on the best free channel. See `ChannelLadder`.

### 2. Every channel is encoded, unavailable, or free

For each mark layer, mark every channel as one of:

- **Encoded:** already carries an attribute.
- **Unavailable:** ruled out by the idiom, its layout algorithm, or another channel it depends on.
- **Free:** can take a new attribute without changing what the existing encodings mean.

Add attributes only to free channels. Reusing a taken channel silently changes the meaning of the existing encoding.

### 3. Know your mark: unconstrained or interlocking

- **Unconstrained marks** (points, bars, units): each mark can move, resize and recolor on its own. Most channels stay free.
- **Interlocking marks** (treemap cells, choropleth regions, cartogram shapes, heatmap tiles, circle packings): the boundaries themselves carry meaning, so size, position, shape and orientation are locked to the layout. Never adjust one cell by hand. Change them all together, through the algorithm, and encode extra attributes with color (`seq-*`, `div-*`) only.
- **Segment marks** (lines in a line chart): one drawn line connects many items. Treat each vertex as the item; the segment only shows sequence.

Munzner proposes renaming Bertin's "area" marks to *interlocking* and "point" marks to *unconstrained*, since every mark has some area. This system uses her names. See `MarkTypes`.

### 4. Respect channel dependencies

- Rectilinear and radial position cannot share one layer. Pick one.
- Size nests: volume uses up area, which uses up length. Once you encode area, length is no longer free. The reverse is not true.
- Length is only read accurately when the other dimension is fixed. Keep bar width constant (`bar-band`). A coxcomb fails here: its wedges widen as they lengthen, so area grows with the square of value. See `BarNotCoxcomb`.
- Aligned position is the most precise channel, and it needs a shared frame: a common baseline, `rule` axes and `grid` lines.

### 5. Design for the viewer's response, not only your intent

When two channels both vary (a wedge's angle and its area, a bubble's radius and its area), viewers read the stronger one, whatever you meant. Remove the conflict: fix one of them, or pick a mark where only one varies.

### 6. When one layer isn't enough, go beyond marks and channels

Before squeezing another attribute onto a crowded mark, use the larger design space:

- **Juxtapose** into small multiples with shared scales (`SmallMultiples`).
- **Superimpose** layers that use different channels, with `context` for the background layer.
- **Nest**: interlocking outer marks holding unconstrained inner units or glyphs (multi-level designs such as unit charts inside a treemap).

## Visual foundations

- **Color has jobs, not moods.** `cat-*` is for identity (unordered categories), `seq-*` for magnitude, `div-*` only where the attribute has a meaningful midpoint. Six hues at most (`max-hues`); past that, facet. The categorical set is color-blind safe and pairs blue with orange, not red with green.
- **Highlight with luminance.** Draw focus marks in `ink` or a `cat-*` hue and push everything else to `context`. Don't introduce a new hue to highlight.
- **Marks are square.** `radius-0` on every data mark. Rounded ends distort length and area. Rounding (`radius-sm`, `radius-md`) is for UI chrome only.
- **The frame stays quiet.** Axes in `rule`, gridlines in `grid`, ticks in `tick` (monospace, tabular). Data is the darkest thing on the page.
- **Titles state the finding.** `chart-title` is a sentence ("Admissions doubled after the merger"), `chart-subtitle` gives units and source. Label marks directly with `annotation` before reaching for a legend.

## Review checklist

1. Write the encoding spec: mark type, then each channel and its attribute.
2. Is each ordered attribute on a magnitude channel, and each category on an identity channel?
3. Is the most important attribute on the most effective free channel?
4. Did any new attribute land on a taken or unavailable channel?
5. Are the marks interlocking? If so, did anything change them one at a time?
6. Do any two channels conflict (angle and area, radius and area, length with varying width)?
7. Would small multiples, layering or nesting say it more clearly than one denser layer?
8. Does every text and mark color pass contrast in both themes?

## Using this system

Tokens are CSS custom properties (`var(--cat-1)`, `var(--space-4)`, `var(--font-mono)`), light and dark themes, light first. The `mark` family holds encoding geometry: point sizes, stroke widths, the fixed bar band. Components here are reference cards (encoding spec, channel ranking, mark types, a do/don't and small multiples) drawn in plain SVG; any charting library can follow them.
