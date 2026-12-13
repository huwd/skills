---
name: huwd-house-style
description: >-
  Apply Huw Diprose's personal visual style: monochrome ink on paper, one
  clear sans typeface, heavy rules for structure and a single accent with
  a single job, in a reading density for articles and a tool density for
  apps, with light and dark modes. Provides drop-in CSS tokens and a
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

**Status: draft.** The identity choices below are still being decided by
trying them on huwdiprose.co.uk. Check `assets/tokens.css` for the
current values before relying on any of them.

## Character

Black ink on paper, set in a clear sans, with heavy rules for structure
and one colour that means one thing.

1. **Ink first.** Monochrome. Structure comes from type size, weight,
   space and rules, never from boxes, shadows or tints.
2. **One colour, one job.** A single accent with a single meaning.
3. **Underlines mark links.** Links are text-coloured and underlined.
4. **Space is hierarchy.** More space before something new, less between
   things that belong together.
5. **Comfortable on a phone first.** Short lines, full-size text, a title
   that steps down, nothing fixed over the content.
6. **Visible focus everywhere.**

## Identity choices

| Choice | Current value | Status |
| --- | --- | --- |
| Typeface | system sans stack | open: candidates Atkinson Hyperlegible Next, IBM Plex Sans |
| Accent | seal red | open: candidates ochre, teal, plum |
| Accent's job | focus ring | open |
| Motif | short heavy rule under titles and at section starts | open |
| Corners | square | open: square plus 2px black inputs resembles GOV.UK |

Update this table and the tokens together when a choice is made.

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
| Title | 36–64px, fluid; tight leading | 32px |
| Smallest text | 14px | 14px |

## Elements

- **Links:** ink, underlined, thicker underline on hover. Navigation can
  drop the underline; mark the current page with `aria-current="page"`.
- **Focus:** `outline: var(--focus-width) solid var(--focus)` with a 2px
  offset, on `:focus-visible`.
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
