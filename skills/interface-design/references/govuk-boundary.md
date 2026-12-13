# Using GOV.UK research without the GOV.UK identity

The GOV.UK Design System's code is MIT licensed and its research is
public. Its identity is not available to other sites, and a page that
looks like government can mislead people. GOV.UK draws this line itself:
its Generic header component and its guide to using GOV.UK Frontend
without GOV.UK branding say what must change.

## Never use

- the crown, the GOV.UK logotype or any royal or government emblem
- the GDS Transport typeface
- GOV.UK brand colours, including GOV.UK blue `#1d70b8`, or an accent
  close enough to pass for it
- the GOV.UK header and footer, Open Government Licence wording and
  "© Crown copyright"
- GOV.UK favicons, touch icons, sharing image and `theme-color`
- the words "GOV.UK" or "service.gov.uk", or a department name, as an
  identity
- the `govuk-` class prefix in new code

Copying GOV.UK Frontend source means keeping its MIT notice. Taking
values and rules does not.

## Change the look, keep the reason

These aren't brand assets, but together they make a page read as a
government service:

| Signal | Keep | Change |
| --- | --- | --- |
| Yellow and black focus state | thick focus with 3:1 contrast on every background | the colours |
| Green "Start now" button with a chevron | one primary action | colour and shape |
| Square inputs with 2px black borders | input boundaries with 3:1 contrast, large targets | radius, or a different border treatment |
| Blue header bar with a brand rule | a clear site identity | all of it |
| "There is a problem" error summary heading | summary at the top, focus moved, linked errors | the wording |

## Leave out

- Rules that exist for consistency across government, such as "don't
  change the button style" or "always use the GOV.UK palette"
- Patterns for government processes: National Insurance numbers,
  equality information, the phase banner, start pages, step by step
  navigation
- Dependence on `govuk-frontend`, its Nunjucks macros or its Sass API,
  unless the project already uses them
