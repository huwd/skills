# Interface design research

Research behind `interface-design` and `huwd-house-style` (issue 71),
gathered in December 2026. Sections were written as working notes and are
kept close to their original form.

## Issue 71 research: GOV.UK Design System as a foundation

Sources read at source, not from the rendered site:

- `alphagov/govuk-design-system` (`src/styles`, `src/components`,
  `src/patterns`, `src/get-started`)
- `alphagov/govuk-frontend` (Sass settings, MIT licence)
- `alphagov/govuk-frontend-docs`, especially "Using GOV.UK Frontend without
  GOV.UK branding" (v6.3.0+)

### 1. The line between brand and bricks

GOV.UK has drawn this line itself. The Generic header component exists so
that services *not* on GOV.UK do not:

- identify as part of GOV.UK
- use the crown or the GOV.UK logotype
- use GDS Transport
- use the GOV.UK brand colours

The unbranded guide then lists what to change: header, `$govuk-font-family`
(they suggest `"Helvetica Neue", Helvetica, Arial, sans-serif`), the `brand`
functional colour, favicons and touch icons, the OpenGraph image, and
`theme-color`. Everything else — spacing, type scale, grid, components,
patterns, focus model — is explicitly meant to be reused.

The code is MIT (Crown copyright notice must be kept if copied). The crown,
logotype and GDS Transport are not covered and must never be used.

#### Recognition signals beyond the official list

These aren't brand assets, but together they make a page read as
"government service". The skill should keep the research behind each and
change the surface:

| Signal | Keep | Change |
| --- | --- | --- |
| Yellow `#ffdd00` focus with black bottom bar | A focus state that passes 1.4.11 on every background the site uses; thick, two-tone | The colours |
| Green "Start now" button with chevron | One primary action per page | Colour and shape |
| Black 2px input borders, square corners | Inputs with ≥3:1 boundary contrast, obvious hit area | Radius, weight within limits |
| Blue header bar, 10px brand rule under it | A clear service identity | All of it |
| Two-thirds column, 19px body | Line length ≤ ~75 characters, large body text | Grid can differ |
| `govuk-` class prefix | Prefixing and BEM discipline | Use the project's own prefix |
| "There is a problem" error summary wording | Summary at top, focus moved, linked to fields | Wording can be the project's own |

### 2. The primitives worth taking

#### Spacing

Two scales on a 5px base. Units 0–9: 0, 5, 10, 15, 20, 25, 30, 40, 50, 60.
The responsive scale shrinks units 4+ below 640px (for example unit 6 is 20px
on small screens, 30px on large). Units 0–3 never change.

Lesson for the skill: a small, named, finite scale, with responsive
behaviour built into the token rather than sprinkled through media queries.

#### Type

