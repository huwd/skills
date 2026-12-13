# interface-design

An agent skill for designing, building and reviewing web interfaces. The
agent:

- finds and follows the project's own design system before writing markup
  or CSS
- where there is none, sets up named tokens for spacing, type, colour roles
  with dark values, focus and target sizes before building screens
- asks the user for identity choices (typeface, accent colour and its
  meaning) instead of falling back to common defaults
- applies interaction rules backed by published user research for forms,
  validation, buttons, links, status, banners, images and icons
- audits pages for common LLM interface smells
- checks contrast in both modes, keyboard focus, reflow and motion, and
  says when it could not view the result

It imposes no look of its own. For a ready-made style, pair it with a
house-style skill such as `huwd-house-style`.

## Files

- `SKILL.md`: the procedure
- `references/primitives.md`: spacing, type, layout, colour roles, dark
  mode, measurements and focus
- `references/interaction.md`: evidence-based interaction rules
- `references/smells.md`: the smell catalogue and a code scan
- `references/govuk-boundary.md`: using GOV.UK research without its
  identity
- `references/chinese-text.md`: Chinese text in interfaces
- `scripts/contrast.py`: WCAG contrast ratios for colour pairs

## Requirements

Python 3 for `scripts/contrast.py`. Viewing the result needs a browser or
the project's dev server.

## Provenance

The interaction rules and building blocks draw on the
[GOV.UK Design System](https://design-system.service.gov.uk/) and its
published research. GOV.UK Frontend is MIT licensed, © Crown copyright
(Government Digital Service); this skill copies no code from it. The smell
catalogue adapts
[LLM UI Smells](https://gist.github.com/birep/bb865b2799d3f86d55fde62d7911afbb),
placed in the public domain by its author.
