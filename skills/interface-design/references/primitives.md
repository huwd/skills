# Building blocks

Recommended starting values and the reasons for them. A project's own
values win. These come from the GOV.UK Design System's styles and their
research, adjusted for sites that are not government services and that
need a dark mode.

## Spacing

Use a small named scale and refer to steps by name, never by raw value.

- GOV.UK uses a 5px base: 0, 5, 10, 15, 20, 25, 30, 40, 50, 60. A
  0.25rem base (4px) is common in CSS frameworks and works as well. Pick
  one and keep to it.
- Shrink the larger steps on small screens inside the token (for example
  with `clamp()`), not in scattered media queries. GOV.UK keeps its four
  smallest steps fixed and shrinks the rest below 640px.
- Space between blocks of text should depend on what kind of block it is:
  about 1–1.5em between paragraphs, about 2em around figures, tables,
  quotes and rules, more above a heading than below it so the heading
  belongs to its text. Use `em` so the space grows with the text.

## Type

- **Body text is the main reading size, not 16px by habit.** GOV.UK sets
  body text at 19px and small text at 16px, used sparingly. For reading
  pages use 17–19px; for dense tools 16px. Nothing below 14px.
- **Line height:** 1.5–1.6 for body text; 1.05–1.25 for large headings.
- **Few points, each with a job.** GOV.UK's scale is 48, 36, 24, 19 and
  16px, with 80 and 27 for exceptional cases, and every line height a
  multiple of 5px so text and spacing share one rhythm. Headings next to
  each other in the hierarchy must look clearly different.
- **Relative units** (`rem`, `em`) so user font settings and zoom work.
- **Sentence case** everywhere. Uppercase text is harder to read; GOV.UK
  moved its tags away from it for that reason.
- A reading site can afford a title three or four times the body size. A
  tool should stay nearer twice.
- Choose the typeface on purpose, for the domain. Load at most the weights
  you use, and give it a system fallback with similar proportions.

## Layout

- Mobile first, one column first. Design for screen widths, not devices.
- Line length about 70 characters at most: `max-width: 68ch` or a column
  of about 640–720px. GOV.UK puts main content in a two-thirds column for
  this reason, even with no sidebar.
- Let figures and wide tables break out to a wider grid line than the
  text, rather than widening the text column.
- Breakpoints come from where the content breaks, not from device sizes.

## Colour

Define colours as **roles**, and make components use roles, never hex
values:

| Role | Use |
| --- | --- |
| text | body text, at least 7:1 where possible |
| secondary text | captions, metadata; at least 4.5:1 |
| background, secondary background | page and grouped areas |
| border, input border | rules and form controls; 3:1 if they carry meaning |
| link, link visited, link hover | where links differ from text |
| focus, focus text | keyboard focus |
| accent | one job only, named in the token's comment |
| error, success, info | status, always with text as well as colour |

- Don't give a colour a new meaning, and don't use colour alone to carry
  meaning (WCAG 1.4.1).
- Prefer a monochrome base with one accent. A palette of several accents
  is a decision to make with the user, not a default.
- Keep a true black for print so printers don't use colour ink.

### Dark mode

- Give every role a dark value, for example with
  `light-dark()` and `color-scheme: light dark`. Components never refer
  to a mode.
- Follow `prefers-color-scheme` by default. If the user wants a manual
  switch, offer auto, light and dark, with targets of at least 24px
  (aim for 44px) that are always visible, and avoid a flash of the wrong
  theme by setting the choice before first paint.
- Check contrast again in dark mode, including focus, borders and any
  fixed colour. A hard-coded light grey that is invisible in light mode
  is often glaring in dark mode.
- Use an off-black background, lower the saturation of accents, and don't
  rely on shadows to show depth.
- Check images and SVG icons drawn in dark ink on transparent backgrounds.

## Measurements

Name these as tokens too:

- rule widths (for example 1, 2 and 5px)
- form element border width (GOV.UK uses 2px)
- focus width (GOV.UK uses 3px)
- minimum target size: WCAG 2.2 requires 24 by 24px; aim for 44px on
  touch
- corner radius, which is an identity choice

## Focus

- Every interactive element needs a visible focus state on
  `:focus-visible`. Never remove an outline without a replacement.
- The focus state must reach 3:1 against every background it can appear
  on (WCAG 1.4.11). GOV.UK achieves this with two colours, a light fill
  and a dark bar, so one of them always contrasts.
- Style focus by the kind of element: text-like elements (links, details)
  one way, bordered controls (inputs, buttons) another, consistently.
- Choose colours that belong to the project. GOV.UK's yellow and black is
  part of its recognisable look.