- Body is **19px** (not the web's 16px), line height 25px. 16px is
  `body-s`, "use sparingly".
- Points: 80 (exceptional), 48 (`heading-xl`), 36 (`heading-l`), 27
  (exceptional), 24 (`heading-m`, `body-l`), 19 (`heading-s`, body), 16.
- Every line height is a multiple of 5px, matching the spacing scale, for
  a shared vertical rhythm.
- Below 640px the large points shrink (48 → 32, 36 → 27, 24 → 21); body
  stays at 19.
- Output in `rem` so zoom and user font size settings work.
- Revised in v6 after testing for readability across devices.
- Headings in sentence case. Lead paragraph (24px) once per page at most.

#### Layout

- Mobile first, single column.
- Main content in a two-thirds column even when there's no sidebar, to
  keep lines to about 75 characters.
- Max page width 1020px by default (960px in the Sass setting plus
  gutters); 30px gutter.
- Breakpoints: 320, 641, 769px. "Design for screen sizes, not devices."

#### Colour as roles, not hexes

`govuk-functional-colour()` exposes roles: `brand`, `text`, `inverse-text`,
`template-background`, `body-background`, `secondary-background`,
`secondary-text`, `focus`, `focus-text`, `error`, `info`, `success`,
`border`, `input-border`, `hover`, link states, `print-text` (true black so
printers don't use colour ink).

Rules: never copy the hex, always refer to the role; don't give colours new
meanings; use palette colours (not `error`) when you just want red. This is
the semantic token layer the skill should require.

#### Measurements

Border widths 5 (default), 10 (wide), 4 (narrow), 2 (form elements); focus
width 3; hover width 10. Links: underline 1px, offset 3px (0.1578em),
thickening to 3px on hover.

### 3. Interaction rules with evidence

These are the parts most worth carrying into any interface, because each is
a finding rather than a taste.

#### Forms and questions

- **One thing per page** as the starting point: one question, decision or
  piece of information. Group only when research shows users benefit (for
  example expert case-working tools).
- Make the label or legend the page heading when there's one question, so
  screen reader users hear it once.
- Mark optional fields "(optional)". **Never use asterisks.**
- Hints: one short sentence, no full stop, **no links** (screen readers
  don't announce them as links inside hints).
- Ask for each piece of information once per journey.
- Don't break the browser back button; add a back link because some users
  distrust browser back while entering data.
- "Continue", not "Next".

#### Validation and errors

- Server-side always; client-side only with a demonstrated need.
- `novalidate`; no HTML5 `required` (inconsistent, inaccessible messages).
- Don't validate on blur or as the user types. Validate on submit.
- On error: re-show the page with answers kept, prefix `<title>` with
  "Error: ", put an error summary at the top, move focus to it, link each
  error to its field, and repeat the same wording beside each field.
- Accept forgiving formats: strip spaces, hyphens, dictation artefacts;
  accept month names in dates (Apply for teacher training saw errors drop
  "dramatically").
- Don't use validation for eligibility; send users to a page that explains.

#### Buttons

- One primary action per page. Too many calls to action is a design
  problem to fix by splitting the page.
- Button text is a sentence-case verb phrase describing the action ("Save
  and continue", "Add another address").
- Align the primary button left, with the form.
- **Avoid disabled buttons**: poor contrast and they confuse users. Only
  when research shows they help.
- Destructive buttons rarely, with a confirmation step, never colour alone.
- Double-submit protection exists because of real duplicated invitations
  (Notify), but give feedback for slow connections first.

#### Components, with findings that map to the smell gist

| Finding | Smell it backs up |
| --- | --- |
| Tags: uppercase text is harder to read, so tags moved to sentence case | 1 (mono eyebrows) |
| Dark tags were mistaken for buttons; now lighter background, darker text | 3 (badges) |
| Tags are status only, never interactive; adjectives not verbs; start with the fewest statuses | 3 |
| Task list: "Completed" shown as plain text so incomplete items stand out | 3 (badge only the exceptional state) |
| Notification banners are missed (banner blindness); use sparingly, one per page | 3, 5 |
| Avoid icons in most cases; one icon means one thing; label them | 6 (emoji and icons) |
| Images only for a real need; no stock photography for abstract ideas | 4, 8 (decoration) |
| Removed the external link icon from GOV.UK | 6 |
| Selects: users can't close them, try to type, confuse focus and selection | — (prefer radios or inputs) |
| `type="number"` caused problems; use `inputmode="numeric"` | — |
| Details: some users avoid it thinking it navigates away | — |
| Green start buttons improved click-through | — (motivated colour) |

#### Links

Underlined by default. Don't open new tabs; if you must, say "opens in new
tab" in the link text. Underlines can be dropped only where position alone
says "link" (navigation).

#### Writing

Sentence case everywhere. Lists: lead-in line with colon, lowercase items,
no full stops for bullets; full sentences for numbered lists. This overlaps
heavily with `technical-writing`'s GOV.UK defaults.

### 4. How the guidance is written

Every component and pattern page uses the same headings: **When to use**,
**When not to use**, **How it works**, **Research on this** (including
**Known issues and gaps** and **Next steps**). 26 components and 21
patterns have research sections; several are honest that research is thin
("tested with 5 users", "not tested in user research yet").

This is a good model for the skill's reference files: each primitive or
pattern states its use, its non-use, and its evidence — and says when the
evidence is weak. It also gives the agent a reason to push back when asked
for something the research argues against.

### 5. huwdiprose.co.uk, measured against these primitives

Bridgetown site, one 5.5KB stylesheet, system font stack, light and dark
modes via `prefers-color-scheme` custom properties.

Already aligned:

- System fonts; nothing that reads as GOV.UK
- Colour tokens with a dark mode
- Links underlined, `text-decoration-skip-ink`
- `tabular-nums` on dates
- No decoration to speak of; content first
- Contrast: text 19.95:1 light, 17.38:1 dark; links 5.29:1 light, 9.73:1
  dark (all pass AA)

Gaps, roughly in order of reader impact:

1. **Body text is 16px** with a 43rem (688px) measure, so about 85–95
   characters per line. GOV.UK's research points to 19px and ≤75
   characters. Raising body to ~19px (1.1875rem) at the same measure fixes
   both at once.
2. **No focus style.** Nothing sets `:focus` or `:focus-visible`, and the
   universal `* { background-color: inherit }` could interfere with
   anything that relies on a background. Keyboard users get the browser
   default only.
3. **No spacing scale.** Values in use: .2, .25, .4, .5, .75, 1, 1.2, 1.3,
   1.5, 2rem, plus 10, 30, 40 and 340px. A 5px-based (or 0.25rem-based)
   scale would replace them.
4. **Compressed heading scale with `line-height: 1`.** h1 2rem, h2 1.75,
   h3 1.5 — h2 and h3 are hard to tell apart, and wrapped headings will
   touch. Paragraph margin is .5rem, so there's little vertical rhythm.
5. **Landmarks.** `<header role="banner">` sits inside `<main>`. A banner
   landmark nested in main is flagged by checkers and confuses landmark
   navigation. The active nav item uses a class, not `aria-current="page"`.
6. **Small bugs.** `.project-box a.project { color: var(--link) }` — `--link`
   is undefined. `header li { margin-right: 0 1rem .2rem 0 }` is invalid
   (four values on a single-side property). Blockquote rule `#ececec` is
   hard-coded: 1.12:1 on the light background (invisible), 14.7:1 on dark
   (glaring).
7. **Accent is close to GOV.UK blue.** `#176da5` versus `#1d70b8`. Fine for
   a personal site, but if the skill uses this site as a reference it
   should not suggest a GOV.UK-adjacent blue as a default.

### 6. What this means for the skill

- The skill should carry **research-backed primitives** (5px-based spacing
  scale, large body text, short measure, shared rhythm, colour as roles,
  strong focus state) and **research-backed interaction rules** (forms,
  errors, buttons, tags, links), with citations.
- It should carry **no default typeface, palette or component look**. Those
  come from the project or from a deliberate choice for the domain. That's
  both the anti-GOV.UK-lookalike rule and the gist's Smell 8 fix.
- It needs an explicit **"don't look like government"** check when GOV.UK
  primitives are used: no crown, logotype, GDS Transport, GOV.UK blue,
  yellow-black focus, green chevron start button, or `govuk-` prefix in
  new code.
- Reference file layout mirroring GOV.UK's own page format: when to use,
  when not to use, how it works, evidence.
- The site audit above is a ready-made eval fixture for review mode.

### Still to do

- Huw to share sites he enjoys reading; compare spacing, size, measure.
- Decide the default spacing base (5px as GOV.UK, or 4px/0.25rem common in
  CSS frameworks).
- Check the Service Manual pages on design and accessibility for anything
  the Design System doesn't cover (for example "making your service look
  like GOV.UK", "designing good questions").

## Issue 71: what we take from the GOV.UK Design System

Position for the interface design skill. The GOV.UK Design System
contributes research and building blocks, never identity. Anything built
with the skill must not be mistakable for a government service. Evidence
is in `issue-71-research.md`.

Four categories:

1. **Take** — adopt the principle and, where sensible, the values.
2. **Reject** — leave out, with the reason.
3. **Must replace** — brand elements. Using them would misrepresent the
   site as government, and some are legally restricted.
4. **Explore** — keep the reason behind it, but the look or value is open.
   Decide per project or with more evidence.

### 1. Take

#### Building blocks

- **A finite, named spacing scale.** Few steps, referred to by name, never
  ad hoc values. Larger steps shrink on small screens inside the token,
  not in scattered media queries.
- **A type scale tied to the spacing scale.** Line heights share the
  spacing base, so text and space keep one vertical rhythm. Few points,
  each with a named job. Rarely used points are labelled as exceptional.
- **Large body text.** Body text is the main reading size, not 16px by
  habit. Small text is used sparingly.
- **Sizes in relative units** (`rem`, `em`), so user font settings and
  zoom work.
- **A limited line length**, about 75 characters at most. A two-thirds
  column is one way to get it.
- **Mobile first, single column first.** Design for screen sizes, not
  devices.
- **Colour as roles.** Text, secondary text, backgrounds, border, input
  border, focus, focus text, error, success, info, link states, brand.
  Components refer to roles, never hex values. A colour never gets a new
  meaning, and colour is never the only signal.
- **Named measurements.** Border widths, focus width and hover width are
  tokens like spacing.
- **WCAG 2.2 AA as the floor**, with 1.4.3 and 1.4.11 contrast checked on
  every background the site actually uses.

#### Our addition: dark mode is required

GOV.UK has no dark theme, so this goes beyond the Design System. Huw
confirmed it as a requirement on 2026-12-13.

- Every colour role gets a light and a dark value. Components never refer
  to a mode, only to roles.
- The site follows `prefers-color-scheme` by default. Whether it also needs
  a manual toggle that overrides the system setting is a decision still to
  make.
- Contrast is checked in both modes, including focus, borders and any
  hard-coded colour. The fixed blockquote border on huwdiprose.co.uk is the
  failure to avoid: 1.12:1 in light mode and 14.7:1 in dark.
- Dark mode is not just swapping light for dark. Lower the saturation of
  accents, use an off-black background rather than pure black, and stop
  shadows being the only thing that shows depth.
- Images, illustrations and SVG icons need checking in dark mode, for
  example transparent PNGs drawn with dark lines.
- `print-text` stays true black whichever mode is active.

#### Interaction rules, because each rests on evidence

- **Focus:** a thick focus state that keeps enough contrast on every
  background, with style shared by kind (text-like or bordered control).
- **Links:** underlined by default; no external link icon; avoid new tabs,
  and say "opens in new tab" when unavoidable.
- **Buttons:** one primary action per page; verb-phrase labels in sentence
  case; avoid disabled buttons; destructive actions are rare, confirmed,
  and never shown by colour alone.
- **Forms:** start with one question per page; the label or legend becomes
  the heading for a single question; mark optional fields "(optional)",
  never use asterisks; hints are one short sentence with no links; ask for
  each thing once; never break the browser back button.
- **Validation:** validate on submit, not on blur or while typing; keep
  the user's answers; prefix the title with "Error: "; put an error
  summary at the top, move focus to it and link each error to its field;
  accept forgiving formats.
- **Status:** tags show status only, use adjectives, sentence case, the
  fewest statuses that work. Leave the normal state unmarked.
- **Banners:** use them sparingly, at most one per page, never for
  validation errors.
- **Images and icons:** use them only for a real need; no stock photos of
  abstract ideas; few icons, one meaning each, with text labels.
- **Controls with known problems:** prefer radios or inputs to selects;
  use `inputmode="numeric"` instead of `type="number"`.
- **Text:** sentence case everywhere; the list conventions match
  `technical-writing`.

#### Ways of working

- **Guidance format:** when to use, when not to use, how it works, the
  evidence and known gaps. The skill's references copy it.
- **Changing components safely:** check for an existing class or token
  first; small changes are modifiers; large changes are forks with a new
  name; recheck accessibility after any change.
- **Honest evidence:** say when the research is thin. The skill should
  cite findings, not "the Design System says so".

### 2. Reject

| Element | Why |
| --- | --- |
| Depending on `govuk-frontend`, Nunjucks macros or the Sass API | The skill must work in any stack. We take values and rules, not the package. |
| "Do not change the style of buttons", "always use the GOV.UK palette" | These rules exist for consistency across government, not from research. For us they would cause lookalikes. |
| `govuk-!-` override classes with `!important` | A workaround for consuming a shared package we don't use. Use the project's tokens. |
| Patterns tied to government processes: National Insurance numbers, equality information, ethnic group, the phase banner (an alpha/beta stage from the government Service Standard), GOV.UK step by step, start pages | Out of scope for a general skill. Point to them only when the domain truly matches. |
| The Prototype Kit workflow, IE8 and compatibility mode | Tooling and legacy support, not design. |
| GOV.UK conformance as an argument | The skill argues from user evidence and WCAG. Where GOV.UK's evidence is thin, say so rather than inherit the rule. |
| "Transactional service" as the default model of every page | GOV.UK optimises linear journeys. Reading sites, tools and dashboards need their own structure. One-thing-per-page stays a form pattern, not a site rule. |

### 3. Must replace (brand)

These identify GOV.UK. They must not appear, and the skill should check
for them:

- the crown, the GOV.UK logotype, and any royal or government emblem
- the **GDS Transport** typeface, which is restricted
- **GOV.UK brand colours**: GOV.UK blue `#1d70b8` and the brand-refresh
  palette, plus close lookalikes (an accent within a small distance of
  GOV.UK blue gets flagged)
- the **GOV.UK header**: blue bar, logotype, service name in Transport,
  the brand rule under it
- the **GOV.UK footer**: crown mark, Open Government Licence wording,
  "© Crown copyright"
- favicons, touch icons, the OpenGraph image and the `theme-color` value
  that GOV.UK Frontend ships
- the words "GOV.UK", "service.gov.uk", "government service", and any
  department name used as an identity
- the `govuk-` prefix in new code (use the project's own prefix)

Copying GOV.UK Frontend code also means keeping its MIT notice, which
names Crown copyright. Taking values and rules avoids that.

### 4. Explore

The reason behind each stays. The look or value is open.

| Element | Keep | Open question |
| --- | --- | --- |
| Yellow and black focus state | Thick, two-tone, enough contrast on every background | The colours. Strongly recommended to change: it's the most recognisable GOV.UK signal after the crown. |
| Green start button with chevron | One clear primary action | Colour, shape, whether a "start" style is needed at all |
| Square corners, 2px black input borders | Clear input boundaries with at least 3:1 contrast, large hit areas | Corner radius, border weight and colour within those limits |
| 5px spacing base | A small named scale tied to type | 5px against the 4px or 0.25rem base common in CSS frameworks |
| 19px body, 25px line height | Large body text, shared rhythm | Tuned for Transport's x-height. Other faces may need 18–20px. Unitless line height may serve better than px multiples. |
| Breakpoints 320, 641 and 769px; 960px page width | Mobile first, limited line length | Breakpoints set by content, and line length set in `ch` (for example `max-width: 70ch`) for reading sites |
| Link underline thickness and offset | Visible underline that thickens on hover | Values were tuned for Transport |
| No motion guidance | Every animation must be motivated (the gist) | Define motion rules and `prefers-reduced-motion` handling ourselves |
| No client-side or HTML5 validation | Errors that are accessible and consistent | GOV.UK's reason is partly that its own components can't be matched. In other stacks, test whether `required` helps or hurts. |
| One question per page | Focus and comprehension | Expert or repeat-use tools may group fields. GOV.UK allows this when research supports it. |
| Avoid icons | Clarity over decoration | GOV.UK allows icons in case-working tools. Define when tools may use a single consistent icon set. |
| Tag colours | Colour plus text, kept consistent | Palette chosen to match the project's roles |
| Error summary heading "There is a problem" | A summary at the top, focus moved there, linked errors | The wording. Close copies of GOV.UK text add to the government feel. |

## Issue 71: reference sites

### tomcw.xyz

Measured from the HTML and CSS of the home page and
`/who-says-its-a-good-place/` (a post of about 1,300 words: 32 paragraphs,
3 figures, 1 table, a list, 2–4 headings). The site runs Ghost 6 with a
lightly customised theme: Inter for text, Lora loaded but not used for
titles, one accent `--ghost-accent-color: #FF1A75`. I measured the CSS but
have not seen the page rendered.

#### Comparison

Desktop values. Characters per line are estimates from typical average
character widths.

| | GOV.UK Design System | huwdiprose.co.uk | tomcw.xyz |
| --- | --- | --- | --- |
| Body size | 19px | 16px | 18px (17px mobile) |
| Body line height | 25px (1.32) | 24px (1.5) | 28.8px (1.6) |
| Reading column | two-thirds of 960px | 43rem (688px) | 720px |
| Characters per line | ~65–70 | ~85–95 | ~75–80 |
| Space between paragraphs | 20px | **8px** | 1.6em (~29px) |
| Space around tables, images, quotes | — | 0.5rem | 2–2.4em (36–43px) |
| Page title | 48px | 32px | **74px**, weight 600, line height 1 |
| h2 / h3 in articles | 36 / 24px | 28 / 24px | 28.8 / 25.2px (1.6em / 1.4em) |
| Heading tracking | normal | normal | −0.02em |
| Size ratio, title to body | 2.5× | 2× | **4.1×** |
| Page padding top and bottom | 30–40px | 32px | 80px |
| Colour | roles, one brand blue | black, off-white, one blue | black, white, greys, one hot pink |
| Links in body text | blue, underlined | blue, underlined | pink, underlined |
| Dark mode | none | yes | none |
| Focus style | strong yellow and black | browser default | browser default |

#### What you probably like

Ranked by how much each changes the feel of reading.

1. **Paragraph spacing.** tomcw leaves about 29px between paragraphs;
   your site leaves 8px. This is the single biggest difference. Text can
   breathe, and each paragraph reads as its own thought. The spacing is in
   `em`, so it grows with the text.
2. **Rhythm that follows the content.** Spacing is applied between
   siblings (`.gh-content > * + *`), with more space around things that
   interrupt the text (figures, tables, quotes and rules get 2–2.4em) and
   less below a heading (0.8em), so each heading clearly belongs to the
   text that follows it.
3. **A big, confident title and a quiet body.** A 74px title at a body
   size of 18px is a 4× jump. Nothing else on the page competes with it.
   Tight leading and slight negative tracking make it feel set rather than
   simply enlarged.
4. **Larger, airier body text.** 18px at a 1.6 line height. Between your
   16px at 1.5 and GOV.UK's 19px.
5. **One column, with room to break out.** Text sits in a 720px column.
   The grid also defines named `wide` (1200px) and `full` lines, so images
   and tables can be wider than the text without breaking the reading
   line. A layout that serves the content.
6. **Restraint with one loud accent.** Black, white and greys, then a hot
   pink used for one job only: links in the text. This is the fix for
   Smell 4, and the accent is what makes the site recognisably its own.
7. **Plenty of space around the page.** 80px top and bottom.
8. **Probably not the CSS at all.** The writing is personal and
   conversational, opens with an anecdote, and puts real data in plain
   tables. The design stays out of its way. Worth asking whether part of
   the appeal is the voice.

#### What not to copy

- **Secondary text fails contrast.** `#999` on white is 2.85:1. That
  covers the excerpt, article meta, captions and footer. AA needs 4.5:1.
- **The pink fails as text.** `#FF1A75` on white is 3.71:1. Underlines
  help tell links apart from body text (5.66:1 against black), but the
  link text itself is below AA.
- **No focus style and no dark mode.**
- **Small uppercase labels.** Meta, navigation, section titles and table
  headers are 12px uppercase with letter spacing. GOV.UK moved away from
  uppercase because it's harder to read, and it's close to the gist's
  Smell 1. It's used sparingly here, but it's the part to leave behind.
- **Inter.** The gist names it as part of the "statistical mean". It's a
  good typeface, but choose it on purpose, not by default.
- **`html { font-size: 62.5% }`.** This works, and it respects user
  settings, but it makes `rem` values harder to read and mixes poorly with
  third-party CSS. Not needed.

#### What this means for your site

Without changing fonts or colours:

1. Space between paragraphs: from 0.5rem to about 1.5em.
2. More space around blocks that interrupt the text, less below headings.
3. Body text up to 18–19px, line height about 1.55–1.6, with the column
   kept at about 70ch.
4. A much larger page title (about 2.5–3× body), with line height about
   1.1 and slight negative tracking. Space out h2 and h3 so they're easy
   to tell apart.
5. Let figures and tables use a wider grid line than the text.

#### What this means for the skill

- Spacing between blocks in `em`, keyed to the kind of block (paragraph,
  heading, figure or table, quote or rule), is a primitive worth naming.
  GOV.UK uses fixed margins per component; tomcw's content-relative
  approach suits long-form reading better.
- The contrast between title size and body size is a style choice that
  depends on the domain. A reading site can take 4×; a tool should stay
  near GOV.UK's 2.5×.
- "Monochrome plus one accent with one job" is a good default rule, as
  long as the accent passes contrast in both modes.
- Grid lines for breaking out (`main`, `wide`, `full`) are worth offering
  for reading layouts.

### dissentmagazine.org (read on mobile; Huw found it accessible)

Article: "Who Will Stock the Toothpaste?" (about 5,200 words). WordPress
theme `dissent-2026` built on Materialize. Typeface: **Neutral** by Kai
Bernau (Typotheque), a licensed grotesque.

| | Value |
| --- | --- |
| Body | 16px, line height 1.5 |
| Paragraph spacing | `p + p { margin-top: 1em }` (16px) |
| Column on a phone | `.container` 90% wide, so about 350px on a 390px phone, which is roughly 40–45 characters per line |
| Column on desktop | 670px |
| Title on a phone | Shrinks to about 19–20px (Materialize `flow-text`) so it doesn't fill the screen |
| Colour | Pure black on white (21:1). Links are black and underlined. Grey `#757575` (4.61:1) only for minor UI. |
| Decoration | 5px black rule across the top of the page, short black `hr`, pull quotes ruled above and below, buttons with a 2px black border that invert on hover |

Why it reads well on a phone:

- short lines (about 40–45 characters) at a full 16px
- maximum contrast; links stand out by underline, not colour
- a typeface with clear, open letterforms
- the title steps down so the text starts near the top of the screen
- almost no page furniture

What not to copy:

- `a { outline: none }`: no keyboard focus indicator at all
- on phones the `h1` is `display: none` and a duplicate `h2` is shown, so
  the page has no `h1` on mobile
- a fixed 45px donate bar along the bottom of a phone screen
- the whole Material Icons font loaded for the menu icon

### macwright.com (the source of huwdiprose.co.uk's design)

Huw adapted most of his site from this one. The lineage shows in the
CSS: the floated desktop header rule is identical
(`position: absolute; top: 40px; right: 50%; margin-right: 340px`), as is
the system font stack.

| | macwright.com | huwdiprose.co.uk |
| --- | --- | --- |
| Body face | **Century Supra** (serif, Matthew Butterick's licensed face), Georgia as fallback | system sans |
| Body size | 1.1rem (17.6px) | 16px |
| Line height | 1.6 | 1.5 |
| Paragraph spacing | `p { margin: 1rem 0 }` | `p { margin: .5rem 0 }` |
| Column | 640px plus 20px padding | 43rem (688px) |
| Headings | system sans, h1 32px weight 800, line height 1.25 | system sans, h1 2rem weight 600, line height 1 |
| Colour tokens | `light-dark()` on every token, `color-scheme: light dark` | two `prefers-color-scheme` blocks |
| Theme switching | three-way control: auto, light, dark | system only |
| Links | same colour as text, underlined. Article links use a red accent (`#B44240` light, 5.54:1; `#E6504F` dark, 5.06:1). Visited state styled. | blue accent, no visited state |
| Current page in nav | `aria-current="page"`, underlined and red | `.active` class |
| Secondary text | `#555` light (7.46:1), `#999` dark (6.63:1) | none |
| Extras | print styles, dash list markers, highlight on `:target` | none |

Contrast is good everywhere: text 18.88:1 light, 11.76:1 dark.

What not to copy:

- link focus is `outline: none` with `background-color: var(--yellow)`,
  but `--yellow` is never defined, so focused links show nothing
- the theme buttons are 18px (below WCAG 2.2's 24px minimum target size)
  and sit at 20% opacity until hovered

Your site looks like an earlier, plainer copy of macwright. Since then
macwright has gained the serif body, larger text, paragraph spacing,
`light-dark()` tokens, the three-way theme control and `aria-current`,
which are most of what this research recommends anyway.

### Across all four sites

| | macwright | tomcw | Dissent | huwdiprose |
| --- | --- | --- | --- | --- |
| Body size | 17.6px | 18px | 16px | 16px |
| Line height | 1.6 | 1.6 | 1.5 | 1.5 |
| Paragraph gap | 16px | ~29px | 16px | **8px** |
| Column | 640px | 720px | 670px | 688px |
| Typeface with a voice | Century Supra | Inter (weak) | Neutral | **none** |
| Links | text colour, underlined, red in articles | pink, underlined | black, underlined | blue, underlined |
| Colour | near-monochrome, one accent | monochrome, one accent | pure monochrome | near-monochrome, one accent |
| Dark mode | yes, with a toggle | no | no | yes |
| Visible focus | no (bug) | no | no | default only |

What the sites you like share:

1. **One reading column of 640–720px**, with nothing beside it on a
   phone.
2. **Body text of 16–18px at a line height of 1.5–1.6.**
3. **At least 1em between paragraphs.** Yours is the only one below that.
4. **Near-monochrome with an underline doing the work.** Links are
   underlined everywhere; colour is a bonus, not the signal.
5. **A typeface chosen on purpose.** Century Supra and Neutral both give
   their sites a voice with nothing else on the page. This is the one
   thing your site doesn't have.
6. **Almost no furniture.** No cards, badges, icons or eyebrows.

None of the four has a working focus style. The skill has to supply that
itself.

## Issue 71: house style, first draft

A personal visual style for huwdiprose.co.uk, `learn_hanzi` and future
projects. It should be flexible enough for a reading site and an app, and
recognisably Huw's.

It draws on:

- **GOV.UK Design System:** the research, the accessibility floor, and
  the interaction rules (see `issue-71-design-system-position.md`)
- **Dissent:** monochrome, black underlined links, structural rules,
  bordered buttons that invert, comfortable on a phone
- **tomcw.xyz:** spacing between blocks, a confident title, a reading
  column that images can break out of

Moving away from macwright.com: no serif body, quieter titles, links that
sit back.

### Character in one line

Black ink on paper, set in a clear sans, with heavy rules for structure
and one colour that means one thing.

### 1. Principles

1. **Ink first.** Monochrome by default. Structure comes from type size,
   weight, spacing and rules, never from boxes, shadows or tints.
2. **One colour, one job.** A single accent with a single meaning. Never
   decoration.
3. **Underlines mark links.** Links are text-coloured and underlined.
   Colour is never the only signal.
4. **Space is hierarchy.** More space before something new, less between
   things that belong together.
5. **Comfortable on a phone first.** Short lines, full-size text, the
   title steps down, nothing fixed over the content.
6. **Visible focus everywhere.** All four reference sites fail here; this
   style must not.
7. **Two densities, one system.** *Reading* for articles, *tool* for
   apps. The same tokens with different settings.

### 2. Identity slots

These make it recognisably Huw's. Everything else is shared, research-
backed default. **The decisions are Huw's.**

| Slot | Candidates | Notes |
| --- | --- | --- |
| **Typeface** | Atkinson Hyperlegible Next; IBM Plex Sans; Schibsted Grotesk; Hanken Grotesk; system stack as fallback | Atkinson was designed by the Braille Institute for low-vision readers, so it fits the accessibility focus and is distinctive. Plex has a strong engineering voice. Avoid Inter (the "statistical mean") and Public Sans (US government). Neutral (Dissent's face) is licensed. |
| **Accent** | Seal red `#b8321f` / `#ff7d63`; ochre `#8a5a00` / `#e0a83a`; teal `#00676b` / `#4fc3c0`; plum `#7a2e6b` / `#e39ad6` | All pass AA on their background in both modes (5.9–8.7:1). Avoid blue near GOV.UK `#1d70b8`. Seal red suits `learn_hanzi` (the colour of a chop seal) but clashes with error red, so error would then need a different treatment. |
| **Accent's job** | focus ring; current page; primary action; the single highlight in a dataset | Pick one. Focus is the strongest choice: it makes the accent functional and solves the focus problem. |
| **Motif** | a heavy rule (4–6px, text colour) opening the page and each major section | Dissent uses a 5px top border, so vary it (for example a short heavy rule under the title, like Dissent's 3em `hr` but used as a signature). |
| **Corners** | square; 2px radius | Square corners with 2px black inputs look like GOV.UK. A 2px radius, or inputs without full black boxes (bottom border only), avoids that. |

### 3. Tokens

A sketch. Values are starting points to test on real pages.

```css
:root {
  color-scheme: light dark;

  /* Colour roles */
  --ink:          light-dark(#111111, #ececec); /* 18.9:1 / 15.6:1 */
  --ink-2:        light-dark(#555555, #a3a3a3); /* 7.5:1 / 7.3:1 */
  --paper:        light-dark(#ffffff, #141414);
  --paper-2:      light-dark(#f4f4f2, #1d1d1d);
  --rule:         var(--ink);                   /* structural */
  --rule-faint:   light-dark(#c8c8c8, #3d3d3d); /* decorative only, 1.7:1 */
  --accent:       light-dark(#b8321f, #ff7d63); /* placeholder: seal red */
  --focus:        var(--accent);
  --error:        light-dark(#a4001f, #ff8a9a); /* to confirm against accent */
  --success:      light-dark(#1f6b3a, #7fd49a); /* to confirm */
  --print-ink:    #000;

  /* Type */
  --font-text: "Atkinson Hyperlegible Next", system-ui, sans-serif; /* slot */
  --font-mono: ui-monospace, "SF Mono", Menlo, Consolas, monospace;
  --font-han:  "PingFang SC", "Noto Sans SC", "Microsoft YaHei", sans-serif;
  --font-han-teach: "LXGW WenKai", "Kaiti SC", "STKaiti", "KaiTi", serif;

  /* Spacing: 0.25rem base, named steps */
  --s-1: .25rem; --s-2: .5rem;  --s-3: .75rem; --s-4: 1rem;
  --s-5: 1.5rem; --s-6: 2rem;   --s-7: 3rem;   --s-8: 4rem;  --s-9: 6rem;

  /* Measurements */
  --rule-thin: 1px; --rule: 2px; --rule-heavy: 5px;
  --focus-width: 3px;
  --radius: 0;            /* slot */
  --target-min: 44px;     /* WCAG 2.2 floor is 24px; aim higher on touch */
  --measure: 68ch;
}

/* Densities */
.reading {
  --text-size: clamp(1.0625rem, 1rem + .25vw, 1.1875rem); /* 17–19px */
  --leading: 1.6;
  --flow: 1.25em;            /* between paragraphs */
  --flow-break: 2em;         /* around figures, tables, quotes, rules */
  --flow-heading: 2em;       /* before a heading; 0.5em after */
  --title: clamp(2.25rem, 1.5rem + 4vw, 4rem); /* 36–64px, about 3.5× */
  --title-leading: 1.05;
  --title-tracking: -.02em;
}
.tool {
  --text-size: 1rem;         /* 16px, and never below .875rem */
  --leading: 1.5;
  --flow: 1em;
  --flow-break: 1.5em;
  --flow-heading: 1.5em;
  --title: 2rem;             /* about 2×; a tool's title shouldn't shout */
  --title-leading: 1.15;
  --title-tracking: -.01em;
}
```

Dark mode follows `prefers-color-scheme` through `light-dark()`, with an
optional three-way switch (auto, light, dark) as macwright does it, but
with 44px targets that are always visible.

### 4. Elements

- **Links:** `--ink`, underlined (1px, offset .15em), 2px on hover.
  Visited state uses `--ink-2` where it helps (reading), none in tools.
  Navigation may drop the underline; mark the current page with
  `aria-current="page"` plus an underline or the accent.
- **Focus:** `outline: var(--focus-width) solid var(--focus);
  outline-offset: 2px` on `:focus-visible` for everything. Check 3:1
  against `--paper` and `--paper-2` in both modes.
- **Headings:** bold, sentence case, negative tracking on the title only.
  h2 and h3 must differ clearly in size (h2 about 1.5em, h3 about 1.2em).
- **Rules:** `--rule` (2px ink) between major parts; `--rule-heavy` for
  the motif; `--rule-faint` only where it carries no meaning.
- **Buttons:** 2px ink border, ink text, transparent background. Primary
  is filled ink with paper text. Hover inverts. One primary action per
  view. Sentence-case verb phrases. No disabled buttons; explain instead.
- **Form fields:** visible label above, hint as one short sentence,
  "(optional)" rather than asterisks, error summary at the top with focus
  moved to it, errors validated on submit.
- **Status:** plain text by default. Only exceptional states are marked,
  with a word plus a small ink or accent marker, never a coloured pill.
  Sentence case, never uppercase.
- **Tables:** ink header rule (2px), faint row rules, numbers in
  `tabular-nums` aligned right. Wide tables scroll inside their own
  container.
- **Figures:** can break out to a wider grid line (`main`, `wide`,
  `full`, as tomcw does); captions in `--ink-2` at 0.875em, at least 14px.
- **Small text:** 14px minimum anywhere. No 10–12px labels.

#### Never

Shadows, gradients, rounded cards, cards inside cards, uppercase letter-
spaced labels, monospace eyebrows, emoji in the interface, icons without
text, pulsing or decorative animation, grey text below 4.5:1, text below
14px, anything fixed over the reading area.

### 5. Chinese text (`learn_hanzi`)

- Mark Chinese with `lang="zh-Hans"` (or `zh-Hant`) so browsers pick the
  right glyphs and screen readers the right voice.
- Set Han characters about 1.25× the surrounding Latin size, at a line
  height of about 1.7 when mixed with Latin text.
- Use a **regular-script (Kai) face for characters being taught**, since
  its strokes match handwriting, and a sans (`--font-han`) for interface
  text. The current `font-hanzi` stack starts with Ma Shan Zheng, a brush
  calligraphy face whose forms differ from standard ones (and it isn't
  loaded, so it falls back to the system face).
- Pinyin with tone marks, using `<ruby>` where it sits above characters.
  Colours for the four tones are a learner convention and allowed here as
  a deliberate exception to "one colour, one job", but only alongside the
  tone marks, never instead of them.

### 6. First applications

#### huwdiprose.co.uk (reading density)

1. Tokens and `light-dark()`; keep system dark mode, consider the switch.
2. Body 17–19px, line height 1.6, flow spacing, a real title scale.
3. Typeface and accent slots.
4. Focus style, `aria-current`, move the header out of `<main>`.
5. Fix `--link`, the invalid `margin-right`, the fixed blockquote colour.

#### `learn_hanzi` (tool density)

Measured across `app/views`:

| Issue | Count |
| --- | --- |
| `text-gray-400` (2.54:1 on white, fails AA) | 82 |
| `text-[10px]` / `text-[11px]` | 32 |
| `uppercase`, often with wide `tracking-[…]` and a mono face (Smell 1) | 19 |
| `rounded-xl` / `shadow-md` cards | 38 / 22 |
| Inter loaded from rsms.me; indigo in the progress bar (Smell 4) | — |

Applying the style here means a Tailwind v4 `@theme` mapping the tokens
above to utilities, then replacing the greys, tiny labels and cards.

### 7. Approach for the skills

Two layers, kept separate:

1. **`interface-design` (general, public):** discover the repository's
   design system first; research-backed building blocks and interaction
   rules; the smell audit; the GOV.UK lookalike check; dark mode and
   focus checks; build and review modes. It does not impose a look.
2. **The house style (personal):** this document as a design system,
   shipped as an asset (`tokens.css` plus a Tailwind `@theme` file) and a
   short spec. `interface-design` applies it when a project names it, or
   when there is no design system and Huw wants the house style.

Whether layer 2 is its own skill, or a profile inside `interface-design`
(for example `references/profiles/…`), is open. A separate skill is
cleaner for other people using the public one.

Suggested order:

1. Settle the identity slots.
2. Apply the style by hand to huwdiprose.co.uk; adjust the tokens on real
   pages.
3. Apply it to one `learn_hanzi` page (the dashboard or the review page) at
   tool density.
4. Extract what survived into the house style asset.
5. Write `interface-design`, running the baseline-first eval process,
   with both sites as fixtures.
