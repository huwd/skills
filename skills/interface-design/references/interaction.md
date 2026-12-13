# Interaction rules

Rules with published evidence behind them, mostly from the GOV.UK Design
System. Each says what the evidence is, so it can be weighed against a
project's own research. Where a rule exists only for consistency across
government, it is left out.

## Forms

- **Start with one thing per page:** one question, decision or piece of
  information. Group questions only when research shows users benefit,
  for example in tools experts use repeatedly.
- With one question on a page, make the label or legend the page heading,
  so screen reader users hear it once.
- Mark optional fields "(optional)". Don't mark required fields with
  asterisks.
- Hint text: one short sentence, no full stop, **no links**. Screen
  readers read hints with the field and don't announce links inside them.
- Ask for each piece of information once. Reuse earlier answers.
- Don't break the browser back button. Some users distrust it while
  entering data, so a visible back link helps too.
- Label the button "Continue", not "Next". Save actions say what they
  save.
- Prefer radios or text inputs to `<select>`. Observed problems: users
  can't close it, try to type into it, confuse focus with selection, and
  don't realise it scrolls.
- Use `inputmode="numeric"` rather than `type="number"` for numbers that
  aren't quantities, such as codes and card numbers.

## Validation and errors

- Validate on submit. Don't validate on blur or while the user types;
  that causes problems, especially for slow typists.
- Always validate on the server; add client-side validation only for a
  demonstrated need.
- Accept forgiving formats: strip spaces, hyphens and other separators,
  and characters added by dictation. Accept month names in dates; one
  service saw its date errors drop sharply after doing so.
- On error:
  - show the page again with the user's answers kept
  - prefix the page `<title>` with "Error: "
  - put an error summary at the top of the content, move focus to it,
    and link each error to its field
  - repeat the same wording next to each field
- Don't use validation to refuse people who aren't eligible. Send them to
  a page that explains why and what to do instead.

## Buttons

- One primary action per view. Several calls to action make it harder to
  know what to do next; split the page instead.
- Button text is a sentence-case verb phrase that says what happens:
  "Save and continue", "Add another address".
- Avoid disabled buttons. They have poor contrast and confuse some users.
  Let the user try, then explain what is missing.
- Destructive actions are rare, need a confirmation step, and are never
  marked by colour alone.
- Protect against double submission where duplicates do harm (one
  service sent invitations twice), but first give feedback on slow
  connections.

## Links

- Underline links by default. Drop the underline only where position says
  "link" on its own, such as navigation.
- Don't open new tabs. If you must, say "opens in new tab" in the link
  text.
- Don't add an external-link icon. Say where the link goes in its text.
- Mark the current page in navigation with `aria-current="page"`.

## Status

- Tags and badges show status only. They are never links or buttons, and
  their labels are adjectives, not verbs.
- Use sentence case. Uppercase tag text proved harder to read.
- Dark-filled tags were mistaken for buttons; a light fill with dark text
  was not.
- Mark only the exceptional state. In a task list, showing "Completed" as
  plain text made the unfinished tasks easier to find.
- Start with the fewest statuses that work.
- Never animate a status unless it shows work in progress.

## Banners and messages

- Notification banners are often missed. Use them sparingly, at most one
  per page, and never for validation errors.
- Put information that relates to the user's current task in the page
  content, not a banner.
- After a completed action in a longer journey, a success banner with a
  heading (not colour alone) works; at the end of a journey, use a
  confirmation page.

## Images and icons

- Use images only for a real user need. No stock photography for abstract
  ideas, no decoration.
- Avoid icons in most interfaces; people read the same icon differently.
  In tools used daily they can help scanning. Give each a visible text
  label, and let one icon mean only one thing.
- Avoid images of text. Charts and diagrams need their data as text too.
- Every `<img>` has an `alt`; empty for decoration or when the text beside
  it says the same.

## Sources

GOV.UK Design System component and pattern pages, sections "Research on
this component" and "Research on this pattern":
<https://design-system.service.gov.uk/>. Discussion threads linked from
each page hold the underlying findings.
