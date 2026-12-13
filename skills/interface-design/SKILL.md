---
name: interface-design
description: >-
  Design, build and review web interfaces that are accessible, based on
  user research and free of generic AI styling. Follows the project's own
  design system first; where there is none, sets up named tokens for
  spacing, type, colour roles with dark mode, and focus before building
  screens. Applies evidence-based rules for forms, errors, buttons, links
  and status, and audits pages for common LLM interface smells. Use when
  building or restyling pages, components or a site's CSS, setting up
  design tokens or a theme, or reviewing a page's design, accessibility or
  "AI look". Not for back-end code or framework plumbing.
license: MIT
compatibility: >-
  scripts/contrast.py needs Python 3. Rendering pages to check them needs
  a browser or the project's dev server; without one, the skill reports
  that the result was not viewed.
metadata:
  version: "0.1.0"
---

# Interface design

Build interfaces whose every visual choice has a reason: to orient the
user, show state, or reduce effort. Without a design system to follow, a
model drifts to the average of its training data: purple gradients,
rounded cards, badges, Inter, uppercase labels. Banning those only moves
the average elsewhere. Ground each choice in the project, in user
research, or in an explicit decision instead.

## Principles

- **Repository first.** The project's tokens, components and guidelines
  win. Add to them; don't route around them.
- **Evidence over taste.** Prefer rules backed by research or WCAG. Say
  when the evidence is thin.
- **No default look.** This skill carries building blocks and rules, not
  a typeface, palette or style. Those come from the project or from the
  user.
- **Every flourish needs a motive.** If an element doesn't help the user
  understand where they are, what's happening or what to do next, remove
  it.
- **Accessibility is the floor.** WCAG 2.2 AA in light and dark modes,
  with a visible focus state on everything interactive.

## 1. Find the design system

Before writing markup or CSS, look for:

- an explicit pointer in `AGENTS.md`, `CLAUDE.md`, `CONTRIBUTING.md` or a
  README
- a named style the project uses, including a house-style skill; if one
  is installed and the project names it, follow it alongside this skill
- tokens: CSS custom properties on `:root`, a Tailwind config or v4
  `@theme`, Sass variables, theme files, design-token JSON
- components: a component directory, a UI library, Storybook, partials
- written guidance: `docs/design*`, a style guide, a brand page

Read what you find before deciding anything. Note gaps, such as no dark
values or no focus style, rather than silently filling them.

## 2. Set up the building blocks, if missing

Create tokens before screens, in one place, and use them everywhere.
[references/primitives.md](references/primitives.md) has the recommended
values and the evidence for each. At minimum:

- a named spacing scale with a small number of steps
- a type scale whose line heights share the spacing base, with body text
  of at least 16px (17–19px for reading)
- a line length of about 70 characters or fewer
- colour **roles**, each with a light and a dark value
- focus, border and rule widths, and a minimum target size

Identity choices belong to the user: **typeface, accent colour and what
the accent means**. Ask, offering two or three options suited to the
domain. Don't fall back to the common defaults. If the user won't
choose, use the system font stack and a monochrome palette, and say so.

## 3. Build

- Compose from tokens. A raw hex value, pixel size or one-off margin in a
  component is a gap in the tokens; add a token or use an existing one.
- Show hierarchy with space and type, not boxes. Use a container only
  when the grouping isn't clear without one.
- Follow the interaction rules in
  [references/interaction.md](references/interaction.md) for forms,
  validation, buttons, links, status, banners, images and icons.
- Write interface text from the user's side: their task, in plain words,
  sentence case. No implementation details, prompt wording or marketing
  verbs. For longer prose, follow technical-writing if it is available.
- Mark the language of non-English text with `lang`. For Chinese, read
  [references/chinese-text.md](references/chinese-text.md).

If the work draws on the GOV.UK Design System or another government
system, read [references/govuk-boundary.md](references/govuk-boundary.md).
Its research can be reused; its identity must not be.

## 4. Check

Run every check that applies, and report which ones could not run.

1. **Contrast** in both modes, for text, links, secondary text, borders
   that carry meaning, and focus:

   ```bash
   python3 scripts/contrast.py 111111 ffffff 555555 ffffff
   ```

   It prints the ratio for each foreground and background pair, and
   whether it meets 4.5:1 for text and 3:1 for non-text.
2. **Keyboard:** every interactive element is reachable and shows focus.
3. **Reflow:** at 320px wide and at 200% zoom, nothing overlaps and there
   is no horizontal scroll outside tables or code.
4. **Motion:** any animation has a purpose and respects
   `prefers-reduced-motion`.
5. **Smells:** audit against
   [references/smells.md](references/smells.md).
6. **Look at it.** Render the page in a browser or the project's dev
   server and look in both modes. If you can't, say the result was not
   viewed.

## Reviewing a page or codebase

When asked to review rather than change, don't edit. Gather evidence
with the checks above, then report findings ranked by user impact. Give
each one a location (`file:line` or the page and element), the evidence
(ratio, size, count), the rule or research behind it, and a focused fix.
Count repeated problems instead of listing every instance.

## Report

Say which design system or building blocks you used or created, which
identity choices are still open, what each check found, and anything you
did not view or could not check.

## Sources

The interaction rules and building blocks draw on the
[GOV.UK Design System](https://design-system.service.gov.uk/) (MIT
licence, Crown copyright) and its published research. The smell catalogue
adapts [LLM UI Smells](https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb),
which its author placed in the public domain.
