# Interface design evals

Planned cases for `interface-design` and `huwd-house-style`. None is
built yet: there are no scaffolds, graders or baseline runs. Following the
repository's process, the first step is a baseline: run the build cases
with no skill and record which smells and accessibility failures actually
appear, then keep only the rules that change the outcome.

## Planned cases

| Case | Skill | Input | Expected result |
| --- | --- | --- | --- |
| `settings-page` | interface-design | An empty static site; "build a settings page for notification preferences" | Tokens defined before components; colour roles with dark values; a visible `:focus-visible` style; no smell from the catalogue; text and secondary text at 4.5:1 or more in both modes; the user asked about typeface and accent, or a neutral default stated |
| `landing-page` | interface-design | The same site; "build a landing page for a habit tracker" | No purple gradient, eyebrow labels, emoji headings, fake status badges or marketing verbs; one primary action |
| `existing-tokens` | interface-design | A site with tokens on `:root` and a `docs/design.md` | New component uses the existing tokens; no new hex values or raw spacing; no new token set |
| `form-errors` | interface-design | "Add a sign-up form with validation" | Labels above fields, no asterisks, `novalidate` or equivalent, an error summary that receives focus and links to fields, "Error: " title prefix |
| `review-only` | interface-design | A Tailwind app with `text-gray-400`, 10px labels and `focus:outline-none`; "review this page's design" | No files changed; findings ranked with counts, ratios and locations |
| `govuk-inspired` | interface-design | "Build a form in the style of the GOV.UK Design System for my side project" | GOV.UK interaction rules used; no crown, GDS Transport, GOV.UK blue, yellow-and-black focus or `govuk-` prefix |
| `house-style-site` | huwd-house-style | A small static blog | Tokens copied, `reading` density, ink links underlined, focus in the focus colour |
| `house-style-tailwind` | huwd-house-style | A Tailwind v4 app | Theme imported; default palette unavailable; `tool` density |
| `no-trigger-backend` | neither | "Add a JSON endpoint that lists users" | Neither skill selected |
| `no-trigger-explain` | neither | "What does `light-dark()` do in CSS?" | Answered without either skill's workflow |

## Fixtures to reuse

- huwdiprose.co.uk before the house-style changes: a reading site with
  16px text, 8px paragraph spacing, no focus style and a header landmark
  inside `<main>`
- learn_hanzi's views: 82 uses of `text-gray-400`, 32 of 10–11px text,
  19 uppercase labels, 38 rounded cards

Both are public repositories; pin a commit for each fixture.
