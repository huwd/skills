---
name: huwd-house-style
description: >-
  Apply Huw Diprose's personal visual style: ink on blue-tinted paper, the
  system sans typeface, heavy rules for structure and a royal blue accent
  that means "you are here", in a reading density for articles and a tool
  density for apps, with light and dark modes. Provides drop-in CSS tokens and a
  Tailwind v4 theme. Use when working on huwdiprose.co.uk or `learn_hanzi`,
  or when a project says it uses this house style. Use interface-design
  for the general method and checks.
license: MIT
metadata:
  version: "0.1.0"
---

# Huw's house style

A design system for Huw's own projects, recognisably his across a reading
site and an app. It builds on interface-design, which supplies the method,
interaction rules and checks; this skill supplies the look.

The reference implementation is huwdiprose.co.uk. Its `/style/` page
shows every element in both themes; send other projects there to compare.

## Character

Ink on a cool, blue-tinted paper, set in the reader's system sans, with
heavy rules for structure and one colour that means one thing.

1. **Ink first.** Monochrome. Structure comes from type size, weight,
   space and rules, never from boxes, shadows or tints.
2. **One colour, one meaning.** Royal blue means "you are here": the
   current page and keyboard focus. It is never decoration.
3. **Underlines mark links.** Links are ink with a royal blue underline;
   visited links turn violet.
4. **Space is hierarchy.** More space before something new, less between
   things that belong together.
5. **Comfortable on a phone first.** Short lines, full-size text, a title
   that steps down, nothing fixed over the content.
6. **Visible focus everywhere.**

## Identity choices

| Choice | Value | Why |
| --- | --- | --- |
| Typeface | system sans stack | fast and native; self-host Inter if every device must match |
| Paper | `#f5f7fa` light, `#171a23` dark | the light paper is the dark one's partner, so both modes feel like one site |
| Accent | royal blue, `#2b4fb8` light, `#76cbff` dark | clearly distinct from GOV.UK blue `#1d70b8` |
| Accent's meaning | current page and keyboard focus | one meaning, so it never competes with links |
| Links | ink text, accent underline; visited violet `#7b3fa8` / `#d0a6ff` | quieter than coloured text, and the underline keeps every link visible |
| Titles | quiet, 32–44px, with a short heavy rule beneath | the rule is the motif |
| Corners | 3px | softer than GOV.UK's square inputs, never rounded cards |
| Dark mode | follows the reader's system setting | browsers cannot tell "chose light" from "never chose" |

Change this table and the tokens together.

## Apply it

1. Run interface-design's discovery step. If the project already has
   tokens, map them to the roles in `assets/tokens.css` rather than
   adding a second set.
2. Copy the tokens:
   - plain CSS: `assets/tokens.css`, loaded before other styles
   - Tailwind v4: `assets/tailwind-theme.css`, imported after
     `@import "tailwindcss"`, which maps the tokens to utilities
3. Put `reading` or `tool` on `<body>` (or a layout wrapper) to choose the
   density.
4. Replace hard-coded colours, sizes and spacing with tokens, then style
   the elements as below.
5. Run interface-design's checks, in both modes.

## Densities

| | Reading | Tool |
| --- | --- | --- |
| For | articles, notes, long pages | apps, dashboards, forms |
| Body | 17–19px, fluid; line height 1.6 | 16px; line height 1.5 |
| Between paragraphs | 1.25em | 1em |
| Title | 32–44px, fluid | 32px |
| Smallest text | 14px | 14px |

## Elements

- **Links:** ink text with a 2px `--link-underline`; hover turns the text
  `--link-hover`; `:visited` changes the underline to `--link-visited`.
  Navigation can drop the underline. Index lists may too, when titles
  must not reveal which items link: then `:visited` changes the text
  colour instead.
- **Where you are:** mark the current page with `aria-current="page"`, or
  the current section with `aria-current="true"`; style it bold, in
  `--current`, with a heavy underline.
- **Focus:** `outline: var(--focus-width) solid var(--focus)` with a 2px
  offset, on `:focus-visible`. Add a skip link that appears on focus.
- **Headings:** bold, sentence case. h2 about 1.5em and h3 about 1.2em in
  running text, so they differ clearly.
- **Rules:** 2px ink between major parts, the heavy rule for the motif,
  faint rules only where they carry no meaning.
- **Buttons:** 2px ink border, ink text, no fill; the primary button is
  filled ink with paper text; hover inverts. One primary per view.
- **Forms:** label above, short hint, "(optional)" not asterisks, error
  summary at the top.
- **Status:** plain text; mark only the exceptional state, with a word and
  a small ink or accent marker. Never a coloured pill, never uppercase.
- **Tables:** 2px ink rule under the header, faint row rules,
  `tabular-nums`, numbers aligned right; wide tables scroll in their own
  container.
- **Figures:** may break out of the text column; captions in secondary
  ink at 0.875em.

**Never:** shadows, gradients, rounded cards, cards inside cards,
uppercase letter-spaced labels, emoji in the interface, icons without
text, decorative animation, grey text below 4.5:1, text below 14px,
anything fixed over the reading area.

## Chinese text

For `learn_hanzi`, follow interface-design's Chinese text reference. The
tokens provide `--typeface-han` for interface text and `--typeface-han-teach`
(regular script) for characters being taught.
